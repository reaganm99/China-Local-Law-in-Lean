import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文节选
第五条（节选）　村民应当自觉遵守村规民约，主动参与农村人居环境治理，承担房前屋后卫生打扫、环境美化、秩序维护等责任，不得有损害农村人居环境的行为。
先义务后禁止分句核对
-/
def check_27f368b6d440_5 : Rule :=
  ⟨⟨"村民", .must, "自觉遵守村规民约，主动参与农村人居环境治理，承担房前屋后卫生打扫、环境美化、秩序维护等责任"⟩, ⟨"村民", .mustNot, "有损害农村人居环境的行为"⟩⟩
theorem rule_27f368b6d440_5 (e : Evidence) :
    review check_27f368b6d440_5 e = (.satisfied, .satisfied) ↔
      (e.applies true check_27f368b6d440_5.first = .yes ∧ e.happened true check_27f368b6d440_5.first = desired .must) ∧
      (e.applies false check_27f368b6d440_5.second = .yes ∧ e.happened false check_27f368b6d440_5.second = desired .mustNot) :=
  both_iff check_27f368b6d440_5 e
example : tests check_27f368b6d440_5 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
