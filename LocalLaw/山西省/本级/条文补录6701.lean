import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第六条（节选）　各代表团应当配备专门工作人员，
同一记录办理事项核对
-/
def check_fdab52b8d9b8_6 : Rule :=
  ⟨"各代表团应当", false, .actEquip, "专门工作人员"⟩
theorem rule_fdab52b8d9b8_6 (e : Evidence) :
    review check_fdab52b8d9b8_6 e = .matched ↔ backed check_fdab52b8d9b8_6 e :=
  matched_iff check_fdab52b8d9b8_6 e
example : tests check_fdab52b8d9b8_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第二十八条（节选）　常务委员会会议设立旁听席，可以邀请民主党派、工商业联合会、人民团体、高等院校和其他单位派人到会旁听;经主任会议批准，
同一记录可选事项核对
-/
def check_091aa65d4696_28 : Rule :=
  ⟨"常务委员会会议设立旁听席，可以", true, .actInvite, "民主党派、工商业联合会、人民团体、高等院校和其他单位派人到会旁听;经主任会议批准"⟩
theorem rule_091aa65d4696_28 (e : Evidence) :
    review check_091aa65d4696_28 e = .matched ↔ backed check_091aa65d4696_28 e :=
  matched_iff check_091aa65d4696_28 e
example : tests check_091aa65d4696_28 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第二十四条（节选）　对列入常务委员会会议议程的议案，相关机构应当提供有关资料。
同一记录办理事项核对
-/
def check_b7c33371cae0_24 : Rule :=
  ⟨"对列入常务委员会会议议程的议案，相关机构应当", false, .actSupply, "有关资料"⟩
theorem rule_b7c33371cae0_24 (e : Evidence) :
    review check_b7c33371cae0_24 e = .matched ↔ backed check_b7c33371cae0_24 e :=
  matched_iff check_b7c33371cae0_24 e
example : tests check_b7c33371cae0_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第五十七条（节选）　如果提出的问题与原质询的问题无关，应当提出新的质询案。
同一记录办理事项核对
-/
def check_0e2a86c0d302_57 : Rule :=
  ⟨"如果提出的问题与原质询的问题无关，应当", false, .actPropose, "新的质询案"⟩
theorem rule_0e2a86c0d302_57 (e : Evidence) :
    review check_0e2a86c0d302_57 e = .matched ↔ backed check_0e2a86c0d302_57 e :=
  matched_iff check_0e2a86c0d302_57 e
example : tests check_0e2a86c0d302_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第三十四条（节选）　劳动关系协调委员会或者成员单位应当接受请求，
同一记录办理事项核对
-/
def check_fa111cf5f5b2_34 : Rule :=
  ⟨"劳动关系协调委员会或者成员单位应当", false, .actUndergo, "请求"⟩
theorem rule_fa111cf5f5b2_34 (e : Evidence) :
    review check_fa111cf5f5b2_34 e = .matched ↔ backed check_fa111cf5f5b2_34 e :=
  matched_iff check_fa111cf5f5b2_34 e
example : tests check_fa111cf5f5b2_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第十八条（节选）　职工人数在200人以上的企业，应当建立职工代表大会制度;100人以上200人以下的企业，
同一记录办理事项核对
-/
def check_eae9ad3893a9_18 : Rule :=
  ⟨"职工人数在200人以上的企业，应当", false, .actBuild, "职工代表大会制度;100人以上200人以下的企业"⟩
theorem rule_eae9ad3893a9_18 (e : Evidence) :
    review check_eae9ad3893a9_18 e = .matched ↔ backed check_eae9ad3893a9_18 e :=
  matched_iff check_eae9ad3893a9_18 e
example : tests check_eae9ad3893a9_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第五十四条（节选）　各级人民政府和有关部门应当完善政企沟通机制，
同一记录办理事项核对
-/
def check_1d01b2bea735_54 : Rule :=
  ⟨"各级人民政府和有关部门应当", false, .actImprove, "政企沟通机制"⟩
theorem rule_1d01b2bea735_54 (e : Evidence) :
    review check_1d01b2bea735_54 e = .matched ↔ backed check_1d01b2bea735_54 e :=
  matched_iff check_1d01b2bea735_54 e
example : tests check_1d01b2bea735_54 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第六条（节选）　村（居）民委员会应当配合做好传统村落保护发展工作，
同一记录办理事项核对
-/
def check_21c924dc56f4_6 : Rule :=
  ⟨"村（居）民委员会应当", false, .actAssist, "做好传统村落保护发展工作"⟩
theorem rule_21c924dc56f4_6 (e : Evidence) :
    review check_21c924dc56f4_6 e = .matched ↔ backed check_21c924dc56f4_6 e :=
  matched_iff check_21c924dc56f4_6 e
example : tests check_21c924dc56f4_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第五十三条（节选）　体育场馆的经营者、管理者或者体育赛事活动的组织者应当履行安全保障义务，
同一记录办理事项核对
-/
def check_87760d182a8a_53 : Rule :=
  ⟨"体育场馆的经营者、管理者或者体育赛事活动的组织者应当", false, .actFulfill, "安全保障义务"⟩
theorem rule_87760d182a8a_53 (e : Evidence) :
    review check_87760d182a8a_53 e = .matched ↔ backed check_87760d182a8a_53 e :=
  matched_iff check_87760d182a8a_53 e
example : tests check_87760d182a8a_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第二十条（节选）　价格制定和调整应当遵循合理补偿成本、促进节约用热、坚持公平负担的原则，
同一记录办理事项核对
-/
def check_e238e6cd1021_20 : Rule :=
  ⟨"价格制定和调整应当", false, .actFollow, "合理补偿成本、促进节约用热、坚持公平负担的原则"⟩
theorem rule_e238e6cd1021_20 (e : Evidence) :
    review check_e238e6cd1021_20 e = .matched ↔ backed check_e238e6cd1021_20 e :=
  matched_iff check_e238e6cd1021_20 e
example : tests check_e238e6cd1021_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第十七条（节选）　雁门关农牧交错带内设区的市、县（市、区）人民政府应当组织有关部门和单位，
同一记录办理事项核对
-/
def check_a060a236c9e1_17 : Rule :=
  ⟨"雁门关农牧交错带内设区的市、县（市、区）人民政府应当", false, .actOrganize, "有关部门和单位"⟩
theorem rule_a060a236c9e1_17 (e : Evidence) :
    review check_a060a236c9e1_17 e = .matched ↔ backed check_a060a236c9e1_17 e :=
  matched_iff check_a060a236c9e1_17 e
example : tests check_a060a236c9e1_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文节选
第六条（节选）　广播、电视、报刊、互联网等媒体应当开展优秀公共文化产品、公共文化活动、文化人才等宣传报道，
同一记录办理事项核对
-/
def check_e37694a748cb_6 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体应当", false, .actCarryOut, "优秀公共文化产品、公共文化活动、文化人才等宣传报道"⟩
theorem rule_e37694a748cb_6 (e : Evidence) :
    review check_e37694a748cb_6 e = .matched ↔ backed check_e37694a748cb_6 e :=
  matched_iff check_e37694a748cb_6 e
example : tests check_e37694a748cb_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第三十八条（节选）　县级以上人民政府及其发展和改革、科学技术、工业和信息化、财政、教育、人力资源和社会保障等部门及税务机关，应当落实国家和省创新驱动高质量发展的各项优惠政策，
同一记录办理事项核对
-/
def check_2a89dd8dc4c4_38 : Rule :=
  ⟨"县级以上人民政府及其发展和改革、科学技术、工业和信息化、财政、教育、人力资源和社会保障等部门及税务机关，应当", false, .actImplement, "国家和省创新驱动高质量发展的各项优惠政策"⟩
theorem rule_2a89dd8dc4c4_38 (e : Evidence) :
    review check_2a89dd8dc4c4_38 e = .matched ↔ backed check_2a89dd8dc4c4_38 e :=
  matched_iff check_2a89dd8dc4c4_38 e
example : tests check_2a89dd8dc4c4_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第二十一条（节选）　历史文化名城、名镇、名村和街区保护规划应当划定保护范围。
同一记录办理事项核对
-/
def check_19d203796cb7_21 : Rule :=
  ⟨"历史文化名城、名镇、名村和街区保护规划应当", false, .actDemarcate, "保护范围"⟩
theorem rule_19d203796cb7_21 (e : Evidence) :
    review check_19d203796cb7_21 e = .matched ↔ backed check_19d203796cb7_21 e :=
  matched_iff check_19d203796cb7_21 e
example : tests check_19d203796cb7_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第三十二条（节选）　城市、县人民政府应当履行历史建筑、传统风貌建筑保护责任，
同一记录办理事项核对
-/
def check_19d203796cb7_32 : Rule :=
  ⟨"城市、县人民政府应当", false, .actFulfill, "历史建筑、传统风貌建筑保护责任"⟩
theorem rule_19d203796cb7_32 (e : Evidence) :
    review check_19d203796cb7_32 e = .matched ↔ backed check_19d203796cb7_32 e :=
  matched_iff check_19d203796cb7_32 e
example : tests check_19d203796cb7_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第十三条（节选）　从事有色金属矿采选、有色金属冶炼、铅蓄电池制造、皮革及其制品制造、化学原料以及化学制品制造、电镀等的单位，应当执行重金属污染物排放总量控制制度，
同一记录办理事项核对
-/
def check_a3f3f8843a0e_13 : Rule :=
  ⟨"从事有色金属矿采选、有色金属冶炼、铅蓄电池制造、皮革及其制品制造、化学原料以及化学制品制造、电镀等的单位，应当", false, .actExecute, "重金属污染物排放总量控制制度"⟩
theorem rule_a3f3f8843a0e_13 (e : Evidence) :
    review check_a3f3f8843a0e_13 e = .matched ↔ backed check_a3f3f8843a0e_13 e :=
  matched_iff check_a3f3f8843a0e_13 e
example : tests check_a3f3f8843a0e_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第十五条（节选）　省、设区的市及有条件的县（市、区）应当建立方志馆，
同一记录办理事项核对
-/
def check_9b2b97be4d2e_15 : Rule :=
  ⟨"省、设区的市及有条件的县（市、区）应当", false, .actBuild, "方志馆"⟩
theorem rule_9b2b97be4d2e_15 (e : Evidence) :
    review check_9b2b97be4d2e_15 e = .matched ↔ backed check_9b2b97be4d2e_15 e :=
  matched_iff check_9b2b97be4d2e_15 e
example : tests check_9b2b97be4d2e_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
原文节选
第十二条（节选）　水源性高碘危害和饮水型地方性氟、砷中毒的防治应当采取改水降碘、降氟、降砷的措施。
同一记录办理事项核对
-/
def check_cc6f32264b6f_12 : Rule :=
  ⟨"水源性高碘危害和饮水型地方性氟、砷中毒的防治应当", false, .actTake, "改水降碘、降氟、降砷的措施"⟩
theorem rule_cc6f32264b6f_12 (e : Evidence) :
    review check_cc6f32264b6f_12 e = .matched ↔ backed check_cc6f32264b6f_12 e :=
  matched_iff check_cc6f32264b6f_12 e
example : tests check_cc6f32264b6f_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
原文节选
第十三条（节选）　燃煤污染型地方性氟中毒防治应当采取改良炉灶、使用清洁能源等措施。
同一记录办理事项核对
-/
def check_cc6f32264b6f_13 : Rule :=
  ⟨"燃煤污染型地方性氟中毒防治应当", false, .actTake, "改良炉灶、使用清洁能源等措施"⟩
theorem rule_cc6f32264b6f_13 (e : Evidence) :
    review check_cc6f32264b6f_13 e = .matched ↔ backed check_cc6f32264b6f_13 e :=
  matched_iff check_cc6f32264b6f_13 e
example : tests check_cc6f32264b6f_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
原文节选
第十五条（节选）　大骨节病防治应当采取改善饮食结构、改善环境卫生、易地搬迁等措施。
同一记录办理事项核对
-/
def check_cc6f32264b6f_15 : Rule :=
  ⟨"大骨节病防治应当", false, .actTake, "改善饮食结构、改善环境卫生、易地搬迁等措施"⟩
theorem rule_cc6f32264b6f_15 (e : Evidence) :
    review check_cc6f32264b6f_15 e = .matched ↔ backed check_cc6f32264b6f_15 e :=
  matched_iff check_cc6f32264b6f_15 e
example : tests check_cc6f32264b6f_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第九十二条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_5801dd930fe3_92 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_5801dd930fe3_92 (e : Evidence) :
    review check_5801dd930fe3_92 e = .matched ↔ backed check_5801dd930fe3_92 e :=
  matched_iff check_5801dd930fe3_92 e
example : tests check_5801dd930fe3_92 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第九条（节选）　广播、电视、报刊、互联网等媒体应当开展城乡垃圾源头减量、全程分类、资源化利用和无害化处理等公益宣传，
同一记录办理事项核对
-/
def check_87fdbc05e6f0_9 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体应当", false, .actCarryOut, "城乡垃圾源头减量、全程分类、资源化利用和无害化处理等公益宣传"⟩
theorem rule_87fdbc05e6f0_9 (e : Evidence) :
    review check_87fdbc05e6f0_9 e = .matched ↔ backed check_87fdbc05e6f0_9 e :=
  matched_iff check_87fdbc05e6f0_9 e
example : tests check_87fdbc05e6f0_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第十四条（节选）　房地产开发企业预售商品房，还应当公示商品房预售许可证;销售经济适用住房，
同一记录办理事项核对
-/
def check_f9c337ff9d6b_14 : Rule :=
  ⟨"房地产开发企业预售商品房，还应当", false, .actPost, "商品房预售许可证;销售经济适用住房"⟩
theorem rule_f9c337ff9d6b_14 (e : Evidence) :
    review check_f9c337ff9d6b_14 e = .matched ↔ backed check_f9c337ff9d6b_14 e :=
  matched_iff check_f9c337ff9d6b_14 e
example : tests check_f9c337ff9d6b_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第二十五条（节选）　房地产抵押，抵押人和抵押权人应当签订书面抵押合同。
同一记录办理事项核对
-/
def check_f9c337ff9d6b_25 : Rule :=
  ⟨"房地产抵押，抵押人和抵押权人应当", false, .actSign, "书面抵押合同"⟩
theorem rule_f9c337ff9d6b_25 (e : Evidence) :
    review check_f9c337ff9d6b_25 e = .matched ↔ backed check_f9c337ff9d6b_25 e :=
  matched_iff check_f9c337ff9d6b_25 e
example : tests check_f9c337ff9d6b_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第十条（节选）　外商投资企业工会应当设立女职工委员会;女职工不足二十五人的设女职工委员。
同一记录办理事项核对
-/
def check_0fb94d727ff2_10 : Rule :=
  ⟨"外商投资企业工会应当", false, .actCreate, "女职工委员会;女职工不足二十五人的设女职工委员"⟩
theorem rule_0fb94d727ff2_10 (e : Evidence) :
    review check_0fb94d727ff2_10 e = .matched ↔ backed check_0fb94d727ff2_10 e :=
  matched_iff check_0fb94d727ff2_10 e
example : tests check_0fb94d727ff2_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第十八条（节选）　外商投资企业工会帮助、指导职工签订劳动合同;企业变更或解除劳动合同，应当听取工会的意见。
同一记录办理事项核对
-/
def check_0fb94d727ff2_18 : Rule :=
  ⟨"外商投资企业工会帮助、指导职工签订劳动合同;企业变更或解除劳动合同，应当", false, .actHear, "工会的意见"⟩
theorem rule_0fb94d727ff2_18 (e : Evidence) :
    review check_0fb94d727ff2_18 e = .matched ↔ backed check_0fb94d727ff2_18 e :=
  matched_iff check_0fb94d727ff2_18 e
example : tests check_0fb94d727ff2_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第九条（节选）　新闻媒体应当开展学校安全知识及法律法规宣传，
同一记录办理事项核对
-/
def check_e27fb7a7b4a1_9 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "学校安全知识及法律法规宣传"⟩
theorem rule_e27fb7a7b4a1_9 (e : Evidence) :
    review check_e27fb7a7b4a1_9 e = .matched ↔ backed check_e27fb7a7b4a1_9 e :=
  matched_iff check_e27fb7a7b4a1_9 e
example : tests check_e27fb7a7b4a1_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第七条（节选）　省宗教团体对其设立的宗教院校应当履行办学主体责任，
同一记录办理事项核对
-/
def check_3db002981768_7 : Rule :=
  ⟨"省宗教团体对其设立的宗教院校应当", false, .actFulfill, "办学主体责任"⟩
theorem rule_3db002981768_7 (e : Evidence) :
    review check_3db002981768_7 e = .matched ↔ backed check_3db002981768_7 e :=
  matched_iff check_3db002981768_7 e
example : tests check_3db002981768_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第六条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_7c3410b654ad_6 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_7c3410b654ad_6 (e : Evidence) :
    review check_7c3410b654ad_6 e = .matched ↔ backed check_7c3410b654ad_6 e :=
  matched_iff check_7c3410b654ad_6 e
example : tests check_7c3410b654ad_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第二十八条（节选）　乡、镇的人民代表大会主席团或者县（市、区）人民代表大会常务委员会街道工作委员会应当建立代表联络站，
同一记录办理事项核对
-/
def check_7c3410b654ad_28 : Rule :=
  ⟨"乡、镇的人民代表大会主席团或者县（市、区）人民代表大会常务委员会街道工作委员会应当", false, .actBuild, "代表联络站"⟩
theorem rule_7c3410b654ad_28 (e : Evidence) :
    review check_7c3410b654ad_28 e = .matched ↔ backed check_7c3410b654ad_28 e :=
  matched_iff check_7c3410b654ad_28 e
example : tests check_7c3410b654ad_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第三十四条（节选）　代表联络站（点）应当完善代表接待群众档案登记工作。
同一记录办理事项核对
-/
def check_7c3410b654ad_34 : Rule :=
  ⟨"代表联络站（点）应当", false, .actImprove, "代表接待群众档案登记工作"⟩
theorem rule_7c3410b654ad_34 (e : Evidence) :
    review check_7c3410b654ad_34 e = .matched ↔ backed check_7c3410b654ad_34 e :=
  matched_iff check_7c3410b654ad_34 e
example : tests check_7c3410b654ad_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第四条（节选）　人民政府、人民法院和人民检察院应当接受常务委员会的监督，
同一记录办理事项核对
-/
def check_3b4db355cb08_4 : Rule :=
  ⟨"人民政府、人民法院和人民检察院应当", false, .actUndergo, "常务委员会的监督"⟩
theorem rule_3b4db355cb08_4 (e : Evidence) :
    review check_3b4db355cb08_4 e = .matched ↔ backed check_3b4db355cb08_4 e :=
  matched_iff check_3b4db355cb08_4 e
example : tests check_3b4db355cb08_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第八条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织常务委员会组成人员和本级人民代表大会代表，
同一记录可选事项核对
-/
def check_3b4db355cb08_8 : Rule :=
  ⟨"常务委员会听取和审议专项工作报告前，主任会议可以", true, .actOrganize, "常务委员会组成人员和本级人民代表大会代表"⟩
theorem rule_3b4db355cb08_8 (e : Evidence) :
    review check_3b4db355cb08_8 e = .matched ↔ backed check_3b4db355cb08_8 e :=
  matched_iff check_3b4db355cb08_8 e
example : tests check_3b4db355cb08_8 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第十条（节选）　制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，有关部门应当听取妇女联合会等妇女组织的意见，
同一记录办理事项核对
-/
def check_fac3b17b4d69_10 : Rule :=
  ⟨"制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，有关部门应当", false, .actHear, "妇女联合会等妇女组织的意见"⟩
theorem rule_fac3b17b4d69_10 (e : Evidence) :
    review check_fac3b17b4d69_10 e = .matched ↔ backed check_fac3b17b4d69_10 e :=
  matched_iff check_fac3b17b4d69_10 e
example : tests check_fac3b17b4d69_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第十九条（节选）　乡镇人民政府、街道办事处、村（居）民委员会应当建立健全妇女议事会议制度，
同一记录办理事项核对
-/
def check_fac3b17b4d69_19 : Rule :=
  ⟨"乡镇人民政府、街道办事处、村（居）民委员会应当", false, .actBuildAndImprove, "妇女议事会议制度"⟩
theorem rule_fac3b17b4d69_19 (e : Evidence) :
    review check_fac3b17b4d69_19 e = .matched ↔ backed check_fac3b17b4d69_19 e :=
  matched_iff check_fac3b17b4d69_19 e
example : tests check_fac3b17b4d69_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第二十七条（节选）　国有企业、集体企业以外的其他企业工会委员会应当建立健全民主管理工作制度，
同一记录办理事项核对
-/
def check_d71271ee31c6_27 : Rule :=
  ⟨"国有企业、集体企业以外的其他企业工会委员会应当", false, .actBuildAndImprove, "民主管理工作制度"⟩
theorem rule_d71271ee31c6_27 (e : Evidence) :
    review check_d71271ee31c6_27 e = .matched ↔ backed check_d71271ee31c6_27 e :=
  matched_iff check_d71271ee31c6_27 e
example : tests check_d71271ee31c6_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第二十八条（节选）　工会应当监督企业、事业单位、社会组织实行民主管理制度情况和职工代表大会决议执行情况、提案办理情况、厂（事）务公开实行情况，
同一记录办理事项核对
-/
def check_d71271ee31c6_28 : Rule :=
  ⟨"工会应当", false, .actOversee, "企业、事业单位、社会组织实行民主管理制度情况和职工代表大会决议执行情况、提案办理情况、厂（事）务公开实行情况"⟩
theorem rule_d71271ee31c6_28 (e : Evidence) :
    review check_d71271ee31c6_28 e = .matched ↔ backed check_d71271ee31c6_28 e :=
  matched_iff check_d71271ee31c6_28 e
example : tests check_d71271ee31c6_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当配合做好禁止食用陆生野生动物相关工作。
同一记录办理事项核对
-/
def check_d9f667b498b0_8 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当", false, .actAssist, "做好禁止食用陆生野生动物相关工作"⟩
theorem rule_d9f667b498b0_8 (e : Evidence) :
    review check_d9f667b498b0_8 e = .matched ↔ backed check_d9f667b498b0_8 e :=
  matched_iff check_d9f667b498b0_8 e
example : tests check_d9f667b498b0_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第二十二条（节选）　高等学校教师应当遵守新时代教师职业行为准则，
同一记录办理事项核对
-/
def check_ebe976809862_22 : Rule :=
  ⟨"高等学校教师应当", false, .actObserve, "新时代教师职业行为准则"⟩
theorem rule_ebe976809862_22 (e : Evidence) :
    review check_ebe976809862_22 e = .matched ↔ backed check_ebe976809862_22 e :=
  matched_iff check_ebe976809862_22 e
example : tests check_ebe976809862_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第十二条（节选）　养父母应当履行对未成年养子女的家庭教育义务。
同一记录办理事项核对
-/
def check_0ca0daf1bf8e_12 : Rule :=
  ⟨"养父母应当", false, .actFulfill, "对未成年养子女的家庭教育义务"⟩
theorem rule_0ca0daf1bf8e_12 (e : Evidence) :
    review check_0ca0daf1bf8e_12 e = .matched ↔ backed check_0ca0daf1bf8e_12 e :=
  matched_iff check_0ca0daf1bf8e_12 e
example : tests check_0ca0daf1bf8e_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第十六条（节选）　留守、流动、贫困、重病、重度残疾等特殊困境儿童的父母或者其他监护人履行家庭教育义务确有困难的，县级以上人民政府教育行政、民政等部门以及妇联应当提供家庭教育指导服务。
同一记录办理事项核对
-/
def check_0ca0daf1bf8e_16 : Rule :=
  ⟨"留守、流动、贫困、重病、重度残疾等特殊困境儿童的父母或者其他监护人履行家庭教育义务确有困难的，县级以上人民政府教育行政、民政等部门以及妇联应当", false, .actSupply, "家庭教育指导服务"⟩
theorem rule_0ca0daf1bf8e_16 (e : Evidence) :
    review check_0ca0daf1bf8e_16 e = .matched ↔ backed check_0ca0daf1bf8e_16 e :=
  matched_iff check_0ca0daf1bf8e_16 e
example : tests check_0ca0daf1bf8e_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文节选
第六条（节选）　广播、电视、报刊、互联网等媒体应当开展平安建设公益宣传，
同一记录办理事项核对
-/
def check_2398f0b83a2f_6 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体应当", false, .actCarryOut, "平安建设公益宣传"⟩
theorem rule_2398f0b83a2f_6 (e : Evidence) :
    review check_2398f0b83a2f_6 e = .matched ↔ backed check_2398f0b83a2f_6 e :=
  matched_iff check_2398f0b83a2f_6 e
example : tests check_2398f0b83a2f_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文节选
第三十一条（节选）　各级人民政府以及有关部门应当建立健全重大决策社会稳定风险评估机制，
同一记录办理事项核对
-/
def check_2398f0b83a2f_31 : Rule :=
  ⟨"各级人民政府以及有关部门应当", false, .actBuildAndImprove, "重大决策社会稳定风险评估机制"⟩
theorem rule_2398f0b83a2f_31 (e : Evidence) :
    review check_2398f0b83a2f_31 e = .matched ↔ backed check_2398f0b83a2f_31 e :=
  matched_iff check_2398f0b83a2f_31 e
example : tests check_2398f0b83a2f_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第三条（节选）　律师执业必须遵守宪法和法律，
同一记录办理事项核对
-/
def check_772230c88c82_3 : Rule :=
  ⟨"律师执业必须", false, .actObserve, "宪法和法律"⟩
theorem rule_772230c88c82_3 (e : Evidence) :
    review check_772230c88c82_3 e = .matched ↔ backed check_772230c88c82_3 e :=
  matched_iff check_772230c88c82_3 e
example : tests check_772230c88c82_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第九条（节选）　律师应当履行法律规定的法律援助义务。
同一记录办理事项核对
-/
def check_772230c88c82_9 : Rule :=
  ⟨"律师应当", false, .actFulfill, "法律规定的法律援助义务"⟩
theorem rule_772230c88c82_9 (e : Evidence) :
    review check_772230c88c82_9 e = .matched ↔ backed check_772230c88c82_9 e :=
  matched_iff check_772230c88c82_9 e
example : tests check_772230c88c82_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第五十四条（节选）　不可移动文物管理机构、文物收藏单位和其他收藏文物的单位，应当履行消防安全职责，
同一记录办理事项核对
-/
def check_b8ccdbd0218a_54 : Rule :=
  ⟨"不可移动文物管理机构、文物收藏单位和其他收藏文物的单位，应当", false, .actFulfill, "消防安全职责"⟩
theorem rule_b8ccdbd0218a_54 (e : Evidence) :
    review check_b8ccdbd0218a_54 e = .matched ↔ backed check_b8ccdbd0218a_54 e :=
  matched_iff check_b8ccdbd0218a_54 e
example : tests check_b8ccdbd0218a_54 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第十条（节选）　省、市（地）以及具备发展旅游业条件的县（市、区）人民政府应当安排一定的旅游发展资金，
同一记录办理事项核对
-/
def check_d1eefdaebe9d_10 : Rule :=
  ⟨"省、市（地）以及具备发展旅游业条件的县（市、区）人民政府应当", false, .actArrange, "一定的旅游发展资金"⟩
theorem rule_d1eefdaebe9d_10 (e : Evidence) :
    review check_d1eefdaebe9d_10 e = .matched ↔ backed check_d1eefdaebe9d_10 e :=
  matched_iff check_d1eefdaebe9d_10 e
example : tests check_d1eefdaebe9d_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第四十八条（节选）　旅游者应当遵守有关法律、法规的规定和社会公德，
同一记录办理事项核对
-/
def check_d1eefdaebe9d_48 : Rule :=
  ⟨"旅游者应当", false, .actObserve, "有关法律、法规的规定和社会公德"⟩
theorem rule_d1eefdaebe9d_48 (e : Evidence) :
    review check_d1eefdaebe9d_48 e = .matched ↔ backed check_d1eefdaebe9d_48 e :=
  matched_iff check_d1eefdaebe9d_48 e
example : tests check_d1eefdaebe9d_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第二十四条（节选）　提名候选人应当设立秘密写票处。
同一记录办理事项核对
-/
def check_f0dd1ae32a6b_24 : Rule :=
  ⟨"提名候选人应当", false, .actCreate, "秘密写票处"⟩
theorem rule_f0dd1ae32a6b_24 (e : Evidence) :
    review check_f0dd1ae32a6b_24 e = .matched ↔ backed check_f0dd1ae32a6b_24 e :=
  matched_iff check_f0dd1ae32a6b_24 e
example : tests check_f0dd1ae32a6b_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第二十一条（节选）　林木种子经营者应当遵守有关法律、法规的规定，
同一记录办理事项核对
-/
def check_a376b6d26471_21 : Rule :=
  ⟨"林木种子经营者应当", false, .actObserve, "有关法律、法规的规定"⟩
theorem rule_a376b6d26471_21 (e : Evidence) :
    review check_a376b6d26471_21 e = .matched ↔ backed check_a376b6d26471_21 e :=
  matched_iff check_a376b6d26471_21 e
example : tests check_a376b6d26471_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第二十一条（节选）　档案馆应当制定档案利用办法，
同一记录办理事项核对
-/
def check_41982529919a_21 : Rule :=
  ⟨"档案馆应当", false, .actMake, "档案利用办法"⟩
theorem rule_41982529919a_21 (e : Evidence) :
    review check_41982529919a_21 e = .matched ↔ backed check_41982529919a_21 e :=
  matched_iff check_41982529919a_21 e
example : tests check_41982529919a_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第十九条（节选）　建设单位组织竣工验收，应当邀请相关专家和建筑节能管理机构的人员，
同一记录办理事项核对
-/
def check_fe8bf1208709_19 : Rule :=
  ⟨"建设单位组织竣工验收，应当", false, .actInvite, "相关专家和建筑节能管理机构的人员"⟩
theorem rule_fe8bf1208709_19 (e : Evidence) :
    review check_fe8bf1208709_19 e = .matched ↔ backed check_fe8bf1208709_19 e :=
  matched_iff check_fe8bf1208709_19 e
example : tests check_fe8bf1208709_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第二十七条（节选）　接到报告后，当地人民政府应当组织气象主管机构和民政等部门进行调查，
同一记录办理事项核对
-/
def check_19e7972f0834_27 : Rule :=
  ⟨"接到报告后，当地人民政府应当", false, .actOrganize, "气象主管机构和民政等部门进行调查"⟩
theorem rule_19e7972f0834_27 (e : Evidence) :
    review check_19e7972f0834_27 e = .matched ↔ backed check_19e7972f0834_27 e :=
  matched_iff check_19e7972f0834_27 e
example : tests check_19e7972f0834_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第二十五条（节选）　在汾河流域内输送、存贮废水和污水的管道、沟渠、坑塘等，应当采取防渗漏措施。
同一记录办理事项核对
-/
def check_65a5093646bd_25 : Rule :=
  ⟨"在汾河流域内输送、存贮废水和污水的管道、沟渠、坑塘等，应当", false, .actTake, "防渗漏措施"⟩
theorem rule_65a5093646bd_25 (e : Evidence) :
    review check_65a5093646bd_25 e = .matched ↔ backed check_65a5093646bd_25 e :=
  matched_iff check_65a5093646bd_25 e
example : tests check_65a5093646bd_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第五十四条（节选）　规划或者设置的车位、车库，应当明确产权性质，
同一记录办理事项核对
-/
def check_17b1f4937134_54 : Rule :=
  ⟨"规划或者设置的车位、车库，应当", false, .actSpecify, "产权性质"⟩
theorem rule_17b1f4937134_54 (e : Evidence) :
    review check_17b1f4937134_54 e = .matched ↔ backed check_17b1f4937134_54 e :=
  matched_iff check_17b1f4937134_54 e
example : tests check_17b1f4937134_54 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第七条（节选）　电力设施所有权人应当制定本单位电力设施突发事件应急预案，
同一记录办理事项核对
-/
def check_4992678c1e0e_7 : Rule :=
  ⟨"电力设施所有权人应当", false, .actMake, "本单位电力设施突发事件应急预案"⟩
theorem rule_4992678c1e0e_7 (e : Evidence) :
    review check_4992678c1e0e_7 e = .matched ↔ backed check_4992678c1e0e_7 e :=
  matched_iff check_4992678c1e0e_7 e
example : tests check_4992678c1e0e_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第二十七条（节选）　物业服务人应当落实安全管理责任，
同一记录办理事项核对
-/
def check_dadaa28b07cc_27 : Rule :=
  ⟨"物业服务人应当", false, .actImplement, "安全管理责任"⟩
theorem rule_dadaa28b07cc_27 (e : Evidence) :
    review check_dadaa28b07cc_27 e = .matched ↔ backed check_dadaa28b07cc_27 e :=
  matched_iff check_dadaa28b07cc_27 e
example : tests check_dadaa28b07cc_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第二十九条（节选）　电子商务平台经营者应当履行知识产权保护义务，
同一记录办理事项核对
-/
def check_89a4654f3225_29 : Rule :=
  ⟨"电子商务平台经营者应当", false, .actFulfill, "知识产权保护义务"⟩
theorem rule_89a4654f3225_29 (e : Evidence) :
    review check_89a4654f3225_29 e = .matched ↔ backed check_89a4654f3225_29 e :=
  matched_iff check_89a4654f3225_29 e
example : tests check_89a4654f3225_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第六条（节选）　老年人的子女及其他负有赡养义务的人，应当履行对老年人经济上供养、生活上照料和精神上慰藉的义务。
同一记录办理事项核对
-/
def check_c63211af4537_6 : Rule :=
  ⟨"老年人的子女及其他负有赡养义务的人，应当", false, .actFulfill, "对老年人经济上供养、生活上照料和精神上慰藉的义务"⟩
theorem rule_c63211af4537_6 (e : Evidence) :
    review check_c63211af4537_6 e = .matched ↔ backed check_c63211af4537_6 e :=
  matched_iff check_c63211af4537_6 e
example : tests check_c63211af4537_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文节选
第十一条（节选）　林地、草地使用权人以及牲畜所有人、饲养人应当遵守禁牧、轮牧、休牧有关法律、法规，
同一记录办理事项核对
-/
def check_7b8bf3112d48_11 : Rule :=
  ⟨"林地、草地使用权人以及牲畜所有人、饲养人应当", false, .actObserve, "禁牧、轮牧、休牧有关法律、法规"⟩
theorem rule_7b8bf3112d48_11 (e : Evidence) :
    review check_7b8bf3112d48_11 e = .matched ↔ backed check_7b8bf3112d48_11 e :=
  matched_iff check_7b8bf3112d48_11 e
example : tests check_7b8bf3112d48_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第十条（节选）　私营企业工会应当建立女职工委员会，
同一记录办理事项核对
-/
def check_8ebf19f43179_10 : Rule :=
  ⟨"私营企业工会应当", false, .actBuild, "女职工委员会"⟩
theorem rule_8ebf19f43179_10 (e : Evidence) :
    review check_8ebf19f43179_10 e = .matched ↔ backed check_8ebf19f43179_10 e :=
  matched_iff check_8ebf19f43179_10 e
example : tests check_8ebf19f43179_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第二十七条（节选）　县级以上红十字会应当建立健全信息公开制度，
同一记录办理事项核对
-/
def check_ff18f64d3188_27 : Rule :=
  ⟨"县级以上红十字会应当", false, .actBuildAndImprove, "信息公开制度"⟩
theorem rule_ff18f64d3188_27 (e : Evidence) :
    review check_ff18f64d3188_27 e = .matched ↔ backed check_ff18f64d3188_27 e :=
  matched_iff check_ff18f64d3188_27 e
example : tests check_ff18f64d3188_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第二十四条（节选）　公民、法人、其他组织申请启动行政执法程序应当采取书面形式（包括数据电文形式）。
同一记录办理事项核对
-/
def check_c7eb78371378_24 : Rule :=
  ⟨"公民、法人、其他组织申请启动行政执法程序应当", false, .actTake, "书面形式（包括数据电文形式）"⟩
theorem rule_c7eb78371378_24 (e : Evidence) :
    review check_c7eb78371378_24 e = .matched ↔ backed check_c7eb78371378_24 e :=
  matched_iff check_c7eb78371378_24 e
example : tests check_c7eb78371378_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第七条（节选）　辅警招聘应当遵循公开、平等、竞争、择优的原则，
同一记录办理事项核对
-/
def check_ffd170fc038b_7 : Rule :=
  ⟨"辅警招聘应当", false, .actFollow, "公开、平等、竞争、择优的原则"⟩
theorem rule_ffd170fc038b_7 (e : Evidence) :
    review check_ffd170fc038b_7 e = .matched ↔ backed check_ffd170fc038b_7 e :=
  matched_iff check_ffd170fc038b_7 e
example : tests check_ffd170fc038b_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第二十七条（节选）　县级以上人民政府有关主管部门和企业、事业单位应当制定具体的计量管理办法和规章制度，
同一记录办理事项核对
-/
def check_e2127be64680_27 : Rule :=
  ⟨"县级以上人民政府有关主管部门和企业、事业单位应当", false, .actMake, "具体的计量管理办法和规章制度"⟩
theorem rule_e2127be64680_27 (e : Evidence) :
    review check_e2127be64680_27 e = .matched ↔ backed check_e2127be64680_27 e :=
  matched_iff check_e2127be64680_27 e
example : tests check_e2127be64680_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第二十七条（节选）　通信设施所有权人或者其委托的管理人应当建立健全安全管理制度，
同一记录办理事项核对
-/
def check_c877cf91a0ca_27 : Rule :=
  ⟨"通信设施所有权人或者其委托的管理人应当", false, .actBuildAndImprove, "安全管理制度"⟩
theorem rule_c877cf91a0ca_27 (e : Evidence) :
    review check_c877cf91a0ca_27 e = .matched ↔ backed check_c877cf91a0ca_27 e :=
  matched_iff check_c877cf91a0ca_27 e
example : tests check_c877cf91a0ca_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第三十一条（节选）　单位或者个人在通信设施安全保护区内施工前，应当通知通信设施所有权人，
同一记录办理事项核对
-/
def check_c877cf91a0ca_31 : Rule :=
  ⟨"单位或者个人在通信设施安全保护区内施工前，应当", false, .actNotify, "通信设施所有权人"⟩
theorem rule_c877cf91a0ca_31 (e : Evidence) :
    review check_c877cf91a0ca_31 e = .matched ↔ backed check_c877cf91a0ca_31 e :=
  matched_iff check_c877cf91a0ca_31 e
example : tests check_c877cf91a0ca_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第四十四条（节选）　道路运输监督检查车辆应当配备专用的标志和示警灯。
同一记录办理事项核对
-/
def check_299b4f41a4cb_44 : Rule :=
  ⟨"道路运输监督检查车辆应当", false, .actEquip, "专用的标志和示警灯"⟩
theorem rule_299b4f41a4cb_44 (e : Evidence) :
    review check_299b4f41a4cb_44 e = .matched ↔ backed check_299b4f41a4cb_44 e :=
  matched_iff check_299b4f41a4cb_44 e
example : tests check_299b4f41a4cb_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第十条（节选）　较大的车站、机场、旅游景区、宾馆和高等院校，应当设置提供邮政普遍服务的邮政营业场所，
同一记录办理事项核对
-/
def check_0a109722ec7b_10 : Rule :=
  ⟨"较大的车站、机场、旅游景区、宾馆和高等院校，应当", false, .actSetUp, "提供邮政普遍服务的邮政营业场所"⟩
theorem rule_0a109722ec7b_10 (e : Evidence) :
    review check_0a109722ec7b_10 e = .matched ↔ backed check_0a109722ec7b_10 e :=
  matched_iff check_0a109722ec7b_10 e
example : tests check_0a109722ec7b_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第十六条（节选）　报刊、广播、电视等新闻媒体和网络服务提供者应当履行公益法治宣传义务，
同一记录办理事项核对
-/
def check_e2e5ce352c7f_16 : Rule :=
  ⟨"报刊、广播、电视等新闻媒体和网络服务提供者应当", false, .actFulfill, "公益法治宣传义务"⟩
theorem rule_e2e5ce352c7f_16 (e : Evidence) :
    review check_e2e5ce352c7f_16 e = .matched ↔ backed check_e2e5ce352c7f_16 e :=
  matched_iff check_e2e5ce352c7f_16 e
example : tests check_e2e5ce352c7f_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第三十八条（节选）　广播、电视、报刊、网站等媒体应当开展食品安全法律、法规以及食品安全知识的公益宣传，
同一记录办理事项核对
-/
def check_e87f9fb5337d_38 : Rule :=
  ⟨"广播、电视、报刊、网站等媒体应当", false, .actCarryOut, "食品安全法律、法规以及食品安全知识的公益宣传"⟩
theorem rule_e87f9fb5337d_38 (e : Evidence) :
    review check_e87f9fb5337d_38 e = .matched ↔ backed check_e87f9fb5337d_38 e :=
  matched_iff check_e87f9fb5337d_38 e
example : tests check_e87f9fb5337d_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
