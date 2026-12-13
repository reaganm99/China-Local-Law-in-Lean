import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第二十条（节选）　大型户外广告的设置应当报经市容环境卫生行政主管部门同意，并按照有关规定办理审批手续。
按明文援引核对办理
-/
def check_9835f3a0e0aa_20 : Rule :=
  ⟨"大型户外广告的设置应当报经市容环境卫生行政主管部门同意，并", "按照", "有关规定", "办理审批手续", .direct⟩
theorem rule_9835f3a0e0aa_20 (e : Evidence) :
    review check_9835f3a0e0aa_20 e = success check_9835f3a0e0aa_20.mode ↔
    e.scope check_9835f3a0e0aa_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9835f3a0e0aa_20.authority = .yes ∧ e.version check_9835f3a0e0aa_20.authority = .yes ∧
    route check_9835f3a0e0aa_20 e = .yes ∧ e.performed check_9835f3a0e0aa_20.act = .yes ∧
    e.conformity check_9835f3a0e0aa_20.authority check_9835f3a0e0aa_20.act = .yes :=
  success_iff check_9835f3a0e0aa_20 e
example : tests check_9835f3a0e0aa_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
