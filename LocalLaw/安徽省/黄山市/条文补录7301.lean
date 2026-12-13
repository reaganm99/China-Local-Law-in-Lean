import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第三十七条（节选）　本条例所称的养犬人，是指饲养犬只的单位和个人。
定义的列明主体择一核对
-/
def check_1697c28ebab5_37 : Rule :=
  ⟨"养犬人", "饲养犬只", "单位", ["个人"]⟩
theorem rule_1697c28ebab5_37 (e : Evidence) :
    review check_1697c28ebab5_37 e = .matched ↔ fits check_1697c28ebab5_37 e :=
  matched_iff check_1697c28ebab5_37 e
example : tests check_1697c28ebab5_37 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第三条（节选）　本条例所称文明行为，是指以社会主义核心价值观为引领，恪守社会主义道德，维护公序良俗，引领时代新风，推动社会进步的行为。
定义的属类与限定语核对
-/
def check_96bf4bd3dc1d_3 : Rule :=
  ⟨"文明行为", "以社会主义核心价值观为引领，恪守社会主义道德，维护公序良俗，引领时代新风，推动社会进步", "行为", []⟩
theorem rule_96bf4bd3dc1d_3 (e : Evidence) :
    review check_96bf4bd3dc1d_3 e = .matched ↔ fits check_96bf4bd3dc1d_3 e :=
  matched_iff check_96bf4bd3dc1d_3 e
example : tests check_96bf4bd3dc1d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第三条（节选）　本条例所称民宿，是指经营者利用当地民居或者闲置资源开办的，为消费者提供体验当地自然、文化与生产生活方式的小型住宿设施。
定义的属类与限定语核对
-/
def check_2b9aee0fd7bf_3 : Rule :=
  ⟨"民宿", "经营者利用当地民居或者闲置资源开办的，为消费者提供体验当地自然、文化与生产生活方式", "小型住宿设施", []⟩
theorem rule_2b9aee0fd7bf_3 (e : Evidence) :
    review check_2b9aee0fd7bf_3 e = .matched ↔ fits check_2b9aee0fd7bf_3 e :=
  matched_iff check_2b9aee0fd7bf_3 e
example : tests check_2b9aee0fd7bf_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
