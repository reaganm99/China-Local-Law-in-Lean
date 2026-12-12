import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第十七条（节选）　行道树树种规划应当确定主导树种，由城市园林绿化主管部门广泛听取意见，科学论证，报同级人民政府批准后公布实施。
报批后两项程序核对
-/
def check_44748d93c05a_17 : Rule := ⟨"行道树树种规划应当确定主导树种，由城市园林绿化主管部门广泛听取意见，科学论证，", "报", "同级人民政府", .approval, .publish, some .implement⟩
theorem rule_44748d93c05a_17 (e : Evidence) : review check_44748d93c05a_17 e = .met ↔ inOrder check_44748d93c05a_17 e :=
  ordered_iff check_44748d93c05a_17 e
example : tests check_44748d93c05a_17 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第十条（节选）　市、县（市、区）城市管理主管部门应当会同发展和改革、自然资源、交通运输、水行政等部门，根据海绵城市专项规划制定年度计划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_53a1c2d03c6e_10 : Rule := ⟨"市、县（市、区）城市管理主管部门应当会同发展和改革、自然资源、交通运输、水行政等部门，根据海绵城市专项规划制定年度计划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_53a1c2d03c6e_10 (e : Evidence) : review check_53a1c2d03c6e_10 e = .met ↔ inOrder check_53a1c2d03c6e_10 e :=
  ordered_iff check_53a1c2d03c6e_10 e
example : tests check_53a1c2d03c6e_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
