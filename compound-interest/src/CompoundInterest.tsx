import React from "react";
import {
  AbsoluteFill,
  useCurrentFrame,
  useVideoConfig,
  interpolate,
  spring,
  Sequence,
} from "remotion";

type CompoundInterestProps = {
  initialAmount: number;
  interestRate: number;
  years: number;
};

// Calculate compound interest
const calculateCompound = (principal: number, rate: number, years: number) => {
  return principal * Math.pow(1 + rate, years);
};

// Calculate simple interest
const calculateSimple = (principal: number, rate: number, years: number) => {
  return principal * (1 + rate * years);
};

// Animated number component
const AnimatedNumber: React.FC<{
  value: number;
  prefix?: string;
  suffix?: string;
  color?: string;
  fontSize?: number;
}> = ({ value, prefix = "", suffix = "", color = "#fff", fontSize = 48 }) => {
  return (
    <span style={{ color, fontSize, fontWeight: "bold", fontFamily: "monospace" }}>
      {prefix}
      {value.toLocaleString("fr-FR", { maximumFractionDigits: 0 })}
      {suffix}
    </span>
  );
};

// Bar component for the chart
const Bar: React.FC<{
  height: number;
  maxHeight: number;
  color: string;
  label: string;
  value: number;
  x: number;
  delay: number;
}> = ({ height, maxHeight, color, label, value, x, delay }) => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();

  const animatedHeight = spring({
    frame: frame - delay,
    fps,
    config: { damping: 200 },
  });

  const barHeight = interpolate(animatedHeight, [0, 1], [0, (height / maxHeight) * 400]);

  return (
    <div
      style={{
        position: "absolute",
        bottom: 200,
        left: x,
        display: "flex",
        flexDirection: "column",
        alignItems: "center",
      }}
    >
      <div
        style={{
          fontSize: 20,
          color: "#fff",
          marginBottom: 8,
          opacity: animatedHeight,
        }}
      >
        {value.toLocaleString("fr-FR", { maximumFractionDigits: 0 })}
      </div>
      <div
        style={{
          width: 60,
          height: barHeight,
          backgroundColor: color,
          borderRadius: "8px 8px 0 0",
          boxShadow: `0 0 20px ${color}50`,
        }}
      />
      <div
        style={{
          fontSize: 16,
          color: "#aaa",
          marginTop: 8,
          opacity: animatedHeight,
        }}
      >
        {label}
      </div>
    </div>
  );
};

// Coin stack animation
const CoinStack: React.FC<{
  count: number;
  x: number;
  delay: number;
}> = ({ count, x, delay }) => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();

  return (
    <div style={{ position: "absolute", bottom: 150, left: x }}>
      {Array.from({ length: Math.min(count, 20) }).map((_, i) => {
        const coinSpring = spring({
          frame: frame - delay - i * 2,
          fps,
          config: { damping: 15, stiffness: 200 },
        });

        return (
          <div
            key={i}
            style={{
              position: "absolute",
              bottom: i * 12,
              width: 50,
              height: 15,
              borderRadius: "50%",
              background: `linear-gradient(180deg, #FFD700 0%, #FFA500 100%)`,
              boxShadow: "0 2px 4px rgba(0,0,0,0.3)",
              transform: `scale(${coinSpring})`,
              opacity: coinSpring,
            }}
          />
        );
      })}
    </div>
  );
};

// Title component with animation
const Title: React.FC<{ text: string; delay?: number }> = ({ text, delay = 0 }) => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();

  const opacity = spring({
    frame: frame - delay,
    fps,
    config: { damping: 200 },
  });

  const y = interpolate(opacity, [0, 1], [30, 0]);

  return (
    <div
      style={{
        fontSize: 72,
        fontWeight: "bold",
        color: "#fff",
        textAlign: "center",
        opacity,
        transform: `translateY(${y}px)`,
        textShadow: "0 0 40px rgba(0, 255, 200, 0.5)",
      }}
    >
      {text}
    </div>
  );
};

// Growth line chart
const GrowthChart: React.FC<{
  initialAmount: number;
  interestRate: number;
  years: number;
}> = ({ initialAmount, interestRate, years }) => {
  const frame = useCurrentFrame();
  const { fps, durationInFrames } = useVideoConfig();

  const chartWidth = 1200;
  const chartHeight = 400;
  const padding = 60;

  // Calculate all values
  const compoundValues: number[] = [];
  const simpleValues: number[] = [];
  for (let i = 0; i <= years; i++) {
    compoundValues.push(calculateCompound(initialAmount, interestRate, i));
    simpleValues.push(calculateSimple(initialAmount, interestRate, i));
  }

  const maxValue = Math.max(...compoundValues);

  // Animation progress (draw the lines over time)
  const drawProgress = interpolate(frame, [60, 360], [0, 1], {
    extrapolateLeft: "clamp",
    extrapolateRight: "clamp",
  });

  // Generate path for compound interest
  const generatePath = (values: number[], progress: number) => {
    const points = values.map((value, i) => {
      const x = padding + (i / years) * (chartWidth - 2 * padding);
      const y = chartHeight - padding - ((value - initialAmount) / (maxValue - initialAmount)) * (chartHeight - 2 * padding);
      return { x, y };
    });

    const visiblePoints = Math.ceil(points.length * progress);
    const path = points
      .slice(0, visiblePoints)
      .map((p, i) => (i === 0 ? `M ${p.x} ${p.y}` : `L ${p.x} ${p.y}`))
      .join(" ");

    return path;
  };

  // Current year indicator
  const currentYear = Math.floor(drawProgress * years);
  const currentCompound = calculateCompound(initialAmount, interestRate, currentYear);
  const currentSimple = calculateSimple(initialAmount, interestRate, currentYear);

  return (
    <div style={{ position: "relative", width: chartWidth, height: chartHeight }}>
      <svg width={chartWidth} height={chartHeight}>
        {/* Grid lines */}
        {[0, 0.25, 0.5, 0.75, 1].map((ratio, i) => (
          <line
            key={i}
            x1={padding}
            y1={padding + ratio * (chartHeight - 2 * padding)}
            x2={chartWidth - padding}
            y2={padding + ratio * (chartHeight - 2 * padding)}
            stroke="#333"
            strokeWidth={1}
          />
        ))}

        {/* X axis labels */}
        {[0, 10, 20, 30].map((year) => (
          <text
            key={year}
            x={padding + (year / years) * (chartWidth - 2 * padding)}
            y={chartHeight - 20}
            fill="#888"
            fontSize={16}
            textAnchor="middle"
          >
            {year} ans
          </text>
        ))}

        {/* Simple interest line (blue) */}
        <path
          d={generatePath(simpleValues, drawProgress)}
          fill="none"
          stroke="#3498db"
          strokeWidth={4}
          strokeLinecap="round"
        />

        {/* Compound interest line (green) */}
        <path
          d={generatePath(compoundValues, drawProgress)}
          fill="none"
          stroke="#00ff88"
          strokeWidth={4}
          strokeLinecap="round"
        />

        {/* Glow effect for compound line */}
        <path
          d={generatePath(compoundValues, drawProgress)}
          fill="none"
          stroke="#00ff88"
          strokeWidth={12}
          strokeLinecap="round"
          opacity={0.3}
          filter="blur(8px)"
        />
      </svg>

      {/* Legend */}
      <div
        style={{
          position: "absolute",
          top: 20,
          right: 80,
          display: "flex",
          flexDirection: "column",
          gap: 12,
        }}
      >
        <div style={{ display: "flex", alignItems: "center", gap: 10 }}>
          <div
            style={{
              width: 30,
              height: 4,
              backgroundColor: "#00ff88",
              borderRadius: 2,
            }}
          />
          <span style={{ color: "#00ff88", fontSize: 18 }}>Intérêts composés</span>
        </div>
        <div style={{ display: "flex", alignItems: "center", gap: 10 }}>
          <div
            style={{
              width: 30,
              height: 4,
              backgroundColor: "#3498db",
              borderRadius: 2,
            }}
          />
          <span style={{ color: "#3498db", fontSize: 18 }}>Intérêts simples</span>
        </div>
      </div>

      {/* Current values display */}
      {drawProgress > 0.1 && (
        <div
          style={{
            position: "absolute",
            bottom: 80,
            left: padding,
            display: "flex",
            gap: 60,
          }}
        >
          <div style={{ textAlign: "center" }}>
            <div style={{ color: "#888", fontSize: 14, marginBottom: 4 }}>
              Année {currentYear}
            </div>
            <div style={{ color: "#00ff88", fontSize: 28, fontWeight: "bold" }}>
              {currentCompound.toLocaleString("fr-FR", { maximumFractionDigits: 0 })}
            </div>
          </div>
          <div style={{ textAlign: "center" }}>
            <div style={{ color: "#888", fontSize: 14, marginBottom: 4 }}>
              Différence
            </div>
            <div style={{ color: "#ff6b6b", fontSize: 28, fontWeight: "bold" }}>
              +{(currentCompound - currentSimple).toLocaleString("fr-FR", { maximumFractionDigits: 0 })}
            </div>
          </div>
        </div>
      )}
    </div>
  );
};

// Intro scene
const IntroScene: React.FC = () => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();

  const titleOpacity = spring({
    frame,
    fps,
    config: { damping: 200 },
  });

  const subtitleOpacity = spring({
    frame: frame - 15,
    fps,
    config: { damping: 200 },
  });

  return (
    <AbsoluteFill
      style={{
        justifyContent: "center",
        alignItems: "center",
        background: "linear-gradient(135deg, #0a0a0a 0%, #1a1a2e 100%)",
      }}
    >
      <div style={{ textAlign: "center" }}>
        <div
          style={{
            fontSize: 100,
            fontWeight: "bold",
            color: "#fff",
            opacity: titleOpacity,
            transform: `scale(${interpolate(titleOpacity, [0, 1], [0.8, 1])})`,
            textShadow: "0 0 60px rgba(0, 255, 136, 0.5)",
          }}
        >
          Les Intérêts Composés
        </div>
        <div
          style={{
            fontSize: 36,
            color: "#00ff88",
            marginTop: 30,
            opacity: subtitleOpacity,
          }}
        >
          La 8e merveille du monde - Albert Einstein
        </div>
      </div>
    </AbsoluteFill>
  );
};

// Explanation scene
const ExplanationScene: React.FC<{
  initialAmount: number;
  interestRate: number;
}> = ({ initialAmount, interestRate }) => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();

  const items = [
    { text: `Capital initial: ${initialAmount.toLocaleString("fr-FR")} `, delay: 0 },
    { text: `Taux d'intérêt: ${(interestRate * 100).toFixed(0)}% par an`, delay: 15 },
    { text: "Les intérêts génèrent des intérêts!", delay: 30 },
  ];

  return (
    <AbsoluteFill
      style={{
        justifyContent: "center",
        alignItems: "center",
        background: "linear-gradient(135deg, #0a0a0a 0%, #1a1a2e 100%)",
      }}
    >
      <div style={{ maxWidth: 1000 }}>
        <Title text="Comment ça marche ?" />
        <div style={{ marginTop: 60 }}>
          {items.map((item, i) => {
            const opacity = spring({
              frame: frame - item.delay,
              fps,
              config: { damping: 200 },
            });
            const x = interpolate(opacity, [0, 1], [-50, 0]);

            return (
              <div
                key={i}
                style={{
                  fontSize: 42,
                  color: "#fff",
                  marginBottom: 30,
                  opacity,
                  transform: `translateX(${x}px)`,
                  display: "flex",
                  alignItems: "center",
                  gap: 20,
                }}
              >
                <span style={{ color: "#00ff88", fontSize: 32 }}></span>
                {item.text}
              </div>
            );
          })}
        </div>
      </div>
    </AbsoluteFill>
  );
};

// Chart scene
const ChartScene: React.FC<CompoundInterestProps> = ({
  initialAmount,
  interestRate,
  years,
}) => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();

  const titleOpacity = spring({
    frame,
    fps,
    config: { damping: 200 },
  });

  return (
    <AbsoluteFill
      style={{
        justifyContent: "center",
        alignItems: "center",
        background: "linear-gradient(135deg, #0a0a0a 0%, #1a1a2e 100%)",
      }}
    >
      <div style={{ textAlign: "center" }}>
        <div
          style={{
            fontSize: 48,
            fontWeight: "bold",
            color: "#fff",
            marginBottom: 40,
            opacity: titleOpacity,
          }}
        >
          Évolution sur {years} ans
        </div>
        <GrowthChart
          initialAmount={initialAmount}
          interestRate={interestRate}
          years={years}
        />
      </div>
    </AbsoluteFill>
  );
};

// Final results scene
const ResultsScene: React.FC<CompoundInterestProps> = ({
  initialAmount,
  interestRate,
  years,
}) => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();

  const finalCompound = calculateCompound(initialAmount, interestRate, years);
  const finalSimple = calculateSimple(initialAmount, interestRate, years);
  const difference = finalCompound - finalSimple;
  const multiplier = finalCompound / initialAmount;

  const cardSpring1 = spring({ frame, fps, config: { damping: 200 } });
  const cardSpring2 = spring({ frame: frame - 15, fps, config: { damping: 200 } });
  const cardSpring3 = spring({ frame: frame - 30, fps, config: { damping: 200 } });

  const Card: React.FC<{
    title: string;
    value: string;
    color: string;
    opacity: number;
    subtitle?: string;
  }> = ({ title, value, color, opacity, subtitle }) => (
    <div
      style={{
        background: "rgba(255,255,255,0.05)",
        borderRadius: 20,
        padding: "40px 60px",
        textAlign: "center",
        opacity,
        transform: `scale(${interpolate(opacity, [0, 1], [0.8, 1])})`,
        border: `2px solid ${color}30`,
        boxShadow: `0 0 40px ${color}20`,
      }}
    >
      <div style={{ color: "#888", fontSize: 24, marginBottom: 15 }}>{title}</div>
      <div style={{ color, fontSize: 56, fontWeight: "bold" }}>{value}</div>
      {subtitle && (
        <div style={{ color: "#666", fontSize: 18, marginTop: 10 }}>{subtitle}</div>
      )}
    </div>
  );

  return (
    <AbsoluteFill
      style={{
        justifyContent: "center",
        alignItems: "center",
        background: "linear-gradient(135deg, #0a0a0a 0%, #1a1a2e 100%)",
      }}
    >
      <div style={{ textAlign: "center" }}>
        <Title text={`Résultat après ${years} ans`} />
        <div
          style={{
            display: "flex",
            gap: 40,
            marginTop: 60,
            justifyContent: "center",
          }}
        >
          <Card
            title="Intérêts composés"
            value={`${finalCompound.toLocaleString("fr-FR", { maximumFractionDigits: 0 })} `}
            color="#00ff88"
            opacity={cardSpring1}
            subtitle={`x${multiplier.toFixed(1)} votre mise`}
          />
          <Card
            title="Intérêts simples"
            value={`${finalSimple.toLocaleString("fr-FR", { maximumFractionDigits: 0 })} `}
            color="#3498db"
            opacity={cardSpring2}
          />
          <Card
            title="Différence"
            value={`+${difference.toLocaleString("fr-FR", { maximumFractionDigits: 0 })} `}
            color="#ff6b6b"
            opacity={cardSpring3}
            subtitle="Argent gratuit!"
          />
        </div>
      </div>
    </AbsoluteFill>
  );
};

// Main composition
export const CompoundInterest: React.FC<CompoundInterestProps> = (props) => {
  return (
    <AbsoluteFill style={{ fontFamily: "system-ui, sans-serif" }}>
      {/* Intro - 0 to 90 frames (3 seconds) */}
      <Sequence from={0} durationInFrames={90}>
        <IntroScene />
      </Sequence>

      {/* Explanation - 90 to 180 frames (3 seconds) */}
      <Sequence from={90} durationInFrames={90}>
        <ExplanationScene
          initialAmount={props.initialAmount}
          interestRate={props.interestRate}
        />
      </Sequence>

      {/* Chart - 180 to 450 frames (9 seconds) */}
      <Sequence from={180} durationInFrames={270}>
        <ChartScene {...props} />
      </Sequence>

      {/* Results - 450 to 600 frames (5 seconds) */}
      <Sequence from={450} durationInFrames={150}>
        <ResultsScene {...props} />
      </Sequence>
    </AbsoluteFill>
  );
};
