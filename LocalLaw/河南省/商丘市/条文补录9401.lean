import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第十条（节选）　对新增的淮海战役红色资源，依照本条例规定列入淮海战役红色资源名录。
按明文援引核对办理
-/
def check_797cf8e6ff6f_10 : Rule :=
  ⟨"对新增的淮海战役红色资源，", "依照", "本条例规定", "列入淮海战役红色资源名录", .direct⟩
theorem rule_797cf8e6ff6f_10 (e : Evidence) :
    review check_797cf8e6ff6f_10 e = success check_797cf8e6ff6f_10.mode ↔
    e.scope check_797cf8e6ff6f_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_797cf8e6ff6f_10.authority = .yes ∧ e.version check_797cf8e6ff6f_10.authority = .yes ∧
    route check_797cf8e6ff6f_10 e = .yes ∧ e.performed check_797cf8e6ff6f_10.act = .yes ∧
    e.conformity check_797cf8e6ff6f_10.authority check_797cf8e6ff6f_10.act = .yes :=
  success_iff check_797cf8e6ff6f_10 e
example : tests check_797cf8e6ff6f_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
