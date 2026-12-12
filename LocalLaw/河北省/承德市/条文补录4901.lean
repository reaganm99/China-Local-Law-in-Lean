import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第二十条（节选）　任何组织和个人应当在保护和利用非物质文化遗产过程中，严格遵守法律、法规的规定，尊重其风俗习惯，不得损害其合法权益。
先义务后禁止分句核对
-/
def check_e1996166b936_20 : Rule :=
  ⟨⟨"任何组织和个人", .must, "在保护和利用非物质文化遗产过程中，严格遵守法律、法规的规定，尊重其风俗习惯"⟩, ⟨"任何组织和个人", .mustNot, "损害其合法权益"⟩⟩
theorem rule_e1996166b936_20 (e : Evidence) :
    review check_e1996166b936_20 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e1996166b936_20.first = .yes ∧ e.happened true check_e1996166b936_20.first = desired .must) ∧
      (e.applies false check_e1996166b936_20.second = .yes ∧ e.happened false check_e1996166b936_20.second = desired .mustNot) :=
  both_iff check_e1996166b936_20 e
example : tests check_e1996166b936_20 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
