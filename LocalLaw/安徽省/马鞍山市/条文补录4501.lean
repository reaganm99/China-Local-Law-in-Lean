import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第十二条（节选）　城市更新项目实施主体应当依据城市更新专项规划、片区策划，组织编制城市更新项目实施方案，报市、县人民政府审定后实施。
报批后单项程序核对
-/
def check_3c89a3d34a41_12 : Rule := ⟨"城市更新项目实施主体应当依据城市更新专项规划、片区策划，组织编制城市更新项目实施方案，", "报", "市、县人民政府", .decision, .implement, none⟩
theorem rule_3c89a3d34a41_12 (e : Evidence) : review check_3c89a3d34a41_12 e = .met ↔ inOrder check_3c89a3d34a41_12 e :=
  ordered_iff check_3c89a3d34a41_12 e
example : tests check_3c89a3d34a41_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第八条（节选）　市、县（区）住房和城乡建设部门分别组织编制市、县（区）海绵城市专项规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_b3a2da714978_8 : Rule := ⟨"市、县（区）住房和城乡建设部门分别组织编制市、县（区）海绵城市专项规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_b3a2da714978_8 (e : Evidence) : review check_b3a2da714978_8 e = .met ↔ inOrder check_b3a2da714978_8 e :=
  ordered_iff check_b3a2da714978_8 e
example : tests check_b3a2da714978_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
