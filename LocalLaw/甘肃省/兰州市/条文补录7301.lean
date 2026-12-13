import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第五十条（节选）　本条例所称的公共汽车客运，是指利用公共汽车以及公共汽车客运设施，在市、县（区）人民政府确定的范围内，按照核定的线路、编号、车站、票价和时间运行，为社会公众提供出行服务且具有社会公益属性的运输活动。
定义的属类与限定语核对
-/
def check_22902c37acd9_50 : Rule :=
  ⟨"公共汽车客运", "利用公共汽车以及公共汽车客运设施，在市、县（区）人民政府确定的范围内，按照核定的线路、编号、车站、票价和时间运行，为社会公众提供出行服务且具有社会公益属性", "运输活动", []⟩
theorem rule_22902c37acd9_50 (e : Evidence) :
    review check_22902c37acd9_50 e = .matched ↔ fits check_22902c37acd9_50 e :=
  matched_iff check_22902c37acd9_50 e
example : tests check_22902c37acd9_50 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第四十条（节选）　本条例所称黄河干流兰州段河道是指西起西固区达川镇、东至榆中县青城镇的长154公里的河道。
定义的属类与限定语核对
-/
def check_f772148ff8c2_40 : Rule :=
  ⟨"黄河干流兰州段河道", "西起西固区达川镇、东至榆中县青城镇的长154公里", "河道", []⟩
theorem rule_f772148ff8c2_40 (e : Evidence) :
    review check_f772148ff8c2_40 e = .matched ↔ fits check_f772148ff8c2_40 e :=
  matched_iff check_f772148ff8c2_40 e
example : tests check_f772148ff8c2_40 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
