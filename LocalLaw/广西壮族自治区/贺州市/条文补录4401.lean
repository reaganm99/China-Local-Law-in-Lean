import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第二十八条（节选）　公共停车场的区域类别，由城市管理执法部门会同价格主管部门确定并适时调整，同时向社会公告。
会同分工核对
-/
def check_ba7e7447f6be_28 : Rule := ⟨"公共停车场的区域类别，", "城市管理执法部门", .assignment, .joint, "价格主管部门", "确定并适时调整，同时向社会公告"⟩
theorem rule_ba7e7447f6be_28 (e : Evidence) :
    review check_ba7e7447f6be_28 e = outcome .assignment (e check_ba7e7447f6be_28).performed ∧
      outcome .assignment (e check_ba7e7447f6be_28).performed ≠ .pending ↔
    corresponds check_ba7e7447f6be_28 e ∧ outcome .assignment (e check_ba7e7447f6be_28).performed ≠ .pending :=
  review_iff check_ba7e7447f6be_28 e
example : tests check_ba7e7447f6be_28 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
