import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、引领社会风尚、推动社会进步的行为。
定义的属类与限定语核对
-/
def check_d9f392250866_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、引领社会风尚、推动社会进步", "行为", []⟩
theorem rule_d9f392250866_3 (e : Evidence) :
    review check_d9f392250866_3 e = .matched ↔ fits check_d9f392250866_3 e :=
  matched_iff check_d9f392250866_3 e
example : tests check_d9f392250866_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第三条（节选）　本条例所称河湖岸线，是指河流两侧、湖泊（水库）周边一定范围内水陆相交的带状区域。
定义的属类与限定语核对
-/
def check_619024c77c1d_3 : Rule :=
  ⟨"河湖岸线", "河流两侧、湖泊（水库）周边一定范围内水陆相交", "带状区域", []⟩
theorem rule_619024c77c1d_3 (e : Evidence) :
    review check_619024c77c1d_3 e = .matched ↔ fits check_619024c77c1d_3 e :=
  matched_iff check_619024c77c1d_3 e
example : tests check_619024c77c1d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
