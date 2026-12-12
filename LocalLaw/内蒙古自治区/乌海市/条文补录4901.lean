import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第二十四条（节选）　处置污染土壤的单位应当具备符合国家环境保护标准和安全要求的处置设施、设备和配套的污染防治设施，或者与处置污染土壤类型相适应的处置技术和工艺，按照相关规定做好污染土壤贮存、设施设备运行维护和日常监测等工作，不得对土壤和周边环境造成新的污染。
先义务后禁止分句核对
-/
def check_f521d3dd0251_24 : Rule :=
  ⟨⟨"处置污染土壤的单位", .must, "具备符合国家环境保护标准和安全要求的处置设施、设备和配套的污染防治设施，或者与处置污染土壤类型相适应的处置技术和工艺，按照相关规定做好污染土壤贮存、设施设备运行维护和日常监测等工作"⟩, ⟨"处置污染土壤的单位", .mustNot, "对土壤和周边环境造成新的污染"⟩⟩
theorem rule_f521d3dd0251_24 (e : Evidence) :
    review check_f521d3dd0251_24 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f521d3dd0251_24.first = .yes ∧ e.happened true check_f521d3dd0251_24.first = desired .must) ∧
      (e.applies false check_f521d3dd0251_24.second = .yes ∧ e.happened false check_f521d3dd0251_24.second = desired .mustNot) :=
  both_iff check_f521d3dd0251_24 e
example : tests check_f521d3dd0251_24 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
