import Std

/- 《茂名市村庄规划建设管理条例》
茂名市人民代表大会常务委员会 · 索引公布日 2025-04-03，施行日 2025-04-03
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市村庄规划建设管理条例»

/- 原文
第十条　村庄规划是法定规划，是国土空间规划体系中乡村地区的详细规划，是开展村域国土空间开发保护活动、实施国土空间用途管制、核发乡村建设项目规划许可、进行各项建设等的法定依据。
-/

/- 村域事项的规划依据。村域开发保护、用途管制、乡村建设项目规划许可、建设应以村庄规划为法定依据 -/
inductive Activity where
  | developmentAndProtection | landUseControl | ruralConstructionPermit | construction
  deriving DecidableEq

def hasStatutoryBasis (activity : Activity) (basedOnVillagePlan : Bool) : Bool :=
  match activity with
  | .developmentAndProtection | .landUseControl | .ruralConstructionPermit | .construction =>
    basedOnVillagePlan

theorem coveredActivitiesNeedVillagePlan (activity : Activity) :
    hasStatutoryBasis activity false = false := by
  cases activity <;> rfl

example : hasStatutoryBasis .ruralConstructionPermit true = true := by decide
example : hasStatutoryBasis .landUseControl false = false := by decide

end LocalLaw.«广东省».«茂名市».«茂名市村庄规划建设管理条例»
