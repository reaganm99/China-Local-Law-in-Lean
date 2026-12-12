import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文节选
第十五条（节选）　养犬人应当文明饲养犬只，不得虐待、遗弃犬只。
先义务后禁止分句核对
-/
def check_ac45902f3a66_15 : Rule :=
  ⟨⟨"养犬人", .must, "文明饲养犬只"⟩, ⟨"养犬人", .mustNot, "虐待、遗弃犬只"⟩⟩
theorem rule_ac45902f3a66_15 (e : Evidence) :
    review check_ac45902f3a66_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ac45902f3a66_15.first = .yes ∧ e.happened true check_ac45902f3a66_15.first = desired .must) ∧
      (e.applies false check_ac45902f3a66_15.second = .yes ∧ e.happened false check_ac45902f3a66_15.second = desired .mustNot) :=
  both_iff check_ac45902f3a66_15 e
example : tests check_ac45902f3a66_15 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
