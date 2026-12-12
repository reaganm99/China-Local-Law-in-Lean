import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第二十条（节选）　建立湿地保护小区，应当由湿地所在地县（区）林业主管部门会同有关部门、乡镇人民政府、街道办事处编制建设方案，征求当地居民和利益相关方的意见，组织评估论证，报本级人民政府批准后公布。
报批后单项程序核对
-/
def check_68bcc2768834_20 : Rule := ⟨"建立湿地保护小区，应当由湿地所在地县（区）林业主管部门会同有关部门、乡镇人民政府、街道办事处编制建设方案，征求当地居民和利益相关方的意见，组织评估论证，", "报", "本级人民政府", .approval, .publish, none⟩
theorem rule_68bcc2768834_20 (e : Evidence) : review check_68bcc2768834_20 e = .met ↔ inOrder check_68bcc2768834_20 e :=
  ordered_iff check_68bcc2768834_20 e
example : tests check_68bcc2768834_20 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
