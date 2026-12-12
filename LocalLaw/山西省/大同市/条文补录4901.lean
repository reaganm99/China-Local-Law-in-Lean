import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第四十二条（节选）　乡、镇人民代表大会代表应当模范遵守宪法和法律，依法履行职责，严格保守国家秘密，不得利用代表职务为本人或者亲属牟取不正当利益。
先义务后禁止分句核对
-/
def check_5b8472ceeae1_42 : Rule :=
  ⟨⟨"乡、镇人民代表大会代表", .must, "模范遵守宪法和法律，依法履行职责，严格保守国家秘密"⟩, ⟨"乡、镇人民代表大会代表", .mustNot, "利用代表职务为本人或者亲属牟取不正当利益"⟩⟩
theorem rule_5b8472ceeae1_42 (e : Evidence) :
    review check_5b8472ceeae1_42 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5b8472ceeae1_42.first = .yes ∧ e.happened true check_5b8472ceeae1_42.first = desired .must) ∧
      (e.applies false check_5b8472ceeae1_42.second = .yes ∧ e.happened false check_5b8472ceeae1_42.second = desired .mustNot) :=
  both_iff check_5b8472ceeae1_42 e
example : tests check_5b8472ceeae1_42 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
