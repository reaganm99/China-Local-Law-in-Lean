import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第四十三条（节选）　秘书长应定期召集专门委员会、工作委员会、办公厅、研究室、信访局负责人联席会议，通报机关的重要工作情况，听取对机关工作的意见和建议。
单字义务词与主语或事项与履行记录
-/
def check_091aa65d4696_43 : Rule :=
  ⟨"秘书长", .subject, "应定期召集专门委员会、工作委员会、办公厅、研究室、信访局负责人联席会议，通报机关的重要工作情况，听取对机关工作的意见和建议"⟩
theorem rule_091aa65d4696_43 (e : Evidence) :
    review check_091aa65d4696_43 e = .supports ↔ e.scope check_091aa65d4696_43.lead = .yes ∧
      e.subject check_091aa65d4696_43.lead = .yes ∧ frameMatches check_091aa65d4696_43 e = .yes ∧ e.excepted = .no ∧
      found check_091aa65d4696_43 e true = true ∧ found check_091aa65d4696_43 e false = false :=
  support_iff check_091aa65d4696_43 e
example : tests check_091aa65d4696_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第六条（节选）　县级以上劳动行政部门、工会组织和企业方面的代表组织，应建立对劳动关系的重大问题进行协调的三方协商制度，对企业签订和履行集体合同进行指导和协调。
单字义务词与主语或事项与履行记录
-/
def check_ba35a0ef2261_6 : Rule :=
  ⟨"县级以上劳动行政部门、工会组织和企业方面的代表组织，", .subject, "应建立对劳动关系的重大问题进行协调的三方协商制度，对企业签订和履行集体合同进行指导和协调"⟩
theorem rule_ba35a0ef2261_6 (e : Evidence) :
    review check_ba35a0ef2261_6 e = .supports ↔ e.scope check_ba35a0ef2261_6.lead = .yes ∧
      e.subject check_ba35a0ef2261_6.lead = .yes ∧ frameMatches check_ba35a0ef2261_6 e = .yes ∧ e.excepted = .no ∧
      found check_ba35a0ef2261_6 e true = true ∧ found check_ba35a0ef2261_6 e false = false :=
  support_iff check_ba35a0ef2261_6 e
example : tests check_ba35a0ef2261_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第二十条（节选）　依法生效的集体合同，应及时向全体职工公布。
单字义务词与主语或事项与履行记录
-/
def check_ba35a0ef2261_20 : Rule :=
  ⟨"依法生效的集体合同，", .subject, "应及时向全体职工公布"⟩
theorem rule_ba35a0ef2261_20 (e : Evidence) :
    review check_ba35a0ef2261_20 e = .supports ↔ e.scope check_ba35a0ef2261_20.lead = .yes ∧
      e.subject check_ba35a0ef2261_20.lead = .yes ∧ frameMatches check_ba35a0ef2261_20 e = .yes ∧ e.excepted = .no ∧
      found check_ba35a0ef2261_20 e true = true ∧ found check_ba35a0ef2261_20 e false = false :=
  support_iff check_ba35a0ef2261_20 e
example : tests check_ba35a0ef2261_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第三十六条（节选）　对职工造成损害的，企业应依法承担赔偿责任。
单字义务词与前件与履行记录
-/
def check_ba35a0ef2261_36 : Rule :=
  ⟨"对职工造成损害的，企业", .condition, "应依法承担赔偿责任"⟩
theorem rule_ba35a0ef2261_36 (e : Evidence) :
    review check_ba35a0ef2261_36 e = .supports ↔ e.scope check_ba35a0ef2261_36.lead = .yes ∧
      e.subject check_ba35a0ef2261_36.lead = .yes ∧ frameMatches check_ba35a0ef2261_36 e = .yes ∧ e.excepted = .no ∧
      found check_ba35a0ef2261_36 e true = true ∧ found check_ba35a0ef2261_36 e false = false :=
  support_iff check_ba35a0ef2261_36 e
example : tests check_ba35a0ef2261_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第四条（节选）　各级人民政府应加强对教师工作的领导，制定教师队伍建设规划，并纳入国民经济和社会发展规划，对实施规划所需经费予以保障。
单字义务词与主语或事项与履行记录
-/
def check_5f6d882f3b18_4 : Rule :=
  ⟨"各级人民政府", .subject, "应加强对教师工作的领导，制定教师队伍建设规划，并纳入国民经济和社会发展规划，对实施规划所需经费予以保障"⟩
theorem rule_5f6d882f3b18_4 (e : Evidence) :
    review check_5f6d882f3b18_4 e = .supports ↔ e.scope check_5f6d882f3b18_4.lead = .yes ∧
      e.subject check_5f6d882f3b18_4.lead = .yes ∧ frameMatches check_5f6d882f3b18_4 e = .yes ∧ e.excepted = .no ∧
      found check_5f6d882f3b18_4 e true = true ∧ found check_5f6d882f3b18_4 e false = false :=
  support_iff check_5f6d882f3b18_4 e
example : tests check_5f6d882f3b18_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第二十一条（节选）　各级人民政府和有关部门应保证教师医疗同当地国家公务员享受同等待遇，教师医疗费按规定优先予以报销。
单字义务词与主语或事项与履行记录
-/
def check_5f6d882f3b18_21 : Rule :=
  ⟨"各级人民政府和有关部门", .subject, "应保证教师医疗同当地国家公务员享受同等待遇，教师医疗费按规定优先予以报销"⟩
theorem rule_5f6d882f3b18_21 (e : Evidence) :
    review check_5f6d882f3b18_21 e = .supports ↔ e.scope check_5f6d882f3b18_21.lead = .yes ∧
      e.subject check_5f6d882f3b18_21.lead = .yes ∧ frameMatches check_5f6d882f3b18_21 e = .yes ∧ e.excepted = .no ∧
      found check_5f6d882f3b18_21 e true = true ∧ found check_5f6d882f3b18_21 e false = false :=
  support_iff check_5f6d882f3b18_21 e
example : tests check_5f6d882f3b18_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第十二条（节选）　设立技术贸易机构，应到当地工商行政管理部门依法注册登记，到税务部门进行税务登记，并向县级以上技术市场主管部门备案。
单字义务词与主语或事项与履行记录
-/
def check_6dd7ebcc7278_12 : Rule :=
  ⟨"设立技术贸易机构，", .subject, "应到当地工商行政管理部门依法注册登记，到税务部门进行税务登记，并向县级以上技术市场主管部门备案"⟩
theorem rule_6dd7ebcc7278_12 (e : Evidence) :
    review check_6dd7ebcc7278_12 e = .supports ↔ e.scope check_6dd7ebcc7278_12.lead = .yes ∧
      e.subject check_6dd7ebcc7278_12.lead = .yes ∧ frameMatches check_6dd7ebcc7278_12 e = .yes ∧ e.excepted = .no ∧
      found check_6dd7ebcc7278_12 e true = true ∧ found check_6dd7ebcc7278_12 e false = false :=
  support_iff check_6dd7ebcc7278_12 e
example : tests check_6dd7ebcc7278_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第十四条（节选）　技术经纪人须到当地工商行政管理部门注册登记，并向县级以上技术市场主管部门备案。
单字义务词与主语或事项与履行记录
-/
def check_6dd7ebcc7278_14 : Rule :=
  ⟨"技术经纪人", .subject, "须到当地工商行政管理部门注册登记，并向县级以上技术市场主管部门备案"⟩
theorem rule_6dd7ebcc7278_14 (e : Evidence) :
    review check_6dd7ebcc7278_14 e = .supports ↔ e.scope check_6dd7ebcc7278_14.lead = .yes ∧
      e.subject check_6dd7ebcc7278_14.lead = .yes ∧ frameMatches check_6dd7ebcc7278_14 e = .yes ∧ e.excepted = .no ∧
      found check_6dd7ebcc7278_14 e true = true ∧ found check_6dd7ebcc7278_14 e false = false :=
  support_iff check_6dd7ebcc7278_14 e
example : tests check_6dd7ebcc7278_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第十五条（节选）　技术贸易机构分立、合并、歇业或变更其它注册项目的，应到原登记部门办理有关手续，并向原备案部门备案。
单字义务词与前件与履行记录
-/
def check_6dd7ebcc7278_15 : Rule :=
  ⟨"技术贸易机构分立、合并、歇业或变更其它注册项目的，", .condition, "应到原登记部门办理有关手续，并向原备案部门备案"⟩
theorem rule_6dd7ebcc7278_15 (e : Evidence) :
    review check_6dd7ebcc7278_15 e = .supports ↔ e.scope check_6dd7ebcc7278_15.lead = .yes ∧
      e.subject check_6dd7ebcc7278_15.lead = .yes ∧ frameMatches check_6dd7ebcc7278_15 e = .yes ∧ e.excepted = .no ∧
      found check_6dd7ebcc7278_15 e true = true ∧ found check_6dd7ebcc7278_15 e false = false :=
  support_iff check_6dd7ebcc7278_15 e
example : tests check_6dd7ebcc7278_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第二条（节选）　凡在本省行政区域内旅游，从事旅游开发、经营、管理的单位和个人以及进入旅游景区、景点的其他人员，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_d1eefdaebe9d_2 : Rule :=
  ⟨"凡在本省行政区域内旅游，从事旅游开发、经营、管理的单位和个人以及进入旅游景区、景点的其他人员，均", .subject, "应遵守本条例"⟩
theorem rule_d1eefdaebe9d_2 (e : Evidence) :
    review check_d1eefdaebe9d_2 e = .supports ↔ e.scope check_d1eefdaebe9d_2.lead = .yes ∧
      e.subject check_d1eefdaebe9d_2.lead = .yes ∧ frameMatches check_d1eefdaebe9d_2 e = .yes ∧ e.excepted = .no ∧
      found check_d1eefdaebe9d_2 e true = true ∧ found check_d1eefdaebe9d_2 e false = false :=
  support_iff check_d1eefdaebe9d_2 e
example : tests check_d1eefdaebe9d_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第九条（节选）　建设行政主管部门制定、调整城乡建设规划和核定建设项目的用地位置和界限，土地行政主管部门办理用地手续，凡涉及气象探测环境保护范围的，须征得省或者国家气象主管部门的同意。
单字义务词与前件与履行记录
-/
def check_01531b6967f5_9 : Rule :=
  ⟨"建设行政主管部门制定、调整城乡建设规划和核定建设项目的用地位置和界限，土地行政主管部门办理用地手续，凡涉及气象探测环境保护范围的，", .condition, "须征得省或者国家气象主管部门的同意"⟩
theorem rule_01531b6967f5_9 (e : Evidence) :
    review check_01531b6967f5_9 e = .supports ↔ e.scope check_01531b6967f5_9.lead = .yes ∧
      e.subject check_01531b6967f5_9.lead = .yes ∧ frameMatches check_01531b6967f5_9 e = .yes ∧ e.excepted = .no ∧
      found check_01531b6967f5_9 e true = true ∧ found check_01531b6967f5_9 e false = false :=
  support_iff check_01531b6967f5_9 e
example : tests check_01531b6967f5_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第十五条（节选）　水工程管理单位对水工程的配套、更新、改造，应及时提出报告和设计，报主管部门审核批准，列入计划，组织实施。
单字义务词与主语或事项与履行记录
-/
def check_3de1d05ccfc0_15 : Rule :=
  ⟨"水工程管理单位对水工程的配套、更新、改造，", .subject, "应及时提出报告和设计，报主管部门审核批准，列入计划，组织实施"⟩
theorem rule_3de1d05ccfc0_15 (e : Evidence) :
    review check_3de1d05ccfc0_15 e = .supports ↔ e.scope check_3de1d05ccfc0_15.lead = .yes ∧
      e.subject check_3de1d05ccfc0_15.lead = .yes ∧ frameMatches check_3de1d05ccfc0_15 e = .yes ∧ e.excepted = .no ∧
      found check_3de1d05ccfc0_15 e true = true ∧ found check_3de1d05ccfc0_15 e false = false :=
  support_iff check_3de1d05ccfc0_15 e
example : tests check_3de1d05ccfc0_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第四条（节选）　科学技术协会应坚持科学技术是第一生产力的思想，团结和组织科学技术工作者，面向经济建设，开展科学技术的普及与推广，提高全民科学技术素质，加强科学技术人才的培养，促进科学技术的发展和繁荣，为社会主义物质文明和精神文明建设服务。
单字义务词与主语或事项与履行记录
-/
def check_07071f8c04c6_4 : Rule :=
  ⟨"科学技术协会", .subject, "应坚持科学技术是第一生产力的思想，团结和组织科学技术工作者，面向经济建设，开展科学技术的普及与推广，提高全民科学技术素质，加强科学技术人才的培养，促进科学技术的发展和繁荣，为社会主义物质文明和精神文明建设服务"⟩
theorem rule_07071f8c04c6_4 (e : Evidence) :
    review check_07071f8c04c6_4 e = .supports ↔ e.scope check_07071f8c04c6_4.lead = .yes ∧
      e.subject check_07071f8c04c6_4.lead = .yes ∧ frameMatches check_07071f8c04c6_4 e = .yes ∧ e.excepted = .no ∧
      found check_07071f8c04c6_4 e true = true ∧ found check_07071f8c04c6_4 e false = false :=
  support_iff check_07071f8c04c6_4 e
example : tests check_07071f8c04c6_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第八条（节选）　科协所属学会的变更或撤销，须经会员大会或会员代表大会讨论通过，并向社团登记管理机关办理手续。
单字义务词与主语或事项与履行记录
-/
def check_07071f8c04c6_8 : Rule :=
  ⟨"科协所属学会的变更或撤销，", .subject, "须经会员大会或会员代表大会讨论通过，并向社团登记管理机关办理手续"⟩
theorem rule_07071f8c04c6_8 (e : Evidence) :
    review check_07071f8c04c6_8 e = .supports ↔ e.scope check_07071f8c04c6_8.lead = .yes ∧
      e.subject check_07071f8c04c6_8.lead = .yes ∧ frameMatches check_07071f8c04c6_8 e = .yes ∧ e.excepted = .no ∧
      found check_07071f8c04c6_8 e true = true ∧ found check_07071f8c04c6_8 e false = false :=
  support_iff check_07071f8c04c6_8 e
example : tests check_07071f8c04c6_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第十二条（节选）　科协应经常开展群众性、社会性科学技术普及工作，宣传科学知识、科学方法、科学思想。
单字义务词与主语或事项与履行记录
-/
def check_07071f8c04c6_12 : Rule :=
  ⟨"科协", .subject, "应经常开展群众性、社会性科学技术普及工作，宣传科学知识、科学方法、科学思想"⟩
theorem rule_07071f8c04c6_12 (e : Evidence) :
    review check_07071f8c04c6_12 e = .supports ↔ e.scope check_07071f8c04c6_12.lead = .yes ∧
      e.subject check_07071f8c04c6_12.lead = .yes ∧ frameMatches check_07071f8c04c6_12 e = .yes ∧ e.excepted = .no ∧
      found check_07071f8c04c6_12 e true = true ∧ found check_07071f8c04c6_12 e false = false :=
  support_iff check_07071f8c04c6_12 e
example : tests check_07071f8c04c6_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第十三条（节选）　科协及所属学会应加强农村科学技术普及工作，以推广实用技术为重点，建立农村科学技术普及示范基地，开展科学技术扶贫，培养农民科技人才，帮助和引导农民依靠科学技术发展农村经济。
单字义务词与主语或事项与履行记录
-/
def check_07071f8c04c6_13 : Rule :=
  ⟨"科协及所属学会", .subject, "应加强农村科学技术普及工作，以推广实用技术为重点，建立农村科学技术普及示范基地，开展科学技术扶贫，培养农民科技人才，帮助和引导农民依靠科学技术发展农村经济"⟩
theorem rule_07071f8c04c6_13 (e : Evidence) :
    review check_07071f8c04c6_13 e = .supports ↔ e.scope check_07071f8c04c6_13.lead = .yes ∧
      e.subject check_07071f8c04c6_13.lead = .yes ∧ frameMatches check_07071f8c04c6_13 e = .yes ∧ e.excepted = .no ∧
      found check_07071f8c04c6_13 e true = true ∧ found check_07071f8c04c6_13 e false = false :=
  support_iff check_07071f8c04c6_13 e
example : tests check_07071f8c04c6_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第二十条（节选）　各级科协的行政、事业、基本建设经费应列入同级人民政府财政预算和基本建设计划。
单字义务词与主语或事项与履行记录
-/
def check_07071f8c04c6_20 : Rule :=
  ⟨"各级科协的行政、事业、基本建设经费", .subject, "应列入同级人民政府财政预算和基本建设计划"⟩
theorem rule_07071f8c04c6_20 (e : Evidence) :
    review check_07071f8c04c6_20 e = .supports ↔ e.scope check_07071f8c04c6_20.lead = .yes ∧
      e.subject check_07071f8c04c6_20.lead = .yes ∧ frameMatches check_07071f8c04c6_20 e = .yes ∧ e.excepted = .no ∧
      found check_07071f8c04c6_20 e true = true ∧ found check_07071f8c04c6_20 e false = false :=
  support_iff check_07071f8c04c6_20 e
example : tests check_07071f8c04c6_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第三条（节选）　使用计量单位，制造计量器具，均须采用国家法定计量单位。
单字义务词与主语或事项与履行记录
-/
def check_e2127be64680_3 : Rule :=
  ⟨"使用计量单位，制造计量器具，均", .subject, "须采用国家法定计量单位"⟩
theorem rule_e2127be64680_3 (e : Evidence) :
    review check_e2127be64680_3 e = .supports ↔ e.scope check_e2127be64680_3.lead = .yes ∧
      e.subject check_e2127be64680_3.lead = .yes ∧ frameMatches check_e2127be64680_3 e = .yes ∧ e.excepted = .no ∧
      found check_e2127be64680_3 e true = true ∧ found check_e2127be64680_3 e false = false :=
  support_iff check_e2127be64680_3 e
example : tests check_e2127be64680_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第二条（节选）　本省行政区域内的一切单位和个人均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_b45f786b6136_2 : Rule :=
  ⟨"本省行政区域内的一切单位和个人均", .subject, "应遵守本条例"⟩
theorem rule_b45f786b6136_2 (e : Evidence) :
    review check_b45f786b6136_2 e = .supports ↔ e.scope check_b45f786b6136_2.lead = .yes ∧
      e.subject check_b45f786b6136_2.lead = .yes ∧ frameMatches check_b45f786b6136_2 e = .yes ∧ e.excepted = .no ∧
      found check_b45f786b6136_2 e true = true ∧ found check_b45f786b6136_2 e false = false :=
  support_iff check_b45f786b6136_2 e
example : tests check_b45f786b6136_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第十二条（节选）　被监督检查单位应提供方便。
单字义务词与主语或事项与履行记录
-/
def check_b45f786b6136_12 : Rule :=
  ⟨"被监督检查单位", .subject, "应提供方便"⟩
theorem rule_b45f786b6136_12 (e : Evidence) :
    review check_b45f786b6136_12 e = .supports ↔ e.scope check_b45f786b6136_12.lead = .yes ∧
      e.subject check_b45f786b6136_12.lead = .yes ∧ frameMatches check_b45f786b6136_12 e = .yes ∧ e.excepted = .no ∧
      found check_b45f786b6136_12 e true = true ∧ found check_b45f786b6136_12 e false = false :=
  support_iff check_b45f786b6136_12 e
example : tests check_b45f786b6136_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第二十五条（节选）　新建、扩建、改建的重大工程，应根据本地的地震安全需要设置强震观测仪器，所需资金列入工程项目预算。
单字义务词与主语或事项与履行记录
-/
def check_b45f786b6136_25 : Rule :=
  ⟨"新建、扩建、改建的重大工程，", .subject, "应根据本地的地震安全需要设置强震观测仪器，所需资金列入工程项目预算"⟩
theorem rule_b45f786b6136_25 (e : Evidence) :
    review check_b45f786b6136_25 e = .supports ↔ e.scope check_b45f786b6136_25.lead = .yes ∧
      e.subject check_b45f786b6136_25.lead = .yes ∧ frameMatches check_b45f786b6136_25 e = .yes ∧ e.excepted = .no ∧
      found check_b45f786b6136_25 e true = true ∧ found check_b45f786b6136_25 e false = false :=
  support_iff check_b45f786b6136_25 e
example : tests check_b45f786b6136_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第二十九条（节选）　编制城市规划应考虑地裂缝影响。
单字义务词与主语或事项与履行记录
-/
def check_b45f786b6136_29 : Rule :=
  ⟨"编制城市规划", .subject, "应考虑地裂缝影响"⟩
theorem rule_b45f786b6136_29 (e : Evidence) :
    review check_b45f786b6136_29 e = .supports ↔ e.scope check_b45f786b6136_29.lead = .yes ∧
      e.subject check_b45f786b6136_29.lead = .yes ∧ frameMatches check_b45f786b6136_29 e = .yes ∧ e.excepted = .no ∧
      found check_b45f786b6136_29 e true = true ∧ found check_b45f786b6136_29 e false = false :=
  support_iff check_b45f786b6136_29 e
example : tests check_b45f786b6136_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第三十条（节选）　县级以上人民政府应组织规划、建设、地震、消防、人防等部门确定避难场所，在人员集中的场所设置紧急疏散通道。
单字义务词与主语或事项与履行记录
-/
def check_b45f786b6136_30 : Rule :=
  ⟨"县级以上人民政府", .subject, "应组织规划、建设、地震、消防、人防等部门确定避难场所，在人员集中的场所设置紧急疏散通道"⟩
theorem rule_b45f786b6136_30 (e : Evidence) :
    review check_b45f786b6136_30 e = .supports ↔ e.scope check_b45f786b6136_30.lead = .yes ∧
      e.subject check_b45f786b6136_30.lead = .yes ∧ frameMatches check_b45f786b6136_30 e = .yes ∧ e.excepted = .no ∧
      found check_b45f786b6136_30 e true = true ∧ found check_b45f786b6136_30 e false = false :=
  support_iff check_b45f786b6136_30 e
example : tests check_b45f786b6136_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第三十三条（节选）　一百万以上人口的城市，其破坏性地震应急预案应报国务院地震行政主管部门备案。
单字义务词与主语或事项与履行记录
-/
def check_b45f786b6136_33 : Rule :=
  ⟨"一百万以上人口的城市，其破坏性地震应急预案", .subject, "应报国务院地震行政主管部门备案"⟩
theorem rule_b45f786b6136_33 (e : Evidence) :
    review check_b45f786b6136_33 e = .supports ↔ e.scope check_b45f786b6136_33.lead = .yes ∧
      e.subject check_b45f786b6136_33.lead = .yes ∧ frameMatches check_b45f786b6136_33 e = .yes ∧ e.excepted = .no ∧
      found check_b45f786b6136_33 e true = true ∧ found check_b45f786b6136_33 e false = false :=
  support_iff check_b45f786b6136_33 e
example : tests check_b45f786b6136_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第三十四条（节选）　拟订破坏性地震应急预案的单位应根据震情的变化和实施中发现的问题，对破坏性地震应急预案及时进行修订；
单字义务词与主语或事项与履行记录
-/
def check_b45f786b6136_34 : Rule :=
  ⟨"拟订破坏性地震应急预案的单位", .subject, "应根据震情的变化和实施中发现的问题，对破坏性地震应急预案及时进行修订"⟩
theorem rule_b45f786b6136_34 (e : Evidence) :
    review check_b45f786b6136_34 e = .supports ↔ e.scope check_b45f786b6136_34.lead = .yes ∧
      e.subject check_b45f786b6136_34.lead = .yes ∧ frameMatches check_b45f786b6136_34 e = .yes ∧ e.excepted = .no ∧
      found check_b45f786b6136_34 e true = true ∧ found check_b45f786b6136_34 e false = false :=
  support_iff check_b45f786b6136_34 e
example : tests check_b45f786b6136_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第三十五条（节选）　地震紧急救援队应组织救援演练。
单字义务词与主语或事项与履行记录
-/
def check_b45f786b6136_35 : Rule :=
  ⟨"地震紧急救援队", .subject, "应组织救援演练"⟩
theorem rule_b45f786b6136_35 (e : Evidence) :
    review check_b45f786b6136_35 e = .supports ↔ e.scope check_b45f786b6136_35.lead = .yes ∧
      e.subject check_b45f786b6136_35.lead = .yes ∧ frameMatches check_b45f786b6136_35 e = .yes ∧ e.excepted = .no ∧
      found check_b45f786b6136_35 e true = true ∧ found check_b45f786b6136_35 e false = false :=
  support_iff check_b45f786b6136_35 e
example : tests check_b45f786b6136_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第三十七条（节选）　破坏性地震发生后，省地震工作主管部门应及时将震情、地震趋势判断意见和灾情报告省人民政府和国务院地震行政主管部门。
单字义务词与办理场合与履行记录
-/
def check_b45f786b6136_37 : Rule :=
  ⟨"破坏性地震发生后，省地震工作主管部门", .event, "应及时将震情、地震趋势判断意见和灾情报告省人民政府和国务院地震行政主管部门"⟩
theorem rule_b45f786b6136_37 (e : Evidence) :
    review check_b45f786b6136_37 e = .supports ↔ e.scope check_b45f786b6136_37.lead = .yes ∧
      e.subject check_b45f786b6136_37.lead = .yes ∧ frameMatches check_b45f786b6136_37 e = .yes ∧ e.excepted = .no ∧
      found check_b45f786b6136_37 e true = true ∧ found check_b45f786b6136_37 e false = false :=
  support_iff check_b45f786b6136_37 e
example : tests check_b45f786b6136_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
