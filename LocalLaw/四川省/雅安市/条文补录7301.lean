import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第三条（节选）　本条例所称新村聚居点管理，是指对新村聚居点的房屋及配套设施设备、公共场地进行规范管理，维护新村聚居点的环境卫生、容貌秩序和园林绿化的活动。
定义的属类与限定语核对
-/
def check_4242d7f52e37_3 : Rule :=
  ⟨"新村聚居点管理", "对新村聚居点的房屋及配套设施设备、公共场地进行规范管理，维护新村聚居点的环境卫生、容貌秩序和园林绿化", "活动", []⟩
theorem rule_4242d7f52e37_3 (e : Evidence) :
    review check_4242d7f52e37_3 e = .matched ↔ fits check_4242d7f52e37_3 e :=
  matched_iff check_4242d7f52e37_3 e
example : tests check_4242d7f52e37_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
