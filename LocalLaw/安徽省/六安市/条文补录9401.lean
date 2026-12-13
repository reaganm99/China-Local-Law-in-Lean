import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《六安市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537
原文节选
第十八条（节选）　涉及企业的相关信息按照规定在企业信用信息公示系统公示。
按明文援引核对办理
-/
def check_3dffe9e86d10_18 : Rule :=
  ⟨"涉及企业的相关信息", "按照", "规定", "在企业信用信息公示系统公示", .direct⟩
theorem rule_3dffe9e86d10_18 (e : Evidence) :
    review check_3dffe9e86d10_18 e = success check_3dffe9e86d10_18.mode ↔
    e.scope check_3dffe9e86d10_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3dffe9e86d10_18.authority = .yes ∧ e.version check_3dffe9e86d10_18.authority = .yes ∧
    route check_3dffe9e86d10_18 e = .yes ∧ e.performed check_3dffe9e86d10_18.act = .yes ∧
    e.conformity check_3dffe9e86d10_18.authority check_3dffe9e86d10_18.act = .yes :=
  success_iff check_3dffe9e86d10_18 e
example : tests check_3dffe9e86d10_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
