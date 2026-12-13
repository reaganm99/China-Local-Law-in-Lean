import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第三条（节选）　本规则所称立法听证是指以听证会的形式听取公众意见、收集信息，为常务委员会立法决策提供依据的活动。
定义的属类与限定语核对
-/
def check_a407cbedce81_3 : Rule :=
  ⟨"立法听证", "以听证会的形式听取公众意见、收集信息，为常务委员会立法决策提供依据", "活动", []⟩
theorem rule_a407cbedce81_3 (e : Evidence) :
    review check_a407cbedce81_3 e = .matched ↔ fits check_a407cbedce81_3 e :=
  matched_iff check_a407cbedce81_3 e
example : tests check_a407cbedce81_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《甘肃省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d6bb34de1
原文节选
第二条（节选）　本规定所称重大事项，是指本行政区域的政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等工作的重大事项。
定义的属类与限定语核对
-/
def check_b167f1712d38_2 : Rule :=
  ⟨"重大事项", "本行政区域的政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族等工作", "重大事项", []⟩
theorem rule_b167f1712d38_2 (e : Evidence) :
    review check_b167f1712d38_2 e = .matched ↔ fits check_b167f1712d38_2 e :=
  matched_iff check_b167f1712d38_2 e
example : tests check_b167f1712d38_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第二条（节选）　本办法所称公众参与，是指在制定地方性法规过程中，公众主动或者受邀参与表达立法意愿、提出意见和建议的活动。
定义的属类与限定语核对
-/
def check_cd1a8c50214a_2 : Rule :=
  ⟨"公众参与", "在制定地方性法规过程中，公众主动或者受邀参与表达立法意愿、提出意见和建议", "活动", []⟩
theorem rule_cd1a8c50214a_2 (e : Evidence) :
    review check_cd1a8c50214a_2 e = .matched ↔ fits check_cd1a8c50214a_2 e :=
  matched_iff check_cd1a8c50214a_2 e
example : tests check_cd1a8c50214a_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第三条（节选）　本条例所称规范性文件，是指本省各级人民代表大会及其常务委员会、人民政府、监察委员会、人民法院、人民检察院等（以下统称制定机关）制定的涉及公民、法人和其他组织的权利与义务，具有普遍约束力，在一定时期内可以反复适用的文件。
定义的属类与限定语核对
-/
def check_d8449a05defa_3 : Rule :=
  ⟨"规范性文件", "本省各级人民代表大会及其常务委员会、人民政府、监察委员会、人民法院、人民检察院等（以下统称制定机关）制定的涉及公民、法人和其他组织的权利与义务，具有普遍约束力，在一定时期内可以反复适用", "文件", []⟩
theorem rule_d8449a05defa_3 (e : Evidence) :
    review check_d8449a05defa_3 e = .matched ↔ fits check_d8449a05defa_3 e :=
  matched_iff check_d8449a05defa_3 e
example : tests check_d8449a05defa_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第三十五条（节选）　本条例所称房地产开发，是指在依据《中华人民共和国城市房地产管理法》取得国有土地使用权的土地上进行基础设施、房屋建设的行为。
定义的属类与限定语核对
-/
def check_bd49e22160c2_35 : Rule :=
  ⟨"房地产开发", "在依据《中华人民共和国城市房地产管理法》取得国有土地使用权的土地上进行基础设施、房屋建设", "行为", []⟩
theorem rule_bd49e22160c2_35 (e : Evidence) :
    review check_bd49e22160c2_35 e = .matched ↔ fits check_bd49e22160c2_35 e :=
  matched_iff check_bd49e22160c2_35 e
example : tests check_bd49e22160c2_35 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_7b990d1ddba2_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、引领社会风尚、推动社会文明进步", "行为", []⟩
theorem rule_7b990d1ddba2_3 (e : Evidence) :
    review check_7b990d1ddba2_3 e = .matched ↔ fits check_7b990d1ddba2_3 e :=
  matched_iff check_7b990d1ddba2_3 e
example : tests check_7b990d1ddba2_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第三条（节选）　本条例所称涉案财物价格认定，是指县级以上人民政府价格主管部门所属的价格认定机构经纪检监察机关、司法机关、行政执法单位提出，对各类纪检监察、刑事、行政等案件所涉及的价格不明或者价格有争议的，实行市场调节价的有形与无形资产、有偿服务等涉案财物进行价格认定的活动。
定义的属类与限定语核对
-/
def check_1aced5cf45ae_3 : Rule :=
  ⟨"涉案财物价格认定", "县级以上人民政府价格主管部门所属的价格认定机构经纪检监察机关、司法机关、行政执法单位提出，对各类纪检监察、刑事、行政等案件所涉及的价格不明或者价格有争议的，实行市场调节价的有形与无形资产、有偿服务等涉案财物进行价格认定", "活动", []⟩
theorem rule_1aced5cf45ae_3 (e : Evidence) :
    review check_1aced5cf45ae_3 e = .matched ↔ fits check_1aced5cf45ae_3 e :=
  matched_iff check_1aced5cf45ae_3 e
example : tests check_1aced5cf45ae_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第九条（节选）　本条例所称信用服务机构，是指依法设立并取得相应资质，向社会提供信用产品和信用服务，从事征信、信用担保、信用管理、信用咨询、信用修复、信用风险控制以及评级评价等相关经营活动的专业服务机构。
定义的属类与限定语核对
-/
def check_8569de9331d4_9 : Rule :=
  ⟨"信用服务机构", "依法设立并取得相应资质，向社会提供信用产品和信用服务，从事征信、信用担保、信用管理、信用咨询、信用修复、信用风险控制以及评级评价等相关经营活动", "专业服务机构", []⟩
theorem rule_8569de9331d4_9 (e : Evidence) :
    review check_8569de9331d4_9 e = .matched ↔ fits check_8569de9331d4_9 e :=
  matched_iff check_8569de9331d4_9 e
example : tests check_8569de9331d4_9 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第三十四条（节选）　本条例所称能源审计是指能源审计单位依据国家有关的节约能源法规和标准，对重点用能单位能源利用过程进行检验、核查和分析评价、评估并提出降低能源消耗及提高能源使用效率的措施和手段的活动。
定义的属类与限定语核对
-/
def check_458f84237c09_34 : Rule :=
  ⟨"能源审计", "能源审计单位依据国家有关的节约能源法规和标准，对重点用能单位能源利用过程进行检验、核查和分析评价、评估并提出降低能源消耗及提高能源使用效率的措施和手段", "活动", []⟩
theorem rule_458f84237c09_34 (e : Evidence) :
    review check_458f84237c09_34 e = .matched ↔ fits check_458f84237c09_34 e :=
  matched_iff check_458f84237c09_34 e
example : tests check_458f84237c09_34 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第六十二条（节选）　本条例所称邮政普遍服务，是指邮政企业按照国家规定的业务范围、服务标准和资费标准，为中华人民共和国境内所有用户持续提供的邮政服务。
定义的属类与限定语核对
-/
def check_8bdce6e75612_62 : Rule :=
  ⟨"邮政普遍服务", "邮政企业按照国家规定的业务范围、服务标准和资费标准，为中华人民共和国境内所有用户持续提供", "邮政服务", []⟩
theorem rule_8bdce6e75612_62 (e : Evidence) :
    review check_8bdce6e75612_62 e = .matched ↔ fits check_8bdce6e75612_62 e :=
  matched_iff check_8bdce6e75612_62 e
example : tests check_8bdce6e75612_62 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
