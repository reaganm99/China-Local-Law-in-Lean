import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第六十四条（节选）　本条例所称供水设施，是指供水专用的水厂取水口、构筑物、泵站、输配水管网、闸门及闸门井、计量仪表、消火栓、护管涵洞、测试点、公用配水龙头等与供水有关的设施。
定义的属类与限定语核对
-/
def check_6c0c2b241c1d_64 : Rule :=
  ⟨"供水设施", "供水专用的水厂取水口、构筑物、泵站、输配水管网、闸门及闸门井、计量仪表、消火栓、护管涵洞、测试点、公用配水龙头等与供水有关", "设施", []⟩
theorem rule_6c0c2b241c1d_64 (e : Evidence) :
    review check_6c0c2b241c1d_64 e = .matched ↔ fits check_6c0c2b241c1d_64 e :=
  matched_iff check_6c0c2b241c1d_64 e
example : tests check_6c0c2b241c1d_64 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第二条（节选）　本条例所称地方性法规，是指由市人民代表大会及其常务委员会审议制定，经江苏省人民代表大会常务委员会批准，在本市行政区域内具有法律效力的规范性文件。
定义的属类与限定语核对
-/
def check_277a9dd402aa_2 : Rule :=
  ⟨"地方性法规", "由市人民代表大会及其常务委员会审议制定，经江苏省人民代表大会常务委员会批准，在本市行政区域内具有法律效力", "规范性文件", []⟩
theorem rule_277a9dd402aa_2 (e : Evidence) :
    review check_277a9dd402aa_2 e = .matched ↔ fits check_277a9dd402aa_2 e :=
  matched_iff check_277a9dd402aa_2 e
example : tests check_277a9dd402aa_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第三条（节选）　本条例所称排水是指对排入排水设施的产业废水、生活污水（以下统称污水）和雨水的接纳、输送、处理、排放的行为。
定义的属类与限定语核对
-/
def check_949201351e5f_3 : Rule :=
  ⟨"排水", "对排入排水设施的产业废水、生活污水（以下统称污水）和雨水的接纳、输送、处理、排放", "行为", []⟩
theorem rule_949201351e5f_3 (e : Evidence) :
    review check_949201351e5f_3 e = .matched ↔ fits check_949201351e5f_3 e :=
  matched_iff check_949201351e5f_3 e
example : tests check_949201351e5f_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第二条（节选）　本条例所称举报人，是指依法行使举报权利的公民、法人和其他组织。
定义的列明主体择一核对
-/
def check_814abf84965b_2 : Rule :=
  ⟨"举报人", "依法行使举报权利", "公民", ["法人", "其他组织"]⟩
theorem rule_814abf84965b_2 (e : Evidence) :
    review check_814abf84965b_2 e = .matched ↔ fits check_814abf84965b_2 e :=
  matched_iff check_814abf84965b_2 e
example : tests check_814abf84965b_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第二条（节选）　本条例所称残疾人，是指心理、生理、人体结构上，某种组织、功能丧失或者不正常，全部或者部分丧失以正常方式从事某种活动能力的人。
定义的属类与限定语核对
-/
def check_cd04728146cd_2 : Rule :=
  ⟨"残疾人", "心理、生理、人体结构上，某种组织、功能丧失或者不正常，全部或者部分丧失以正常方式从事某种活动能力", "人", []⟩
theorem rule_cd04728146cd_2 (e : Evidence) :
    review check_cd04728146cd_2 e = .matched ↔ fits check_cd04728146cd_2 e :=
  matched_iff check_cd04728146cd_2 e
example : tests check_cd04728146cd_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
