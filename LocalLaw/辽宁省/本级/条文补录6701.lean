import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第十六条（节选）　乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长出缺，应当召开乡、镇人民代表大会进行补选。
同一记录办理事项核对
-/
def check_645dd113abd4_16 : Rule :=
  ⟨"乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长出缺，应当", false, .actConvene, "乡、镇人民代表大会进行补选"⟩
theorem rule_645dd113abd4_16 (e : Evidence) :
    review check_645dd113abd4_16 e = .matched ↔ backed check_645dd113abd4_16 e :=
  matched_iff check_645dd113abd4_16 e
example : tests check_645dd113abd4_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第十六条（节选）　办理代表建议、批评和意见应当健全制度，
同一记录办理事项核对
-/
def check_e9a340d2d2fb_16 : Rule :=
  ⟨"办理代表建议、批评和意见应当", false, .actStrengthen, "制度"⟩
theorem rule_e9a340d2d2fb_16 (e : Evidence) :
    review check_e9a340d2d2fb_16 e = .matched ↔ backed check_e9a340d2d2fb_16 e :=
  matched_iff check_e9a340d2d2fb_16 e
example : tests check_e9a340d2d2fb_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第二十一条（节选）　对已答复代表予以落实或者纳入工作计划、规划逐步加以落实的，应当建立跟踪落实制度，
同一记录办理事项核对
-/
def check_e9a340d2d2fb_21 : Rule :=
  ⟨"对已答复代表予以落实或者纳入工作计划、规划逐步加以落实的，应当", false, .actBuild, "跟踪落实制度"⟩
theorem rule_e9a340d2d2fb_21 (e : Evidence) :
    review check_e9a340d2d2fb_21 e = .matched ↔ backed check_e9a340d2d2fb_21 e :=
  matched_iff check_e9a340d2d2fb_21 e
example : tests check_e9a340d2d2fb_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第三十一条（节选）　常务委员会会议审议地方性法规案，应当安排充足的时间，
同一记录办理事项核对
-/
def check_98337048664b_31 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，应当", false, .actArrange, "充足的时间"⟩
theorem rule_98337048664b_31 (e : Evidence) :
    review check_98337048664b_31 e = .matched ↔ backed check_98337048664b_31 e :=
  matched_iff check_98337048664b_31 e
example : tests check_98337048664b_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第九十一条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_98337048664b_91 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_98337048664b_91 (e : Evidence) :
    review check_98337048664b_91 e = .matched ↔ backed check_98337048664b_91 e :=
  matched_iff check_98337048664b_91 e
example : tests check_98337048664b_91 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第二十一条（节选）　对列入常务委员会会议议程的议案，提出议案的机关、有关的专门委员会、常务委员会有关工作部门应当提供有关的资料。
同一记录办理事项核对
-/
def check_fce6857bffaa_21 : Rule :=
  ⟨"对列入常务委员会会议议程的议案，提出议案的机关、有关的专门委员会、常务委员会有关工作部门应当", false, .actSupply, "有关的资料"⟩
theorem rule_fce6857bffaa_21 (e : Evidence) :
    review check_fce6857bffaa_21 e = .matched ↔ backed check_fce6857bffaa_21 e :=
  matched_iff check_fce6857bffaa_21 e
example : tests check_fce6857bffaa_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第二十八条（节选）　列入会议议程的议案，提案人和有关省人民代表大会专门委员会、有关省人民代表大会常务委员会工作机构应当提供有关资料。
同一记录办理事项核对
-/
def check_43e1d2b81e64_28 : Rule :=
  ⟨"列入会议议程的议案，提案人和有关省人民代表大会专门委员会、有关省人民代表大会常务委员会工作机构应当", false, .actSupply, "有关资料"⟩
theorem rule_43e1d2b81e64_28 (e : Evidence) :
    review check_43e1d2b81e64_28 e = .matched ↔ backed check_43e1d2b81e64_28 e :=
  matched_iff check_43e1d2b81e64_28 e
example : tests check_43e1d2b81e64_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第四十四条（节选）　企业工会或者职工协商代表应当监督工资专项集体合同履行情况，
同一记录办理事项核对
-/
def check_872e9c994410_44 : Rule :=
  ⟨"企业工会或者职工协商代表应当", false, .actOversee, "工资专项集体合同履行情况"⟩
theorem rule_872e9c994410_44 (e : Evidence) :
    review check_872e9c994410_44 e = .matched ↔ backed check_872e9c994410_44 e :=
  matched_iff check_872e9c994410_44 e
example : tests check_872e9c994410_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第九条（节选）　市场准入应当实施负面清单制度。
同一记录办理事项核对
-/
def check_40647c718fb4_9 : Rule :=
  ⟨"市场准入应当", false, .actApply, "负面清单制度"⟩
theorem rule_40647c718fb4_9 (e : Evidence) :
    review check_40647c718fb4_9 e = .matched ↔ backed check_40647c718fb4_9 e :=
  matched_iff check_40647c718fb4_9 e
example : tests check_40647c718fb4_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、公司、企业、事业单位和其他组织（以下统称单位）实施会计管理、办理会计事务，应当遵守《会计法》和本条例。
同一记录办理事项核对
-/
def check_b2252afcbf85_2 : Rule :=
  ⟨"本省行政区域内的国家机关、社会团体、公司、企业、事业单位和其他组织（以下统称单位）实施会计管理、办理会计事务，应当", false, .actObserve, "《会计法》和本条例"⟩
theorem rule_b2252afcbf85_2 (e : Evidence) :
    review check_b2252afcbf85_2 e = .matched ↔ backed check_b2252afcbf85_2 e :=
  matched_iff check_b2252afcbf85_2 e
example : tests check_b2252afcbf85_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第二十六条（节选）　财政部门应当建立健全会计监督制度，
同一记录办理事项核对
-/
def check_b2252afcbf85_26 : Rule :=
  ⟨"财政部门应当", false, .actBuildAndImprove, "会计监督制度"⟩
theorem rule_b2252afcbf85_26 (e : Evidence) :
    review check_b2252afcbf85_26 e = .matched ↔ backed check_b2252afcbf85_26 e :=
  matched_iff check_b2252afcbf85_26 e
example : tests check_b2252afcbf85_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第六条（节选）　市场主体在生产经营活动中，应当遵循自愿、平等、公平、诚信的原则，
同一记录办理事项核对
-/
def check_88c94f584724_6 : Rule :=
  ⟨"市场主体在生产经营活动中，应当", false, .actFollow, "自愿、平等、公平、诚信的原则"⟩
theorem rule_88c94f584724_6 (e : Evidence) :
    review check_88c94f584724_6 e = .matched ↔ backed check_88c94f584724_6 e :=
  matched_iff check_88c94f584724_6 e
example : tests check_88c94f584724_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第二十一条（节选）　公园、绿地、广场等公共场所和居民住宅区的管理单位，应当安排全民健身活动场地，
同一记录办理事项核对
-/
def check_8524f5f043c9_21 : Rule :=
  ⟨"公园、绿地、广场等公共场所和居民住宅区的管理单位，应当", false, .actArrange, "全民健身活动场地"⟩
theorem rule_8524f5f043c9_21 (e : Evidence) :
    review check_8524f5f043c9_21 e = .matched ↔ backed check_8524f5f043c9_21 e :=
  matched_iff check_8524f5f043c9_21 e
example : tests check_8524f5f043c9_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第三十七条（节选）　各级人民政府筹集的和财政拨款的公路建设、养护资金的使用，应当接受财政部门的监督。
同一记录办理事项核对
-/
def check_fd7c93069473_37 : Rule :=
  ⟨"各级人民政府筹集的和财政拨款的公路建设、养护资金的使用，应当", false, .actUndergo, "财政部门的监督"⟩
theorem rule_fd7c93069473_37 (e : Evidence) :
    review check_fd7c93069473_37 e = .matched ↔ backed check_fd7c93069473_37 e :=
  matched_iff check_fd7c93069473_37 e
example : tests check_fd7c93069473_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第二十五条（节选）　采取转让、互换方式进行承包标的流转的，原承包方放弃承包经营权，应当办理转让、互换过户手续。
同一记录办理事项核对
-/
def check_77494c24e603_25 : Rule :=
  ⟨"采取转让、互换方式进行承包标的流转的，原承包方放弃承包经营权，应当", false, .actProcess, "转让、互换过户手续"⟩
theorem rule_77494c24e603_25 (e : Evidence) :
    review check_77494c24e603_25 e = .matched ↔ backed check_77494c24e603_25 e :=
  matched_iff check_77494c24e603_25 e
example : tests check_77494c24e603_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
原文节选
第九条（节选）　街道人大工委举行会议时，根据工作需要通知街道办事处和县级其他国家机关派驻街道工作机构的负责人列席，可以邀请街道辖区内的人大代表，
同一记录可选事项核对
-/
def check_d6cbd0c27456_9 : Rule :=
  ⟨"街道人大工委举行会议时，根据工作需要通知街道办事处和县级其他国家机关派驻街道工作机构的负责人列席，可以", true, .actInvite, "街道辖区内的人大代表"⟩
theorem rule_d6cbd0c27456_9 (e : Evidence) :
    review check_d6cbd0c27456_9 e = .matched ↔ backed check_d6cbd0c27456_9 e :=
  matched_iff check_d6cbd0c27456_9 e
example : tests check_d6cbd0c27456_9 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文节选
第十一条（节选）　符合化石保护规划，具有确保化石安全的防护设施、技术条件的单位和个人，可以建立化石博物馆。
同一记录可选事项核对
-/
def check_936531c486b1_11 : Rule :=
  ⟨"符合化石保护规划，具有确保化石安全的防护设施、技术条件的单位和个人，可以", true, .actBuild, "化石博物馆"⟩
theorem rule_936531c486b1_11 (e : Evidence) :
    review check_936531c486b1_11 e = .matched ↔ backed check_936531c486b1_11 e :=
  matched_iff check_936531c486b1_11 e
example : tests check_936531c486b1_11 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第三十九条（节选）　省、市司法行政部门应当完善随机抽取检查对象、随机选派检查人员的工作机制，
同一记录办理事项核对
-/
def check_bd4bf52e716e_39 : Rule :=
  ⟨"省、市司法行政部门应当", false, .actImprove, "随机抽取检查对象、随机选派检查人员的工作机制"⟩
theorem rule_bd4bf52e716e_39 (e : Evidence) :
    review check_bd4bf52e716e_39 e = .matched ↔ backed check_bd4bf52e716e_39 e :=
  matched_iff check_bd4bf52e716e_39 e
example : tests check_bd4bf52e716e_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第四条（节选）　地下水资源保护应当遵循地表水与地下水统一调度并优先使用地表水、开源与节流相结合，
同一记录办理事项核对
-/
def check_696461d51eb4_4 : Rule :=
  ⟨"地下水资源保护应当", false, .actFollow, "地表水与地下水统一调度并优先使用地表水、开源与节流相结合"⟩
theorem rule_696461d51eb4_4 (e : Evidence) :
    review check_696461d51eb4_4 e = .matched ↔ backed check_696461d51eb4_4 e :=
  matched_iff check_696461d51eb4_4 e
example : tests check_696461d51eb4_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第三条（节选）　城市更新应当遵循规划引领、统筹推进，
同一记录办理事项核对
-/
def check_5989b6e871b5_3 : Rule :=
  ⟨"城市更新应当", false, .actFollow, "规划引领、统筹推进"⟩
theorem rule_5989b6e871b5_3 (e : Evidence) :
    review check_5989b6e871b5_3 e = .matched ↔ backed check_5989b6e871b5_3 e :=
  matched_iff check_5989b6e871b5_3 e
example : tests check_5989b6e871b5_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第六条（节选）　学前教育应当遵循儿童身心发展特点和规律，
同一记录办理事项核对
-/
def check_c9f258317277_6 : Rule :=
  ⟨"学前教育应当", false, .actFollow, "儿童身心发展特点和规律"⟩
theorem rule_c9f258317277_6 (e : Evidence) :
    review check_c9f258317277_6 e = .matched ↔ backed check_c9f258317277_6 e :=
  matched_iff check_c9f258317277_6 e
example : tests check_c9f258317277_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第二十二条（节选）　省、市、县人民政府应当组织教育、民政、工商行政管理等有关部门，
同一记录办理事项核对
-/
def check_c9f258317277_22 : Rule :=
  ⟨"省、市、县人民政府应当", false, .actOrganize, "教育、民政、工商行政管理等有关部门"⟩
theorem rule_c9f258317277_22 (e : Evidence) :
    review check_c9f258317277_22 e = .matched ↔ backed check_c9f258317277_22 e :=
  matched_iff check_c9f258317277_22 e
example : tests check_c9f258317277_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第八条（节选）　生产经营单位制定或者修改安全生产的规章制度，应当听取工会的意见。
同一记录办理事项核对
-/
def check_bc112a34703f_8 : Rule :=
  ⟨"生产经营单位制定或者修改安全生产的规章制度，应当", false, .actHear, "工会的意见"⟩
theorem rule_bc112a34703f_8 (e : Evidence) :
    review check_bc112a34703f_8 e = .matched ↔ backed check_bc112a34703f_8 e :=
  matched_iff check_bc112a34703f_8 e
example : tests check_bc112a34703f_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第四十八条（节选）　省、市、县人民政府应当建立健全安全生产约谈制度，
同一记录办理事项核对
-/
def check_bc112a34703f_48 : Rule :=
  ⟨"省、市、县人民政府应当", false, .actBuildAndImprove, "安全生产约谈制度"⟩
theorem rule_bc112a34703f_48 (e : Evidence) :
    review check_bc112a34703f_48 e = .matched ↔ backed check_bc112a34703f_48 e :=
  matched_iff check_bc112a34703f_48 e
example : tests check_bc112a34703f_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第六条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_fb49ccef8641_6 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_fb49ccef8641_6 (e : Evidence) :
    review check_fb49ccef8641_6 e = .matched ↔ backed check_fb49ccef8641_6 e :=
  matched_iff check_fb49ccef8641_6 e
example : tests check_fb49ccef8641_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第七条（节选）　各级农业技术推广机构必须履行《推广法》第十一条规定的职责，
同一记录办理事项核对
-/
def check_32defba479e6_7 : Rule :=
  ⟨"各级农业技术推广机构必须", false, .actFulfill, "《推广法》第十一条规定的职责"⟩
theorem rule_32defba479e6_7 (e : Evidence) :
    review check_32defba479e6_7 e = .matched ↔ backed check_32defba479e6_7 e :=
  matched_iff check_32defba479e6_7 e
example : tests check_32defba479e6_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第二十六条（节选）　各级财政应当安排扶持农民专业合作社发展专项资金，
同一记录办理事项核对
-/
def check_7ce4974ab7a9_26 : Rule :=
  ⟨"各级财政应当", false, .actArrange, "扶持农民专业合作社发展专项资金"⟩
theorem rule_7ce4974ab7a9_26 (e : Evidence) :
    review check_7ce4974ab7a9_26 e = .matched ↔ backed check_7ce4974ab7a9_26 e :=
  matched_iff check_7ce4974ab7a9_26 e
example : tests check_7ce4974ab7a9_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第四十七条（节选）　常务委员会应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_2f9819b82902_47 : Rule :=
  ⟨"常务委员会应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_2f9819b82902_47 (e : Evidence) :
    review check_2f9819b82902_47 e = .matched ↔ backed check_2f9819b82902_47 e :=
  matched_iff check_2f9819b82902_47 e
example : tests check_2f9819b82902_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省实施《中华人民共和国国家通用语言文字法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136
原文节选
第三条（节选）　工商、民政、人事、建设、交通、信息、文化、卫生、广播电视、新闻出版、旅游等有关部门，根据各自职责，管理和监督国家通用语言文字的使用，并应当明确负责此项工作的人员。
同一记录办理事项核对
-/
def check_0473f72108c5_3 : Rule :=
  ⟨"工商、民政、人事、建设、交通、信息、文化、卫生、广播电视、新闻出版、旅游等有关部门，根据各自职责，管理和监督国家通用语言文字的使用，并应当", false, .actSpecify, "负责此项工作的人员"⟩
theorem rule_0473f72108c5_3 (e : Evidence) :
    review check_0473f72108c5_3 e = .matched ↔ backed check_0473f72108c5_3 e :=
  matched_iff check_0473f72108c5_3 e
example : tests check_0473f72108c5_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第二十条（节选）　工会代表职工与企业、实行企业化管理的事业单位、社会组织就劳动报酬、社会保险和福利、工作时间、休息休假、劳动安全卫生、职业培训等事项，进行平等协商，签订集体合同，也可以签订专项集体合同。
同一记录可选事项核对
-/
def check_d70e081f13f4_20 : Rule :=
  ⟨"工会代表职工与企业、实行企业化管理的事业单位、社会组织就劳动报酬、社会保险和福利、工作时间、休息休假、劳动安全卫生、职业培训等事项，进行平等协商，签订集体合同，也可以", true, .actSign, "专项集体合同"⟩
theorem rule_d70e081f13f4_20 (e : Evidence) :
    review check_d70e081f13f4_20 e = .matched ↔ backed check_d70e081f13f4_20 e :=
  matched_iff check_d70e081f13f4_20 e
example : tests check_d70e081f13f4_20 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第二十三条（节选）　文化主管部门应当监督实施。
同一记录办理事项核对
-/
def check_af323d6bc0c2_23 : Rule :=
  ⟨"文化主管部门应当", false, .actOversee, "实施"⟩
theorem rule_af323d6bc0c2_23 (e : Evidence) :
    review check_af323d6bc0c2_23 e = .matched ↔ backed check_af323d6bc0c2_23 e :=
  matched_iff check_af323d6bc0c2_23 e
example : tests check_af323d6bc0c2_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第二十七条（节选）　烟酒主管部门应当监督实施。
同一记录办理事项核对
-/
def check_af323d6bc0c2_27 : Rule :=
  ⟨"烟酒主管部门应当", false, .actOversee, "实施"⟩
theorem rule_af323d6bc0c2_27 (e : Evidence) :
    review check_af323d6bc0c2_27 e = .matched ↔ backed check_af323d6bc0c2_27 e :=
  matched_iff check_af323d6bc0c2_27 e
example : tests check_af323d6bc0c2_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第三十四条（节选）　城市公共停车场应当设置方便残疾人的专用停车位。
同一记录办理事项核对
-/
def check_2bc7a145b9b5_34 : Rule :=
  ⟨"城市公共停车场应当", false, .actSetUp, "方便残疾人的专用停车位"⟩
theorem rule_2bc7a145b9b5_34 (e : Evidence) :
    review check_2bc7a145b9b5_34 e = .matched ↔ backed check_2bc7a145b9b5_34 e :=
  matched_iff check_2bc7a145b9b5_34 e
example : tests check_2bc7a145b9b5_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第三条（节选）　省内其他部门所属的气象台站，应当接受当地气象主管机构对其气象工作的指导、监督和行业管理。
同一记录办理事项核对
-/
def check_65e28550e7d9_3 : Rule :=
  ⟨"省内其他部门所属的气象台站，应当", false, .actUndergo, "当地气象主管机构对其气象工作的指导、监督和行业管理"⟩
theorem rule_65e28550e7d9_3 (e : Evidence) :
    review check_65e28550e7d9_3 e = .matched ↔ backed check_65e28550e7d9_3 e :=
  matched_iff check_65e28550e7d9_3 e
example : tests check_65e28550e7d9_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第二十一条（节选）　县以上公共就业服务机构应当建立综合性服务场所，
同一记录办理事项核对
-/
def check_baf4a6cf44c1_21 : Rule :=
  ⟨"县以上公共就业服务机构应当", false, .actBuild, "综合性服务场所"⟩
theorem rule_baf4a6cf44c1_21 (e : Evidence) :
    review check_baf4a6cf44c1_21 e = .matched ↔ backed check_baf4a6cf44c1_21 e :=
  matched_iff check_baf4a6cf44c1_21 e
example : tests check_baf4a6cf44c1_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第五条（节选）　开展志愿服务应当遵循自愿、无偿、平等、诚信、合法的原则，
同一记录办理事项核对
-/
def check_64cbf5323ab4_5 : Rule :=
  ⟨"开展志愿服务应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_64cbf5323ab4_5 (e : Evidence) :
    review check_64cbf5323ab4_5 e = .matched ↔ backed check_64cbf5323ab4_5 e :=
  matched_iff check_64cbf5323ab4_5 e
example : tests check_64cbf5323ab4_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第三十一条（节选）　省、市、县人民政府或者有关部门应当建立志愿服务评选表彰制度，
同一记录办理事项核对
-/
def check_64cbf5323ab4_31 : Rule :=
  ⟨"省、市、县人民政府或者有关部门应当", false, .actBuild, "志愿服务评选表彰制度"⟩
theorem rule_64cbf5323ab4_31 (e : Evidence) :
    review check_64cbf5323ab4_31 e = .matched ↔ backed check_64cbf5323ab4_31 e :=
  matched_iff check_64cbf5323ab4_31 e
example : tests check_64cbf5323ab4_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省惩戒严重失信行为规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e00eb5c2c2c
原文节选
第六条（节选）　省、市、县人民政府应当明确认定机构，
同一记录办理事项核对
-/
def check_57b5101e62f8_6 : Rule :=
  ⟨"省、市、县人民政府应当", false, .actSpecify, "认定机构"⟩
theorem rule_57b5101e62f8_6 (e : Evidence) :
    review check_57b5101e62f8_6 e = .matched ↔ backed check_57b5101e62f8_6 e :=
  matched_iff check_57b5101e62f8_6 e
example : tests check_57b5101e62f8_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第九条（节选）　省、市、县人民政府应当设立民族乡发展资金，
同一记录办理事项核对
-/
def check_9c78eff26d9c_9 : Rule :=
  ⟨"省、市、县人民政府应当", false, .actCreate, "民族乡发展资金"⟩
theorem rule_9c78eff26d9c_9 (e : Evidence) :
    review check_9c78eff26d9c_9 e = .matched ↔ backed check_9c78eff26d9c_9 e :=
  matched_iff check_9c78eff26d9c_9 e
example : tests check_9c78eff26d9c_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第二十二条（节选）　非专营清真食品的商业企业经营清真食品，应当设置清真食品专柜。
同一记录办理事项核对
-/
def check_9c78eff26d9c_22 : Rule :=
  ⟨"非专营清真食品的商业企业经营清真食品，应当", false, .actSetUp, "清真食品专柜"⟩
theorem rule_9c78eff26d9c_22 (e : Evidence) :
    review check_9c78eff26d9c_22 e = .matched ↔ backed check_9c78eff26d9c_22 e :=
  matched_iff check_9c78eff26d9c_22 e
example : tests check_9c78eff26d9c_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第四条（节选）　省、市、县人民政府应当安排资金，
同一记录办理事项核对
-/
def check_590508e1bd80_4 : Rule :=
  ⟨"省、市、县人民政府应当", false, .actArrange, "资金"⟩
theorem rule_590508e1bd80_4 (e : Evidence) :
    review check_590508e1bd80_4 e = .matched ↔ backed check_590508e1bd80_4 e :=
  matched_iff check_590508e1bd80_4 e
example : tests check_590508e1bd80_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第十条（节选）　从事婚前保健服务的医务人员，应当遵守职业道德，
同一记录办理事项核对
-/
def check_e4c371b8f299_10 : Rule :=
  ⟨"从事婚前保健服务的医务人员，应当", false, .actObserve, "职业道德"⟩
theorem rule_e4c371b8f299_10 (e : Evidence) :
    review check_e4c371b8f299_10 e = .matched ↔ backed check_e4c371b8f299_10 e :=
  matched_iff check_e4c371b8f299_10 e
example : tests check_e4c371b8f299_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第十二条（节选）　水利工程项目法人以及与水利工程建设安全生产有关的单位，应当遵守安全生产法律、法规，
同一记录办理事项核对
-/
def check_9e757a629462_12 : Rule :=
  ⟨"水利工程项目法人以及与水利工程建设安全生产有关的单位，应当", false, .actObserve, "安全生产法律、法规"⟩
theorem rule_9e757a629462_12 (e : Evidence) :
    review check_9e757a629462_12 e = .matched ↔ backed check_9e757a629462_12 e :=
  matched_iff check_9e757a629462_12 e
example : tests check_9e757a629462_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第十八条（节选）　但在国家级或者省级水土流失重点预防区和重点治理区内，占地面积在三万平方米以上或者挖填土石方总量在三万立方米以上的，应当编制水土保持方案报告书。
同一记录办理事项核对
-/
def check_f7223c0aa50d_18 : Rule :=
  ⟨"但在国家级或者省级水土流失重点预防区和重点治理区内，占地面积在三万平方米以上或者挖填土石方总量在三万立方米以上的，应当", false, .actPrepare, "水土保持方案报告书"⟩
theorem rule_f7223c0aa50d_18 (e : Evidence) :
    review check_f7223c0aa50d_18 e = .matched ↔ backed check_f7223c0aa50d_18 e :=
  matched_iff check_f7223c0aa50d_18 e
example : tests check_f7223c0aa50d_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第九条（节选）　专用水文测站和从事水文活动的科研院所、规划设计等其他单位，应当接受省水文机构的行业管理，
同一记录办理事项核对
-/
def check_5448d1d67fce_9 : Rule :=
  ⟨"专用水文测站和从事水文活动的科研院所、规划设计等其他单位，应当", false, .actUndergo, "省水文机构的行业管理"⟩
theorem rule_5448d1d67fce_9 (e : Evidence) :
    review check_5448d1d67fce_9 e = .matched ↔ backed check_5448d1d67fce_9 e :=
  matched_iff check_5448d1d67fce_9 e
example : tests check_5448d1d67fce_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当落实法治宣传教育工作的要求，
同一记录办理事项核对
-/
def check_5723ff26baf8_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处应当", false, .actImplement, "法治宣传教育工作的要求"⟩
theorem rule_5723ff26baf8_6 (e : Evidence) :
    review check_5723ff26baf8_6 e = .matched ↔ backed check_5723ff26baf8_6 e :=
  matched_iff check_5723ff26baf8_6 e
example : tests check_5723ff26baf8_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第八条（节选）　在国际公约确定的主题日、法律法规的颁布日、国家规定的纪念日等时间节点，应当开展相应主题的法治宣传教育活动。
同一记录办理事项核对
-/
def check_5723ff26baf8_8 : Rule :=
  ⟨"在国际公约确定的主题日、法律法规的颁布日、国家规定的纪念日等时间节点，应当", false, .actCarryOut, "相应主题的法治宣传教育活动"⟩
theorem rule_5723ff26baf8_8 (e : Evidence) :
    review check_5723ff26baf8_8 e = .matched ↔ backed check_5723ff26baf8_8 e :=
  matched_iff check_5723ff26baf8_8 e
example : tests check_5723ff26baf8_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第十条（节选）　国家机关、人民团体、企业事业单位和其他社会组织应当落实法治宣传教育规划和年度计划，
同一记录办理事项核对
-/
def check_5723ff26baf8_10 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他社会组织应当", false, .actImplement, "法治宣传教育规划和年度计划"⟩
theorem rule_5723ff26baf8_10 (e : Evidence) :
    review check_5723ff26baf8_10 e = .matched ↔ backed check_5723ff26baf8_10 e :=
  matched_iff check_5723ff26baf8_10 e
example : tests check_5723ff26baf8_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第十五条（节选）　单位或者个人向流动人口出租房屋，必须遵守法律法规及有关规定，
同一记录办理事项核对
-/
def check_b3c01b660b25_15 : Rule :=
  ⟨"单位或者个人向流动人口出租房屋，必须", false, .actObserve, "法律法规及有关规定"⟩
theorem rule_b3c01b660b25_15 (e : Evidence) :
    review check_b3c01b660b25_15 e = .matched ↔ backed check_b3c01b660b25_15 e :=
  matched_iff check_b3c01b660b25_15 e
example : tests check_b3c01b660b25_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第十七条（节选）　船舶所有者或者经营者以及船长应当遵守紧急避险指令，
同一记录办理事项核对
-/
def check_5b40b9fb44f8_17 : Rule :=
  ⟨"船舶所有者或者经营者以及船长应当", false, .actObserve, "紧急避险指令"⟩
theorem rule_5b40b9fb44f8_17 (e : Evidence) :
    review check_5b40b9fb44f8_17 e = .matched ↔ backed check_5b40b9fb44f8_17 e :=
  matched_iff check_5b40b9fb44f8_17 e
example : tests check_5b40b9fb44f8_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第七条（节选）　经营者与消费者进行交易，应当遵循自愿、平等、公平、诚实信用的原则。
同一记录办理事项核对
-/
def check_7a9adcfda7c8_7 : Rule :=
  ⟨"经营者与消费者进行交易，应当", false, .actFollow, "自愿、平等、公平、诚实信用的原则"⟩
theorem rule_7a9adcfda7c8_7 (e : Evidence) :
    review check_7a9adcfda7c8_7 e = .matched ↔ backed check_7a9adcfda7c8_7 e :=
  matched_iff check_7a9adcfda7c8_7 e
example : tests check_7a9adcfda7c8_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第三十三条（节选）　省、市、县人民政府应当建立健全消费者合法权益保护工作责任制和责任追究制，
同一记录办理事项核对
-/
def check_7a9adcfda7c8_33 : Rule :=
  ⟨"省、市、县人民政府应当", false, .actBuildAndImprove, "消费者合法权益保护工作责任制和责任追究制"⟩
theorem rule_7a9adcfda7c8_33 (e : Evidence) :
    review check_7a9adcfda7c8_33 e = .matched ↔ backed check_7a9adcfda7c8_33 e :=
  matched_iff check_7a9adcfda7c8_33 e
example : tests check_7a9adcfda7c8_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第十五条（节选）　清真屠宰厂（场）应当遵循清真习俗屠宰畜禽，
同一记录办理事项核对
-/
def check_1fad915e71b0_15 : Rule :=
  ⟨"清真屠宰厂（场）应当", false, .actFollow, "清真习俗屠宰畜禽"⟩
theorem rule_1fad915e71b0_15 (e : Evidence) :
    review check_1fad915e71b0_15 e = .matched ↔ backed check_1fad915e71b0_15 e :=
  matched_iff check_1fad915e71b0_15 e
example : tests check_1fad915e71b0_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第四条（节选）　渔港使用单位必须接受渔港监督机构的监督管理。
同一记录办理事项核对
-/
def check_6749f98a0a72_4 : Rule :=
  ⟨"渔港使用单位必须", false, .actUndergo, "渔港监督机构的监督管理"⟩
theorem rule_6749f98a0a72_4 (e : Evidence) :
    review check_6749f98a0a72_4 e = .matched ↔ backed check_6749f98a0a72_4 e :=
  matched_iff check_6749f98a0a72_4 e
example : tests check_6749f98a0a72_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第五十六条（节选）　物业服务收费应当遵循合理、公开以及费用与服务水平相适应的原则，
同一记录办理事项核对
-/
def check_c717c743a0b1_56 : Rule :=
  ⟨"物业服务收费应当", false, .actFollow, "合理、公开以及费用与服务水平相适应的原则"⟩
theorem rule_c717c743a0b1_56 (e : Evidence) :
    review check_c717c743a0b1_56 e = .matched ↔ backed check_c717c743a0b1_56 e :=
  matched_iff check_c717c743a0b1_56 e
example : tests check_c717c743a0b1_56 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第十八条（节选）　记录备份应当保存六十日。
同一记录办理事项核对
-/
def check_d7c453eee350_18 : Rule :=
  ⟨"记录备份应当", false, .actSave, "六十日"⟩
theorem rule_d7c453eee350_18 (e : Evidence) :
    review check_d7c453eee350_18 e = .matched ↔ backed check_d7c453eee350_18 e :=
  matched_iff check_d7c453eee350_18 e
example : tests check_d7c453eee350_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第二十一条（节选）　电力设施所有权人应当制定本单位电力设施突发事件应急预案，
同一记录办理事项核对
-/
def check_28c7987d7db7_21 : Rule :=
  ⟨"电力设施所有权人应当", false, .actMake, "本单位电力设施突发事件应急预案"⟩
theorem rule_28c7987d7db7_21 (e : Evidence) :
    review check_28c7987d7db7_21 e = .matched ↔ backed check_28c7987d7db7_21 e :=
  matched_iff check_28c7987d7db7_21 e
example : tests check_28c7987d7db7_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第十二条（节选）　电梯安装、改造、修理前，施工单位应当编制安全施工方案，
同一记录办理事项核对
-/
def check_e5f1bc90fe6c_12 : Rule :=
  ⟨"电梯安装、改造、修理前，施工单位应当", false, .actPrepare, "安全施工方案"⟩
theorem rule_e5f1bc90fe6c_12 (e : Evidence) :
    review check_e5f1bc90fe6c_12 e = .matched ↔ backed check_e5f1bc90fe6c_12 e :=
  matched_iff check_e5f1bc90fe6c_12 e
example : tests check_e5f1bc90fe6c_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第二十五条（节选）　国家机关、人民团体、企业事业单位和其他社会组织应当健全完善社会心理疏导和危机干预机制，
同一记录办理事项核对
-/
def check_6eb7027b236e_25 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他社会组织应当", false, .actStrengthen, "完善社会心理疏导和危机干预机制"⟩
theorem rule_6eb7027b236e_25 (e : Evidence) :
    review check_6eb7027b236e_25 e = .matched ↔ backed check_6eb7027b236e_25 e :=
  matched_iff check_6eb7027b236e_25 e
example : tests check_6eb7027b236e_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第四十二条（节选）　受理矛盾纠纷化解申请的部门和单位，应当告知公民、法人和其他组织矛盾纠纷化解途径的时效、成本和风险，
同一记录办理事项核对
-/
def check_6eb7027b236e_42 : Rule :=
  ⟨"受理矛盾纠纷化解申请的部门和单位，应当", false, .actInform, "公民、法人和其他组织矛盾纠纷化解途径的时效、成本和风险"⟩
theorem rule_6eb7027b236e_42 (e : Evidence) :
    review check_6eb7027b236e_42 e = .matched ↔ backed check_6eb7027b236e_42 e :=
  matched_iff check_6eb7027b236e_42 e
example : tests check_6eb7027b236e_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第三十八条（节选）　省、市、县知识产权管理部门在查处知识产权违法行为过程中，发现不属于其管辖的知识产权违法行为案件线索，应当移交同级有管辖权的知识产权管理部门。
同一记录办理事项核对
-/
def check_250f920bf3a6_38 : Rule :=
  ⟨"省、市、县知识产权管理部门在查处知识产权违法行为过程中，发现不属于其管辖的知识产权违法行为案件线索，应当", false, .actTransfer, "同级有管辖权的知识产权管理部门"⟩
theorem rule_250f920bf3a6_38 (e : Evidence) :
    review check_250f920bf3a6_38 e = .matched ↔ backed check_250f920bf3a6_38 e :=
  matched_iff check_250f920bf3a6_38 e
example : tests check_250f920bf3a6_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第七条（节选）　新建、改建、扩建的石油勘探开发项目应当编制环境影响评价文件，
同一记录办理事项核对
-/
def check_3003a132e844_7 : Rule :=
  ⟨"新建、改建、扩建的石油勘探开发项目应当", false, .actPrepare, "环境影响评价文件"⟩
theorem rule_3003a132e844_7 (e : Evidence) :
    review check_3003a132e844_7 e = .matched ↔ backed check_3003a132e844_7 e :=
  matched_iff check_3003a132e844_7 e
example : tests check_3003a132e844_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第三十八条（节选）　有关部门和单位决定将信用主体列入严重失信主体名单前，应当告知信用主体列入失信名单后采取惩戒措施的理由、依据和救济途径以及解除惩戒措施的条件，
同一记录办理事项核对
-/
def check_3605e77d032a_38 : Rule :=
  ⟨"有关部门和单位决定将信用主体列入严重失信主体名单前，应当", false, .actInform, "信用主体列入失信名单后采取惩戒措施的理由、依据和救济途径以及解除惩戒措施的条件"⟩
theorem rule_3605e77d032a_38 (e : Evidence) :
    review check_3605e77d032a_38 e = .matched ↔ backed check_3605e77d032a_38 e :=
  matched_iff check_3605e77d032a_38 e
example : tests check_3605e77d032a_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第四十九条（节选）　市场主体在生产经营和财务管理等活动中应当遵守行业信用规约和职业道德准则，
同一记录办理事项核对
-/
def check_3605e77d032a_49 : Rule :=
  ⟨"市场主体在生产经营和财务管理等活动中应当", false, .actObserve, "行业信用规约和职业道德准则"⟩
theorem rule_3605e77d032a_49 (e : Evidence) :
    review check_3605e77d032a_49 e = .matched ↔ backed check_3605e77d032a_49 e :=
  matched_iff check_3605e77d032a_49 e
example : tests check_3605e77d032a_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第十条（节选）　下级科协应当接受同级党委领导和上级科协指导，
同一记录办理事项核对
-/
def check_a273af02f0cb_10 : Rule :=
  ⟨"下级科协应当", false, .actUndergo, "同级党委领导和上级科协指导"⟩
theorem rule_a273af02f0cb_10 (e : Evidence) :
    review check_a273af02f0cb_10 e = .matched ↔ backed check_a273af02f0cb_10 e :=
  matched_iff check_a273af02f0cb_10 e
example : tests check_a273af02f0cb_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第十三条（节选）　科协应当健全科学共同体的自律功能，
同一记录办理事项核对
-/
def check_a273af02f0cb_13 : Rule :=
  ⟨"科协应当", false, .actStrengthen, "科学共同体的自律功能"⟩
theorem rule_a273af02f0cb_13 (e : Evidence) :
    review check_a273af02f0cb_13 e = .matched ↔ backed check_a273af02f0cb_13 e :=
  matched_iff check_a273af02f0cb_13 e
example : tests check_a273af02f0cb_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第十六条（节选）　公共设施的经营或者管理单位，应当建立安全巡检和公开报修制度，
同一记录办理事项核对
-/
def check_d8ce8b1f2201_16 : Rule :=
  ⟨"公共设施的经营或者管理单位，应当", false, .actBuild, "安全巡检和公开报修制度"⟩
theorem rule_d8ce8b1f2201_16 (e : Evidence) :
    review check_d8ce8b1f2201_16 e = .matched ↔ backed check_d8ce8b1f2201_16 e :=
  matched_iff check_d8ce8b1f2201_16 e
example : tests check_d8ce8b1f2201_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第十一条（节选）　赡养人应当履行对老年人经济上供养、生活上照料和精神上慰藉的义务。
同一记录办理事项核对
-/
def check_02b3454c6206_11 : Rule :=
  ⟨"赡养人应当", false, .actFulfill, "对老年人经济上供养、生活上照料和精神上慰藉的义务"⟩
theorem rule_02b3454c6206_11 (e : Evidence) :
    review check_02b3454c6206_11 e = .matched ↔ backed check_02b3454c6206_11 e :=
  matched_iff check_02b3454c6206_11 e
example : tests check_02b3454c6206_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第四十七条（节选）　省、市、县人民政府应当建立老年人专业人才库，
同一记录办理事项核对
-/
def check_02b3454c6206_47 : Rule :=
  ⟨"省、市、县人民政府应当", false, .actBuild, "老年人专业人才库"⟩
theorem rule_02b3454c6206_47 (e : Evidence) :
    review check_02b3454c6206_47 e = .matched ↔ backed check_02b3454c6206_47 e :=
  matched_iff check_02b3454c6206_47 e
example : tests check_02b3454c6206_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第四条（节选）　职工应当遵守法律法规和职业道德，
同一记录办理事项核对
-/
def check_8c9a21e0286c_4 : Rule :=
  ⟨"职工应当", false, .actObserve, "法律法规和职业道德"⟩
theorem rule_8c9a21e0286c_4 (e : Evidence) :
    review check_8c9a21e0286c_4 e = .matched ↔ backed check_8c9a21e0286c_4 e :=
  matched_iff check_8c9a21e0286c_4 e
example : tests check_8c9a21e0286c_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第三十四条（节选）　行政执法行为应当接受行政复议机关依照《中华人民共和国行政复议法》进行的审查，
同一记录办理事项核对
-/
def check_3c0159d4cd24_34 : Rule :=
  ⟨"行政执法行为应当", false, .actUndergo, "行政复议机关依照《中华人民共和国行政复议法》进行的审查"⟩
theorem rule_3c0159d4cd24_34 (e : Evidence) :
    review check_3c0159d4cd24_34 e = .matched ↔ backed check_3c0159d4cd24_34 e :=
  matched_iff check_3c0159d4cd24_34 e
example : tests check_3c0159d4cd24_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第十条（节选）　新增检验项目必须申请单项计量认证。
同一记录办理事项核对
-/
def check_f7b27afeea21_10 : Rule :=
  ⟨"新增检验项目必须", false, .actApplyFor, "单项计量认证"⟩
theorem rule_f7b27afeea21_10 (e : Evidence) :
    review check_f7b27afeea21_10 e = .matched ↔ backed check_f7b27afeea21_10 e :=
  matched_iff check_f7b27afeea21_10 e
example : tests check_f7b27afeea21_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第二十八条（节选）　市、县人民政府及其相关责任单位应当组织对严重超限超载的货运车辆进行责任倒查，
同一记录办理事项核对
-/
def check_1d06e046d1dc_28 : Rule :=
  ⟨"市、县人民政府及其相关责任单位应当", false, .actOrganize, "对严重超限超载的货运车辆进行责任倒查"⟩
theorem rule_1d06e046d1dc_28 (e : Evidence) :
    review check_1d06e046d1dc_28 e = .matched ↔ backed check_1d06e046d1dc_28 e :=
  matched_iff check_1d06e046d1dc_28 e
example : tests check_1d06e046d1dc_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第二十三条（节选）　对铁路线路两侧的塑料大棚、彩钢棚、广告牌、防尘网等轻质建筑物、构筑物，所有权人或者实际控制人应当采取安全防护措施，
同一记录办理事项核对
-/
def check_6c13638bc8ac_23 : Rule :=
  ⟨"对铁路线路两侧的塑料大棚、彩钢棚、广告牌、防尘网等轻质建筑物、构筑物，所有权人或者实际控制人应当", false, .actTake, "安全防护措施"⟩
theorem rule_6c13638bc8ac_23 (e : Evidence) :
    review check_6c13638bc8ac_23 e = .matched ↔ backed check_6c13638bc8ac_23 e :=
  matched_iff check_6c13638bc8ac_23 e
example : tests check_6c13638bc8ac_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第二十三条（节选）　农村合作金融机构（含农村商业银行、农村信用社）发生的风险事件，省农村信用社联合社负责开展风险处置，驻辽金融管理部门和省地方金融监管部门应当提供政策指导和支持，
同一记录办理事项核对
-/
def check_319c27a2b260_23 : Rule :=
  ⟨"农村合作金融机构（含农村商业银行、农村信用社）发生的风险事件，省农村信用社联合社负责开展风险处置，驻辽金融管理部门和省地方金融监管部门应当", false, .actSupply, "政策指导和支持"⟩
theorem rule_319c27a2b260_23 (e : Evidence) :
    review check_319c27a2b260_23 e = .matched ↔ backed check_319c27a2b260_23 e :=
  matched_iff check_319c27a2b260_23 e
example : tests check_319c27a2b260_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第二十条（节选）　省、市、县人民政府应当组织地震、住房和城乡建设、卫生、教育等有关部门，
同一记录办理事项核对
-/
def check_9b485d3d8e26_20 : Rule :=
  ⟨"省、市、县人民政府应当", false, .actOrganize, "地震、住房和城乡建设、卫生、教育等有关部门"⟩
theorem rule_9b485d3d8e26_20 (e : Evidence) :
    review check_9b485d3d8e26_20 e = .matched ↔ backed check_9b485d3d8e26_20 e :=
  matched_iff check_9b485d3d8e26_20 e
example : tests check_9b485d3d8e26_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
