import Std

/- 《宿州市公共场所控制吸烟条例》
宿州市人民代表大会常务委员会 · 索引公布日 2024-06-11，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019081a55e002f8e
-/

namespace LocalLaw.«安徽省».«宿州市».«宿州市公共场所控制吸烟条例»

/- 原文
第六条　具备下列条件的可以设置吸烟室或者划定吸烟区：
（一）符合消防安全要求；
（二）具备将烟雾与禁止吸烟场所有效隔离的条件以及良好的通风换气条件；
（三）避开人员密集区域和行人必经的主要通道；
（四）设置明显标识，放置盛放烟灰、烟蒂的环卫设施。
-/

/- 设置吸烟室或划定吸烟区的场所条件。本条要求符合消防安全、有效隔离烟雾、良好通风换气、避开人员密集区域和必经主要通道，并设置标识和环卫设施。 -/
def SmokingAreaConditions
    (fireSafe isolated ventilated avoidsCrowds avoidsMainRoutes sign receptacles : Bool) : Prop :=
  fireSafe = true ∧ isolated = true ∧ ventilated = true ∧ avoidsCrowds = true ∧
    avoidsMainRoutes = true ∧ sign = true ∧ receptacles = true

theorem ventilation_is_required
    (fireSafe isolated ventilated avoidsCrowds avoidsMainRoutes sign receptacles : Bool)
    (h : SmokingAreaConditions fireSafe isolated ventilated avoidsCrowds avoidsMainRoutes
      sign receptacles) : ventilated = true :=
  h.2.2.1

example : SmokingAreaConditions true true true true true true true := by
  unfold SmokingAreaConditions
  decide

example : ¬ SmokingAreaConditions true true false true true true true := by
  unfold SmokingAreaConditions
  decide

end LocalLaw.«安徽省».«宿州市».«宿州市公共场所控制吸烟条例»
