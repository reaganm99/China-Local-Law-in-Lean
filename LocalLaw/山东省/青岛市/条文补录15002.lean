import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第四十条（节选）　除旅馆外，通过互联网等渠道发布的用于接待旅游者住宿的房屋，其经营者应当按照规定进行房源和入住人员信息登记。
按明文援引核对办理
-/
def check_bf7935d78eee_40 : Rule :=
  ⟨"除旅馆外，通过互联网等渠道发布的用于接待旅游者住宿的房屋，其经营者应当", "按照", "规定", "进行房源和入住人员信息登记", .direct⟩
theorem rule_bf7935d78eee_40 (e : Evidence) :
    review check_bf7935d78eee_40 e = success check_bf7935d78eee_40.mode ↔
    e.scope check_bf7935d78eee_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bf7935d78eee_40.authority = .yes ∧ e.version check_bf7935d78eee_40.authority = .yes ∧
    route check_bf7935d78eee_40 e = .yes ∧ e.performed check_bf7935d78eee_40.act = .yes ∧
    e.conformity check_bf7935d78eee_40.authority check_bf7935d78eee_40.act = .yes :=
  success_iff check_bf7935d78eee_40 e
example : tests check_bf7935d78eee_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
