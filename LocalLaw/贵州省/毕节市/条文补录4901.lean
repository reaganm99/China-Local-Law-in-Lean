import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第十九条（节选）　景区经营管理者应当对特种设备和其他设施进行经常性日常保养，并定期进行检查，保证安全运转。特种设备安全监督管理部门应当依法进行监督检查。
两项义务分句核对
-/
def check_cf28c853c3ef_19 : Rule :=
  ⟨⟨"景区经营管理者", .must, "对特种设备和其他设施进行经常性日常保养，并定期进行检查，保证安全运转"⟩, ⟨"特种设备安全监督管理部门", .must, "依法进行监督检查"⟩⟩
theorem rule_cf28c853c3ef_19 (e : Evidence) :
    review check_cf28c853c3ef_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_cf28c853c3ef_19.first = .yes ∧ e.happened true check_cf28c853c3ef_19.first = desired .must) ∧
      (e.applies false check_cf28c853c3ef_19.second = .yes ∧ e.happened false check_cf28c853c3ef_19.second = desired .must) :=
  both_iff check_cf28c853c3ef_19 e
example : tests check_cf28c853c3ef_19 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
