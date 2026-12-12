import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文节选
第十四条（节选）　市的养护操作规范由市建设主管部门制定，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_410af4dcbffe_14 : Rule := ⟨"市的养护操作规范由市建设主管部门制定，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_410af4dcbffe_14 (e : Evidence) : review check_410af4dcbffe_14 e = .met ↔ inOrder check_410af4dcbffe_14 e :=
  ordered_iff check_410af4dcbffe_14 e
example : tests check_410af4dcbffe_14 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
