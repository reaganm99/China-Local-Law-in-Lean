import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第三条（节选）　本条例所称城市公共供水，是指城市公共供水单位以城市公共供水管道及其附属设施、设备，向居民和单位的生活、生产等活动提供用水的行为。
定义的属类与限定语核对
-/
def check_32a51c9df1f8_3 : Rule :=
  ⟨"城市公共供水", "城市公共供水单位以城市公共供水管道及其附属设施、设备，向居民和单位的生活、生产等活动提供用水", "行为", []⟩
theorem rule_32a51c9df1f8_3 (e : Evidence) :
    review check_32a51c9df1f8_3 e = .matched ↔ fits check_32a51c9df1f8_3 e :=
  matched_iff check_32a51c9df1f8_3 e
example : tests check_32a51c9df1f8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第三条（节选）　本条例所称热源单位，是指为供热单位提供热能的单位。
定义的属类与限定语核对
-/
def check_1c75d3640d9e_3 : Rule :=
  ⟨"热源单位", "为供热单位提供热能", "单位", []⟩
theorem rule_1c75d3640d9e_3 (e : Evidence) :
    review check_1c75d3640d9e_3 e = .matched ↔ fits check_1c75d3640d9e_3 e :=
  matched_iff check_1c75d3640d9e_3 e
example : tests check_1c75d3640d9e_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第三条（节选）　本条例所称文明行为，是指遵守法律、法规规定，践行习近平新时代中国特色社会主义思想，体现社会主义核心价值观，弘扬中华民族传统美德，树立正确的礼德观，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_1af973c245bb_3 : Rule :=
  ⟨"文明行为", "遵守法律、法规规定，践行习近平新时代中国特色社会主义思想，体现社会主义核心价值观，弘扬中华民族传统美德，树立正确的礼德观，维护公序良俗，引领社会风尚，推动社会文明进步", "行为", []⟩
theorem rule_1af973c245bb_3 (e : Evidence) :
    review check_1af973c245bb_3 e = .matched ↔ fits check_1af973c245bb_3 e :=
  matched_iff check_1af973c245bb_3 e
example : tests check_1af973c245bb_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
