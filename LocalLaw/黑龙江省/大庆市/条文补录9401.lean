import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第四十六条（节选）　市人民代表大会修改、废止其制定的地方性法规，依照本章的有关规定执行。
按明文援引核对办理
-/
def check_11d725c005da_46 : Rule :=
  ⟨"市人民代表大会修改、废止其制定的地方性法规，", "依照", "本章的有关规定", "执行", .direct⟩
theorem rule_11d725c005da_46 (e : Evidence) :
    review check_11d725c005da_46 e = success check_11d725c005da_46.mode ↔
    e.scope check_11d725c005da_46.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_11d725c005da_46.authority = .yes ∧ e.version check_11d725c005da_46.authority = .yes ∧
    route check_11d725c005da_46 e = .yes ∧ e.performed check_11d725c005da_46.act = .yes ∧
    e.conformity check_11d725c005da_46.authority check_11d725c005da_46.act = .yes :=
  success_iff check_11d725c005da_46 e
example : tests check_11d725c005da_46 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
