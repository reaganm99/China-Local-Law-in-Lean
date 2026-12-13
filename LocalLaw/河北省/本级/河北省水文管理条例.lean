import Std

/- 《河北省水文管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2023-11-30
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
-/

namespace LocalLaw.«河北省».«本级».«河北省水文管理条例»

/- 原文
第二十四条　设区的市以上人民政府水行政主管部门或者受其委托的水文机构应当按期对当地的水资源进行调查评价、论证，并依照省人民政府水行政主管部门的规定，编制和发布简报及年度公报。
-/

/- 水资源调查和公报。设区的市以上人民政府水行政主管部门及其委托的水文机构承担当地水资源调查评价、论证以及简报、年度公报编发职责。 -/
inductive ReportingBody where
  | waterDepartment | hydrologicalAgency

def waterReportingRequired (body : ReportingBody)
    (cityOrAbove delegated : Bool) : Bool :=
  match body with
  | .waterDepartment => cityOrAbove
  | .hydrologicalAgency => cityOrAbove && delegated

theorem delegationAndLevel (cityOrAbove delegated : Bool) :
    waterReportingRequired .hydrologicalAgency cityOrAbove delegated = true ↔
    cityOrAbove = true ∧ delegated = true := by
  cases cityOrAbove <;> cases delegated <;> decide

example : waterReportingRequired .hydrologicalAgency true true = true := by decide
example : waterReportingRequired .hydrologicalAgency true false = false := by decide

/- 原文
第二十八条　水文测站的下列水文测验范围应当划定为保护范围：
（一）测验河段的保护范围为：水文测验断面的上、下游各1000米为界，两岸为历史最高洪水位以下的区域；
（二）水文观测场地的保护范围为：水文观测场地周边以外10米为界，或者按场地周边以外的障碍物与仪器的距离不少于障碍物顶部与仪器口高差的二倍划定。
前款规定的保护范围由当地人民政府组织有关部门按照有关规定划定，并设立明显的地面标志。
-/

/- 观测场地保护范围高差法。依法采用障碍物高差方法划界时，障碍物与仪器的距离至少应为顶部与仪器口高差的两倍，距离和高差以同一单位计。 -/
def satisfiesHeightMethod (distance heightDifference : Nat) : Prop :=
  2 * heightDifference ≤ distance

theorem twiceHeightMeetsLimit (heightDifference : Nat) :
    satisfiesHeightMethod (2 * heightDifference) heightDifference :=
  Nat.le_refl _

example : satisfiesHeightMethod 12 5 := by
  unfold satisfiesHeightMethod
  decide
example : ¬ satisfiesHeightMethod 9 5 := by
  unfold satisfiesHeightMethod
  decide

end LocalLaw.«河北省».«本级».«河北省水文管理条例»
