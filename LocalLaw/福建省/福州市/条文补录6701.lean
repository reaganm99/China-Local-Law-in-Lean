import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第三十条（节选）　土地使用者必须执行管委会制订的保税区物业管理的公共契约。
同一记录办理事项核对
-/
def check_de36b2fe3259_30 : Rule :=
  ⟨"土地使用者必须", false, .actExecute, "管委会制订的保税区物业管理的公共契约"⟩
theorem rule_de36b2fe3259_30 (e : Evidence) :
    review check_de36b2fe3259_30 e = .matched ↔ backed check_de36b2fe3259_30 e :=
  matched_iff check_de36b2fe3259_30 e
example : tests check_de36b2fe3259_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第三十八条（节选）　列入常务委员会会议议程的法规案，有关专门委员会、常务委员会有关工作机构应当开展调查研究和论证工作。
同一记录办理事项核对
-/
def check_9a18f0e06cd7_38 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，有关专门委员会、常务委员会有关工作机构应当", false, .actCarryOut, "调查研究和论证工作"⟩
theorem rule_9a18f0e06cd7_38 (e : Evidence) :
    review check_9a18f0e06cd7_38 e = .matched ↔ backed check_9a18f0e06cd7_38 e :=
  matched_iff check_9a18f0e06cd7_38 e
example : tests check_9a18f0e06cd7_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第二十一条（节选）　民办普通中学、小学的教育教学活动应当执行国家和省教育行政部门制定的课程标准和教学计划，
同一记录办理事项核对
-/
def check_03b79c1e8901_21 : Rule :=
  ⟨"民办普通中学、小学的教育教学活动应当", false, .actExecute, "国家和省教育行政部门制定的课程标准和教学计划"⟩
theorem rule_03b79c1e8901_21 (e : Evidence) :
    review check_03b79c1e8901_21 e = .matched ↔ backed check_03b79c1e8901_21 e :=
  matched_iff check_03b79c1e8901_21 e
example : tests check_03b79c1e8901_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第十七条（节选）　废弃水的排放，必须遵守环境保护的有关规定，
同一记录办理事项核对
-/
def check_dd06532b5e90_17 : Rule :=
  ⟨"废弃水的排放，必须", false, .actObserve, "环境保护的有关规定"⟩
theorem rule_dd06532b5e90_17 (e : Evidence) :
    review check_dd06532b5e90_17 e = .matched ↔ backed check_dd06532b5e90_17 e :=
  matched_iff check_dd06532b5e90_17 e
example : tests check_dd06532b5e90_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第四十一条（节选）　城市总体规划、镇总体规划的组织编制机关应当组织有关部门和专家对城市总体规划、镇总体规划实施情况每五年进行一次评估，
同一记录办理事项核对
-/
def check_563a7d952d40_41 : Rule :=
  ⟨"城市总体规划、镇总体规划的组织编制机关应当", false, .actOrganize, "有关部门和专家对城市总体规划、镇总体规划实施情况每五年进行一次评估"⟩
theorem rule_563a7d952d40_41 (e : Evidence) :
    review check_563a7d952d40_41 e = .matched ↔ backed check_563a7d952d40_41 e :=
  matched_iff check_563a7d952d40_41 e
example : tests check_563a7d952d40_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第二十条（节选）　游乐设施应当设置在规划确定的区域内，
同一记录办理事项核对
-/
def check_db2744900f6b_20 : Rule :=
  ⟨"游乐设施应当", false, .actSetUp, "在规划确定的区域内"⟩
theorem rule_db2744900f6b_20 (e : Evidence) :
    review check_db2744900f6b_20 e = .matched ↔ backed check_db2744900f6b_20 e :=
  matched_iff check_db2744900f6b_20 e
example : tests check_db2744900f6b_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第二十九条（节选）　重大节日或者举办大型活动期间，市、区人民政府或者经其授权的部门可以划定临时禁止携犬进入的区域，
同一记录可选事项核对
-/
def check_a9d12d9a9870_29 : Rule :=
  ⟨"重大节日或者举办大型活动期间，市、区人民政府或者经其授权的部门可以", true, .actDemarcate, "临时禁止携犬进入的区域"⟩
theorem rule_a9d12d9a9870_29 (e : Evidence) :
    review check_a9d12d9a9870_29 e = .matched ↔ backed check_a9d12d9a9870_29 e :=
  matched_iff check_a9d12d9a9870_29 e
example : tests check_a9d12d9a9870_29 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第二十三条（节选）　企业事业单位和其他生产经营者纠正失信行为、消除不良影响、符合信用修复条件的，可以提出信用修复申请，
同一记录可选事项核对
-/
def check_4b6be2c98b9b_23 : Rule :=
  ⟨"企业事业单位和其他生产经营者纠正失信行为、消除不良影响、符合信用修复条件的，可以", true, .actPropose, "信用修复申请"⟩
theorem rule_4b6be2c98b9b_23 (e : Evidence) :
    review check_4b6be2c98b9b_23 e = .matched ↔ backed check_4b6be2c98b9b_23 e :=
  matched_iff check_4b6be2c98b9b_23 e
example : tests check_4b6be2c98b9b_23 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第二十四条（节选）　建筑装饰装修施工现场应当采取封闭、遮盖、喷淋等防尘措施，
同一记录办理事项核对
-/
def check_d6b2df6b6a33_24 : Rule :=
  ⟨"建筑装饰装修施工现场应当", false, .actTake, "封闭、遮盖、喷淋等防尘措施"⟩
theorem rule_d6b2df6b6a33_24 (e : Evidence) :
    review check_d6b2df6b6a33_24 e = .matched ↔ backed check_d6b2df6b6a33_24 e :=
  matched_iff check_d6b2df6b6a33_24 e
example : tests check_d6b2df6b6a33_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第二十六条（节选）　市人民政府根据本行政区域大气环境质量状况，可以划定禁止使用高排放非道路移动机械的区域，
同一记录可选事项核对
-/
def check_d6b2df6b6a33_26 : Rule :=
  ⟨"市人民政府根据本行政区域大气环境质量状况，可以", true, .actDemarcate, "禁止使用高排放非道路移动机械的区域"⟩
theorem rule_d6b2df6b6a33_26 (e : Evidence) :
    review check_d6b2df6b6a33_26 e = .matched ↔ backed check_d6b2df6b6a33_26 e :=
  matched_iff check_d6b2df6b6a33_26 e
example : tests check_d6b2df6b6a33_26 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第二十九条（节选）　具备餐饮服务功能的建筑物，应当设置符合相关规范和环境保护要求的专用烟道、排污设施。
同一记录办理事项核对
-/
def check_d6b2df6b6a33_29 : Rule :=
  ⟨"具备餐饮服务功能的建筑物，应当", false, .actSetUp, "符合相关规范和环境保护要求的专用烟道、排污设施"⟩
theorem rule_d6b2df6b6a33_29 (e : Evidence) :
    review check_d6b2df6b6a33_29 e = .matched ↔ backed check_d6b2df6b6a33_29 e :=
  matched_iff check_d6b2df6b6a33_29 e
example : tests check_d6b2df6b6a33_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第十二条（节选）　市工业和信息化、教育、人力资源和社会保障等行政主管部门应当建立雕刻技艺与美学教育相结合的寿山石雕人才培养机制，
同一记录办理事项核对
-/
def check_23bec4089733_12 : Rule :=
  ⟨"市工业和信息化、教育、人力资源和社会保障等行政主管部门应当", false, .actBuild, "雕刻技艺与美学教育相结合的寿山石雕人才培养机制"⟩
theorem rule_23bec4089733_12 (e : Evidence) :
    review check_23bec4089733_12 e = .matched ↔ backed check_23bec4089733_12 e :=
  matched_iff check_23bec4089733_12 e
example : tests check_23bec4089733_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第十一条（节选）　建设施工场地应当设置规范的车辆冲洗设施，
同一记录办理事项核对
-/
def check_f4ed72f05a64_11 : Rule :=
  ⟨"建设施工场地应当", false, .actSetUp, "规范的车辆冲洗设施"⟩
theorem rule_f4ed72f05a64_11 (e : Evidence) :
    review check_f4ed72f05a64_11 e = .matched ↔ backed check_f4ed72f05a64_11 e :=
  matched_iff check_f4ed72f05a64_11 e
example : tests check_f4ed72f05a64_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第四条（节选）　志愿服务活动应当遵循自愿、平等、无偿、互助的原则。
同一记录办理事项核对
-/
def check_7493a0f21be0_4 : Rule :=
  ⟨"志愿服务活动应当", false, .actFollow, "自愿、平等、无偿、互助的原则"⟩
theorem rule_7493a0f21be0_4 (e : Evidence) :
    review check_7493a0f21be0_4 e = .matched ↔ backed check_7493a0f21be0_4 e :=
  matched_iff check_7493a0f21be0_4 e
example : tests check_7493a0f21be0_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第十二条（节选）　殡仪服务人员应当遵守职业道德，
同一记录办理事项核对
-/
def check_76ae26ece708_12 : Rule :=
  ⟨"殡仪服务人员应当", false, .actObserve, "职业道德"⟩
theorem rule_76ae26ece708_12 (e : Evidence) :
    review check_76ae26ece708_12 e = .matched ↔ backed check_76ae26ece708_12 e :=
  matched_iff check_76ae26ece708_12 e
example : tests check_76ae26ece708_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第四十一条（节选）　桥梁应当设置防撞设施以及助航、桥梁警示等安全标志。
同一记录办理事项核对
-/
def check_229fb5a4feb6_41 : Rule :=
  ⟨"桥梁应当", false, .actSetUp, "防撞设施以及助航、桥梁警示等安全标志"⟩
theorem rule_229fb5a4feb6_41 (e : Evidence) :
    review check_229fb5a4feb6_41 e = .matched ↔ backed check_229fb5a4feb6_41 e :=
  matched_iff check_229fb5a4feb6_41 e
example : tests check_229fb5a4feb6_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第四十五条（节选）　根据防台风预警等级和应急需要，海事管理机构应当采取海上交通秩序管控、停止水上水下活动等措施。
同一记录办理事项核对
-/
def check_229fb5a4feb6_45 : Rule :=
  ⟨"根据防台风预警等级和应急需要，海事管理机构应当", false, .actTake, "海上交通秩序管控、停止水上水下活动等措施"⟩
theorem rule_229fb5a4feb6_45 (e : Evidence) :
    review check_229fb5a4feb6_45 e = .matched ↔ backed check_229fb5a4feb6_45 e :=
  matched_iff check_229fb5a4feb6_45 e
example : tests check_229fb5a4feb6_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第十条（节选）　在噪声敏感建筑物集中区域，禁止新建排放噪声的工业企业，改建、扩建工业企业的，应当采取有效措施防止工业噪声污染。
同一记录办理事项核对
-/
def check_64e94754a8af_10 : Rule :=
  ⟨"在噪声敏感建筑物集中区域，禁止新建排放噪声的工业企业，改建、扩建工业企业的，应当", false, .actTake, "有效措施防止工业噪声污染"⟩
theorem rule_64e94754a8af_10 (e : Evidence) :
    review check_64e94754a8af_10 e = .matched ↔ backed check_64e94754a8af_10 e :=
  matched_iff check_64e94754a8af_10 e
example : tests check_64e94754a8af_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第十六条（节选）　餐饮垃圾产生单位应当落实餐饮垃圾源头减量和分类工作责任，
同一记录办理事项核对
-/
def check_f7489d76a3d3_16 : Rule :=
  ⟨"餐饮垃圾产生单位应当", false, .actImplement, "餐饮垃圾源头减量和分类工作责任"⟩
theorem rule_f7489d76a3d3_16 (e : Evidence) :
    review check_f7489d76a3d3_16 e = .matched ↔ backed check_f7489d76a3d3_16 e :=
  matched_iff check_f7489d76a3d3_16 e
example : tests check_f7489d76a3d3_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第二十九条（节选）　可回收物、大件垃圾和有害垃圾应当建立收集点，
同一记录办理事项核对
-/
def check_f7489d76a3d3_29 : Rule :=
  ⟨"可回收物、大件垃圾和有害垃圾应当", false, .actBuild, "收集点"⟩
theorem rule_f7489d76a3d3_29 (e : Evidence) :
    review check_f7489d76a3d3_29 e = .matched ↔ backed check_f7489d76a3d3_29 e :=
  matched_iff check_f7489d76a3d3_29 e
example : tests check_f7489d76a3d3_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第四条（节选）　私营企业应当履行法律、法规规定的义务，
同一记录办理事项核对
-/
def check_25865606be1a_4 : Rule :=
  ⟨"私营企业应当", false, .actFulfill, "法律、法规规定的义务"⟩
theorem rule_25865606be1a_4 (e : Evidence) :
    review check_25865606be1a_4 e = .matched ↔ backed check_25865606be1a_4 e :=
  matched_iff check_25865606be1a_4 e
example : tests check_25865606be1a_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第三条（节选）　老年教育应当遵循公益性原则，
同一记录办理事项核对
-/
def check_d7bf4fdee09a_3 : Rule :=
  ⟨"老年教育应当", false, .actFollow, "公益性原则"⟩
theorem rule_d7bf4fdee09a_3 (e : Evidence) :
    review check_d7bf4fdee09a_3 e = .matched ↔ backed check_d7bf4fdee09a_3 e :=
  matched_iff check_d7bf4fdee09a_3 e
example : tests check_d7bf4fdee09a_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第四条（节选）　闽菜技艺文化保护工作应当遵循政府扶持、行业促进和社会参与相结合的原则，
同一记录办理事项核对
-/
def check_00618cc66b09_4 : Rule :=
  ⟨"闽菜技艺文化保护工作应当", false, .actFollow, "政府扶持、行业促进和社会参与相结合的原则"⟩
theorem rule_00618cc66b09_4 (e : Evidence) :
    review check_00618cc66b09_4 e = .matched ↔ backed check_00618cc66b09_4 e :=
  matched_iff check_00618cc66b09_4 e
example : tests check_00618cc66b09_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第十一条（节选）　市、县（市、区）文化主管部门应当建立本级代表性项目保护监测预警机制，
同一记录办理事项核对
-/
def check_f3a21e21da68_11 : Rule :=
  ⟨"市、县（市、区）文化主管部门应当", false, .actBuild, "本级代表性项目保护监测预警机制"⟩
theorem rule_f3a21e21da68_11 (e : Evidence) :
    review check_f3a21e21da68_11 e = .matched ↔ backed check_f3a21e21da68_11 e :=
  matched_iff check_f3a21e21da68_11 e
example : tests check_f3a21e21da68_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
