import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第三条（节选）　本条例所称的公共汽车客运，是指利用公共汽车及公共汽车客运服务设施，在市、县级市（区）人民政府确定的区域内，按照核准的线路、站点、时间和票价运营，为社会公众提供基本出行服务的客运活动。
定义的属类与限定语核对
-/
def check_f610e5a9c0ba_3 : Rule :=
  ⟨"公共汽车客运", "利用公共汽车及公共汽车客运服务设施，在市、县级市（区）人民政府确定的区域内，按照核准的线路、站点、时间和票价运营，为社会公众提供基本出行服务", "客运活动", []⟩
theorem rule_f610e5a9c0ba_3 (e : Evidence) :
    review check_f610e5a9c0ba_3 e = .matched ↔ fits check_f610e5a9c0ba_3 e :=
  matched_iff check_f610e5a9c0ba_3 e
example : tests check_f610e5a9c0ba_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
