import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第十四条（节选）　养犬人应当于养犬登记有效期届满前，凭养犬登记证和连续有效的犬只狂犬病免疫证明向养犬主管部门申办延续登记。养犬主管部门应当在收到延续登记申办材料后当场作出决定。
两项义务分句核对
-/
def check_4b009fa80391_14 : Rule :=
  ⟨⟨"养犬人", .must, "于养犬登记有效期届满前，凭养犬登记证和连续有效的犬只狂犬病免疫证明向养犬主管部门申办延续登记"⟩, ⟨"养犬主管部门", .must, "在收到延续登记申办材料后当场作出决定"⟩⟩
theorem rule_4b009fa80391_14 (e : Evidence) :
    review check_4b009fa80391_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4b009fa80391_14.first = .yes ∧ e.happened true check_4b009fa80391_14.first = desired .must) ∧
      (e.applies false check_4b009fa80391_14.second = .yes ∧ e.happened false check_4b009fa80391_14.second = desired .must) :=
  both_iff check_4b009fa80391_14 e
example : tests check_4b009fa80391_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
