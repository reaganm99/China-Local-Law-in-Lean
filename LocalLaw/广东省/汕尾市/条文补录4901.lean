import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第八条（节选）　企业应当遵守法律、法规，履行合同义务和生效法律文书确定的义务，诚实守信，承担社会责任，在生产经营、劳动用工、安全管理、环境保护、社会融资等方面加强信用自律，不得损害国家利益、社会公共利益和他人合法权益。
先义务后禁止分句核对
-/
def check_80f3ed62bca2_8 : Rule :=
  ⟨⟨"企业", .must, "遵守法律、法规，履行合同义务和生效法律文书确定的义务，诚实守信，承担社会责任，在生产经营、劳动用工、安全管理、环境保护、社会融资等方面加强信用自律"⟩, ⟨"企业", .mustNot, "损害国家利益、社会公共利益和他人合法权益"⟩⟩
theorem rule_80f3ed62bca2_8 (e : Evidence) :
    review check_80f3ed62bca2_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_80f3ed62bca2_8.first = .yes ∧ e.happened true check_80f3ed62bca2_8.first = desired .must) ∧
      (e.applies false check_80f3ed62bca2_8.second = .yes ∧ e.happened false check_80f3ed62bca2_8.second = desired .mustNot) :=
  both_iff check_80f3ed62bca2_8 e
example : tests check_80f3ed62bca2_8 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
