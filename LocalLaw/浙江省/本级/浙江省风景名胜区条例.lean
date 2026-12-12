import Std

/- 《浙江省风景名胜区条例》
浙江省人民代表大会常务委员会 · 索引公布日 2014-11-28
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
-/

namespace LocalLaw.«浙江省».«本级».«浙江省风景名胜区条例»

/- 原文
第四十六条　风景名胜区内的景物除按照规定禁止摄影、摄像的以外，应当允许游客摄影、摄像；任何单位和个人不得在景物周围圈占摄影、摄像位置，不得向自行摄影、摄像的游客收取费用。
-/

/- 景物周围摄影摄像。没有依规定禁止摄影摄像时应允许游客拍摄，且圈占拍摄位置及向自行拍摄游客收费不因禁拍规定而获准 -/
def photographyRuleSatisfied (designatedBan allowsCapture occupiesSpot chargesSelfCapture : Bool) : Bool :=
  (designatedBan || allowsCapture) && !occupiesSpot && !chargesSelfCapture

theorem designatedBanDoesNotPermitBlockingOrCharging (allowsCapture occupiesSpot chargesSelfCapture : Bool)
    (h : photographyRuleSatisfied true allowsCapture occupiesSpot chargesSelfCapture = true) :
    occupiesSpot = false ∧ chargesSelfCapture = false := by
  cases occupiesSpot <;> cases chargesSelfCapture <;> simp_all [photographyRuleSatisfied]

example : photographyRuleSatisfied false true false false = true := by decide
example : photographyRuleSatisfied true false false true = false := by decide
example : photographyRuleSatisfied false false false false = false := by decide

/- 原文
第五十八条　本条例所称的重大建设项目，是指下列建设项目：
（一）国务院及其有关部门和省有关部门批准、核准的建设项目；
（二）索道、缆车；
（三）核心景区内用地面积或者建筑面积一千平方米以上的建设项目；
（四）风景名胜区详细规划编制范围内用地面积或者建筑面积三千平方米以上的建设项目；
（五）国家和省人民政府规定的或者风景名胜区总体规划确定的其他重大建设项目。
-/

/- 重大建设项目认定。按条文列出的批准核准、索道缆车、核心景区面积、详细规划面积和其他规定或确定的情形认定 -/
def isMajorScenicProject (approved cableTransport coreArea detailedPlanArea otherDesignated : Bool)
    (landArea buildingArea : Nat) : Bool :=
  approved || cableTransport ||
    (coreArea && (decide (1000 ≤ landArea) || decide (1000 ≤ buildingArea))) ||
    (detailedPlanArea && (decide (3000 ≤ landArea) || decide (3000 ≤ buildingArea))) ||
    otherDesignated

theorem coreAreaThresholdSuffices (approved cableTransport detailedPlanArea otherDesignated : Bool)
    (landArea buildingArea : Nat) (h : 1000 ≤ landArea ∨ 1000 ≤ buildingArea) :
    isMajorScenicProject approved cableTransport true detailedPlanArea otherDesignated landArea buildingArea = true := by
  rcases h with land | building
  · simp [isMajorScenicProject, land]
  · simp [isMajorScenicProject, building]

example : isMajorScenicProject false false true false false 999 1000 = true := by decide
example : isMajorScenicProject false false false true false 2999 2999 = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省风景名胜区条例»
