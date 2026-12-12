import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第三十五条（节选）　市城市用水管理机构或者县（市）城市供水节水主管部门应当对使用城市公共管网供水的单位核定年度和季度用水定额，并下达季度用水计划。用水单位应当按季度报送用水计划。
两项义务分句核对
-/
def check_148f56f02fb0_35 : Rule :=
  ⟨⟨"市城市用水管理机构或者县（市）城市供水节水主管部门", .must, "对使用城市公共管网供水的单位核定年度和季度用水定额，并下达季度用水计划"⟩, ⟨"用水单位", .must, "按季度报送用水计划"⟩⟩
theorem rule_148f56f02fb0_35 (e : Evidence) :
    review check_148f56f02fb0_35 e = (.satisfied, .satisfied) ↔
      (e.applies true check_148f56f02fb0_35.first = .yes ∧ e.happened true check_148f56f02fb0_35.first = desired .must) ∧
      (e.applies false check_148f56f02fb0_35.second = .yes ∧ e.happened false check_148f56f02fb0_35.second = desired .must) :=
  both_iff check_148f56f02fb0_35 e
example : tests check_148f56f02fb0_35 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
