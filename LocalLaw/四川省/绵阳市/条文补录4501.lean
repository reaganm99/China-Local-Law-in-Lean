import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第十八条（节选）　对历史文化遗址实施原址保护的，建设单位应当事先确定保护措施，报市人民政府文物主管部门批准后实施。
报批后单项程序核对
-/
def check_c2bddb678f07_18 : Rule := ⟨"对历史文化遗址实施原址保护的，建设单位应当事先确定保护措施，", "报", "市人民政府文物主管部门", .approval, .implement, none⟩
theorem rule_c2bddb678f07_18 (e : Evidence) : review check_c2bddb678f07_18 e = .met ↔ inOrder check_c2bddb678f07_18 e :=
  ordered_iff check_c2bddb678f07_18 e
example : tests check_c2bddb678f07_18 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
