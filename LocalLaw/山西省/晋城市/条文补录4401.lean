import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第三十五条（节选）　公共交通实行政府定价，由价格主管部门会同财政、交通运输主管部门根据运营成本、公交线路运营里程、经济发展、社会承受能力、车辆购置价格等因素确定票价。
会同分工核对
-/
def check_efc1c5e5ae5d_35 : Rule := ⟨"公共交通实行政府定价，", "价格主管部门", .assignment, .joint, "财政、交通运输主管部门", "根据运营成本、公交线路运营里程、经济发展、社会承受能力、车辆购置价格等因素确定票价"⟩
theorem rule_efc1c5e5ae5d_35 (e : Evidence) :
    review check_efc1c5e5ae5d_35 e = outcome .assignment (e check_efc1c5e5ae5d_35).performed ∧
      outcome .assignment (e check_efc1c5e5ae5d_35).performed ≠ .pending ↔
    corresponds check_efc1c5e5ae5d_35 e ∧ outcome .assignment (e check_efc1c5e5ae5d_35).performed ≠ .pending :=
  review_iff check_efc1c5e5ae5d_35 e
example : tests check_efc1c5e5ae5d_35 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
