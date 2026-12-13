import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第十七条（节选）　中小学生的父母或者其他监护人发现被监护人情绪或者行为异常以及发生心理危机事件的，应当主动与班主任沟通，
条件与行为同案核对
-/
def check_bdab1d75184a_17 : Rule :=
  ⟨"中小学生的父母或者其他监护人发现被监护人情绪或者行为异常以及发生心理危机事件", .condition, .duty, "主动与班主任沟通"⟩
theorem rule_bdab1d75184a_17 (e : Evidence) :
    review check_bdab1d75184a_17 e = present check_bdab1d75184a_17.mode ↔ matched check_bdab1d75184a_17 e :=
  present_iff check_bdab1d75184a_17 e
example : tests check_bdab1d75184a_17 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第三十条（节选）　生产经营单位接受劳务派遣的，应当为被派遣劳动者提供符合安全生产要求的作业场所和安全防护设施，
条件与行为同案核对
-/
def check_bf01e52da037_30 : Rule :=
  ⟨"生产经营单位接受劳务派遣", .condition, .duty, "为被派遣劳动者提供符合安全生产要求的作业场所和安全防护设施"⟩
theorem rule_bf01e52da037_30 (e : Evidence) :
    review check_bf01e52da037_30 e = present check_bf01e52da037_30.mode ↔ matched check_bf01e52da037_30 e :=
  present_iff check_bf01e52da037_30 e
example : tests check_bf01e52da037_30 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第五十一条（节选）　父母或者其他监护人外出务工的，应当妥善安排留守未成年人的生活和学习，
条件与行为同案核对
-/
def check_d166b0c88325_51 : Rule :=
  ⟨"父母或者其他监护人外出务工", .condition, .duty, "妥善安排留守未成年人的生活和学习"⟩
theorem rule_d166b0c88325_51 (e : Evidence) :
    review check_d166b0c88325_51 e = present check_d166b0c88325_51.mode ↔ matched check_d166b0c88325_51 e :=
  present_iff check_d166b0c88325_51 e
example : tests check_d166b0c88325_51 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
