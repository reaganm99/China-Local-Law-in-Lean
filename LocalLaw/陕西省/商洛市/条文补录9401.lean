import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第五十条（节选）　法规废止案的审议和表决，依照本条例第二章和第三章有关立法程序的规定执行。
按明文援引核对办理
-/
def check_00137d7bc0d4_50 : Rule :=
  ⟨"法规废止案的审议和表决，", "依照", "本条例第二章和第三章有关立法程序的规定", "执行", .direct⟩
theorem rule_00137d7bc0d4_50 (e : Evidence) :
    review check_00137d7bc0d4_50 e = success check_00137d7bc0d4_50.mode ↔
    e.scope check_00137d7bc0d4_50.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_00137d7bc0d4_50.authority = .yes ∧ e.version check_00137d7bc0d4_50.authority = .yes ∧
    route check_00137d7bc0d4_50 e = .yes ∧ e.performed check_00137d7bc0d4_50.act = .yes ∧
    e.conformity check_00137d7bc0d4_50.authority check_00137d7bc0d4_50.act = .yes :=
  success_iff check_00137d7bc0d4_50 e
example : tests check_00137d7bc0d4_50 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
