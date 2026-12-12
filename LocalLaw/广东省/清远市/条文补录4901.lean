import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第二十一条（节选）　各级网格化联动部门应当建立网格服务管理事项责任清单，明确本部门职责分工，未经法定程序，不得将本部门法定职责纳入网格服务管理事项，或者推卸至网格员。
先义务后禁止分句核对
-/
def check_8b3dcc4daedd_21 : Rule :=
  ⟨⟨"各级网格化联动部门", .must, "建立网格服务管理事项责任清单，明确本部门职责分工，未经法定程序"⟩, ⟨"各级网格化联动部门", .mustNot, "将本部门法定职责纳入网格服务管理事项，或者推卸至网格员"⟩⟩
theorem rule_8b3dcc4daedd_21 (e : Evidence) :
    review check_8b3dcc4daedd_21 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8b3dcc4daedd_21.first = .yes ∧ e.happened true check_8b3dcc4daedd_21.first = desired .must) ∧
      (e.applies false check_8b3dcc4daedd_21.second = .yes ∧ e.happened false check_8b3dcc4daedd_21.second = desired .mustNot) :=
  both_iff check_8b3dcc4daedd_21 e
example : tests check_8b3dcc4daedd_21 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
