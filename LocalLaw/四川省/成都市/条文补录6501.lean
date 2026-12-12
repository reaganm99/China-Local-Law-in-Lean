import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第三十一条（节选）　国家机关及其工作人员在会展业促进和管理工作中存在玩忽职守、徇私舞弊、滥用职权等行为的，由有权机关责令改正，
明示承办与办理环节
-/
def check_4043a63a668d_31 : Rule :=
  ⟨"国家机关及其工作人员在会展业促进和管理工作中存在玩忽职守、徇私舞弊、滥用职权等行为的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_4043a63a668d_31 (e : Evidence) :
    review check_4043a63a668d_31 e = .matched ↔ confirmed check_4043a63a668d_31 e :=
  matched_iff check_4043a63a668d_31 e
example : tests check_4043a63a668d_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第四十条（节选）　本条例规定的行政处罚事项，纳入综合行政执法范围的，由综合行政执法部门负责实施。
明示承办与办理环节
-/
def check_5fd4f1b8ea7f_40 : Rule :=
  ⟨"本条例规定的行政处罚事项，纳入综合行政执法范围的，", false, .department, "综合行政执法部门", .operation, "负责实施"⟩
theorem rule_5fd4f1b8ea7f_40 (e : Evidence) :
    review check_5fd4f1b8ea7f_40 e = .matched ↔ confirmed check_5fd4f1b8ea7f_40 e :=
  matched_iff check_5fd4f1b8ea7f_40 e
example : tests check_5fd4f1b8ea7f_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第十三条（节选）　公园的设计应由具有相应园林规划设计资质的单位承担。
明示承办与办理环节
-/
def check_150ddaea0c1c_13 : Rule :=
  ⟨"公园的设计应", false, .unit, "具有相应园林规划设计资质的单位", .operation, "承担"⟩
theorem rule_150ddaea0c1c_13 (e : Evidence) :
    review check_150ddaea0c1c_13 e = .matched ↔ confirmed check_150ddaea0c1c_13 e :=
  matched_iff check_150ddaea0c1c_13 e
example : tests check_150ddaea0c1c_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第十四条（节选）　申报市级历史文化名镇、名村和传统村落，由所在地区（市）县人民政府提出申请，
明示承办与办理环节
-/
def check_9df9ff1376d5_14 : Rule :=
  ⟨"申报市级历史文化名镇、名村和传统村落，", false, .government, "所在地区（市）县人民政府", .drafting, "提出申请"⟩
theorem rule_9df9ff1376d5_14 (e : Evidence) :
    review check_9df9ff1376d5_14 e = .matched ↔ confirmed check_9df9ff1376d5_14 e :=
  matched_iff check_9df9ff1376d5_14 e
example : tests check_9df9ff1376d5_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第四十五条（节选）　专门委员会之间对法规案的重要问题意见不一致时，应当分别报常务委员会分管副主任组织协调，经协调无法达成一致的，由主任会议决定。
明示承办与办理环节
-/
def check_13842227fe27_45 : Rule :=
  ⟨"专门委员会之间对法规案的重要问题意见不一致时，应当分别报常务委员会分管副主任组织协调，经协调无法达成一致的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_13842227fe27_45 (e : Evidence) :
    review check_13842227fe27_45 e = .matched ↔ confirmed check_13842227fe27_45 e :=
  matched_iff check_13842227fe27_45 e
example : tests check_13842227fe27_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第二十七条（节选）　村规划的修改，由镇（乡）人民政府组织编制修改方案，
明示承办与办理环节
-/
def check_e8fa2328d344_27 : Rule :=
  ⟨"村规划的修改，", false, .government, "镇（乡）人民政府", .operation, "组织编制修改方案"⟩
theorem rule_e8fa2328d344_27 (e : Evidence) :
    review check_e8fa2328d344_27 e = .matched ↔ confirmed check_e8fa2328d344_27 e :=
  matched_iff check_e8fa2328d344_27 e
example : tests check_e8fa2328d344_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第五十六条（节选）　违反本条例第五十条规定，违法设置户外广告的，由城市管理综合行政执法部门责令限期拆除或者改正，
明示承办与办理环节
-/
def check_9bd4cf5abcf3_56 : Rule :=
  ⟨"违反本条例第五十条规定，违法设置户外广告的，", false, .department, "城市管理综合行政执法部门", .order, "责令限期拆除或者改正"⟩
theorem rule_9bd4cf5abcf3_56 (e : Evidence) :
    review check_9bd4cf5abcf3_56 e = .matched ↔ confirmed check_9bd4cf5abcf3_56 e :=
  matched_iff check_9bd4cf5abcf3_56 e
example : tests check_9bd4cf5abcf3_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第二十六条（节选）　既有住宅的阳台和露台未设置污水管道的，由区（市）县人民政府制定改造计划，
明示承办与办理环节
-/
def check_c61c57343173_26 : Rule :=
  ⟨"既有住宅的阳台和露台未设置污水管道的，", false, .government, "区（市）县人民政府", .drafting, "制定改造计划"⟩
theorem rule_c61c57343173_26 (e : Evidence) :
    review check_c61c57343173_26 e = .matched ↔ confirmed check_c61c57343173_26 e :=
  matched_iff check_c61c57343173_26 e
example : tests check_c61c57343173_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第五十六条（节选）　违反本条例第二十六条规定，非道路移动机械未执行排放备案登记、标志管理、进出场和燃油使用台账登记管理有关规定，由生态环境主管部门责令限期改正；
明示承办与办理环节
-/
def check_e5d34c41c2db_56 : Rule :=
  ⟨"违反本条例第二十六条规定，非道路移动机械未执行排放备案登记、标志管理、进出场和燃油使用台账登记管理有关规定，", false, .department, "生态环境主管部门", .order, "责令限期改正"⟩
theorem rule_e5d34c41c2db_56 (e : Evidence) :
    review check_e5d34c41c2db_56 e = .matched ↔ confirmed check_e5d34c41c2db_56 e :=
  matched_iff check_e5d34c41c2db_56 e
example : tests check_e5d34c41c2db_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第五十八条（节选）　违反本条例第五十四条第二款规定，经营性人力资源服务机构，以职业中介活动为名，骗取劳动者钱物的，由人力资源社会保障行政部门责令退还，
明示承办与办理环节
-/
def check_b038cac912cf_58 : Rule :=
  ⟨"违反本条例第五十四条第二款规定，经营性人力资源服务机构，以职业中介活动为名，骗取劳动者钱物的，", false, .department, "人力资源社会保障行政部门", .order, "责令退还"⟩
theorem rule_b038cac912cf_58 (e : Evidence) :
    review check_b038cac912cf_58 e = .matched ↔ confirmed check_b038cac912cf_58 e :=
  matched_iff check_b038cac912cf_58 e
example : tests check_b038cac912cf_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第五十三条（节选）　因工程建设或者其他原因需要拆除、迁改原有城市道路照明设施的，建设单位应当配合做好拆除、迁改工作，并按照规定安装临时道路照明设施，所需费用由建设单位承担。
明示承办与办理环节
-/
def check_9d62371b0773_53 : Rule :=
  ⟨"因工程建设或者其他原因需要拆除、迁改原有城市道路照明设施的，建设单位应当配合做好拆除、迁改工作，并按照规定安装临时道路照明设施，所需费用", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_9d62371b0773_53 (e : Evidence) :
    review check_9d62371b0773_53 e = .matched ↔ confirmed check_9d62371b0773_53 e :=
  matched_iff check_9d62371b0773_53 e
example : tests check_9d62371b0773_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第三十三条（节选）　违反本条例第十九条第二款规定，降低水功能区水质类别和使用功能，由水行政主管部门责令改正，
明示承办与办理环节
-/
def check_a0564e1806c3_33 : Rule :=
  ⟨"违反本条例第十九条第二款规定，降低水功能区水质类别和使用功能，", false, .department, "水行政主管部门", .order, "责令改正"⟩
theorem rule_a0564e1806c3_33 (e : Evidence) :
    review check_a0564e1806c3_33 e = .matched ↔ confirmed check_a0564e1806c3_33 e :=
  matched_iff check_a0564e1806c3_33 e
example : tests check_a0564e1806c3_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第二十四条（节选）　对不履行本条例规定或者在法制宣传教育工作检查、验收中不合格的，由司法行政主管部门提出整改意见，
明示承办与办理环节
-/
def check_f7b7ac4345d5_24 : Rule :=
  ⟨"对不履行本条例规定或者在法制宣传教育工作检查、验收中不合格的，", false, .department, "司法行政主管部门", .drafting, "提出整改意见"⟩
theorem rule_f7b7ac4345d5_24 (e : Evidence) :
    review check_f7b7ac4345d5_24 e = .matched ↔ confirmed check_f7b7ac4345d5_24 e :=
  matched_iff check_f7b7ac4345d5_24 e
example : tests check_f7b7ac4345d5_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第九十五条（节选）　本条例规定的行政处罚事项，纳入综合行政执法的，由综合行政执法部门负责实施。
明示承办与办理环节
-/
def check_82d30cd49249_95 : Rule :=
  ⟨"本条例规定的行政处罚事项，纳入综合行政执法的，", false, .department, "综合行政执法部门", .operation, "负责实施"⟩
theorem rule_82d30cd49249_95 (e : Evidence) :
    review check_82d30cd49249_95 e = .matched ↔ confirmed check_82d30cd49249_95 e :=
  matched_iff check_82d30cd49249_95 e
example : tests check_82d30cd49249_95 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第九条（节选）　环城生态区总体规划由市城乡规划行政主管部门统一编制。
明示承办与办理环节
-/
def check_ab30fc61aa5b_9 : Rule :=
  ⟨"环城生态区总体规划", false, .department, "市城乡规划行政主管部门", .drafting, "统一编制"⟩
theorem rule_ab30fc61aa5b_9 (e : Evidence) :
    review check_ab30fc61aa5b_9 e = .matched ↔ confirmed check_ab30fc61aa5b_9 e :=
  matched_iff check_ab30fc61aa5b_9 e
example : tests check_ab30fc61aa5b_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第四十五条（节选）　违反本条例第十六条第三款规定的，由城乡规划行政主管部门责令限期改正、恢复原状；
明示承办与办理环节
-/
def check_ab30fc61aa5b_45 : Rule :=
  ⟨"违反本条例第十六条第三款规定的，", false, .department, "城乡规划行政主管部门", .order, "责令限期改正、恢复原状"⟩
theorem rule_ab30fc61aa5b_45 (e : Evidence) :
    review check_ab30fc61aa5b_45 e = .matched ↔ confirmed check_ab30fc61aa5b_45 e :=
  matched_iff check_ab30fc61aa5b_45 e
example : tests check_ab30fc61aa5b_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第四十七条（节选）　违反本条例第二十三条第一款规定，实施违法建设的，由城乡规划行政主管部门责令停止建设、限期拆除、恢复原状，
明示承办与办理环节
-/
def check_ab30fc61aa5b_47 : Rule :=
  ⟨"违反本条例第二十三条第一款规定，实施违法建设的，", false, .department, "城乡规划行政主管部门", .order, "责令停止建设、限期拆除、恢复原状"⟩
theorem rule_ab30fc61aa5b_47 (e : Evidence) :
    review check_ab30fc61aa5b_47 e = .matched ↔ confirmed check_ab30fc61aa5b_47 e :=
  matched_iff check_ab30fc61aa5b_47 e
example : tests check_ab30fc61aa5b_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第四十八条（节选）　违反本条例第三十三条规定的，由土地行政主管部门责令限期改正或者治理；
明示承办与办理环节
-/
def check_ab30fc61aa5b_48 : Rule :=
  ⟨"违反本条例第三十三条规定的，", false, .department, "土地行政主管部门", .order, "责令限期改正或者治理"⟩
theorem rule_ab30fc61aa5b_48 (e : Evidence) :
    review check_ab30fc61aa5b_48 e = .matched ↔ confirmed check_ab30fc61aa5b_48 e :=
  matched_iff check_ab30fc61aa5b_48 e
example : tests check_ab30fc61aa5b_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第四十八条（节选）　居（村）民委员会未按照本条例规定履行义务的，由居（村）民会议予以纠正；
明示承办与办理环节
-/
def check_67152250d4cb_48 : Rule :=
  ⟨"居（村）民委员会未按照本条例规定履行义务的，", false, .meeting, "居（村）民会议", .response, "予以纠正"⟩
theorem rule_67152250d4cb_48 (e : Evidence) :
    review check_67152250d4cb_48 e = .matched ↔ confirmed check_67152250d4cb_48 e :=
  matched_iff check_67152250d4cb_48 e
example : tests check_67152250d4cb_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第五十七条（节选）　本条例中的行政处罚事项，纳入城市管理综合行政执法的，由城市管理综合行政执法部门负责实施。
明示承办与办理环节
-/
def check_f0914e60044f_57 : Rule :=
  ⟨"本条例中的行政处罚事项，纳入城市管理综合行政执法的，", false, .department, "城市管理综合行政执法部门", .operation, "负责实施"⟩
theorem rule_f0914e60044f_57 (e : Evidence) :
    review check_f0914e60044f_57 e = .matched ↔ confirmed check_f0914e60044f_57 e :=
  matched_iff check_f0914e60044f_57 e
example : tests check_f0914e60044f_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第四十六条（节选）　违反本条例第十一条第四款规定的，由上级行政机关责令限期归还被挪用、截留的经费，
明示承办与办理环节
-/
def check_76cf1a8fa0d1_46 : Rule :=
  ⟨"违反本条例第十一条第四款规定的，", false, .body, "上级行政机关", .order, "责令限期归还被挪用、截留的经费"⟩
theorem rule_76cf1a8fa0d1_46 (e : Evidence) :
    review check_76cf1a8fa0d1_46 e = .matched ↔ confirmed check_76cf1a8fa0d1_46 e :=
  matched_iff check_76cf1a8fa0d1_46 e
example : tests check_76cf1a8fa0d1_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第十五条（节选）　乡村规划区内已经建成的违法建设，由查处机关责令限期改正或者拆除，
明示承办与办理环节
-/
def check_f71d83d87f9e_15 : Rule :=
  ⟨"乡村规划区内已经建成的违法建设，", false, .body, "查处机关", .order, "责令限期改正或者拆除"⟩
theorem rule_f71d83d87f9e_15 (e : Evidence) :
    review check_f71d83d87f9e_15 e = .matched ↔ confirmed check_f71d83d87f9e_15 e :=
  matched_iff check_f71d83d87f9e_15 e
example : tests check_f71d83d87f9e_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第二十七条（节选）　因城市森林公园生态保护需要，确需将居民和企业迁出的，由有关区（市）县人民政府负责组织实施，
明示承办与办理环节
-/
def check_e581c3678186_27 : Rule :=
  ⟨"因城市森林公园生态保护需要，确需将居民和企业迁出的，", false, .government, "有关区（市）县人民政府", .operation, "负责组织实施"⟩
theorem rule_e581c3678186_27 (e : Evidence) :
    review check_e581c3678186_27 e = .matched ↔ confirmed check_e581c3678186_27 e :=
  matched_iff check_e581c3678186_27 e
example : tests check_e581c3678186_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
