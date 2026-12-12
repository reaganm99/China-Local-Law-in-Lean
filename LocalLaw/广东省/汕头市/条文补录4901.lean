import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第十二条（节选）　地下市政设施的建设单位或者使用单位应当建立健全安全责任制度，采取可行措施，防止危害人身安全和健康的情况发生。市政设施管理行政主管部门应当对养护、维修工程的质量进行监督检查，保障市政设施安全、完好。
两项义务分句核对
-/
def check_cd6c3d1270a5_12 : Rule :=
  ⟨⟨"地下市政设施的建设单位或者使用单位", .must, "建立健全安全责任制度，采取可行措施，防止危害人身安全和健康的情况发生"⟩, ⟨"市政设施管理行政主管部门", .must, "对养护、维修工程的质量进行监督检查，保障市政设施安全、完好"⟩⟩
theorem rule_cd6c3d1270a5_12 (e : Evidence) :
    review check_cd6c3d1270a5_12 e = (.satisfied, .satisfied) ↔
      (e.applies true check_cd6c3d1270a5_12.first = .yes ∧ e.happened true check_cd6c3d1270a5_12.first = desired .must) ∧
      (e.applies false check_cd6c3d1270a5_12.second = .yes ∧ e.happened false check_cd6c3d1270a5_12.second = desired .must) :=
  both_iff check_cd6c3d1270a5_12 e
example : tests check_cd6c3d1270a5_12 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
