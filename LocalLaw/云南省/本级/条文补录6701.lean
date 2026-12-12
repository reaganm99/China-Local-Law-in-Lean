import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第十条（节选）　自贸试验区应当建立健全涵盖贸易、投资、资金流动、交通运输、人员往来自由便利、数据安全有序流动、生态环境、公共卫生、安全生产等风险防控、监测预警和处置机制，
同一记录办理事项核对
-/
def check_91637a509686_10 : Rule :=
  ⟨"自贸试验区应当", false, .actBuildAndImprove, "涵盖贸易、投资、资金流动、交通运输、人员往来自由便利、数据安全有序流动、生态环境、公共卫生、安全生产等风险防控、监测预警和处置机制"⟩
theorem rule_91637a509686_10 (e : Evidence) :
    review check_91637a509686_10 e = .matched ↔ backed check_91637a509686_10 e :=
  matched_iff check_91637a509686_10 e
example : tests check_91637a509686_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第二十一条（节选）　自贸试验区应当落实统计调查制度，
同一记录办理事项核对
-/
def check_91637a509686_21 : Rule :=
  ⟨"自贸试验区应当", false, .actImplement, "统计调查制度"⟩
theorem rule_91637a509686_21 (e : Evidence) :
    review check_91637a509686_21 e = .matched ↔ backed check_91637a509686_21 e :=
  matched_iff check_91637a509686_21 e
example : tests check_91637a509686_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第四条（节选）　各代表团应当配备工作人员为代表提出议案做好服务。
同一记录办理事项核对
-/
def check_e9109e2158a0_4 : Rule :=
  ⟨"各代表团应当", false, .actEquip, "工作人员为代表提出议案做好服务"⟩
theorem rule_e9109e2158a0_4 (e : Evidence) :
    review check_e9109e2158a0_4 e = .matched ↔ backed check_e9109e2158a0_4 e :=
  matched_iff check_e9109e2158a0_4 e
example : tests check_e9109e2158a0_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd02c81bca
原文节选
第四条（节选）　设定罚款应当遵循过罚相当原则，
同一记录办理事项核对
-/
def check_4a905e253c3d_4 : Rule :=
  ⟨"设定罚款应当", false, .actFollow, "过罚相当原则"⟩
theorem rule_4a905e253c3d_4 (e : Evidence) :
    review check_4a905e253c3d_4 e = .matched ↔ backed check_4a905e253c3d_4 e :=
  matched_iff check_4a905e253c3d_4 e
example : tests check_4a905e253c3d_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第二十条（节选）　对列入常务委员会会议议程的议案，提议案的机关、有关的专门委员会、常务委员会有关机构应当提供有关的资料。
同一记录办理事项核对
-/
def check_3160e2171dd0_20 : Rule :=
  ⟨"对列入常务委员会会议议程的议案，提议案的机关、有关的专门委员会、常务委员会有关机构应当", false, .actSupply, "有关的资料"⟩
theorem rule_3160e2171dd0_20 (e : Evidence) :
    review check_3160e2171dd0_20 e = .matched ↔ backed check_3160e2171dd0_20 e :=
  matched_iff check_3160e2171dd0_20 e
example : tests check_3160e2171dd0_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第十二条（节选）　女职工200人以上的企业工会，应当配备专职女职工工作人员。
同一记录办理事项核对
-/
def check_7f8c9d6542a0_12 : Rule :=
  ⟨"女职工200人以上的企业工会，应当", false, .actEquip, "专职女职工工作人员"⟩
theorem rule_7f8c9d6542a0_12 (e : Evidence) :
    review check_7f8c9d6542a0_12 e = .matched ↔ backed check_7f8c9d6542a0_12 e :=
  matched_iff check_7f8c9d6542a0_12 e
example : tests check_7f8c9d6542a0_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第五条（节选）　工资集体协商应当遵循合法、公平、公正、平等、协商一致的原则，
同一记录办理事项核对
-/
def check_0cffaca70271_5 : Rule :=
  ⟨"工资集体协商应当", false, .actFollow, "合法、公平、公正、平等、协商一致的原则"⟩
theorem rule_0cffaca70271_5 (e : Evidence) :
    review check_0cffaca70271_5 e = .matched ↔ backed check_0cffaca70271_5 e :=
  matched_iff check_0cffaca70271_5 e
example : tests check_0cffaca70271_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第六十三条（节选）　各级人民政府及其有关部门应当完善各级领导干部挂钩联系企业工作制度、招商引资工作机制和投资建设重大项目全程服务保障工作机制，
同一记录办理事项核对
-/
def check_dbcf27b4b922_63 : Rule :=
  ⟨"各级人民政府及其有关部门应当", false, .actImprove, "各级领导干部挂钩联系企业工作制度、招商引资工作机制和投资建设重大项目全程服务保障工作机制"⟩
theorem rule_dbcf27b4b922_63 (e : Evidence) :
    review check_dbcf27b4b922_63 e = .matched ↔ backed check_dbcf27b4b922_63 e :=
  matched_iff check_dbcf27b4b922_63 e
example : tests check_dbcf27b4b922_63 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第二十六条（节选）　研发机构、高等院校、国有企业应当建立有利于科技成果转化的制度，
同一记录办理事项核对
-/
def check_063ba18f75c9_26 : Rule :=
  ⟨"研发机构、高等院校、国有企业应当", false, .actBuild, "有利于科技成果转化的制度"⟩
theorem rule_063ba18f75c9_26 (e : Evidence) :
    review check_063ba18f75c9_26 e = .matched ↔ backed check_063ba18f75c9_26 e :=
  matched_iff check_063ba18f75c9_26 e
example : tests check_063ba18f75c9_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第九条（节选）　有条件的居民委员会、村民委员会应当建立晨、晚练点。
同一记录办理事项核对
-/
def check_f94b97ff836f_9 : Rule :=
  ⟨"有条件的居民委员会、村民委员会应当", false, .actBuild, "晨、晚练点"⟩
theorem rule_f94b97ff836f_9 (e : Evidence) :
    review check_f94b97ff836f_9 e = .matched ↔ backed check_f94b97ff836f_9 e :=
  matched_iff check_f94b97ff836f_9 e
example : tests check_f94b97ff836f_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第三十二条（节选）　政府设立的公共图书馆应当设置少年儿童阅览区域，
同一记录办理事项核对
-/
def check_3da02191aee0_32 : Rule :=
  ⟨"政府设立的公共图书馆应当", false, .actSetUp, "少年儿童阅览区域"⟩
theorem rule_3da02191aee0_32 (e : Evidence) :
    review check_3da02191aee0_32 e = .matched ↔ backed check_3da02191aee0_32 e :=
  matched_iff check_3da02191aee0_32 e
example : tests check_3da02191aee0_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第十七条（节选）　公众在使用公共文化设施时，应当遵守公共秩序，
同一记录办理事项核对
-/
def check_e2cb45fe740c_17 : Rule :=
  ⟨"公众在使用公共文化设施时，应当", false, .actObserve, "公共秩序"⟩
theorem rule_e2cb45fe740c_17 (e : Evidence) :
    review check_e2cb45fe740c_17 e = .matched ↔ backed check_e2cb45fe740c_17 e :=
  matched_iff check_e2cb45fe740c_17 e
example : tests check_e2cb45fe740c_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第十一条（节选）　公路路政管理执法专用车辆应当设置统一的标志和示警灯，
同一记录办理事项核对
-/
def check_cf49fd4f3a54_11 : Rule :=
  ⟨"公路路政管理执法专用车辆应当", false, .actSetUp, "统一的标志和示警灯"⟩
theorem rule_cf49fd4f3a54_11 (e : Evidence) :
    review check_cf49fd4f3a54_11 e = .matched ↔ backed check_cf49fd4f3a54_11 e :=
  matched_iff check_cf49fd4f3a54_11 e
example : tests check_cf49fd4f3a54_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第三条（节选）　农村公路的发展应当遵循全面规划、合理布局、确保质量、保障畅通、保护环境，
同一记录办理事项核对
-/
def check_d68e3d3cfcfe_3 : Rule :=
  ⟨"农村公路的发展应当", false, .actFollow, "全面规划、合理布局、确保质量、保障畅通、保护环境"⟩
theorem rule_d68e3d3cfcfe_3 (e : Evidence) :
    review check_d68e3d3cfcfe_3 e = .matched ↔ backed check_d68e3d3cfcfe_3 e :=
  matched_iff check_d68e3d3cfcfe_3 e
example : tests check_d68e3d3cfcfe_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第二十五条（节选）　当事人对行政处罚决定不服的，可以申请行政复议，
同一记录可选事项核对
-/
def check_7d44156e580f_25 : Rule :=
  ⟨"当事人对行政处罚决定不服的，可以", true, .actApplyFor, "行政复议"⟩
theorem rule_7d44156e580f_25 (e : Evidence) :
    review check_7d44156e580f_25 e = .matched ↔ backed check_7d44156e580f_25 e :=
  matched_iff check_7d44156e580f_25 e
example : tests check_7d44156e580f_25 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第七条（节选）　企业和其他生产经营者应当遵守生态文明建设法律、法规，
同一记录办理事项核对
-/
def check_289c28b8adbc_7 : Rule :=
  ⟨"企业和其他生产经营者应当", false, .actObserve, "生态文明建设法律、法规"⟩
theorem rule_289c28b8adbc_7 (e : Evidence) :
    review check_289c28b8adbc_7 e = .matched ↔ backed check_289c28b8adbc_7 e :=
  matched_iff check_289c28b8adbc_7 e
example : tests check_289c28b8adbc_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第六条（节选）　相关行业协会商会应当健全行业管理规范，
同一记录办理事项核对
-/
def check_0d599cdc0152_6 : Rule :=
  ⟨"相关行业协会商会应当", false, .actStrengthen, "行业管理规范"⟩
theorem rule_0d599cdc0152_6 (e : Evidence) :
    review check_0d599cdc0152_6 e = .matched ↔ backed check_0d599cdc0152_6 e :=
  matched_iff check_0d599cdc0152_6 e
example : tests check_0d599cdc0152_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第十九条（节选）　从事有色金属矿采选、有色金属冶炼、铅蓄电池制造、制革、化学原料和化学制品制造、电镀等行业的企业事业单位和其他生产经营者，应当执行重金属污染物排放标准要求和总量控制制度，
同一记录办理事项核对
-/
def check_ab2f3d2a2ddd_19 : Rule :=
  ⟨"从事有色金属矿采选、有色金属冶炼、铅蓄电池制造、制革、化学原料和化学制品制造、电镀等行业的企业事业单位和其他生产经营者，应当", false, .actExecute, "重金属污染物排放标准要求和总量控制制度"⟩
theorem rule_ab2f3d2a2ddd_19 (e : Evidence) :
    review check_ab2f3d2a2ddd_19 e = .matched ↔ backed check_ab2f3d2a2ddd_19 e :=
  matched_iff check_ab2f3d2a2ddd_19 e
example : tests check_ab2f3d2a2ddd_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第九条（节选）　经勘查的热田或者单热井、温泉，勘查单位必须编制地热水资源勘查报告，
同一记录办理事项核对
-/
def check_edc736bcaab6_9 : Rule :=
  ⟨"经勘查的热田或者单热井、温泉，勘查单位必须", false, .actPrepare, "地热水资源勘查报告"⟩
theorem rule_edc736bcaab6_9 (e : Evidence) :
    review check_edc736bcaab6_9 e = .matched ↔ backed check_edc736bcaab6_9 e :=
  matched_iff check_edc736bcaab6_9 e
example : tests check_edc736bcaab6_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第三十二条（节选）　以预购商品房或者正在建造的建筑物抵押的，抵押人应当办理权属预登记，
同一记录办理事项核对
-/
def check_0b2ce50a859b_32 : Rule :=
  ⟨"以预购商品房或者正在建造的建筑物抵押的，抵押人应当", false, .actProcess, "权属预登记"⟩
theorem rule_0b2ce50a859b_32 (e : Evidence) :
    review check_0b2ce50a859b_32 e = .matched ↔ backed check_0b2ce50a859b_32 e :=
  matched_iff check_0b2ce50a859b_32 e
example : tests check_0b2ce50a859b_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第六条（节选）　少数民族聚居的街道的办事处，应当配备相应的民族工作干部；
同一记录办理事项核对
-/
def check_68a1d5296313_6 : Rule :=
  ⟨"少数民族聚居的街道的办事处，应当", false, .actEquip, "相应的民族工作干部"⟩
theorem rule_68a1d5296313_6 (e : Evidence) :
    review check_68a1d5296313_6 e = .matched ↔ backed check_68a1d5296313_6 e :=
  matched_iff check_68a1d5296313_6 e
example : tests check_68a1d5296313_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第四条（节选）　学前教育应当遵循学龄前儿童的年龄特点和身心发展规律，
同一记录办理事项核对
-/
def check_f8a63c1ff232_4 : Rule :=
  ⟨"学前教育应当", false, .actFollow, "学龄前儿童的年龄特点和身心发展规律"⟩
theorem rule_f8a63c1ff232_4 (e : Evidence) :
    review check_f8a63c1ff232_4 e = .matched ↔ backed check_f8a63c1ff232_4 e :=
  matched_iff check_f8a63c1ff232_4 e
example : tests check_f8a63c1ff232_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第三十七条（节选）　学前教育机构平均每班应当配备两名以上幼儿教师和一名以上保育员。
同一记录办理事项核对
-/
def check_f8a63c1ff232_37 : Rule :=
  ⟨"学前教育机构平均每班应当", false, .actEquip, "两名以上幼儿教师和一名以上保育员"⟩
theorem rule_f8a63c1ff232_37 (e : Evidence) :
    review check_f8a63c1ff232_37 e = .matched ↔ backed check_f8a63c1ff232_37 e :=
  matched_iff check_f8a63c1ff232_37 e
example : tests check_f8a63c1ff232_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第四十一条（节选）　外国组织和个人在本省行政区域内进行宗教活动，应当遵守中国的法律、法规和规章的有关规定，
同一记录办理事项核对
-/
def check_e4e4c62831a2_41 : Rule :=
  ⟨"外国组织和个人在本省行政区域内进行宗教活动，应当", false, .actObserve, "中国的法律、法规和规章的有关规定"⟩
theorem rule_e4e4c62831a2_41 (e : Evidence) :
    review check_e4e4c62831a2_41 e = .matched ↔ backed check_e4e4c62831a2_41 e :=
  matched_iff check_e4e4c62831a2_41 e
example : tests check_e4e4c62831a2_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第七条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_45c62a798ac7_7 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_45c62a798ac7_7 (e : Evidence) :
    review check_45c62a798ac7_7 e = .matched ↔ backed check_45c62a798ac7_7 e :=
  matched_iff check_45c62a798ac7_7 e
example : tests check_45c62a798ac7_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第四十四条（节选）　常务委员会应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_3bc990566fe4_44 : Rule :=
  ⟨"常务委员会应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_3bc990566fe4_44 (e : Evidence) :
    review check_3bc990566fe4_44 e = .matched ↔ backed check_3bc990566fe4_44 e :=
  matched_iff check_3bc990566fe4_44 e
example : tests check_3bc990566fe4_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第六十七条（节选）　必要时，有关机关应当提供相关材料。
同一记录办理事项核对
-/
def check_3bc990566fe4_67 : Rule :=
  ⟨"必要时，有关机关应当", false, .actSupply, "相关材料"⟩
theorem rule_3bc990566fe4_67 (e : Evidence) :
    review check_3bc990566fe4_67 e = .matched ↔ backed check_3bc990566fe4_67 e :=
  matched_iff check_3bc990566fe4_67 e
example : tests check_3bc990566fe4_67 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第十九条（节选）　居民委员会应当开展多种形式的便民利民的社区服务活动，
同一记录办理事项核对
-/
def check_ec663dc1983d_19 : Rule :=
  ⟨"居民委员会应当", false, .actCarryOut, "多种形式的便民利民的社区服务活动"⟩
theorem rule_ec663dc1983d_19 (e : Evidence) :
    review check_ec663dc1983d_19 e = .matched ↔ backed check_ec663dc1983d_19 e :=
  matched_iff check_ec663dc1983d_19 e
example : tests check_ec663dc1983d_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第十七条（节选）　被拆迁人应当配合支持。
同一记录办理事项核对
-/
def check_e50a3e8d0d6a_17 : Rule :=
  ⟨"被拆迁人应当", false, .actAssist, "支持"⟩
theorem rule_e50a3e8d0d6a_17 (e : Evidence) :
    review check_e50a3e8d0d6a_17 e = .matched ↔ backed check_e50a3e8d0d6a_17 e :=
  matched_iff check_e50a3e8d0d6a_17 e
example : tests check_e50a3e8d0d6a_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第六条（节选）　教师应当履行《教师法》规定的义务，
同一记录办理事项核对
-/
def check_de55a09ceed6_6 : Rule :=
  ⟨"教师应当", false, .actFulfill, "《教师法》规定的义务"⟩
theorem rule_de55a09ceed6_6 (e : Evidence) :
    review check_de55a09ceed6_6 e = .matched ↔ backed check_de55a09ceed6_6 e :=
  matched_iff check_de55a09ceed6_6 e
example : tests check_de55a09ceed6_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第六条（节选）　各级人民政府对村民委员会协助政府开展工作应当提供必要的条件；
同一记录办理事项核对
-/
def check_338b9f9fd12f_6 : Rule :=
  ⟨"各级人民政府对村民委员会协助政府开展工作应当", false, .actSupply, "必要的条件"⟩
theorem rule_338b9f9fd12f_6 (e : Evidence) :
    review check_338b9f9fd12f_6 e = .matched ↔ backed check_338b9f9fd12f_6 e :=
  matched_iff check_338b9f9fd12f_6 e
example : tests check_338b9f9fd12f_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第四十条（节选）　抗震加固工程应当执行基本建设程序，
同一记录办理事项核对
-/
def check_6f45621a6835_40 : Rule :=
  ⟨"抗震加固工程应当", false, .actExecute, "基本建设程序"⟩
theorem rule_6f45621a6835_40 (e : Evidence) :
    review check_6f45621a6835_40 e = .matched ↔ backed check_6f45621a6835_40 e :=
  matched_iff check_6f45621a6835_40 e
example : tests check_6f45621a6835_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第三十条（节选）　建设监理单位应当配备足够的合格监理人员，
同一记录办理事项核对
-/
def check_4b13c7f8c6f2_30 : Rule :=
  ⟨"建设监理单位应当", false, .actEquip, "足够的合格监理人员"⟩
theorem rule_4b13c7f8c6f2_30 (e : Evidence) :
    review check_4b13c7f8c6f2_30 e = .matched ↔ backed check_4b13c7f8c6f2_30 e :=
  matched_iff check_4b13c7f8c6f2_30 e
example : tests check_4b13c7f8c6f2_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第四条（节选）　从事技术贸易应当遵循自愿平等、互利有偿、诚实信用的原则，
同一记录办理事项核对
-/
def check_082ac1a05497_4 : Rule :=
  ⟨"从事技术贸易应当", false, .actFollow, "自愿平等、互利有偿、诚实信用的原则"⟩
theorem rule_082ac1a05497_4 (e : Evidence) :
    review check_082ac1a05497_4 e = .matched ↔ backed check_082ac1a05497_4 e :=
  matched_iff check_082ac1a05497_4 e
example : tests check_082ac1a05497_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第二十五条（节选）　抚仙湖流域内的项目建设应当执行生态环境影响评价制度，
同一记录办理事项核对
-/
def check_825220ef7a38_25 : Rule :=
  ⟨"抚仙湖流域内的项目建设应当", false, .actExecute, "生态环境影响评价制度"⟩
theorem rule_825220ef7a38_25 (e : Evidence) :
    review check_825220ef7a38_25 e = .matched ↔ backed check_825220ef7a38_25 e :=
  matched_iff check_825220ef7a38_25 e
example : tests check_825220ef7a38_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第二十三条（节选）　开发旅游资源和建设旅游设施，应当遵守有关环境和资源保护的法律、法规，
同一记录办理事项核对
-/
def check_2b4b74dd4243_23 : Rule :=
  ⟨"开发旅游资源和建设旅游设施，应当", false, .actObserve, "有关环境和资源保护的法律、法规"⟩
theorem rule_2b4b74dd4243_23 (e : Evidence) :
    review check_2b4b74dd4243_23 e = .matched ↔ backed check_2b4b74dd4243_23 e :=
  matched_iff check_2b4b74dd4243_23 e
example : tests check_2b4b74dd4243_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第二十五条（节选）　星云湖流域内项目建设应当执行生态环境影响评价制度，
同一记录办理事项核对
-/
def check_ca9129c41251_25 : Rule :=
  ⟨"星云湖流域内项目建设应当", false, .actExecute, "生态环境影响评价制度"⟩
theorem rule_ca9129c41251_25 (e : Evidence) :
    review check_ca9129c41251_25 e = .matched ↔ backed check_ca9129c41251_25 e :=
  matched_iff check_ca9129c41251_25 e
example : tests check_ca9129c41251_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第十四条（节选）　社会团体和个人开展黑颈鹤及其栖息地的保护工作，应当接受保护区管理机构的管理。
同一记录办理事项核对
-/
def check_073a43434952_14 : Rule :=
  ⟨"社会团体和个人开展黑颈鹤及其栖息地的保护工作，应当", false, .actUndergo, "保护区管理机构的管理"⟩
theorem rule_073a43434952_14 (e : Evidence) :
    review check_073a43434952_14 e = .matched ↔ backed check_073a43434952_14 e :=
  matched_iff check_073a43434952_14 e
example : tests check_073a43434952_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第十七条（节选）　在此区域内，应当建立垃圾无害化处置和污水处理设施，
同一记录办理事项核对
-/
def check_bd7f344690f6_17 : Rule :=
  ⟨"在此区域内，应当", false, .actBuild, "垃圾无害化处置和污水处理设施"⟩
theorem rule_bd7f344690f6_17 (e : Evidence) :
    review check_bd7f344690f6_17 e = .matched ↔ backed check_bd7f344690f6_17 e :=
  matched_iff check_bd7f344690f6_17 e
example : tests check_bd7f344690f6_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第三条（节选）　城市管理应当遵循以人为本、科学规划、绿色发展、服务优先、公众参与、社会监督的原则。
同一记录办理事项核对
-/
def check_9374027db797_3 : Rule :=
  ⟨"城市管理应当", false, .actFollow, "以人为本、科学规划、绿色发展、服务优先、公众参与、社会监督的原则"⟩
theorem rule_9374027db797_3 (e : Evidence) :
    review check_9374027db797_3 e = .matched ↔ backed check_9374027db797_3 e :=
  matched_iff check_9374027db797_3 e
example : tests check_9374027db797_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第六条（节选）　城市管理中涉及公民、法人及其他组织权益的重大问题，县级以上人民政府及其有关部门应当采取听证会、座谈会、登报、网络发布等形式听取意见，
同一记录办理事项核对
-/
def check_1b5e79f708cb_6 : Rule :=
  ⟨"城市管理中涉及公民、法人及其他组织权益的重大问题，县级以上人民政府及其有关部门应当", false, .actTake, "听证会、座谈会、登报、网络发布等形式听取意见"⟩
theorem rule_1b5e79f708cb_6 (e : Evidence) :
    review check_1b5e79f708cb_6 e = .matched ↔ backed check_1b5e79f708cb_6 e :=
  matched_iff check_1b5e79f708cb_6 e
example : tests check_1b5e79f708cb_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第十一条（节选）　建设单位在工程开工前应当办理施工许可证，
同一记录办理事项核对
-/
def check_1b5e79f708cb_11 : Rule :=
  ⟨"建设单位在工程开工前应当", false, .actProcess, "施工许可证"⟩
theorem rule_1b5e79f708cb_11 (e : Evidence) :
    review check_1b5e79f708cb_11 e = .matched ↔ backed check_1b5e79f708cb_11 e :=
  matched_iff check_1b5e79f708cb_11 e
example : tests check_1b5e79f708cb_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第二十二条（节选）　从事市容和环境卫生作业，应当遵循作业规范，
同一记录办理事项核对
-/
def check_1b5e79f708cb_22 : Rule :=
  ⟨"从事市容和环境卫生作业，应当", false, .actFollow, "作业规范"⟩
theorem rule_1b5e79f708cb_22 (e : Evidence) :
    review check_1b5e79f708cb_22 e = .matched ↔ backed check_1b5e79f708cb_22 e :=
  matched_iff check_1b5e79f708cb_22 e
example : tests check_1b5e79f708cb_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第二十二条（节选）　选举大会会场和投票站应当设立秘密写票处。
同一记录办理事项核对
-/
def check_b17795a7fa49_22 : Rule :=
  ⟨"选举大会会场和投票站应当", false, .actCreate, "秘密写票处"⟩
theorem rule_b17795a7fa49_22 (e : Evidence) :
    review check_b17795a7fa49_22 e = .matched ↔ backed check_b17795a7fa49_22 e :=
  matched_iff check_b17795a7fa49_22 e
example : tests check_b17795a7fa49_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第二十六条（节选）　林地使用权流转应当遵循公开、自愿、平等、等价有偿的原则，
同一记录办理事项核对
-/
def check_728fa0ad8392_26 : Rule :=
  ⟨"林地使用权流转应当", false, .actFollow, "公开、自愿、平等、等价有偿的原则"⟩
theorem rule_728fa0ad8392_26 (e : Evidence) :
    review check_728fa0ad8392_26 e = .matched ↔ backed check_728fa0ad8392_26 e :=
  matched_iff check_728fa0ad8392_26 e
example : tests check_728fa0ad8392_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第三十八条（节选）　国家档案馆应当设置政府信息查阅场所，
同一记录办理事项核对
-/
def check_771023c484ae_38 : Rule :=
  ⟨"国家档案馆应当", false, .actSetUp, "政府信息查阅场所"⟩
theorem rule_771023c484ae_38 (e : Evidence) :
    review check_771023c484ae_38 e = .matched ↔ backed check_771023c484ae_38 e :=
  matched_iff check_771023c484ae_38 e
example : tests check_771023c484ae_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第二十六条（节选）　有国有资产参与的，还应当接受国有资产管理部门和审批机关的监督。
同一记录办理事项核对
-/
def check_3235798723b2_26 : Rule :=
  ⟨"有国有资产参与的，还应当", false, .actUndergo, "国有资产管理部门和审批机关的监督"⟩
theorem rule_3235798723b2_26 (e : Evidence) :
    review check_3235798723b2_26 e = .matched ↔ backed check_3235798723b2_26 e :=
  matched_iff check_3235798723b2_26 e
example : tests check_3235798723b2_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第五十六条（节选）　昆明市人民政府、有关县级人民政府应当建立滇池流域山水林田湖草沙一体化保护和系统治理协同推进工作机制，
同一记录办理事项核对
-/
def check_d6c95ee6fdca_56 : Rule :=
  ⟨"昆明市人民政府、有关县级人民政府应当", false, .actBuild, "滇池流域山水林田湖草沙一体化保护和系统治理协同推进工作机制"⟩
theorem rule_d6c95ee6fdca_56 (e : Evidence) :
    review check_d6c95ee6fdca_56 e = .matched ↔ backed check_d6c95ee6fdca_56 e :=
  matched_iff check_d6c95ee6fdca_56 e
example : tests check_d6c95ee6fdca_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第二十三条（节选）　需要停办或者闭坑的矿山企业，必须完成土地复垦和环境治理工作，
同一记录办理事项核对
-/
def check_6f9021159113_23 : Rule :=
  ⟨"需要停办或者闭坑的矿山企业，必须", false, .actComplete, "土地复垦和环境治理工作"⟩
theorem rule_6f9021159113_23 (e : Evidence) :
    review check_6f9021159113_23 e = .matched ↔ backed check_6f9021159113_23 e :=
  matched_iff check_6f9021159113_23 e
example : tests check_6f9021159113_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第二十二条（节选）　社会科学普及教育基地应当采取有效措施示范、带动普及社会科学知识。
同一记录办理事项核对
-/
def check_60ebaf5d7016_22 : Rule :=
  ⟨"社会科学普及教育基地应当", false, .actTake, "有效措施示范、带动普及社会科学知识"⟩
theorem rule_60ebaf5d7016_22 (e : Evidence) :
    review check_60ebaf5d7016_22 e = .matched ↔ backed check_60ebaf5d7016_22 e :=
  matched_iff check_60ebaf5d7016_22 e
example : tests check_60ebaf5d7016_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第二十九条（节选）　科学技术人员应当遵守学术规范，
同一记录办理事项核对
-/
def check_44be6c3b5df0_29 : Rule :=
  ⟨"科学技术人员应当", false, .actObserve, "学术规范"⟩
theorem rule_44be6c3b5df0_29 (e : Evidence) :
    review check_44be6c3b5df0_29 e = .matched ↔ backed check_44be6c3b5df0_29 e :=
  matched_iff check_44be6c3b5df0_29 e
example : tests check_44be6c3b5df0_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第二十条（节选）　与生态功能定位不符的开发性、生产性建设活动应当制定方案有序退出。
同一记录办理事项核对
-/
def check_aa0082819e1f_20 : Rule :=
  ⟨"与生态功能定位不符的开发性、生产性建设活动应当", false, .actMake, "方案有序退出"⟩
theorem rule_aa0082819e1f_20 (e : Evidence) :
    review check_aa0082819e1f_20 e = .matched ↔ backed check_aa0082819e1f_20 e :=
  matched_iff check_aa0082819e1f_20 e
example : tests check_aa0082819e1f_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第六条（节选）　广播、电视、报刊、网络等媒体应当开展维护老年人合法权益的宣传。
同一记录办理事项核对
-/
def check_7f478852bd49_6 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "维护老年人合法权益的宣传"⟩
theorem rule_7f478852bd49_6 (e : Evidence) :
    review check_7f478852bd49_6 e = .matched ↔ backed check_7f478852bd49_6 e :=
  matched_iff check_7f478852bd49_6 e
example : tests check_7f478852bd49_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第七条（节选）　赡养人应当履行对老年人经济上供养的义务，
同一记录办理事项核对
-/
def check_7f478852bd49_7 : Rule :=
  ⟨"赡养人应当", false, .actFulfill, "对老年人经济上供养的义务"⟩
theorem rule_7f478852bd49_7 (e : Evidence) :
    review check_7f478852bd49_7 e = .matched ↔ backed check_7f478852bd49_7 e :=
  matched_iff check_7f478852bd49_7 e
example : tests check_7f478852bd49_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第十四条（节选）　行政机关及其行政执法人员应当接受行政执法监督，
同一记录办理事项核对
-/
def check_c082dad216e7_14 : Rule :=
  ⟨"行政机关及其行政执法人员应当", false, .actUndergo, "行政执法监督"⟩
theorem rule_c082dad216e7_14 (e : Evidence) :
    review check_c082dad216e7_14 e = .matched ↔ backed check_c082dad216e7_14 e :=
  matched_iff check_c082dad216e7_14 e
example : tests check_c082dad216e7_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第六条（节选）　各级人民政府和违法建筑处置有关部门、新闻媒体应当开展对城乡规划实施和违法建筑处置工作的宣传，
同一记录办理事项核对
-/
def check_4ed51133e6c5_6 : Rule :=
  ⟨"各级人民政府和违法建筑处置有关部门、新闻媒体应当", false, .actCarryOut, "对城乡规划实施和违法建筑处置工作的宣传"⟩
theorem rule_4ed51133e6c5_6 (e : Evidence) :
    review check_4ed51133e6c5_6 e = .matched ↔ backed check_4ed51133e6c5_6 e :=
  matched_iff check_4ed51133e6c5_6 e
example : tests check_4ed51133e6c5_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第四十四条（节选）　道路运输管理机构应当采取相应措施将停驶车辆所载的客、货及时接驳，
同一记录办理事项核对
-/
def check_6110da471c08_44 : Rule :=
  ⟨"道路运输管理机构应当", false, .actTake, "相应措施将停驶车辆所载的客、货及时接驳"⟩
theorem rule_6110da471c08_44 (e : Evidence) :
    review check_6110da471c08_44 e = .matched ↔ backed check_6110da471c08_44 e :=
  matched_iff check_6110da471c08_44 e
example : tests check_6110da471c08_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第二十九条（节选）　地震重点监视防御区或者位于复杂地质条件区域的大中城市、大型厂矿企业、生命线工程以及新建开发区，应当开展地震小区划工作。
同一记录办理事项核对
-/
def check_d4cbab675a47_29 : Rule :=
  ⟨"地震重点监视防御区或者位于复杂地质条件区域的大中城市、大型厂矿企业、生命线工程以及新建开发区，应当", false, .actCarryOut, "地震小区划工作"⟩
theorem rule_d4cbab675a47_29 (e : Evidence) :
    review check_d4cbab675a47_29 e = .matched ↔ backed check_d4cbab675a47_29 e :=
  matched_iff check_d4cbab675a47_29 e
example : tests check_d4cbab675a47_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第六十八条（节选）　管理机构应当公布阳宗海保护治理投诉举报电话、通信地址，
同一记录办理事项核对
-/
def check_a6c1c93fcfac_68 : Rule :=
  ⟨"管理机构应当", false, .actPublish, "阳宗海保护治理投诉举报电话、通信地址"⟩
theorem rule_a6c1c93fcfac_68 (e : Evidence) :
    review check_a6c1c93fcfac_68 e = .matched ↔ backed check_a6c1c93fcfac_68 e :=
  matched_iff check_a6c1c93fcfac_68 e
example : tests check_a6c1c93fcfac_68 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .matched, .noRecord] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第三十九条（节选）　预算年度终结后，县级以上人民政府财政部门和乡（镇）人民政府应当编制本级决算草案，
同一记录办理事项核对
-/
def check_e7cdf2e70fbc_39 : Rule :=
  ⟨"预算年度终结后，县级以上人民政府财政部门和乡（镇）人民政府应当", false, .actPrepare, "本级决算草案"⟩
theorem rule_e7cdf2e70fbc_39 (e : Evidence) :
    review check_e7cdf2e70fbc_39 e = .matched ↔ backed check_e7cdf2e70fbc_39 e :=
  matched_iff check_e7cdf2e70fbc_39 e
example : tests check_e7cdf2e70fbc_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第四十条（节选）　人民检察院对作出不起诉决定的未成年人，应当开展回访帮教，
同一记录办理事项核对
-/
def check_ad2cf94bfbcd_40 : Rule :=
  ⟨"人民检察院对作出不起诉决定的未成年人，应当", false, .actCarryOut, "回访帮教"⟩
theorem rule_ad2cf94bfbcd_40 (e : Evidence) :
    review check_ad2cf94bfbcd_40 e = .matched ↔ backed check_ad2cf94bfbcd_40 e :=
  matched_iff check_ad2cf94bfbcd_40 e
example : tests check_ad2cf94bfbcd_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
