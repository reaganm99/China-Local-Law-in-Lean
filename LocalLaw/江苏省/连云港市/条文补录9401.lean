import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第五十条（节选）　养老服务从业人员和从事养老服务的社区工作者定期参加相关技能培训和鉴定的，按照规定享受技能提升培训补贴。
按明文援引核对办理
-/
def check_fa42ff21b7f9_50 : Rule :=
  ⟨"养老服务从业人员和从事养老服务的社区工作者定期参加相关技能培训和鉴定的，", "按照", "规定", "享受技能提升培训补贴", .direct⟩
theorem rule_fa42ff21b7f9_50 (e : Evidence) :
    review check_fa42ff21b7f9_50 e = success check_fa42ff21b7f9_50.mode ↔
    e.scope check_fa42ff21b7f9_50.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fa42ff21b7f9_50.authority = .yes ∧ e.version check_fa42ff21b7f9_50.authority = .yes ∧
    route check_fa42ff21b7f9_50 e = .yes ∧ e.performed check_fa42ff21b7f9_50.act = .yes ∧
    e.conformity check_fa42ff21b7f9_50.authority check_fa42ff21b7f9_50.act = .yes :=
  success_iff check_fa42ff21b7f9_50 e
example : tests check_fa42ff21b7f9_50 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
