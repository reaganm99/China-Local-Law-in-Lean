import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第二十五条（节选）　市、贾鲁河流域县、区人民政府应当合理规划建设城镇污水处理设施及配套管网，实行雨污分流，逐步实现污水全收集、全处理。城镇污水处理设施运营单位或者污泥处理处置单位应当按照国家和省有关规定，对污泥进行减量化、资源化、无害化处理处置，确保处置后的污泥符合国家标准。
两项义务分句核对
-/
def check_d6b620e80e3c_25 : Rule :=
  ⟨⟨"市、贾鲁河流域县、区人民政府", .must, "合理规划建设城镇污水处理设施及配套管网，实行雨污分流，逐步实现污水全收集、全处理"⟩, ⟨"城镇污水处理设施运营单位或者污泥处理处置单位", .must, "按照国家和省有关规定，对污泥进行减量化、资源化、无害化处理处置，确保处置后的污泥符合国家标准"⟩⟩
theorem rule_d6b620e80e3c_25 (e : Evidence) :
    review check_d6b620e80e3c_25 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d6b620e80e3c_25.first = .yes ∧ e.happened true check_d6b620e80e3c_25.first = desired .must) ∧
      (e.applies false check_d6b620e80e3c_25.second = .yes ∧ e.happened false check_d6b620e80e3c_25.second = desired .must) :=
  both_iff check_d6b620e80e3c_25 e
example : tests check_d6b620e80e3c_25 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
