import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第十九条（节选）　代表性传承人为团体的，团体每个成员的传习补助按照前款规定执行。
按明文援引核对办理
-/
def check_98f66b22d8a6_19 : Rule :=
  ⟨"代表性传承人为团体的，团体每个成员的传习补助", "按照", "前款规定", "执行", .direct⟩
theorem rule_98f66b22d8a6_19 (e : Evidence) :
    review check_98f66b22d8a6_19 e = success check_98f66b22d8a6_19.mode ↔
    e.scope check_98f66b22d8a6_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_98f66b22d8a6_19.authority = .yes ∧ e.version check_98f66b22d8a6_19.authority = .yes ∧
    route check_98f66b22d8a6_19 e = .yes ∧ e.performed check_98f66b22d8a6_19.act = .yes ∧
    e.conformity check_98f66b22d8a6_19.authority check_98f66b22d8a6_19.act = .yes :=
  success_iff check_98f66b22d8a6_19 e
example : tests check_98f66b22d8a6_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
