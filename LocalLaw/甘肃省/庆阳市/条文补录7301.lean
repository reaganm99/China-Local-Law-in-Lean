import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第三条（节选）　本条例所称物业管理，是指业主通过选聘物业服务人，由业主和物业服务人按照物业服务合同约定，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。
定义的属类与限定语核对
-/
def check_e39cb1f0f207_3 : Rule :=
  ⟨"物业管理", "业主通过选聘物业服务人，由业主和物业服务人按照物业服务合同约定，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序", "活动", []⟩
theorem rule_e39cb1f0f207_3 (e : Evidence) :
    review check_e39cb1f0f207_3 e = .matched ↔ fits check_e39cb1f0f207_3 e :=
  matched_iff check_e39cb1f0f207_3 e
example : tests check_e39cb1f0f207_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
