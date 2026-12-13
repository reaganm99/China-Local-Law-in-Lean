import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第三条（节选）　本条例所称地方性法规，是指由市人民代表大会及其常务委员会制定，报经四川省人民代表大会常务委员会批准，在本市行政区域内实施，具有普遍约束力的规范性文件。
定义的属类与限定语核对
-/
def check_9f0735402250_3 : Rule :=
  ⟨"地方性法规", "由市人民代表大会及其常务委员会制定，报经四川省人民代表大会常务委员会批准，在本市行政区域内实施，具有普遍约束力", "规范性文件", []⟩
theorem rule_9f0735402250_3 (e : Evidence) :
    review check_9f0735402250_3 e = .matched ↔ fits check_9f0735402250_3 e :=
  matched_iff check_9f0735402250_3 e
example : tests check_9f0735402250_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第三条（节选）　本条例所称城市市容管理，是指为了保持城市道路、街巷、公共场所、公共设施和建（构）筑物、广告标志等处所和设施整洁完好、规范有序所进行的管理活动。
定义的属类与限定语核对
-/
def check_f6dbdcda5567_3 : Rule :=
  ⟨"城市市容管理", "为了保持城市道路、街巷、公共场所、公共设施和建（构）筑物、广告标志等处所和设施整洁完好、规范有序所进行", "管理活动", []⟩
theorem rule_f6dbdcda5567_3 (e : Evidence) :
    review check_f6dbdcda5567_3 e = .matched ↔ fits check_f6dbdcda5567_3 e :=
  matched_iff check_f6dbdcda5567_3 e
example : tests check_f6dbdcda5567_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会进步的行为。
定义的属类与限定语核对
-/
def check_541bb13ef9fa_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会进步", "行为", []⟩
theorem rule_541bb13ef9fa_3 (e : Evidence) :
    review check_541bb13ef9fa_3 e = .matched ↔ fits check_541bb13ef9fa_3 e :=
  matched_iff check_541bb13ef9fa_3 e
example : tests check_541bb13ef9fa_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
