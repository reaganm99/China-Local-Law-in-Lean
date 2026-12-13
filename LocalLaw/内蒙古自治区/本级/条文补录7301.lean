import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文节选
第二条（节选）　本条例所称体育市场，是指以体育项目作为经营活动的场所以及与体育有关的经营活动。
定义的属类与限定语核对
-/
def check_89fee36667d9_2 : Rule :=
  ⟨"体育市场", "以体育项目作为经营活动的场所以及与体育有关", "经营活动", []⟩
theorem rule_89fee36667d9_2 (e : Evidence) :
    review check_89fee36667d9_2 e = .matched ↔ fits check_89fee36667d9_2 e :=
  matched_iff check_89fee36667d9_2 e
example : tests check_89fee36667d9_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第二条（节选）　本条例所称农业节水灌溉，是指在农田、草牧场、林地等灌溉过程中，采取工程措施、技术措施和行政、经济手段节约用水，提高水利用率的活动。
定义的属类与限定语核对
-/
def check_39abc3102604_2 : Rule :=
  ⟨"农业节水灌溉", "在农田、草牧场、林地等灌溉过程中，采取工程措施、技术措施和行政、经济手段节约用水，提高水利用率", "活动", []⟩
theorem rule_39abc3102604_2 (e : Evidence) :
    review check_39abc3102604_2 e = .matched ↔ fits check_39abc3102604_2 e :=
  matched_iff check_39abc3102604_2 e
example : tests check_39abc3102604_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第二条（节选）　本条例所称农牧业机械化，是指运用先进适用的农牧业机械装备农牧业，改善农牧业生产经营条件，不断提高农牧业的生产技术水平和经济效益、生态效益的过程。
定义的属类与限定语核对
-/
def check_f030eb92fbd2_2 : Rule :=
  ⟨"农牧业机械化", "运用先进适用的农牧业机械装备农牧业，改善农牧业生产经营条件，不断提高农牧业的生产技术水平和经济效益、生态效益", "过程", []⟩
theorem rule_f030eb92fbd2_2 (e : Evidence) :
    review check_f030eb92fbd2_2 e = .matched ↔ fits check_f030eb92fbd2_2 e :=
  matched_iff check_f030eb92fbd2_2 e
example : tests check_f030eb92fbd2_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第三条（节选）　本条例所称规范性文件，是指在本行政区域内有关国家机关依照法定权限和程序制定并公开发布，涉及公民、法人和其他组织的权利与义务，具有普遍约束力，在一定时期内可以反复适用的文件。
定义的属类与限定语核对
-/
def check_db7642a8880c_3 : Rule :=
  ⟨"规范性文件", "在本行政区域内有关国家机关依照法定权限和程序制定并公开发布，涉及公民、法人和其他组织的权利与义务，具有普遍约束力，在一定时期内可以反复适用", "文件", []⟩
theorem rule_db7642a8880c_3 (e : Evidence) :
    review check_db7642a8880c_3 e = .matched ↔ fits check_db7642a8880c_3 e :=
  matched_iff check_db7642a8880c_3 e
example : tests check_db7642a8880c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第三条（节选）　本条例所称供热，是指利用热电联产、区域锅炉等所产生的蒸汽、热水和工业余热、地热等热源，通过管网为热用户有偿提供生产和生活用热的行为。
定义的属类与限定语核对
-/
def check_bf8296c44935_3 : Rule :=
  ⟨"供热", "利用热电联产、区域锅炉等所产生的蒸汽、热水和工业余热、地热等热源，通过管网为热用户有偿提供生产和生活用热", "行为", []⟩
theorem rule_bf8296c44935_3 (e : Evidence) :
    review check_bf8296c44935_3 e = .matched ↔ fits check_bf8296c44935_3 e :=
  matched_iff check_bf8296c44935_3 e
example : tests check_bf8296c44935_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第二条（节选）　本条例所称引绰济辽工程，是指从嫩江支流绰尔河中游文得根水利枢纽引水至西辽河下游，涉及兴安盟、通辽市，以向沿线城市和工业园区供水为主，结合灌溉、发电及生态补水等综合利用的水资源配置工程。
定义的属类与限定语核对
-/
def check_41255d3280e0_2 : Rule :=
  ⟨"引绰济辽工程", "从嫩江支流绰尔河中游文得根水利枢纽引水至西辽河下游，涉及兴安盟、通辽市，以向沿线城市和工业园区供水为主，结合灌溉、发电及生态补水等综合利用", "水资源配置工程", []⟩
theorem rule_41255d3280e0_2 (e : Evidence) :
    review check_41255d3280e0_2 e = .matched ↔ fits check_41255d3280e0_2 e :=
  matched_iff check_41255d3280e0_2 e
example : tests check_41255d3280e0_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第十一条（节选）　本条例所称志愿者，是指以自己的时间、知识、技能、体力等从事志愿服务的自然人。
定义的属类与限定语核对
-/
def check_14c79919037a_11 : Rule :=
  ⟨"志愿者", "以自己的时间、知识、技能、体力等从事志愿服务", "自然人", []⟩
theorem rule_14c79919037a_11 (e : Evidence) :
    review check_14c79919037a_11 e = .matched ↔ fits check_14c79919037a_11 e :=
  matched_iff check_14c79919037a_11 e
example : tests check_14c79919037a_11 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第十七条（节选）　本条例所称志愿服务组织，是指依法成立，以开展志愿服务为宗旨的非营利性组织。
定义的属类与限定语核对
-/
def check_14c79919037a_17 : Rule :=
  ⟨"志愿服务组织", "依法成立，以开展志愿服务为宗旨", "非营利性组织", []⟩
theorem rule_14c79919037a_17 (e : Evidence) :
    review check_14c79919037a_17 e = .matched ↔ fits check_14c79919037a_17 e :=
  matched_iff check_14c79919037a_17 e
example : tests check_14c79919037a_17 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第三条（节选）　本条例所称文明行为，是指符合宪法和法律、法规规定，遵循社会主义道德要求，体现社会主义核心价值观，维护公序良俗，引领社会风尚，促进社会进步的行为。
定义的属类与限定语核对
-/
def check_65c2a0754ffb_3 : Rule :=
  ⟨"文明行为", "符合宪法和法律、法规规定，遵循社会主义道德要求，体现社会主义核心价值观，维护公序良俗，引领社会风尚，促进社会进步", "行为", []⟩
theorem rule_65c2a0754ffb_3 (e : Evidence) :
    review check_65c2a0754ffb_3 e = .matched ↔ fits check_65c2a0754ffb_3 e :=
  matched_iff check_65c2a0754ffb_3 e
example : tests check_65c2a0754ffb_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第三条（节选）　本条例所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_bbafc62abd6b_3 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_bbafc62abd6b_3 (e : Evidence) :
    review check_bbafc62abd6b_3 e = .matched ↔ fits check_bbafc62abd6b_3 e :=
  matched_iff check_bbafc62abd6b_3 e
example : tests check_bbafc62abd6b_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第四十条（节选）　本条例所称行政执法部门，是指行政执法机关或者法律、法规授权的组织。
定义的属类与限定语核对
-/
def check_b978bc9677f3_40 : Rule :=
  ⟨"行政执法部门", "行政执法机关或者法律、法规授权", "组织", []⟩
theorem rule_b978bc9677f3_40 (e : Evidence) :
    review check_b978bc9677f3_40 e = .matched ↔ fits check_b978bc9677f3_40 e :=
  matched_iff check_b978bc9677f3_40 e
example : tests check_b978bc9677f3_40 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
