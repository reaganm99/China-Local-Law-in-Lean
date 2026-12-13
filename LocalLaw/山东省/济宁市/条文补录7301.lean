import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第四条（节选）　本条例所称古树，是指树龄在一百年以上的树木。
定义的属类与限定语核对
-/
def check_e692d64eda79_4 : Rule :=
  ⟨"古树", "树龄在一百年以上", "树木", []⟩
theorem rule_e692d64eda79_4 (e : Evidence) :
    review check_e692d64eda79_4 e = .matched ↔ fits check_e692d64eda79_4 e :=
  matched_iff check_e692d64eda79_4 e
example : tests check_e692d64eda79_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第四十条（节选）　本条例所称泗河水资源，是指泗河干流上各类工程及流域内大中型水库所拦蓄的水资源。
定义的属类与限定语核对
-/
def check_e4bb4907277a_40 : Rule :=
  ⟨"泗河水资源", "泗河干流上各类工程及流域内大中型水库所拦蓄", "水资源", []⟩
theorem rule_e4bb4907277a_40 (e : Evidence) :
    review check_e4bb4907277a_40 e = .matched ↔ fits check_e4bb4907277a_40 e :=
  matched_iff check_e4bb4907277a_40 e
example : tests check_e4bb4907277a_40 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
