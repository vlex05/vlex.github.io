import { Composition } from "remotion";
import { CompoundInterest } from "./CompoundInterest";

export const RemotionRoot: React.FC = () => {
  return (
    <>
      <Composition
        id="CompoundInterest"
        component={CompoundInterest}
        durationInFrames={600}
        fps={30}
        width={1920}
        height={1080}
        defaultProps={{
          initialAmount: 1000,
          interestRate: 0.08,
          years: 30,
        }}
      />
    </>
  );
};
