import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第十条（节选）　市、县（市、区）人民政府及其有关部门应当保障民营经济组织依法平等使用资金、技术、人力资源、土地使用权及其他自然资源等各类生产要素和公共服务资源，保障民营经济组织依法平等适用国家和地方支持发展的政策，不得制定或者实施歧视性政策措施。
先义务后禁止分句核对
-/
def check_ff4d8589746a_10 : Rule :=
  ⟨⟨"市、县（市、区）人民政府及其有关部门", .must, "保障民营经济组织依法平等使用资金、技术、人力资源、土地使用权及其他自然资源等各类生产要素和公共服务资源，保障民营经济组织依法平等适用国家和地方支持发展的政策"⟩, ⟨"市、县（市、区）人民政府及其有关部门", .mustNot, "制定或者实施歧视性政策措施"⟩⟩
theorem rule_ff4d8589746a_10 (e : Evidence) :
    review check_ff4d8589746a_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ff4d8589746a_10.first = .yes ∧ e.happened true check_ff4d8589746a_10.first = desired .must) ∧
      (e.applies false check_ff4d8589746a_10.second = .yes ∧ e.happened false check_ff4d8589746a_10.second = desired .mustNot) :=
  both_iff check_ff4d8589746a_10 e
example : tests check_ff4d8589746a_10 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
