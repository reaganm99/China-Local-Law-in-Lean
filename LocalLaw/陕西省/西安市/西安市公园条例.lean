import Std

/- 《西安市公园条例》
西安市人民代表大会常务委员会 · 索引公布日 2021-01-18，施行日 2021-01-18
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
-/

namespace LocalLaw.«陕西省».«西安市».«西安市公园条例»

/- 原文
第二十三条　承担防灾避险功能的公园，根据灾害类型、承担的主要功能以及相应的规划建设要求，建设应急避护场所和设施，并设置显著的指示标志。
-/

/- 防灾公园应急避护义务。有防灾避险功能的公园依规划建避护场所设施并设置显著指示标识 -/
def disasterRefugeParkProvision (parkWithDisasterRefugeDuty meetsPlanningRequirements refugeProvision prominentDirectionalSigns : Bool) : Bool :=
  parkWithDisasterRefugeDuty && meetsPlanningRequirements && refugeProvision && prominentDirectionalSigns

theorem disasterRefugeParkProvisionBoundary :
    disasterRefugeParkProvision true true true true = true ∧ disasterRefugeParkProvision true true true false = false := by decide

example : disasterRefugeParkProvision true true true true = true := by decide
example : disasterRefugeParkProvision true true true false = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市公园条例»
