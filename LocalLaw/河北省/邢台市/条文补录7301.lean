import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第三十四条（节选）　本条例所称历史文化街区，是指国家有关部门或者省人民政府核定公布的，保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域。
定义的属类与限定语核对
-/
def check_30d470be526d_34 : Rule :=
  ⟨"历史文化街区", "国家有关部门或者省人民政府核定公布的，保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模", "区域", []⟩
theorem rule_30d470be526d_34 (e : Evidence) :
    review check_30d470be526d_34 e = .matched ↔ fits check_30d470be526d_34 e :=
  matched_iff check_30d470be526d_34 e
example : tests check_30d470be526d_34 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第三条（节选）　本规定所称名木，是指具有重要历史、文化、科学、景观价值或者具有重要纪念意义的树木。
定义的属类与限定语核对
-/
def check_5a1d8e80f35b_3 : Rule :=
  ⟨"名木", "具有重要历史、文化、科学、景观价值或者具有重要纪念意义", "树木", []⟩
theorem rule_5a1d8e80f35b_3 (e : Evidence) :
    review check_5a1d8e80f35b_3 e = .matched ↔ fits check_5a1d8e80f35b_3 e :=
  matched_iff check_5a1d8e80f35b_3 e
example : tests check_5a1d8e80f35b_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第二条（节选）　本条例所称政务服务，是指行政机关和其他负有政务服务职责的机构（以下统称政务服务机构），为自然人、法人和非法人组织（以下统称申请人）依法办理行政权力事项和公共服务事项的活动。
定义的属类与限定语核对
-/
def check_f181d0377f91_2 : Rule :=
  ⟨"政务服务", "行政机关和其他负有政务服务职责的机构（以下统称政务服务机构），为自然人、法人和非法人组织（以下统称申请人）依法办理行政权力事项和公共服务事项", "活动", []⟩
theorem rule_f181d0377f91_2 (e : Evidence) :
    review check_f181d0377f91_2 e = .matched ↔ fits check_f181d0377f91_2 e :=
  matched_iff check_f181d0377f91_2 e
example : tests check_f181d0377f91_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
