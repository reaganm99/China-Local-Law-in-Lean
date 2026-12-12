import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第十七条（节选）　窗口单位工作人员应当使用文明用语和规范用语，热情周到服务。公民应当自觉履行法定和约定义务，诚实守信。
两项义务分句核对
-/
def check_7605d4e0e6dc_17 : Rule :=
  ⟨⟨"窗口单位工作人员", .must, "使用文明用语和规范用语，热情周到服务"⟩, ⟨"公民", .must, "自觉履行法定和约定义务，诚实守信"⟩⟩
theorem rule_7605d4e0e6dc_17 (e : Evidence) :
    review check_7605d4e0e6dc_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7605d4e0e6dc_17.first = .yes ∧ e.happened true check_7605d4e0e6dc_17.first = desired .must) ∧
      (e.applies false check_7605d4e0e6dc_17.second = .yes ∧ e.happened false check_7605d4e0e6dc_17.second = desired .must) :=
  both_iff check_7605d4e0e6dc_17 e
example : tests check_7605d4e0e6dc_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第二十条（节选）　公民应当尊师重教，协助教师做好学生的教育培养，不得以任何方式干扰教育教学秩序。
先义务后禁止分句核对
-/
def check_7605d4e0e6dc_20 : Rule :=
  ⟨⟨"公民", .must, "尊师重教，协助教师做好学生的教育培养"⟩, ⟨"公民", .mustNot, "以任何方式干扰教育教学秩序"⟩⟩
theorem rule_7605d4e0e6dc_20 (e : Evidence) :
    review check_7605d4e0e6dc_20 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7605d4e0e6dc_20.first = .yes ∧ e.happened true check_7605d4e0e6dc_20.first = desired .must) ∧
      (e.applies false check_7605d4e0e6dc_20.second = .yes ∧ e.happened false check_7605d4e0e6dc_20.second = desired .mustNot) :=
  both_iff check_7605d4e0e6dc_20 e
example : tests check_7605d4e0e6dc_20 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
