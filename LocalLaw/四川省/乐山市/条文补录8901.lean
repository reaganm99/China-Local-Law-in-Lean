import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第三十五条（节选）　国家机关及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的，由其所在单位或者上级机关、监察机关责令改正；
责令改正事项核对
-/
def check_c7e8ba34d264_35 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的", "其所在单位或者上级机关、监察机关", "改正", .unspecified⟩
theorem rule_c7e8ba34d264_35 (e : Evidence) :
    review check_c7e8ba34d264_35 e = .matched ↔ confirmed check_c7e8ba34d264_35 e :=
  matched_iff check_c7e8ba34d264_35 e
example : tests check_c7e8ba34d264_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
