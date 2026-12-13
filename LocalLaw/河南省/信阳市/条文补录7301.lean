import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第三十八条（节选）　本条例所称绿线，是指城市各类绿地范围的控制线。
定义的属类与限定语核对
-/
def check_413eaeab29a8_38 : Rule :=
  ⟨"绿线", "城市各类绿地范围", "控制线", []⟩
theorem rule_413eaeab29a8_38 (e : Evidence) :
    review check_413eaeab29a8_38 e = .matched ↔ fits check_413eaeab29a8_38 e :=
  matched_iff check_413eaeab29a8_38 e
example : tests check_413eaeab29a8_38 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第三条（节选）　本条例所称政务服务，是指各级行政机关、法律法规授权的组织和公用企事业单位（以下称政务服务部门）为单位和个人（以下称申请人）依法办理行政许可、行政确认、行政给付、行政备案、行政裁决等行政权力事项和公共服务事项的活动。
定义的属类与限定语核对
-/
def check_1b4553b9c3f5_3 : Rule :=
  ⟨"政务服务", "各级行政机关、法律法规授权的组织和公用企事业单位（以下称政务服务部门）为单位和个人（以下称申请人）依法办理行政许可、行政确认、行政给付、行政备案、行政裁决等行政权力事项和公共服务事项", "活动", []⟩
theorem rule_1b4553b9c3f5_3 (e : Evidence) :
    review check_1b4553b9c3f5_3 e = .matched ↔ fits check_1b4553b9c3f5_3 e :=
  matched_iff check_1b4553b9c3f5_3 e
example : tests check_1b4553b9c3f5_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规，践行社会主义核心价值观，符合新时代公民道德要求，维护公序良俗，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_75bcef496782_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规，践行社会主义核心价值观，符合新时代公民道德要求，维护公序良俗，推动社会文明进步", "行为", []⟩
theorem rule_75bcef496782_3 (e : Evidence) :
    review check_75bcef496782_3 e = .matched ↔ fits check_75bcef496782_3 e :=
  matched_iff check_75bcef496782_3 e
example : tests check_75bcef496782_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第三条（节选）　本条例所称民宿，是指经营者利用当地民居或者闲置资源开办的，为消费者提供体验当地自然景观、特色文化与生产生活方式的小型住宿场所。
定义的属类与限定语核对
-/
def check_ab519164291f_3 : Rule :=
  ⟨"民宿", "经营者利用当地民居或者闲置资源开办的，为消费者提供体验当地自然景观、特色文化与生产生活方式", "小型住宿场所", []⟩
theorem rule_ab519164291f_3 (e : Evidence) :
    review check_ab519164291f_3 e = .matched ↔ fits check_ab519164291f_3 e :=
  matched_iff check_ab519164291f_3 e
example : tests check_ab519164291f_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
