import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文节选
第二条（节选）　本规定所称的重大事项，是指本行政区域内经济、政治、文化、社会和生态文明建设中，关系改革发展稳定大局和群众切身利益、社会普遍关注的事项。
定义的属类与限定语核对
-/
def check_e6828a162da1_2 : Rule :=
  ⟨"重大事项", "本行政区域内经济、政治、文化、社会和生态文明建设中，关系改革发展稳定大局和群众切身利益、社会普遍关注", "事项", []⟩
theorem rule_e6828a162da1_2 (e : Evidence) :
    review check_e6828a162da1_2 e = .matched ↔ fits check_e6828a162da1_2 e :=
  matched_iff check_e6828a162da1_2 e
example : tests check_e6828a162da1_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第二条（节选）　本条例所称商品交易市场（以下称市场）是指由市场经营者实施经营管理，集中多个场内经营者各自独立进行生产资料、生活资料等商品交易或者营利性服务的固定营业场所。
定义的属类与限定语核对
-/
def check_6b0c94a089c5_2 : Rule :=
  ⟨"商品交易市场（以下称市场）", "由市场经营者实施经营管理，集中多个场内经营者各自独立进行生产资料、生活资料等商品交易或者营利性服务", "固定营业场所", []⟩
theorem rule_6b0c94a089c5_2 (e : Evidence) :
    review check_6b0c94a089c5_2 e = .matched ↔ fits check_6b0c94a089c5_2 e :=
  matched_iff check_6b0c94a089c5_2 e
example : tests check_6b0c94a089c5_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第四条（节选）　本条例所称国家公祭活动，是指国家依据《全国人民代表大会常务委员会关于设立南京大屠杀死难者国家公祭日的决定》，每年12月13日在南京市举行的悼念南京大屠杀死难者和所有在日本帝国主义侵华战争期间惨遭日本侵略者杀戮的死难者的悼念活动。
定义的属类与限定语核对
-/
def check_b818cb4a569f_4 : Rule :=
  ⟨"国家公祭活动", "国家依据《全国人民代表大会常务委员会关于设立南京大屠杀死难者国家公祭日的决定》，每年12月13日在南京市举行的悼念南京大屠杀死难者和所有在日本帝国主义侵华战争期间惨遭日本侵略者杀戮的死难者", "悼念活动", []⟩
theorem rule_b818cb4a569f_4 (e : Evidence) :
    review check_b818cb4a569f_4 e = .matched ↔ fits check_b818cb4a569f_4 e :=
  matched_iff check_b818cb4a569f_4 e
example : tests check_b818cb4a569f_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第三条（节选）　本条例所称的志愿服务是指不以获得报酬为目的，利用自身的时间、技能等资源自愿帮助他人和服务社会的行为。
定义的属类与限定语核对
-/
def check_da3237635d9a_3 : Rule :=
  ⟨"志愿服务", "不以获得报酬为目的，利用自身的时间、技能等资源自愿帮助他人和服务社会", "行为", []⟩
theorem rule_da3237635d9a_3 (e : Evidence) :
    review check_da3237635d9a_3 e = .matched ↔ fits check_da3237635d9a_3 e :=
  matched_iff check_da3237635d9a_3 e
example : tests check_da3237635d9a_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第三条（节选）　本条例所称红色文化资源，是指中国共产党领导中国人民在革命、建设、改革时期和中国特色社会主义新时代伟大实践中，将马克思主义基本原理和中国具体实际相结合形成的物质形态和非物质形态的先进文化资源。
定义的属类与限定语核对
-/
def check_95c5d8b0a110_3 : Rule :=
  ⟨"红色文化资源", "中国共产党领导中国人民在革命、建设、改革时期和中国特色社会主义新时代伟大实践中，将马克思主义基本原理和中国具体实际相结合形成的物质形态和非物质形态", "先进文化资源", []⟩
theorem rule_95c5d8b0a110_3 (e : Evidence) :
    review check_95c5d8b0a110_3 e = .matched ↔ fits check_95c5d8b0a110_3 e :=
  matched_iff check_95c5d8b0a110_3 e
example : tests check_95c5d8b0a110_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第三条（节选）　本条例所称长江岸线，是指本市行政区域内长江（含洲岛）水陆边界一定范围内的带状区域。
定义的属类与限定语核对
-/
def check_44474dc3f795_3 : Rule :=
  ⟨"长江岸线", "本市行政区域内长江（含洲岛）水陆边界一定范围内", "带状区域", []⟩
theorem rule_44474dc3f795_3 (e : Evidence) :
    review check_44474dc3f795_3 e = .matched ↔ fits check_44474dc3f795_3 e :=
  matched_iff check_44474dc3f795_3 e
example : tests check_44474dc3f795_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
