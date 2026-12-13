import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第十四条（节选）　国家机关在处理涉及少数民族问题时，应充分听取少数民族社会团体和少数民族公民的意见，及时妥善处理。
单字义务词与办理场合与履行记录
-/
def check_99f506cd5744_14 : Rule :=
  ⟨"国家机关在处理涉及少数民族问题时，", .event, "应充分听取少数民族社会团体和少数民族公民的意见，及时妥善处理"⟩
theorem rule_99f506cd5744_14 (e : Evidence) :
    review check_99f506cd5744_14 e = .supports ↔ e.scope check_99f506cd5744_14.lead = .yes ∧
      e.subject check_99f506cd5744_14.lead = .yes ∧ frameMatches check_99f506cd5744_14 e = .yes ∧ e.excepted = .no ∧
      found check_99f506cd5744_14 e true = true ∧ found check_99f506cd5744_14 e false = false :=
  support_iff check_99f506cd5744_14 e
example : tests check_99f506cd5744_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第十九条（节选）　各级人民政府应按国家、省的要求，有计划、有步骤地组织、推动本市与少数民族地区的各项经济技术协作和交流活动。
单字义务词与主语或事项与履行记录
-/
def check_99f506cd5744_19 : Rule :=
  ⟨"各级人民政府", .subject, "应按国家、省的要求，有计划、有步骤地组织、推动本市与少数民族地区的各项经济技术协作和交流活动"⟩
theorem rule_99f506cd5744_19 (e : Evidence) :
    review check_99f506cd5744_19 e = .supports ↔ e.scope check_99f506cd5744_19.lead = .yes ∧
      e.subject check_99f506cd5744_19.lead = .yes ∧ frameMatches check_99f506cd5744_19 e = .yes ∧ e.excepted = .no ∧
      found check_99f506cd5744_19 e true = true ∧ found check_99f506cd5744_19 e false = false :=
  support_iff check_99f506cd5744_19 e
example : tests check_99f506cd5744_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第二十一条（节选）　高等院校、中等专业学校在录取学生时，应按有关规定对少数民族考生给予照顾。
单字义务词与办理场合与履行记录
-/
def check_99f506cd5744_21 : Rule :=
  ⟨"高等院校、中等专业学校在录取学生时，", .event, "应按有关规定对少数民族考生给予照顾"⟩
theorem rule_99f506cd5744_21 (e : Evidence) :
    review check_99f506cd5744_21 e = .supports ↔ e.scope check_99f506cd5744_21.lead = .yes ∧
      e.subject check_99f506cd5744_21.lead = .yes ∧ frameMatches check_99f506cd5744_21 e = .yes ∧ e.excepted = .no ∧
      found check_99f506cd5744_21 e true = true ∧ found check_99f506cd5744_21 e false = false :=
  support_iff check_99f506cd5744_21 e
example : tests check_99f506cd5744_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第二十二条（节选）　各级人民政府和有关部门在城市规划建设中应保护具有民族风格的建筑物；
单字义务词与主语或事项与履行记录
-/
def check_99f506cd5744_22 : Rule :=
  ⟨"各级人民政府和有关部门在城市规划建设中", .subject, "应保护具有民族风格的建筑物"⟩
theorem rule_99f506cd5744_22 (e : Evidence) :
    review check_99f506cd5744_22 e = .supports ↔ e.scope check_99f506cd5744_22.lead = .yes ∧
      e.subject check_99f506cd5744_22.lead = .yes ∧ frameMatches check_99f506cd5744_22 e = .yes ∧ e.excepted = .no ∧
      found check_99f506cd5744_22 e true = true ∧ found check_99f506cd5744_22 e false = false :=
  support_iff check_99f506cd5744_22 e
example : tests check_99f506cd5744_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第二十四条（节选）　对保持或改变自己的民族风俗习惯的少数民族公民，应予以尊重。
单字义务词与主语或事项与履行记录
-/
def check_99f506cd5744_24 : Rule :=
  ⟨"对保持或改变自己的民族风俗习惯的少数民族公民，", .subject, "应予以尊重"⟩
theorem rule_99f506cd5744_24 (e : Evidence) :
    review check_99f506cd5744_24 e = .supports ↔ e.scope check_99f506cd5744_24.lead = .yes ∧
      e.subject check_99f506cd5744_24.lead = .yes ∧ frameMatches check_99f506cd5744_24 e = .yes ∧ e.excepted = .no ∧
      found check_99f506cd5744_24 e true = true ∧ found check_99f506cd5744_24 e false = false :=
  support_iff check_99f506cd5744_24 e
example : tests check_99f506cd5744_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第二十七条（节选）　有清真饮食习惯的少数民族公民较多的单位，应设立清真食堂（灶）或提供清真伙食；
单字义务词与主语或事项与履行记录
-/
def check_99f506cd5744_27 : Rule :=
  ⟨"有清真饮食习惯的少数民族公民较多的单位，", .subject, "应设立清真食堂（灶）或提供清真伙食"⟩
theorem rule_99f506cd5744_27 (e : Evidence) :
    review check_99f506cd5744_27 e = .supports ↔ e.scope check_99f506cd5744_27.lead = .yes ∧
      e.subject check_99f506cd5744_27.lead = .yes ∧ frameMatches check_99f506cd5744_27 e = .yes ∧ e.excepted = .no ∧
      found check_99f506cd5744_27 e true = true ∧ found check_99f506cd5744_27 e false = false :=
  support_iff check_99f506cd5744_27 e
example : tests check_99f506cd5744_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第十四条（节选）　从事文化经营活动的单位和个人，领取由省文化、广播电视、新闻出版等部门统一印制的文化经营许可证后，应按有关规定到公安、卫生、工商、税务、物价等部门办理登记手续。
单字义务词与办理场合与履行记录
-/
def check_1ec5836c191b_14 : Rule :=
  ⟨"从事文化经营活动的单位和个人，领取由省文化、广播电视、新闻出版等部门统一印制的文化经营许可证后，", .event, "应按有关规定到公安、卫生、工商、税务、物价等部门办理登记手续"⟩
theorem rule_1ec5836c191b_14 (e : Evidence) :
    review check_1ec5836c191b_14 e = .supports ↔ e.scope check_1ec5836c191b_14.lead = .yes ∧
      e.subject check_1ec5836c191b_14.lead = .yes ∧ frameMatches check_1ec5836c191b_14 e = .yes ∧ e.excepted = .no ∧
      found check_1ec5836c191b_14 e true = true ∧ found check_1ec5836c191b_14 e false = false :=
  support_iff check_1ec5836c191b_14 e
example : tests check_1ec5836c191b_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第三十二条（节选）　本办法公布以前从事文化经营活动的单位和个人，应按本办法规定的程序重新办理审核手续。
单字义务词与主语或事项与履行记录
-/
def check_1ec5836c191b_32 : Rule :=
  ⟨"本办法公布以前从事文化经营活动的单位和个人，", .subject, "应按本办法规定的程序重新办理审核手续"⟩
theorem rule_1ec5836c191b_32 (e : Evidence) :
    review check_1ec5836c191b_32 e = .supports ↔ e.scope check_1ec5836c191b_32.lead = .yes ∧
      e.subject check_1ec5836c191b_32.lead = .yes ∧ frameMatches check_1ec5836c191b_32 e = .yes ∧ e.excepted = .no ∧
      found check_1ec5836c191b_32 e true = true ∧ found check_1ec5836c191b_32 e false = false :=
  support_iff check_1ec5836c191b_32 e
example : tests check_1ec5836c191b_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第三条（节选）　市、区人民政府应加强对档案工作的领导，将档案事业发展列入国民经济和社会发展计划，将档案保护、档案抢救等档案事业发展所需经费列入财政预算。
单字义务词与主语或事项与履行记录
-/
def check_2b7db9dc2ddb_3 : Rule :=
  ⟨"市、区人民政府", .subject, "应加强对档案工作的领导，将档案事业发展列入国民经济和社会发展计划，将档案保护、档案抢救等档案事业发展所需经费列入财政预算"⟩
theorem rule_2b7db9dc2ddb_3 (e : Evidence) :
    review check_2b7db9dc2ddb_3 e = .supports ↔ e.scope check_2b7db9dc2ddb_3.lead = .yes ∧
      e.subject check_2b7db9dc2ddb_3.lead = .yes ∧ frameMatches check_2b7db9dc2ddb_3 e = .yes ∧ e.excepted = .no ∧
      found check_2b7db9dc2ddb_3 e true = true ∧ found check_2b7db9dc2ddb_3 e false = false :=
  support_iff check_2b7db9dc2ddb_3 e
example : tests check_2b7db9dc2ddb_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第四条（节选）　本市行政区域内的机关、团体、企业事业单位和其他组织以及个人均应遵守《中华人民共和国档案法》、《湖北省档案管理条例》和本条例的规定。
单字义务词与主语或事项与履行记录
-/
def check_2b7db9dc2ddb_4 : Rule :=
  ⟨"本市行政区域内的机关、团体、企业事业单位和其他组织以及个人均", .subject, "应遵守《中华人民共和国档案法》、《湖北省档案管理条例》和本条例的规定"⟩
theorem rule_2b7db9dc2ddb_4 (e : Evidence) :
    review check_2b7db9dc2ddb_4 e = .supports ↔ e.scope check_2b7db9dc2ddb_4.lead = .yes ∧
      e.subject check_2b7db9dc2ddb_4.lead = .yes ∧ frameMatches check_2b7db9dc2ddb_4 e = .yes ∧ e.excepted = .no ∧
      found check_2b7db9dc2ddb_4 e true = true ∧ found check_2b7db9dc2ddb_4 e false = false :=
  support_iff check_2b7db9dc2ddb_4 e
example : tests check_2b7db9dc2ddb_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第九条（节选）　举办区域性重大活动，主办单位应确定有关机构或人员做好与活动相关的材料的收集、整理和归档工作，并在活动结束后3个月内向同级综合档案馆移交。
单字义务词与主语或事项与履行记录
-/
def check_2b7db9dc2ddb_9 : Rule :=
  ⟨"举办区域性重大活动，主办单位", .subject, "应确定有关机构或人员做好与活动相关的材料的收集、整理和归档工作，并在活动结束后3个月内向同级综合档案馆移交"⟩
theorem rule_2b7db9dc2ddb_9 (e : Evidence) :
    review check_2b7db9dc2ddb_9 e = .supports ↔ e.scope check_2b7db9dc2ddb_9.lead = .yes ∧
      e.subject check_2b7db9dc2ddb_9.lead = .yes ∧ frameMatches check_2b7db9dc2ddb_9 e = .yes ∧ e.excepted = .no ∧
      found check_2b7db9dc2ddb_9 e true = true ∧ found check_2b7db9dc2ddb_9 e false = false :=
  support_iff check_2b7db9dc2ddb_9 e
example : tests check_2b7db9dc2ddb_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第十九条（节选）　综合档案馆和专门档案馆应按国家规定向社会开放档案，公布开放档案的目录，并为档案利用提供必要的条件与服务。
单字义务词与主语或事项与履行记录
-/
def check_2b7db9dc2ddb_19 : Rule :=
  ⟨"综合档案馆和专门档案馆", .subject, "应按国家规定向社会开放档案，公布开放档案的目录，并为档案利用提供必要的条件与服务"⟩
theorem rule_2b7db9dc2ddb_19 (e : Evidence) :
    review check_2b7db9dc2ddb_19 e = .supports ↔ e.scope check_2b7db9dc2ddb_19.lead = .yes ∧
      e.subject check_2b7db9dc2ddb_19.lead = .yes ∧ frameMatches check_2b7db9dc2ddb_19 e = .yes ∧ e.excepted = .no ∧
      found check_2b7db9dc2ddb_19 e true = true ∧ found check_2b7db9dc2ddb_19 e false = false :=
  support_iff check_2b7db9dc2ddb_19 e
example : tests check_2b7db9dc2ddb_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第二十一条（节选）　开发区内的企业、事业单位应严格执行国家有关财会制度，在开发区内设立会计帐簿，按规定向开发区财政、税务等部门报送会计报表，并接受监督。
单字义务词与主语或事项与履行记录
-/
def check_159c8e3f5e67_21 : Rule :=
  ⟨"开发区内的企业、事业单位", .subject, "应严格执行国家有关财会制度，在开发区内设立会计帐簿，按规定向开发区财政、税务等部门报送会计报表，并接受监督"⟩
theorem rule_159c8e3f5e67_21 (e : Evidence) :
    review check_159c8e3f5e67_21 e = .supports ↔ e.scope check_159c8e3f5e67_21.lead = .yes ∧
      e.subject check_159c8e3f5e67_21.lead = .yes ∧ frameMatches check_159c8e3f5e67_21 e = .yes ∧ e.excepted = .no ∧
      found check_159c8e3f5e67_21 e true = true ∧ found check_159c8e3f5e67_21 e false = false :=
  support_iff check_159c8e3f5e67_21 e
example : tests check_159c8e3f5e67_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第三十一条（节选）　开发区企业代理或收购区外产品出口，应按国家有关规定办理；
单字义务词与主语或事项与履行记录
-/
def check_159c8e3f5e67_31 : Rule :=
  ⟨"开发区企业代理或收购区外产品出口，", .subject, "应按国家有关规定办理"⟩
theorem rule_159c8e3f5e67_31 (e : Evidence) :
    review check_159c8e3f5e67_31 e = .supports ↔ e.scope check_159c8e3f5e67_31.lead = .yes ∧
      e.subject check_159c8e3f5e67_31.lead = .yes ∧ frameMatches check_159c8e3f5e67_31 e = .yes ∧ e.excepted = .no ∧
      found check_159c8e3f5e67_31 e true = true ∧ found check_159c8e3f5e67_31 e false = false :=
  support_iff check_159c8e3f5e67_31 e
example : tests check_159c8e3f5e67_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第三十二条（节选）　其中属法定商检的，还须同时交验商检合格证。
单字义务词与前件与履行记录
-/
def check_159c8e3f5e67_32 : Rule :=
  ⟨"其中属法定商检的，还", .condition, "须同时交验商检合格证"⟩
theorem rule_159c8e3f5e67_32 (e : Evidence) :
    review check_159c8e3f5e67_32 e = .supports ↔ e.scope check_159c8e3f5e67_32.lead = .yes ∧
      e.subject check_159c8e3f5e67_32.lead = .yes ∧ frameMatches check_159c8e3f5e67_32 e = .yes ∧ e.excepted = .no ∧
      found check_159c8e3f5e67_32 e true = true ∧ found check_159c8e3f5e67_32 e false = false :=
  support_iff check_159c8e3f5e67_32 e
example : tests check_159c8e3f5e67_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
