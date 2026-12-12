import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文节选
第九条（节选）　政府投入资金和旅游发展专项资金的使用，由旅游管理部门会同相关部门提出计划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_ce9593fa4c29_9 : Rule := ⟨"政府投入资金和旅游发展专项资金的使用，由旅游管理部门会同相关部门提出计划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_ce9593fa4c29_9 (e : Evidence) : review check_ce9593fa4c29_9 e = .met ↔ inOrder check_ce9593fa4c29_9 e :=
  ordered_iff check_ce9593fa4c29_9 e
example : tests check_ce9593fa4c29_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
