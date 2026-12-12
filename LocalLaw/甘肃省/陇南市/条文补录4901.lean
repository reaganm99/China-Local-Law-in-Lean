import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第二十六条（节选）　养犬人应当遵守社会公德，规范养犬行为，自觉接受监督管理，不得因养犬损害公共利益和他人的合法权益。
先义务后禁止分句核对
-/
def check_e400bf82e349_26 : Rule :=
  ⟨⟨"养犬人", .must, "遵守社会公德，规范养犬行为，自觉接受监督管理"⟩, ⟨"养犬人", .mustNot, "因养犬损害公共利益和他人的合法权益"⟩⟩
theorem rule_e400bf82e349_26 (e : Evidence) :
    review check_e400bf82e349_26 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e400bf82e349_26.first = .yes ∧ e.happened true check_e400bf82e349_26.first = desired .must) ∧
      (e.applies false check_e400bf82e349_26.second = .yes ∧ e.happened false check_e400bf82e349_26.second = desired .mustNot) :=
  both_iff check_e400bf82e349_26 e
example : tests check_e400bf82e349_26 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
