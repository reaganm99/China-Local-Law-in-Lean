import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第三十二条（节选）　建设单位不得将未经查验或者查验不合格的物业交付使用。物业服务企业不得承接未经查验或者查验不合格的物业。
两项禁止分句核对
-/
def check_a557d4ea7abe_32 : Rule :=
  ⟨⟨"建设单位", .mustNot, "将未经查验或者查验不合格的物业交付使用"⟩, ⟨"物业服务企业", .mustNot, "承接未经查验或者查验不合格的物业"⟩⟩
theorem rule_a557d4ea7abe_32 (e : Evidence) :
    review check_a557d4ea7abe_32 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a557d4ea7abe_32.first = .yes ∧ e.happened true check_a557d4ea7abe_32.first = desired .mustNot) ∧
      (e.applies false check_a557d4ea7abe_32.second = .yes ∧ e.happened false check_a557d4ea7abe_32.second = desired .mustNot) :=
  both_iff check_a557d4ea7abe_32 e
example : tests check_a557d4ea7abe_32 =
    [.forbidden, .forbidden, .satisfied, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
