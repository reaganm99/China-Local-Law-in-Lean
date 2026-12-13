import Std

/- 《泸州市文明行为促进条例》
泸州市人民代表大会常务委员会 · 索引公布日 2020-10-12，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
-/

namespace LocalLaw.«四川省».«泸州市».«泸州市文明行为促进条例»

/- 原文
第八条　对在文明行为促进工作中作出突出贡献的单位和公民，给予表扬和奖励。
-/

/- 文明行为促进工作的表扬和奖励。对在文明行为促进工作中作出突出贡献的单位及公民给予表扬和奖励。 -/
inductive CivicContributor where
  | organization | citizen | other
  deriving DecidableEq

def civicContributionRecognition (actor : CivicContributor) (outstanding : Bool) : Bool × Bool :=
  match actor with
  | .organization | .citizen => (outstanding, outstanding)
  | .other => (false, false)

theorem outstandingCitizenReceivesPraiseAndReward :
    civicContributionRecognition .citizen true = (true, true) := rfl

example : civicContributionRecognition .organization true = (true, true) := rfl
example : civicContributionRecognition .citizen false = (false, false) := rfl

end LocalLaw.«四川省».«泸州市».«泸州市文明行为促进条例»
