import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第三条（节选）　本条例所称政务服务，是指行政机关、法律法规授权的具有管理公共事务职能的组织和公用企业事业单位（以下统称政务服务部门）为公民、法人和其他组织（以下统称申请人）依法办理相关行政权力事项和公共服务事项的活动。
定义的属类与限定语核对
-/
def check_c8ebe208d210_3 : Rule :=
  ⟨"政务服务", "行政机关、法律法规授权的具有管理公共事务职能的组织和公用企业事业单位（以下统称政务服务部门）为公民、法人和其他组织（以下统称申请人）依法办理相关行政权力事项和公共服务事项", "活动", []⟩
theorem rule_c8ebe208d210_3 (e : Evidence) :
    review check_c8ebe208d210_3 e = .matched ↔ fits check_c8ebe208d210_3 e :=
  matched_iff check_c8ebe208d210_3 e
example : tests check_c8ebe208d210_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，践行社会主义核心价值观，符合新时代公民道德要求，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_f5baf8e9b95c_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，践行社会主义核心价值观，符合新时代公民道德要求，维护公序良俗，引领社会风尚，推动社会文明进步", "行为", []⟩
theorem rule_f5baf8e9b95c_3 (e : Evidence) :
    review check_f5baf8e9b95c_3 e = .matched ↔ fits check_f5baf8e9b95c_3 e :=
  matched_iff check_f5baf8e9b95c_3 e
example : tests check_f5baf8e9b95c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第三条（节选）　本条例所称机动车，是指以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业的轮式车辆。
定义的属类与限定语核对
-/
def check_52e7d72d2274_3 : Rule :=
  ⟨"机动车", "以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业", "轮式车辆", []⟩
theorem rule_52e7d72d2274_3 (e : Evidence) :
    review check_52e7d72d2274_3 e = .matched ↔ fits check_52e7d72d2274_3 e :=
  matched_iff check_52e7d72d2274_3 e
example : tests check_52e7d72d2274_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
