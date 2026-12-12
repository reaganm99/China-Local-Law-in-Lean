import Std

/- 《宁波市农村绿化条例》
宁波市人民代表大会常务委员会 · 索引公布日 2010-08-11
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市农村绿化条例»

/- 原文
第二条　本市行政区域内除宁波市城市规划区、县级市城市规划区、县人民政府所在地镇的城市规划区以及其他建制镇建成区以外区域（以下简称农村）绿化的规划、建设、保护、管理，适用本条例。
-/

/- 适用地域与活动范围。本市农村区域的绿化规划、建设、保护和管理适用条例，条文列明四类地域排除项。 -/
inductive GreeningActivity where
  | planning | construction | protection | management
  deriving DecidableEq

def ruralGreeningApplies (withinCity ningboPlanningZone countyCityPlanningZone
    countySeatPlanningZone otherTownBuiltUpArea : Bool) (_ : GreeningActivity) : Bool :=
  withinCity && !ningboPlanningZone && !countyCityPlanningZone &&
    !countySeatPlanningZone && !otherTownBuiltUpArea

theorem countySeatPlanningZoneExcluded (activity : GreeningActivity) :
    ruralGreeningApplies true false false true false activity = false := rfl

example : ruralGreeningApplies true false false false false .protection = true := by decide
example : ruralGreeningApplies true false false false true .management = false := by decide

/- 原文
第三十条　违反本条例第十五条第一款规定，随意侵占绿化用地的，由县级以上林业行政主管部门责令其停止违法行为、赔偿损失、限期恢复植被，并可按侵占面积处每平方米十元至三十元的罚款。
-/

/- 随意侵占绿化用地的处理。以违反第十五条第一款随意侵占为前提，责令停止、赔偿、限期恢复植被；罚款可不处，处以罚款时按每平方米十元至三十元计算。本模型使用整数平方米和整数元。 -/
def encroachmentResponse (violatesArticle15 stop compensate
    restoreByDeadline : Bool) (area : Nat) (fine : Option Nat) : Prop :=
  violatesArticle15 = true ∧ stop = true ∧ compensate = true ∧
    restoreByDeadline = true ∧
    match fine with
    | none => True
    | some amount => 10 * area ≤ amount ∧ amount ≤ 30 * area

theorem imposedFineAtMostThirtyPerSquareMeter {area amount : Nat}
    (h : encroachmentResponse true true true true area (some amount)) :
    amount ≤ 30 * area :=
  h.2.2.2.2.2

example : encroachmentResponse true true true true 8 (some 240) := by
  unfold encroachmentResponse
  decide
example : ¬ encroachmentResponse true true true true 8 (some 241) := by
  unfold encroachmentResponse
  decide
example : encroachmentResponse true true true true 8 none := by
  unfold encroachmentResponse
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市农村绿化条例»
