import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第三十条（节选）　向常务委员会提出地方性法规案，应当参照本条例第二十条的规定提交文件和资料。
按参照援引核对办理
-/
def check_7ec086671e9d_30 : Rule :=
  ⟨"向常务委员会提出地方性法规案，应当", "参照", "本条例第二十条的规定", "提交文件和资料", .analogous⟩
theorem rule_7ec086671e9d_30 (e : Evidence) :
    review check_7ec086671e9d_30 e = success check_7ec086671e9d_30.mode ↔
    e.scope check_7ec086671e9d_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7ec086671e9d_30.authority = .yes ∧ e.version check_7ec086671e9d_30.authority = .yes ∧
    route check_7ec086671e9d_30 e = .yes ∧ e.performed check_7ec086671e9d_30.act = .yes ∧
    e.conformity check_7ec086671e9d_30.authority check_7ec086671e9d_30.act = .yes :=
  success_iff check_7ec086671e9d_30 e
example : tests check_7ec086671e9d_30 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
