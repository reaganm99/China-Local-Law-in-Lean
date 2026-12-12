import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第三十六条（节选）　市、县两级市场监督管理部门应当对人参市场进行监督检查，依法查处违法经营行为。市、县两级市场监督管理部门应当综合运用质量追溯体系等方式，加强对电子商务行为的监管，依法规范人参市场秩序。
两项义务分句核对
-/
def check_85df2b7f3237_36 : Rule :=
  ⟨⟨"市、县两级市场监督管理部门", .must, "对人参市场进行监督检查，依法查处违法经营行为"⟩, ⟨"市、县两级市场监督管理部门", .must, "综合运用质量追溯体系等方式，加强对电子商务行为的监管，依法规范人参市场秩序"⟩⟩
theorem rule_85df2b7f3237_36 (e : Evidence) :
    review check_85df2b7f3237_36 e = (.satisfied, .satisfied) ↔
      (e.applies true check_85df2b7f3237_36.first = .yes ∧ e.happened true check_85df2b7f3237_36.first = desired .must) ∧
      (e.applies false check_85df2b7f3237_36.second = .yes ∧ e.happened false check_85df2b7f3237_36.second = desired .must) :=
  both_iff check_85df2b7f3237_36 e
example : tests check_85df2b7f3237_36 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
