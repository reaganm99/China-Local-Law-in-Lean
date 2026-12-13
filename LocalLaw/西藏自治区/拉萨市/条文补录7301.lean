import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第三条（节选）　本条例所称城市管理，是指对市政公用设施、市容环境卫生、园林绿化等公共事务和秩序实施管理、服务的活动。
定义的属类与限定语核对
-/
def check_4cba56d63f79_3 : Rule :=
  ⟨"城市管理", "对市政公用设施、市容环境卫生、园林绿化等公共事务和秩序实施管理、服务", "活动", []⟩
theorem rule_4cba56d63f79_3 (e : Evidence) :
    review check_4cba56d63f79_3 e = .matched ↔ fits check_4cba56d63f79_3 e :=
  matched_iff check_4cba56d63f79_3 e
example : tests check_4cba56d63f79_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第三条（节选）　本条例所称物业管理，是指业主通过自行管理或者选聘物业服务人的方式，对物业服务区域内的建筑物及其附属设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
定义的属类与限定语核对
-/
def check_6ce3c5d2fad8_3 : Rule :=
  ⟨"物业管理", "业主通过自行管理或者选聘物业服务人的方式，对物业服务区域内的建筑物及其附属设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序", "活动", []⟩
theorem rule_6ce3c5d2fad8_3 (e : Evidence) :
    review check_6ce3c5d2fad8_3 e = .matched ↔ fits check_6ce3c5d2fad8_3 e :=
  matched_iff check_6ce3c5d2fad8_3 e
example : tests check_6ce3c5d2fad8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
