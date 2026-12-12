import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第二十六条（节选）　物业服务收费标准应当遵循公平合理、自愿协商、费用与服务水平相适应的原则，
同一记录办理事项核对
-/
def check_adebd5adb14a_26 : Rule :=
  ⟨"物业服务收费标准应当", false, .actFollow, "公平合理、自愿协商、费用与服务水平相适应的原则"⟩
theorem rule_adebd5adb14a_26 (e : Evidence) :
    review check_adebd5adb14a_26 e = .matched ↔ backed check_adebd5adb14a_26 e :=
  matched_iff check_adebd5adb14a_26 e
example : tests check_adebd5adb14a_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第三条（节选）　地方立法应当遵循《中华人民共和国立法法》和《贵州省地方立法条例》规定的基本原则，
同一记录办理事项核对
-/
def check_dfa8fd5d6c45_3 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》和《贵州省地方立法条例》规定的基本原则"⟩
theorem rule_dfa8fd5d6c45_3 (e : Evidence) :
    review check_dfa8fd5d6c45_3 e = .matched ↔ backed check_dfa8fd5d6c45_3 e :=
  matched_iff check_dfa8fd5d6c45_3 e
example : tests check_dfa8fd5d6c45_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第六十三条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_dfa8fd5d6c45_63 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_dfa8fd5d6c45_63 (e : Evidence) :
    review check_dfa8fd5d6c45_63 e = .matched ↔ backed check_dfa8fd5d6c45_63 e :=
  matched_iff check_dfa8fd5d6c45_63 e
example : tests check_dfa8fd5d6c45_63 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第七条（节选）　电动摩托车销售者应当执行进货验收制度，
同一记录办理事项核对
-/
def check_a1ac5bac45f4_7 : Rule :=
  ⟨"电动摩托车销售者应当", false, .actExecute, "进货验收制度"⟩
theorem rule_a1ac5bac45f4_7 (e : Evidence) :
    review check_a1ac5bac45f4_7 e = .matched ↔ backed check_a1ac5bac45f4_7 e :=
  matched_iff check_a1ac5bac45f4_7 e
example : tests check_a1ac5bac45f4_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
