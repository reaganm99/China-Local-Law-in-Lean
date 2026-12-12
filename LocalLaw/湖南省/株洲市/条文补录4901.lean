import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第四条（节选）　养犬人应当依法养犬、文明养犬，不得损害他人的合法权益。
先义务后禁止分句核对
-/
def check_e46247ea50f9_4 : Rule :=
  ⟨⟨"养犬人", .must, "依法养犬、文明养犬"⟩, ⟨"养犬人", .mustNot, "损害他人的合法权益"⟩⟩
theorem rule_e46247ea50f9_4 (e : Evidence) :
    review check_e46247ea50f9_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e46247ea50f9_4.first = .yes ∧ e.happened true check_e46247ea50f9_4.first = desired .must) ∧
      (e.applies false check_e46247ea50f9_4.second = .yes ∧ e.happened false check_e46247ea50f9_4.second = desired .mustNot) :=
  both_iff check_e46247ea50f9_4 e
example : tests check_e46247ea50f9_4 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
