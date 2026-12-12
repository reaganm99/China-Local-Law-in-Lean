import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《永州市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c
原文节选
第三条（节选）　电动自行车所有人、使用人应当在符合消防安全要求的场所停放、充电，遵守安全规定，服从管理，履行消防安全义务。机关、团体、企业、事业单位及其他组织应当负责本单位区域内的电动自行车消防安全管理。
两项义务分句核对
-/
def check_eac6d953b157_3 : Rule :=
  ⟨⟨"电动自行车所有人、使用人", .must, "在符合消防安全要求的场所停放、充电，遵守安全规定，服从管理，履行消防安全义务"⟩, ⟨"机关、团体、企业、事业单位及其他组织", .must, "负责本单位区域内的电动自行车消防安全管理"⟩⟩
theorem rule_eac6d953b157_3 (e : Evidence) :
    review check_eac6d953b157_3 e = (.satisfied, .satisfied) ↔
      (e.applies true check_eac6d953b157_3.first = .yes ∧ e.happened true check_eac6d953b157_3.first = desired .must) ∧
      (e.applies false check_eac6d953b157_3.second = .yes ∧ e.happened false check_eac6d953b157_3.second = desired .must) :=
  both_iff check_eac6d953b157_3 e
example : tests check_eac6d953b157_3 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
