import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《四平市黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
原文节选
第十一条（节选）　农业生产经营者应当自觉履行黑土地保护义务，依法依约保护黑土地，不得违法将黑土地用于非农建设。
先义务后禁止分句核对
-/
def check_fb7463be5e37_11 : Rule :=
  ⟨⟨"农业生产经营者", .must, "自觉履行黑土地保护义务，依法依约保护黑土地"⟩, ⟨"农业生产经营者", .mustNot, "违法将黑土地用于非农建设"⟩⟩
theorem rule_fb7463be5e37_11 (e : Evidence) :
    review check_fb7463be5e37_11 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fb7463be5e37_11.first = .yes ∧ e.happened true check_fb7463be5e37_11.first = desired .must) ∧
      (e.applies false check_fb7463be5e37_11.second = .yes ∧ e.happened false check_fb7463be5e37_11.second = desired .mustNot) :=
  both_iff check_fb7463be5e37_11 e
example : tests check_fb7463be5e37_11 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
