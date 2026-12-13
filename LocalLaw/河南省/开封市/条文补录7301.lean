import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第四十七条（节选）　本条例所称古树名木，是指树龄在一百年以上的树木，稀有、珍贵树木，以及具有历史价值和重要纪念意义的树木。
定义的属类与限定语核对
-/
def check_025ff1eca78b_47 : Rule :=
  ⟨"古树名木", "树龄在一百年以上的树木，稀有、珍贵树木，以及具有历史价值和重要纪念意义", "树木", []⟩
theorem rule_025ff1eca78b_47 (e : Evidence) :
    review check_025ff1eca78b_47 e = .matched ↔ fits check_025ff1eca78b_47 e :=
  matched_iff check_025ff1eca78b_47 e
example : tests check_025ff1eca78b_47 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
