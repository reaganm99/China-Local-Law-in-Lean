import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第三十条（节选）　电梯使用单位应当在电梯安全检验合格有效期届满三十日前向电梯检验机构提出定期检验要求，未经定期检验或者检验不合格的电梯，不得继续使用。
先义务后禁止分句核对
-/
def check_5df0436db855_30 : Rule :=
  ⟨⟨"电梯使用单位", .must, "在电梯安全检验合格有效期届满三十日前向电梯检验机构提出定期检验要求，未经定期检验或者检验不合格的电梯"⟩, ⟨"电梯使用单位", .mustNot, "继续使用"⟩⟩
theorem rule_5df0436db855_30 (e : Evidence) :
    review check_5df0436db855_30 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5df0436db855_30.first = .yes ∧ e.happened true check_5df0436db855_30.first = desired .must) ∧
      (e.applies false check_5df0436db855_30.second = .yes ∧ e.happened false check_5df0436db855_30.second = desired .mustNot) :=
  both_iff check_5df0436db855_30 e
example : tests check_5df0436db855_30 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
