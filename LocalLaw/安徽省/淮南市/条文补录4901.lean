import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第七条（节选）　行政审批机关应当将本机关的行政审批事项集中到一个内设机构，实行统一办理、送达，不得将行政审批事项的受理、审查、决定等环节拆分实施。
先义务后禁止分句核对
-/
def check_0e9bc235eedd_7 : Rule :=
  ⟨⟨"行政审批机关", .must, "将本机关的行政审批事项集中到一个内设机构，实行统一办理、送达"⟩, ⟨"行政审批机关", .mustNot, "将行政审批事项的受理、审查、决定等环节拆分实施"⟩⟩
theorem rule_0e9bc235eedd_7 (e : Evidence) :
    review check_0e9bc235eedd_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0e9bc235eedd_7.first = .yes ∧ e.happened true check_0e9bc235eedd_7.first = desired .must) ∧
      (e.applies false check_0e9bc235eedd_7.second = .yes ∧ e.happened false check_0e9bc235eedd_7.second = desired .mustNot) :=
  both_iff check_0e9bc235eedd_7 e
example : tests check_0e9bc235eedd_7 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
