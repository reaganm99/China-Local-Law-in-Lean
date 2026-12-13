import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第八条（节选）　一般农村公路建设程序简化等要求按照《河北省公路条例》及其他有关规定执行。
按明文援引核对办理
-/
def check_3fee6be7c462_8 : Rule :=
  ⟨"一般农村公路建设程序简化等要求", "按照", "《河北省公路条例》及其他有关规定", "执行", .direct⟩
theorem rule_3fee6be7c462_8 (e : Evidence) :
    review check_3fee6be7c462_8 e = success check_3fee6be7c462_8.mode ↔
    e.scope check_3fee6be7c462_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3fee6be7c462_8.authority = .yes ∧ e.version check_3fee6be7c462_8.authority = .yes ∧
    route check_3fee6be7c462_8 e = .yes ∧ e.performed check_3fee6be7c462_8.act = .yes ∧
    e.conformity check_3fee6be7c462_8.authority check_3fee6be7c462_8.act = .yes :=
  success_iff check_3fee6be7c462_8 e
example : tests check_3fee6be7c462_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第七条（节选）　依法成立的快递行业组织应当发挥职能作用，维护经营快递业务的企业及其分支机构、快递末端网点和快递从业人员的合法权益，依照法律法规以及组织章程规定，制定快递行业规范公约，加强行业自律，引导企业守法、诚信、安全、绿色经营，促进快递业健康发展。
按明文援引核对办理
-/
def check_f974640b952f_7 : Rule :=
  ⟨"依法成立的快递行业组织应当发挥职能作用，维护经营快递业务的企业及其分支机构、快递末端网点和快递从业人员的合法权益，", "依照", "法律法规以及组织章程规定", "制定快递行业规范公约，加强行业自律，引导企业守法、诚信、安全、绿色经营，促进快递业健康发展", .direct⟩
theorem rule_f974640b952f_7 (e : Evidence) :
    review check_f974640b952f_7 e = success check_f974640b952f_7.mode ↔
    e.scope check_f974640b952f_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f974640b952f_7.authority = .yes ∧ e.version check_f974640b952f_7.authority = .yes ∧
    route check_f974640b952f_7 e = .yes ∧ e.performed check_f974640b952f_7.act = .yes ∧
    e.conformity check_f974640b952f_7.authority check_f974640b952f_7.act = .yes :=
  success_iff check_f974640b952f_7 e
example : tests check_f974640b952f_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
