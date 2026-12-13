import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第三十条（节选）　学校应当将文明行为规范纳入教育内容，遵循不同年龄阶段学生的身心发展规律开展教育活动，提高学生文明素养，促进学生德、智、体、美、劳全面发展。
同一义务下的连续要求记录
-/
def check_41ac4967feaa_30 : Rule :=
  ⟨"学校", ["将文明行为规范纳入教育内容", "遵循不同年龄阶段学生的身心发展规律开展教育活动", "提高学生文明素养", "促进学生德、智、体、美、劳全面发展"]⟩
theorem rule_41ac4967feaa_30 (e : Evidence) :
    complete check_41ac4967feaa_30 e = true ↔ e.sameCase = true ∧ e.context check_41ac4967feaa_30.subject = .yes ∧
      (∃ a ∈ check_41ac4967feaa_30.actions, documented check_41ac4967feaa_30 e a = true) ∧
      ∀ a ∈ check_41ac4967feaa_30.actions, e.applicable a = .no ∨ documented check_41ac4967feaa_30 e a = true :=
  complete_iff check_41ac4967feaa_30 e
set_option maxRecDepth 4096 in
example : tests check_41ac4967feaa_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《湘西土家族苗族自治州爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812
原文节选
第八条（节选）　公共厕所设置应当符合相关标准要求，根据实际配备供残疾人使用的无障碍设施。
同一义务下的连续要求记录
-/
def check_c8554389a40b_8 : Rule :=
  ⟨"公共厕所设置", ["符合相关标准要求", "根据实际配备供残疾人使用的无障碍设施"]⟩
theorem rule_c8554389a40b_8 (e : Evidence) :
    complete check_c8554389a40b_8 e = true ↔ e.sameCase = true ∧ e.context check_c8554389a40b_8.subject = .yes ∧
      (∃ a ∈ check_c8554389a40b_8.actions, documented check_c8554389a40b_8 e a = true) ∧
      ∀ a ∈ check_c8554389a40b_8.actions, e.applicable a = .no ∨ documented check_c8554389a40b_8 e a = true :=
  complete_iff check_c8554389a40b_8 e
set_option maxRecDepth 4096 in
example : tests check_c8554389a40b_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
