import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第五十七条（节选）　提质询案的代表过半数对答复质询不满意的，可以提出要求，
条件与行为同案核对
-/
def check_5c39907991c8_57 : Rule :=
  ⟨"提质询案的代表过半数对答复质询不满意", .condition, .option, "提出要求"⟩
theorem rule_5c39907991c8_57 (e : Evidence) :
    review check_5c39907991c8_57 e = present check_5c39907991c8_57.mode ↔ matched check_5c39907991c8_57 e :=
  present_iff check_5c39907991c8_57 e
example : tests check_5c39907991c8_57 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第二十一条（节选）　公路监督检查人员执行公务时，不得影响车辆正常通行，
参照事件与行动次序核对
-/
def check_aafcd7199ffd_21 : Rule :=
  ⟨"公路监督检查人员执行公务", .during, .ban, "影响车辆正常通行"⟩
theorem rule_aafcd7199ffd_21 (e : Evidence) :
    review check_aafcd7199ffd_21 e = present check_aafcd7199ffd_21.mode ↔ matched check_aafcd7199ffd_21 e :=
  present_iff check_aafcd7199ffd_21 e
example : tests check_aafcd7199ffd_21 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .clear, .pending, .pending, .pending,
     .wrongOccasion, .prohibited, .wrongOccasion] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第八条（节选）　城建监察人员在执行公务时，应当大力宣传城建管理法规，
参照事件与行动次序核对
-/
def check_f3cf5c86687a_8 : Rule :=
  ⟨"城建监察人员在执行公务", .during, .duty, "大力宣传城建管理法规"⟩
theorem rule_f3cf5c86687a_8 (e : Evidence) :
    review check_f3cf5c86687a_8 e = present check_f3cf5c86687a_8.mode ↔ matched check_f3cf5c86687a_8 e :=
  present_iff check_f3cf5c86687a_8 e
example : tests check_f3cf5c86687a_8 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
