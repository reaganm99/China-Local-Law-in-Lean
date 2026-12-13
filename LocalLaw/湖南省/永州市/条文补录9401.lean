import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第二十条（节选）　经拆解的大件垃圾分别按照前款规定处理。
按明文援引核对办理
-/
def check_e5618af11904_20 : Rule :=
  ⟨"经拆解的大件垃圾分别", "按照", "前款规定", "处理", .direct⟩
theorem rule_e5618af11904_20 (e : Evidence) :
    review check_e5618af11904_20 e = success check_e5618af11904_20.mode ↔
    e.scope check_e5618af11904_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e5618af11904_20.authority = .yes ∧ e.version check_e5618af11904_20.authority = .yes ∧
    route check_e5618af11904_20 e = .yes ∧ e.performed check_e5618af11904_20.act = .yes ∧
    e.conformity check_e5618af11904_20.authority check_e5618af11904_20.act = .yes :=
  success_iff check_e5618af11904_20 e
example : tests check_e5618af11904_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
