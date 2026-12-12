import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文节选
第八条（节选）　市、县（市、区）人民政府海绵城市建设管理主管部门会同规划和自然资源、住房和城乡建设、生态环境、水行政等主管部门编制海绵城市专项规划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_f015a54d8ddb_8 : Rule := ⟨"市、县（市、区）人民政府海绵城市建设管理主管部门会同规划和自然资源、住房和城乡建设、生态环境、水行政等主管部门编制海绵城市专项规划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_f015a54d8ddb_8 (e : Evidence) : review check_f015a54d8ddb_8 e = .met ↔ inOrder check_f015a54d8ddb_8 e :=
  ordered_iff check_f015a54d8ddb_8 e
example : tests check_f015a54d8ddb_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
