import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第二条（节选）　本条例所称法律援助，是指县级以上人民政府司法行政部门组织法律援助机构和法律援助服务组织，为经济困难或者其他符合法定条件的公民无偿提供法律咨询、刑事辩护、代理等法律服务的活动。
定义的属类与限定语核对
-/
def check_750fb3fb3356_2 : Rule :=
  ⟨"法律援助", "县级以上人民政府司法行政部门组织法律援助机构和法律援助服务组织，为经济困难或者其他符合法定条件的公民无偿提供法律咨询、刑事辩护、代理等法律服务", "活动", []⟩
theorem rule_750fb3fb3356_2 (e : Evidence) :
    review check_750fb3fb3356_2 e = .matched ↔ fits check_750fb3fb3356_2 e :=
  matched_iff check_750fb3fb3356_2 e
example : tests check_750fb3fb3356_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
