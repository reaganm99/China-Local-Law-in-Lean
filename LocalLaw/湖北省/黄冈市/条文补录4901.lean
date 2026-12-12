import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第十四条（节选）　市人民政府、白莲河库区管理机构和涉库的县、乡（镇）人民政府应当优化库区产业结构，优先发展低碳环保产业，支持发展绿色经济。市和涉库的县人民政府应当做好库区移民后扶、社会保障、产业转型升级、能源替代等工作，提高公共服务水平，不断改善库区村（居）民的生产生活条件。
两项义务分句核对
-/
def check_4d5783b3d225_14 : Rule :=
  ⟨⟨"市人民政府、白莲河库区管理机构和涉库的县、乡（镇）人民政府", .must, "优化库区产业结构，优先发展低碳环保产业，支持发展绿色经济"⟩, ⟨"市和涉库的县人民政府", .must, "做好库区移民后扶、社会保障、产业转型升级、能源替代等工作，提高公共服务水平，不断改善库区村（居）民的生产生活条件"⟩⟩
theorem rule_4d5783b3d225_14 (e : Evidence) :
    review check_4d5783b3d225_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_4d5783b3d225_14.first = .yes ∧ e.happened true check_4d5783b3d225_14.first = desired .must) ∧
      (e.applies false check_4d5783b3d225_14.second = .yes ∧ e.happened false check_4d5783b3d225_14.second = desired .must) :=
  both_iff check_4d5783b3d225_14 e
example : tests check_4d5783b3d225_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
