import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第十一条（节选）　特定农产品禁止生产区的产地环境改善后，符合产地安全标准的，农业农村主管部门应当及时提出调整建议，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_06422e514f3a_11 : Rule := ⟨"特定农产品禁止生产区的产地环境改善后，符合产地安全标准的，农业农村主管部门应当及时提出调整建议，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_06422e514f3a_11 (e : Evidence) : review check_06422e514f3a_11 e = .met ↔ inOrder check_06422e514f3a_11 e :=
  ordered_iff check_06422e514f3a_11 e
example : tests check_06422e514f3a_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
