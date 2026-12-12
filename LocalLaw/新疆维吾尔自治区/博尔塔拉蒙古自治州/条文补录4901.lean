import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第十三条（节选）　机关、团体、企业和事业单位应当在本部门、本系统、本行业内规范使用自治州通用语言文字。自治州各民族公民应当学习使用国家通用语言文字和少数民族语言文字。
两项义务分句核对
-/
def check_31e098dac39d_13 : Rule :=
  ⟨⟨"机关、团体、企业和事业单位", .must, "在本部门、本系统、本行业内规范使用自治州通用语言文字"⟩, ⟨"自治州各民族公民", .must, "学习使用国家通用语言文字和少数民族语言文字"⟩⟩
theorem rule_31e098dac39d_13 (e : Evidence) :
    review check_31e098dac39d_13 e = (.satisfied, .satisfied) ↔
      (e.applies true check_31e098dac39d_13.first = .yes ∧ e.happened true check_31e098dac39d_13.first = desired .must) ∧
      (e.applies false check_31e098dac39d_13.second = .yes ∧ e.happened false check_31e098dac39d_13.second = desired .must) :=
  both_iff check_31e098dac39d_13 e
example : tests check_31e098dac39d_13 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
