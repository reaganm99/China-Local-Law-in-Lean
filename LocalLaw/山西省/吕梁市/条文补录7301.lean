import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第四十二条（节选）　本条例所称的公共区域是指供公众共有共享的室外活动区域。
定义的属类与限定语核对
-/
def check_c0ab153d938a_42 : Rule :=
  ⟨"公共区域", "供公众共有共享", "室外活动区域", []⟩
theorem rule_c0ab153d938a_42 (e : Evidence) :
    review check_c0ab153d938a_42 e = .matched ↔ fits check_c0ab153d938a_42 e :=
  matched_iff check_c0ab153d938a_42 e
example : tests check_c0ab153d938a_42 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第三条（节选）　本条例所称古树，是指树龄在一百年以上的树木。
定义的属类与限定语核对
-/
def check_b1187f136563_3 : Rule :=
  ⟨"古树", "树龄在一百年以上", "树木", []⟩
theorem rule_b1187f136563_3 (e : Evidence) :
    review check_b1187f136563_3 e = .matched ↔ fits check_b1187f136563_3 e :=
  matched_iff check_b1187f136563_3 e
example : tests check_b1187f136563_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第三十二条（节选）　本条例所称机动车，是指以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业的轮式车辆。
定义的属类与限定语核对
-/
def check_5b4100ec8d2b_32 : Rule :=
  ⟨"机动车", "以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业", "轮式车辆", []⟩
theorem rule_5b4100ec8d2b_32 (e : Evidence) :
    review check_5b4100ec8d2b_32 e = .matched ↔ fits check_5b4100ec8d2b_32 e :=
  matched_iff check_5b4100ec8d2b_32 e
example : tests check_5b4100ec8d2b_32 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
