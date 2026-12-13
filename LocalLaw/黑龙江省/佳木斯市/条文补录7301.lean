import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第三十八条（节选）　本条例所称古树名木，是指树龄在一百年以上的树木，稀有、珍贵树木，具有历史价值或者重要纪念意义的树木。
定义的属类与限定语核对
-/
def check_ef3f9f89286a_38 : Rule :=
  ⟨"古树名木", "树龄在一百年以上的树木，稀有、珍贵树木，具有历史价值或者重要纪念意义", "树木", []⟩
theorem rule_ef3f9f89286a_38 (e : Evidence) :
    review check_ef3f9f89286a_38 e = .matched ↔ fits check_ef3f9f89286a_38 e :=
  matched_iff check_ef3f9f89286a_38 e
example : tests check_ef3f9f89286a_38 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
