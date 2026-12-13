import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗的要求，引领新时代文明风尚，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_70d7f58dc077_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗的要求，引领新时代文明风尚，推动社会文明进步", "行为", []⟩
theorem rule_70d7f58dc077_3 (e : Evidence) :
    review check_70d7f58dc077_3 e = .matched ↔ fits check_70d7f58dc077_3 e :=
  matched_iff check_70d7f58dc077_3 e
example : tests check_70d7f58dc077_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第三条（节选）　本条例所称物业管理，是指业主通过自行管理或者选聘物业服务人对物业服务区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
定义的属类与限定语核对
-/
def check_b6f896f333dd_3 : Rule :=
  ⟨"物业管理", "业主通过自行管理或者选聘物业服务人对物业服务区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序", "活动", []⟩
theorem rule_b6f896f333dd_3 (e : Evidence) :
    review check_b6f896f333dd_3 e = .matched ↔ fits check_b6f896f333dd_3 e :=
  matched_iff check_b6f896f333dd_3 e
example : tests check_b6f896f333dd_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第二条（节选）　本条例所称雅鲁藏布江流域，是指本市行政区域内由雅鲁藏布江干流、支流、湖泊、湿地等形成的集水区域。
定义的属类与限定语核对
-/
def check_9b3688ca4533_2 : Rule :=
  ⟨"雅鲁藏布江流域", "本市行政区域内由雅鲁藏布江干流、支流、湖泊、湿地等形成", "集水区域", []⟩
theorem rule_9b3688ca4533_2 (e : Evidence) :
    review check_9b3688ca4533_2 e = .matched ↔ fits check_9b3688ca4533_2 e :=
  matched_iff check_9b3688ca4533_2 e
example : tests check_9b3688ca4533_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
