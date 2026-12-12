import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第九条（节选）　企业事业单位和其他生产经营者应当防止、减少环境污染和生态破坏，对所造成的损害依法承担责任。公民应当增强生态环境保护意识，采取低碳、节俭的生活方式，自觉履行生态环境保护义务。
两项义务分句核对
-/
def check_5f7d6001e15f_9 : Rule :=
  ⟨⟨"企业事业单位和其他生产经营者", .must, "防止、减少环境污染和生态破坏，对所造成的损害依法承担责任"⟩, ⟨"公民", .must, "增强生态环境保护意识，采取低碳、节俭的生活方式，自觉履行生态环境保护义务"⟩⟩
theorem rule_5f7d6001e15f_9 (e : Evidence) :
    review check_5f7d6001e15f_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5f7d6001e15f_9.first = .yes ∧ e.happened true check_5f7d6001e15f_9.first = desired .must) ∧
      (e.applies false check_5f7d6001e15f_9.second = .yes ∧ e.happened false check_5f7d6001e15f_9.second = desired .must) :=
  both_iff check_5f7d6001e15f_9 e
example : tests check_5f7d6001e15f_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
