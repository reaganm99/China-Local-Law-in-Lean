import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《鹤岗市城市供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65
原文节选
第九条（节选）　热价由市、县价格主管部门按照居民用户和非居民用户核定，报当地人民政府批准后公布实施。
报批后两项程序核对
-/
def check_1231b0edbeaa_9 : Rule := ⟨"热价由市、县价格主管部门按照居民用户和非居民用户核定，", "报", "当地人民政府", .approval, .publish, some .implement⟩
theorem rule_1231b0edbeaa_9 (e : Evidence) : review check_1231b0edbeaa_9 e = .met ↔ inOrder check_1231b0edbeaa_9 e :=
  ordered_iff check_1231b0edbeaa_9 e
example : tests check_1231b0edbeaa_9 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
