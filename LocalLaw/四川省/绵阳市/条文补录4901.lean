import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第二十二条（节选）　养犬人应当遵守法律、法规，遵守公共秩序和社会公德，不得损害社会公共利益和他人合法权益。
先义务后禁止分句核对
-/
def check_f16a70cecd1a_22 : Rule :=
  ⟨⟨"养犬人", .must, "遵守法律、法规，遵守公共秩序和社会公德"⟩, ⟨"养犬人", .mustNot, "损害社会公共利益和他人合法权益"⟩⟩
theorem rule_f16a70cecd1a_22 (e : Evidence) :
    review check_f16a70cecd1a_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f16a70cecd1a_22.first = .yes ∧ e.happened true check_f16a70cecd1a_22.first = desired .must) ∧
      (e.applies false check_f16a70cecd1a_22.second = .yes ∧ e.happened false check_f16a70cecd1a_22.second = desired .mustNot) :=
  both_iff check_f16a70cecd1a_22 e
example : tests check_f16a70cecd1a_22 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
