import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第三条（节选）　本条例所称供热，是指利用热电联产、区域锅炉等所产生的蒸汽、热水和工业余热等热源，通过管网为热用户有偿提供生产和生活用热的行为。
定义的属类与限定语核对
-/
def check_8cfeb20a30c7_3 : Rule :=
  ⟨"供热", "利用热电联产、区域锅炉等所产生的蒸汽、热水和工业余热等热源，通过管网为热用户有偿提供生产和生活用热", "行为", []⟩
theorem rule_8cfeb20a30c7_3 (e : Evidence) :
    review check_8cfeb20a30c7_3 e = .matched ↔ fits check_8cfeb20a30c7_3 e :=
  matched_iff check_8cfeb20a30c7_3 e
example : tests check_8cfeb20a30c7_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
