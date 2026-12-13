import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第十六条（节选）　村庄规划内容包括：（一）规划范围、庄点布局和风貌管控；（二）落实生态保护红线、永久基本农田、村庄建设用地界线以及管制要求；（三）村民住宅、产业发展、公共设施和公益事业用地布局、范围和建设要求；（四）生态保护修复和自然资源、历史文化遗产等保护措施；（五）公共安全、公共卫生、防灾减灾和应急管理安排；（六）其他编制规划内容。
连续编号分项核对·列举事项的分项归属
-/
def check_d03d68c0bed9_16 : Rule :=
  ⟨"村庄规划内容包括：", .candidate, ["规划范围、庄点布局和风貌管控", "落实生态保护红线、永久基本农田、村庄建设用地界线以及管制要求", "村民住宅、产业发展、公共设施和公益事业用地布局、范围和建设要求", "生态保护修复和自然资源、历史文化遗产等保护措施", "公共安全、公共卫生、防灾减灾和应急管理安排", "其他编制规划内容"]⟩
theorem rule_d03d68c0bed9_16 (e : Evidence) :
    confirmed check_d03d68c0bed9_16 e = true ↔ e.sameCase = true ∧ e.common check_d03d68c0bed9_16.head = .yes ∧
      (∃ s ∈ check_d03d68c0bed9_16.items, matched check_d03d68c0bed9_16 e s = true) ∧
      (requiresAll check_d03d68c0bed9_16.mode = true → ∀ s ∈ check_d03d68c0bed9_16.items, accounted check_d03d68c0bed9_16 e s = true) :=
  confirmed_iff check_d03d68c0bed9_16 e
set_option maxRecDepth 4096 in
example : tests check_d03d68c0bed9_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
