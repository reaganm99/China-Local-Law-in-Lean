import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第九条（节选）　餐饮服务提供者应当在餐饮服务场所设置节俭消费标识，不得向消费者主动提供一次性餐具。
先义务后禁止分句核对
-/
def check_1ce80707bce2_9 : Rule :=
  ⟨⟨"餐饮服务提供者", .must, "在餐饮服务场所设置节俭消费标识"⟩, ⟨"餐饮服务提供者", .mustNot, "向消费者主动提供一次性餐具"⟩⟩
theorem rule_1ce80707bce2_9 (e : Evidence) :
    review check_1ce80707bce2_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1ce80707bce2_9.first = .yes ∧ e.happened true check_1ce80707bce2_9.first = desired .must) ∧
      (e.applies false check_1ce80707bce2_9.second = .yes ∧ e.happened false check_1ce80707bce2_9.second = desired .mustNot) :=
  both_iff check_1ce80707bce2_9 e
example : tests check_1ce80707bce2_9 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
