import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第二十二条（节选）　对于涉外专利侵权纠纷、假冒专利案件以及行为发生地涉及两个以上设区的市的跨区域专利侵权纠纷、假冒专利案件，设区的市人民政府管理专利工作的部门可以报请省人民政府管理专利工作的部门协调处理、查处。
可选申请及提议
-/
def check_d0d27f7af7c3_22 : Rule := ⟨"对于涉外专利侵权纠纷、假冒专利案件以及行为发生地涉及两个以上设区的市的跨区域专利侵权纠纷、假冒专利案件，设区的市人民政府管理专利工作的部门", none, none, .request, "报请", "省人民政府管理专利工作的部门协调处理、查处"⟩
theorem rule_d0d27f7af7c3_22 (e : Evidence) (c : Claim) :
    review check_d0d27f7af7c3_22 e c = .supported ↔ supported check_d0d27f7af7c3_22 e c :=
  supported_iff check_d0d27f7af7c3_22 e c
example : tests check_d0d27f7af7c3_22 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第十五条（节选）　县级以上人民政府及其有关部门可以通过弹性年期出让、先租后让、租让结合、长期租赁等多种方式向中小企业供应土地，
可选办理方式
-/
def check_8d41e432a84e_15 : Rule := ⟨"县级以上人民政府及其有关部门", none, none, .method, "通过", "弹性年期出让、先租后让、租让结合、长期租赁等多种方式向中小企业供应土地"⟩
theorem rule_8d41e432a84e_15 (e : Evidence) (c : Claim) :
    review check_8d41e432a84e_15 e c = .supported ↔ supported check_8d41e432a84e_15 e c :=
  supported_iff check_8d41e432a84e_15 e c
example : tests check_8d41e432a84e_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第十七条（节选）　农村集体经济组织在符合规划和用途管制的前提下,可以依法使用农村集体经营性建设用地创办中小企业，
可选办理方式
-/
def check_8d41e432a84e_17 : Rule := ⟨"农村集体经济组织在符合规划和用途管制的前提下,", none, some "依法", .method, "使用", "农村集体经营性建设用地创办中小企业"⟩
theorem rule_8d41e432a84e_17 (e : Evidence) (c : Claim) :
    review check_8d41e432a84e_17 e c = .supported ↔ supported check_8d41e432a84e_17 e c :=
  supported_iff check_8d41e432a84e_17 e c
example : tests check_8d41e432a84e_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第三十六条（节选）　省人大常委会可以组织常委会组成人员和代表，
可选组织及规划
-/
def check_4a7ff8c618e2_36 : Rule := ⟨"省人大常委会", none, none, .organization, "组织", "常委会组成人员和代表"⟩
theorem rule_4a7ff8c618e2_36 (e : Evidence) (c : Claim) :
    review check_4a7ff8c618e2_36 e c = .supported ↔ supported check_4a7ff8c618e2_36 e c :=
  supported_iff check_4a7ff8c618e2_36 e c
example : tests check_4a7ff8c618e2_36 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第十八条（节选）　主任会议认为必要时，可以要求有关机关补充材料。
可选申请及提议
-/
def check_ed6cacded8fd_18 : Rule := ⟨"主任会议认为必要时，", none, none, .request, "要求", "有关机关补充材料"⟩
theorem rule_ed6cacded8fd_18 (e : Evidence) (c : Claim) :
    review check_ed6cacded8fd_18 e c = .supported ↔ supported check_ed6cacded8fd_18 e c :=
  supported_iff check_ed6cacded8fd_18 e c
example : tests check_ed6cacded8fd_18 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文节选
第十一条（节选）　船舶可以使用清洁能源、新能源、船载蓄电装置或者尾气后处理等替代措施满足船舶大气排放控制要求。
可选办理方式
-/
def check_af2fb4a244c4_11 : Rule := ⟨"船舶", none, none, .method, "使用", "清洁能源、新能源、船载蓄电装置或者尾气后处理等替代措施满足船舶大气排放控制要求"⟩
theorem rule_af2fb4a244c4_11 (e : Evidence) (c : Claim) :
    review check_af2fb4a244c4_11 e c = .supported ↔ supported check_af2fb4a244c4_11 e c :=
  supported_iff check_af2fb4a244c4_11 e c
example : tests check_af2fb4a244c4_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第六条（节选）　常务委员会对司法机关开展执法检查，可以通过实地考察、随机抽查、召开座谈会、个别走访、网络调查、问卷调查、抽样调查、设立专线电话、查阅有关资料等途径了解情况，
可选办理方式
-/
def check_65abac0ec069_6 : Rule := ⟨"常务委员会对司法机关开展执法检查，", none, none, .method, "通过", "实地考察、随机抽查、召开座谈会、个别走访、网络调查、问卷调查、抽样调查、设立专线电话、查阅有关资料等途径了解情况"⟩
theorem rule_65abac0ec069_6 (e : Evidence) (c : Claim) :
    review check_65abac0ec069_6 e c = .supported ↔ supported check_65abac0ec069_6 e c :=
  supported_iff check_65abac0ec069_6 e c
example : tests check_65abac0ec069_6 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第十二条（节选）　常务委员会组成人员需要对司法机关工作提出质询的，五人以上联名可以依法提出质询案。
可选申请及提议
-/
def check_65abac0ec069_12 : Rule := ⟨"常务委员会组成人员需要对司法机关工作提出质询的，五人以上联名", none, some "依法", .request, "提出", "质询案"⟩
theorem rule_65abac0ec069_12 (e : Evidence) (c : Claim) :
    review check_65abac0ec069_12 e c = .supported ↔ supported check_65abac0ec069_12 e c :=
  supported_iff check_65abac0ec069_12 e c
example : tests check_65abac0ec069_12 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第二十条（节选）　对司法机关办理的案件，常务委员会可以要求司法机关开展案件质量评查，
可选申请及提议
-/
def check_65abac0ec069_20 : Rule := ⟨"对司法机关办理的案件，常务委员会", none, none, .request, "要求", "司法机关开展案件质量评查"⟩
theorem rule_65abac0ec069_20 (e : Evidence) (c : Claim) :
    review check_65abac0ec069_20 e c = .supported ↔ supported check_65abac0ec069_20 e c :=
  supported_iff check_65abac0ec069_20 e c
example : tests check_65abac0ec069_20 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第十五条（节选）　常务委员会举行会议时，可以召开全体会议、分组会议，
可选议事与提交程序
-/
def check_f3694bfb8133_15 : Rule := ⟨"常务委员会举行会议时，", none, none, .convene, "召开", "全体会议、分组会议"⟩
theorem rule_f3694bfb8133_15 (e : Evidence) (c : Claim) :
    review check_f3694bfb8133_15 e c = .supported ↔ supported check_f3694bfb8133_15 e c :=
  supported_iff check_f3694bfb8133_15 e c
example : tests check_f3694bfb8133_15 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第二十四条（节选）　主任会议可以委托常务委员会工作机构起草议案，
可选委托、授权及邀请
-/
def check_f3694bfb8133_24 : Rule := ⟨"主任会议", none, none, .entrust, "委托", "常务委员会工作机构起草议案"⟩
theorem rule_f3694bfb8133_24 (e : Evidence) (c : Claim) :
    review check_f3694bfb8133_24 e c = .supported ↔ supported check_f3694bfb8133_24 e c :=
  supported_iff check_f3694bfb8133_24 e c
example : tests check_f3694bfb8133_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第三十一条（节选）　其他专项工作，省人民政府可以委托有关部门的正职向常务委员会全体会议报告。
可选委托、授权及邀请
-/
def check_f3694bfb8133_31 : Rule := ⟨"其他专项工作，省人民政府", none, none, .entrust, "委托", "有关部门的正职向常务委员会全体会议报告"⟩
theorem rule_f3694bfb8133_31 (e : Evidence) (c : Claim) :
    review check_f3694bfb8133_31 e c = .supported ↔ supported check_f3694bfb8133_31 e c :=
  supported_iff check_f3694bfb8133_31 e c
example : tests check_f3694bfb8133_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第四十条（节选）　事先提出要求，经会议主持人同意，可以延长发言时间。
可选决策程序
-/
def check_f3694bfb8133_40 : Rule := ⟨"事先提出要求，经会议主持人同意，", some "经会议主持人同意", none, .decision, "延长", "发言时间"⟩
theorem rule_f3694bfb8133_40 (e : Evidence) (c : Claim) :
    review check_f3694bfb8133_40 e c = .supported ↔ supported check_f3694bfb8133_40 e c :=
  supported_iff check_f3694bfb8133_40 e c
example : tests check_f3694bfb8133_40 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第二十一条（节选）　大会秘书处由秘书长和副秘书长若干人组成，可以设立若干工作机构。
可选组织及规划
-/
def check_e331197abdc3_21 : Rule := ⟨"大会秘书处由秘书长和副秘书长若干人组成，", none, none, .organization, "设立", "若干工作机构"⟩
theorem rule_e331197abdc3_21 (e : Evidence) (c : Claim) :
    review check_e331197abdc3_21 e c = .supported ↔ supported check_e331197abdc3_21 e c :=
  supported_iff check_e331197abdc3_21 e c
example : tests check_e331197abdc3_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第四十五条（节选）　省人民代表大会的预选，可以举行大会全体会议进行，
可选议事与提交程序
-/
def check_e331197abdc3_45 : Rule := ⟨"省人民代表大会的预选，", none, none, .convene, "举行", "大会全体会议进行"⟩
theorem rule_e331197abdc3_45 (e : Evidence) (c : Claim) :
    review check_e331197abdc3_45 e c = .supported ↔ supported check_e331197abdc3_45 e c :=
  supported_iff check_e331197abdc3_45 e c
example : tests check_e331197abdc3_45 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第七条（节选）　上级工会可以派员对职工方协商代表进行业务培训、指导，
可选委托、授权及邀请
-/
def check_2e375e61cdda_7 : Rule := ⟨"上级工会", none, none, .entrust, "派员", "对职工方协商代表进行业务培训、指导"⟩
theorem rule_2e375e61cdda_7 (e : Evidence) (c : Claim) :
    review check_2e375e61cdda_7 e c = .supported ↔ supported check_2e375e61cdda_7 e c :=
  supported_iff check_2e375e61cdda_7 e c
example : tests check_2e375e61cdda_7 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第十五条（节选）　县级以上人力资源社会保障行政主管部门、工会、企业代表组织，可以聘任集体协商指导员，
可选办理方式
-/
def check_2e375e61cdda_15 : Rule := ⟨"县级以上人力资源社会保障行政主管部门、工会、企业代表组织，", none, none, .method, "聘任", "集体协商指导员"⟩
theorem rule_2e375e61cdda_15 (e : Evidence) (c : Claim) :
    review check_2e375e61cdda_15 e c = .supported ↔ supported check_2e375e61cdda_15 e c :=
  supported_iff check_2e375e61cdda_15 e c
example : tests check_2e375e61cdda_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第四十五条（节选）　因履行集体合同发生争议，经协商解决不成的，职工方或者企业可以依法申请仲裁、提起诉讼。
可选申请及提议
-/
def check_2e375e61cdda_45 : Rule := ⟨"因履行集体合同发生争议，经协商解决不成的，职工方或者企业", none, some "依法", .request, "申请", "仲裁、提起诉讼"⟩
theorem rule_2e375e61cdda_45 (e : Evidence) (c : Claim) :
    review check_2e375e61cdda_45 e c = .supported ↔ supported check_2e375e61cdda_45 e c :=
  supported_iff check_2e375e61cdda_45 e c
example : tests check_2e375e61cdda_45 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第十条（节选）　设区的市、县级人民政府体育行政主管部门根据需要可以编制公共体育设施建设规划，
可选组织及规划
-/
def check_d0ae82183e88_10 : Rule := ⟨"设区的市、县级人民政府体育行政主管部门根据需要", none, none, .organization, "编制", "公共体育设施建设规划"⟩
theorem rule_d0ae82183e88_10 (e : Evidence) (c : Claim) :
    review check_d0ae82183e88_10 e c = .supported ↔ supported check_d0ae82183e88_10 e c :=
  supported_iff check_d0ae82183e88_10 e c
example : tests check_d0ae82183e88_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第十八条（节选）　鼓励企业建立完善技术创新奖励机制，对在技术创新中作出突出贡献的人员，可以采取新产品销售提成或者给予股权、期权等形式予以奖励。
可选办理方式
-/
def check_7f143edc13b5_18 : Rule := ⟨"鼓励企业建立完善技术创新奖励机制，对在技术创新中作出突出贡献的人员，", none, none, .method, "采取", "新产品销售提成或者给予股权、期权等形式予以奖励"⟩
theorem rule_7f143edc13b5_18 (e : Evidence) (c : Claim) :
    review check_7f143edc13b5_18 e c = .supported ↔ supported check_7f143edc13b5_18 e c :=
  supported_iff check_7f143edc13b5_18 e c
example : tests check_7f143edc13b5_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第三十七条（节选）　引导融资性担保机构、融资租赁机构为中小微企业技术创新融资提供服务，可以按照国家有关规定落实相关税收优惠政策，实施补偿和奖励。
可选办理方式
-/
def check_7f143edc13b5_37 : Rule := ⟨"引导融资性担保机构、融资租赁机构为中小微企业技术创新融资提供服务，", none, some "按照国家有关规定落实相关税收优惠政策", .method, "实施", "补偿和奖励"⟩
theorem rule_7f143edc13b5_37 (e : Evidence) (c : Claim) :
    review check_7f143edc13b5_37 e c = .supported ↔ supported check_7f143edc13b5_37 e c :=
  supported_iff check_7f143edc13b5_37 e c
example : tests check_7f143edc13b5_37 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第十二条（节选）　散装水泥、预拌混凝土、预拌砂浆的新技术、新工艺、新产品的研究开发和应用，以及符合发展规划的生产项目的建设及技术改造，可以按照国家和本省有关规定享受资金补贴。
可选办理方式
-/
def check_9a942f8bab6c_12 : Rule := ⟨"散装水泥、预拌混凝土、预拌砂浆的新技术、新工艺、新产品的研究开发和应用，以及符合发展规划的生产项目的建设及技术改造，", none, some "按照国家和本省有关规定", .method, "享受", "资金补贴"⟩
theorem rule_9a942f8bab6c_12 (e : Evidence) (c : Claim) :
    review check_9a942f8bab6c_12 e c = .supported ↔ supported check_9a942f8bab6c_12 e c :=
  supported_iff check_9a942f8bab6c_12 e c
example : tests check_9a942f8bab6c_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第四十七条（节选）　省人民政府及其有关部门、有条件的设区的市人民政府可以依法依规设立政府投资基金，
可选组织及规划
-/
def check_094226f769fc_47 : Rule := ⟨"省人民政府及其有关部门、有条件的设区的市人民政府", none, some "依法依规", .organization, "设立", "政府投资基金"⟩
theorem rule_094226f769fc_47 (e : Evidence) (c : Claim) :
    review check_094226f769fc_47 e c = .supported ↔ supported check_094226f769fc_47 e c :=
  supported_iff check_094226f769fc_47 e c
example : tests check_094226f769fc_47 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第十五条（节选）　不具备条件的，可以按照民主、自愿的原则，委托农村经营管理机构或者会计服务机构代理记账，
可选委托、授权及邀请
-/
def check_93c79d4d222c_15 : Rule := ⟨"不具备条件的，", none, some "按照民主、自愿的原则", .entrust, "委托", "农村经营管理机构或者会计服务机构代理记账"⟩
theorem rule_93c79d4d222c_15 (e : Evidence) (c : Claim) :
    review check_93c79d4d222c_15 e c = .supported ↔ supported check_93c79d4d222c_15 e c :=
  supported_iff check_93c79d4d222c_15 e c
example : tests check_93c79d4d222c_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第三十一条（节选）　医调委根据调解需要，可以委派一名或者数名人民调解员进行调解，
可选委托、授权及邀请
-/
def check_fe38963de0b1_31 : Rule := ⟨"医调委根据调解需要，", none, none, .entrust, "委派", "一名或者数名人民调解员进行调解"⟩
theorem rule_fe38963de0b1_31 (e : Evidence) (c : Claim) :
    review check_fe38963de0b1_31 e c = .supported ↔ supported check_fe38963de0b1_31 e c :=
  supported_iff check_fe38963de0b1_31 e c
example : tests check_fe38963de0b1_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第三十六条（节选）　不能写选票的选民，可以委托他信任的人代写，
可选委托、授权及邀请
-/
def check_8cc259167bfe_36 : Rule := ⟨"不能写选票的选民，", none, none, .entrust, "委托", "他信任的人代写"⟩
theorem rule_8cc259167bfe_36 (e : Evidence) (c : Claim) :
    review check_8cc259167bfe_36 e c = .supported ↔ supported check_8cc259167bfe_36 e c :=
  supported_iff check_8cc259167bfe_36 e c
example : tests check_8cc259167bfe_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第四十七条（节选）　县级人民代表大会根据需要，可以设立法制、监察司法、财政经济、城乡建设和环境保护、教育科技文化卫生、社会建设等专门委员会，
可选组织及规划
-/
def check_8cc259167bfe_47 : Rule := ⟨"县级人民代表大会根据需要，", none, none, .organization, "设立", "法制、监察司法、财政经济、城乡建设和环境保护、教育科技文化卫生、社会建设等专门委员会"⟩
theorem rule_8cc259167bfe_47 (e : Evidence) (c : Claim) :
    review check_8cc259167bfe_47 e c = .supported ↔ supported check_8cc259167bfe_47 e c :=
  supported_iff check_8cc259167bfe_47 e c
example : tests check_8cc259167bfe_47 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第五十条（节选）　对破坏国土资源环境，损害社会公共利益的行为，可以依照有关法律的规定提起公益诉讼。
可选申请及提议
-/
def check_205d0eab00a0_50 : Rule := ⟨"对破坏国土资源环境，损害社会公共利益的行为，", none, some "依照有关法律的规定", .request, "提起", "公益诉讼"⟩
theorem rule_205d0eab00a0_50 (e : Evidence) (c : Claim) :
    review check_205d0eab00a0_50 e c = .supported ↔ supported check_205d0eab00a0_50 e c :=
  supported_iff check_205d0eab00a0_50 e c
example : tests check_205d0eab00a0_50 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第七条（节选）　省人民代表大会常务委员会围绕贯彻落实计划，对事关经济社会发展大局、人民群众切身利益等方面事项，可以开展专项监督，
可选组织及规划
-/
def check_d0deee9a156b_7 : Rule := ⟨"省人民代表大会常务委员会围绕贯彻落实计划，对事关经济社会发展大局、人民群众切身利益等方面事项，", none, none, .organization, "开展", "专项监督"⟩
theorem rule_d0deee9a156b_7 (e : Evidence) (c : Claim) :
    review check_d0deee9a156b_7 e c = .supported ↔ supported check_d0deee9a156b_7 e c :=
  supported_iff check_d0deee9a156b_7 e c
example : tests check_d0deee9a156b_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第十四条（节选）　省人民代表大会财政经济委员会开展初步审查阶段，有关专门委员会可以开展专项审查，
可选组织及规划
-/
def check_d0deee9a156b_14 : Rule := ⟨"省人民代表大会财政经济委员会开展初步审查阶段，有关专门委员会", none, none, .organization, "开展", "专项审查"⟩
theorem rule_d0deee9a156b_14 (e : Evidence) (c : Claim) :
    review check_d0deee9a156b_14 e c = .supported ↔ supported check_d0deee9a156b_14 e c :=
  supported_iff check_d0deee9a156b_14 e c
example : tests check_d0deee9a156b_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第十七条（节选）　省人民代表大会财政经济委员会在年度计划初步审查阶段，可以开展专题调查研究，
可选组织及规划
-/
def check_d0deee9a156b_17 : Rule := ⟨"省人民代表大会财政经济委员会在年度计划初步审查阶段，", none, none, .organization, "开展", "专题调查研究"⟩
theorem rule_d0deee9a156b_17 (e : Evidence) (c : Claim) :
    review check_d0deee9a156b_17 e c = .supported ↔ supported check_d0deee9a156b_17 e c :=
  supported_iff check_d0deee9a156b_17 e c
example : tests check_d0deee9a156b_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第二十条（节选）　发展规划草案提请省人民代表大会审查批准的前一年，省人民代表大会常务委员会可以开展专题调查研究，
可选组织及规划
-/
def check_d0deee9a156b_20 : Rule := ⟨"发展规划草案提请省人民代表大会审查批准的前一年，省人民代表大会常务委员会", none, none, .organization, "开展", "专题调查研究"⟩
theorem rule_d0deee9a156b_20 (e : Evidence) (c : Claim) :
    review check_d0deee9a156b_20 e c = .supported ↔ supported check_d0deee9a156b_20 e c :=
  supported_iff check_d0deee9a156b_20 e c
example : tests check_d0deee9a156b_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第二十九条（节选）　因本省经济形势发生重大变化，省人民代表大会财政经济委员会可以组织召开专项经济形势分析会议，
可选议事与提交程序
-/
def check_d0deee9a156b_29 : Rule := ⟨"因本省经济形势发生重大变化，省人民代表大会财政经济委员会", none, none, .convene, "组织召开", "专项经济形势分析会议"⟩
theorem rule_d0deee9a156b_29 (e : Evidence) (c : Claim) :
    review check_d0deee9a156b_29 e c = .supported ↔ supported check_d0deee9a156b_29 e c :=
  supported_iff check_d0deee9a156b_29 e c
example : tests check_d0deee9a156b_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第二十七条（节选）　农村村民住宅用地，涉及农用地转用的，可以授权县（市）人民政府批准。
可选委托、授权及邀请
-/
def check_ee9f3207d4c1_27 : Rule := ⟨"农村村民住宅用地，涉及农用地转用的，", none, none, .entrust, "授权", "县（市）人民政府批准"⟩
theorem rule_ee9f3207d4c1_27 (e : Evidence) (c : Claim) :
    review check_ee9f3207d4c1_27 e c = .supported ↔ supported check_ee9f3207d4c1_27 e c :=
  supported_iff check_ee9f3207d4c1_27 e c
example : tests check_ee9f3207d4c1_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第十条（节选）　省人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省人民代表大会及其常务委员会制定的地方性法规的部分规定。
可选决策程序
-/
def check_acb76ce5812d_10 : Rule := ⟨"省人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省人民代表大会及其常务委员会制定的地方性法规的部分规定"⟩
theorem rule_acb76ce5812d_10 (e : Evidence) (c : Claim) :
    review check_acb76ce5812d_10 e c = .supported ↔ supported check_acb76ce5812d_10 e c :=
  supported_iff check_acb76ce5812d_10 e c
example : tests check_acb76ce5812d_10 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第二十七条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的省人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_acb76ce5812d_27 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_acb76ce5812d_27 (e : Evidence) (c : Claim) :
    review check_acb76ce5812d_27 e c = .supported ↔ supported check_acb76ce5812d_27 e c :=
  supported_iff check_acb76ce5812d_27 e c
example : tests check_acb76ce5812d_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第三十二条（节选）　列入省人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_acb76ce5812d_32 : Rule := ⟨"列入省人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_acb76ce5812d_32 (e : Evidence) (c : Claim) :
    review check_acb76ce5812d_32 e c = .supported ↔ supported check_acb76ce5812d_32 e c :=
  supported_iff check_acb76ce5812d_32 e c
example : tests check_acb76ce5812d_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第三十三条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_acb76ce5812d_33 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_acb76ce5812d_33 (e : Evidence) (c : Claim) :
    review check_acb76ce5812d_33 e c = .supported ↔ supported check_acb76ce5812d_33 e c :=
  supported_iff check_acb76ce5812d_33 e c
example : tests check_acb76ce5812d_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第四十一条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_acb76ce5812d_41 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_acb76ce5812d_41 (e : Evidence) (c : Claim) :
    review check_acb76ce5812d_41 e c = .supported ↔ supported check_acb76ce5812d_41 e c :=
  supported_iff check_acb76ce5812d_41 e c
example : tests check_acb76ce5812d_41 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第五十二条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_acb76ce5812d_52 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_acb76ce5812d_52 (e : Evidence) (c : Claim) :
    review check_acb76ce5812d_52 e c = .supported ↔ supported check_acb76ce5812d_52 e c :=
  supported_iff check_acb76ce5812d_52 e c
example : tests check_acb76ce5812d_52 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第五十三条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_acb76ce5812d_53 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_acb76ce5812d_53 (e : Evidence) (c : Claim) :
    review check_acb76ce5812d_53 e c = .supported ↔ supported check_acb76ce5812d_53 e c :=
  supported_iff check_acb76ce5812d_53 e c
example : tests check_acb76ce5812d_53 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第二十一条（节选）　探矿权可以通过招标、拍卖等方式有偿出让。
可选办理方式
-/
def check_edd9a7f1d50c_21 : Rule := ⟨"探矿权", none, none, .method, "通过", "招标、拍卖等方式有偿出让"⟩
theorem rule_edd9a7f1d50c_21 (e : Evidence) (c : Claim) :
    review check_edd9a7f1d50c_21 e c = .supported ↔ supported check_edd9a7f1d50c_21 e c :=
  supported_iff check_edd9a7f1d50c_21 e c
example : tests check_edd9a7f1d50c_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第二十三条（节选）　为方便群众生活，县级以上人民政府在不影响城市交通、市容和环境卫生的情况下，可以确定在特定路段、场地、时间设置临时市场，
可选决策程序
-/
def check_204ded70c591_23 : Rule := ⟨"为方便群众生活，县级以上人民政府在不影响城市交通、市容和环境卫生的情况下，", none, none, .decision, "确定", "在特定路段、场地、时间设置临时市场"⟩
theorem rule_204ded70c591_23 (e : Evidence) (c : Claim) :
    review check_204ded70c591_23 e c = .supported ↔ supported check_204ded70c591_23 e c :=
  supported_iff check_204ded70c591_23 e c
example : tests check_204ded70c591_23 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第三十三条（节选）　在不违背法律、法规、国家政策和公序良俗的情况下可以适用习惯、行业规范、村规民约、居民公约和道德规范调解纠纷。
可选办理方式
-/
def check_e8c1c5396bf2_33 : Rule := ⟨"在不违背法律、法规、国家政策和公序良俗的情况下", none, none, .method, "适用", "习惯、行业规范、村规民约、居民公约和道德规范调解纠纷"⟩
theorem rule_e8c1c5396bf2_33 (e : Evidence) (c : Claim) :
    review check_e8c1c5396bf2_33 e c = .supported ↔ supported check_e8c1c5396bf2_33 e c :=
  supported_iff check_e8c1c5396bf2_33 e c
example : tests check_e8c1c5396bf2_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第三十七条（节选）　行政机关或者法律、法规授权的具有社会公共事务管理职能的组织，对与履行行政管理职责有关的民商事纠纷或者行政争议，可以依法进行调解；
可选办理方式
-/
def check_e8c1c5396bf2_37 : Rule := ⟨"行政机关或者法律、法规授权的具有社会公共事务管理职能的组织，对与履行行政管理职责有关的民商事纠纷或者行政争议，", none, some "依法", .method, "进行", "调解"⟩
theorem rule_e8c1c5396bf2_37 (e : Evidence) (c : Claim) :
    review check_e8c1c5396bf2_37 e c = .supported ↔ supported check_e8c1c5396bf2_37 e c :=
  supported_iff check_e8c1c5396bf2_37 e c
example : tests check_e8c1c5396bf2_37 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第三十八条（节选）　行政机关或者法律、法规授权的具有行政管理职能的组织对与行政管理活动有关的民商事纠纷，可以根据当事人的申请进行裁决。
可选办理方式
-/
def check_e8c1c5396bf2_38 : Rule := ⟨"行政机关或者法律、法规授权的具有行政管理职能的组织对与行政管理活动有关的民商事纠纷，", none, some "根据当事人的申请", .method, "进行", "裁决"⟩
theorem rule_e8c1c5396bf2_38 (e : Evidence) (c : Claim) :
    review check_e8c1c5396bf2_38 e c = .supported ↔ supported check_e8c1c5396bf2_38 e c :=
  supported_iff check_e8c1c5396bf2_38 e c
example : tests check_e8c1c5396bf2_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第四十七条（节选）　协商不成的，可以申请人民调解或者行政调解，
可选申请及提议
-/
def check_e8c1c5396bf2_47 : Rule := ⟨"协商不成的，", none, none, .request, "申请", "人民调解或者行政调解"⟩
theorem rule_e8c1c5396bf2_47 (e : Evidence) (c : Claim) :
    review check_e8c1c5396bf2_47 e c = .supported ↔ supported check_e8c1c5396bf2_47 e c :=
  supported_iff check_e8c1c5396bf2_47 e c
example : tests check_e8c1c5396bf2_47 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第六十条（节选）　协会可以依法设立综合性或者行业性、专业性调解组织，
可选组织及规划
-/
def check_e8c1c5396bf2_60 : Rule := ⟨"协会", none, some "依法", .organization, "设立", "综合性或者行业性、专业性调解组织"⟩
theorem rule_e8c1c5396bf2_60 (e : Evidence) (c : Claim) :
    review check_e8c1c5396bf2_60 e c = .supported ↔ supported check_e8c1c5396bf2_60 e c :=
  supported_iff check_e8c1c5396bf2_60 e c
example : tests check_e8c1c5396bf2_60 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第七十一条（节选）　对破坏大气环境，损害社会公共利益的行为，法律规定的机关和社会组织，可以依照法律法规的有关规定提起公益诉讼。
可选申请及提议
-/
def check_72943cdb3206_71 : Rule := ⟨"对破坏大气环境，损害社会公共利益的行为，法律规定的机关和社会组织，", none, some "依照法律法规的有关规定", .request, "提起", "公益诉讼"⟩
theorem rule_72943cdb3206_71 (e : Evidence) (c : Claim) :
    review check_72943cdb3206_71 e c = .supported ↔ supported check_72943cdb3206_71 e c :=
  supported_iff check_72943cdb3206_71 e c
example : tests check_72943cdb3206_71 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第五十七条（节选）　对破坏大运河文化遗产、大运河生态环境等损害国家利益或者社会公共利益的行为，检察机关和有关社会组织可以依法提起公益诉讼。
可选申请及提议
-/
def check_c9a2d7f9d701_57 : Rule := ⟨"对破坏大运河文化遗产、大运河生态环境等损害国家利益或者社会公共利益的行为，检察机关和有关社会组织", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_c9a2d7f9d701_57 (e : Evidence) (c : Claim) :
    review check_c9a2d7f9d701_57 e c = .supported ↔ supported check_c9a2d7f9d701_57 e c :=
  supported_iff check_c9a2d7f9d701_57 e c
example : tests check_c9a2d7f9d701_57 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第十八条（节选）　对于无申报人或者未主动申报的见义勇为行为，县（市、区）综治机构可以自行组织调查、核实和确认工作。
可选组织及规划
-/
def check_98777e5c8912_18 : Rule := ⟨"对于无申报人或者未主动申报的见义勇为行为，县（市、区）综治机构", none, some "自行", .organization, "组织", "调查、核实和确认工作"⟩
theorem rule_98777e5c8912_18 (e : Evidence) (c : Claim) :
    review check_98777e5c8912_18 e c = .supported ↔ supported check_98777e5c8912_18 e c :=
  supported_iff check_98777e5c8912_18 e c
example : tests check_98777e5c8912_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第四十四条（节选）　在对规范性文件审查过程中，人民代表大会专门委员会或者常务委员会工作机构可以要求规范性文件制定机关补充相关材料，
可选申请及提议
-/
def check_8d5e0ad5b425_44 : Rule := ⟨"在对规范性文件审查过程中，人民代表大会专门委员会或者常务委员会工作机构", none, none, .request, "要求", "规范性文件制定机关补充相关材料"⟩
theorem rule_8d5e0ad5b425_44 (e : Evidence) (c : Claim) :
    review check_8d5e0ad5b425_44 e c = .supported ↔ supported check_8d5e0ad5b425_44 e c :=
  supported_iff check_8d5e0ad5b425_44 e c
example : tests check_8d5e0ad5b425_44 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第六十七条（节选）　对带有普遍性、倾向性的问题，经主任会议决定，可以采取听取和审议专项工作报告、组织执法检查、旁听评议法院庭审等方式进行监督。
可选办理方式
-/
def check_8d5e0ad5b425_67 : Rule := ⟨"对带有普遍性、倾向性的问题，经主任会议决定，", some "经主任会议决定", none, .method, "采取", "听取和审议专项工作报告、组织执法检查、旁听评议法院庭审等方式进行监督"⟩
theorem rule_8d5e0ad5b425_67 (e : Evidence) (c : Claim) :
    review check_8d5e0ad5b425_67 e c = .supported ↔ supported check_8d5e0ad5b425_67 e c :=
  supported_iff check_8d5e0ad5b425_67 e c
example : tests check_8d5e0ad5b425_67 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第二十一条（节选）　机关、团体、部队、企业事业组织，其家属聚居区可以单独成立家属委员会，
可选组织及规划
-/
def check_a2f8cfbacd3c_21 : Rule := ⟨"机关、团体、部队、企业事业组织，其家属聚居区", none, some "单独", .organization, "成立", "家属委员会"⟩
theorem rule_a2f8cfbacd3c_21 (e : Evidence) (c : Claim) :
    review check_a2f8cfbacd3c_21 e c = .supported ↔ supported check_a2f8cfbacd3c_21 e c :=
  supported_iff check_a2f8cfbacd3c_21 e c
example : tests check_a2f8cfbacd3c_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第二十二条（节选）　县级以上各级总工会依法为所属工会和职工提供法律援助等法律服务，可以设立法律服务和法律援助的站点。
可选组织及规划
-/
def check_a3679e52960b_22 : Rule := ⟨"县级以上各级总工会依法为所属工会和职工提供法律援助等法律服务，", none, none, .organization, "设立", "法律服务和法律援助的站点"⟩
theorem rule_a3679e52960b_22 (e : Evidence) (c : Claim) :
    review check_a3679e52960b_22 e c = .supported ↔ supported check_a3679e52960b_22 e c :=
  supported_iff check_a3679e52960b_22 e c
example : tests check_a3679e52960b_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第四十九条（节选）　使用国有资金投资、国家融资和使用国际组织、外国政府资金的建设项目，招标人可以按规定聘请律师就招标文件、合同文本提供咨询，
可选委托、授权及邀请
-/
def check_8362e02d1fea_49 : Rule := ⟨"使用国有资金投资、国家融资和使用国际组织、外国政府资金的建设项目，招标人", none, some "按规定", .entrust, "聘请", "律师就招标文件、合同文本提供咨询"⟩
theorem rule_8362e02d1fea_49 (e : Evidence) (c : Claim) :
    review check_8362e02d1fea_49 e c = .supported ↔ supported check_8362e02d1fea_49 e c :=
  supported_iff check_8362e02d1fea_49 e c
example : tests check_8362e02d1fea_49 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第三十一条（节选）　对在基本建设和生产建设过程中发现的地下文物进行保护所需费用，建设单位可以请求当地人民政府协调解决。
可选申请及提议
-/
def check_b2b559d2d279_31 : Rule := ⟨"对在基本建设和生产建设过程中发现的地下文物进行保护所需费用，建设单位", none, none, .request, "请求", "当地人民政府协调解决"⟩
theorem rule_b2b559d2d279_31 (e : Evidence) (c : Claim) :
    review check_b2b559d2d279_31 e c = .supported ↔ supported check_b2b559d2d279_31 e c :=
  supported_iff check_b2b559d2d279_31 e c
example : tests check_b2b559d2d279_31 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第九条（节选）　县级以上地方总工会、产业（行业）工会、区域性基层工会联合会可以聘请人大代表、政协委员、专家学者、律师等作为本级工会劳动法律监督委员会顾问，
可选委托、授权及邀请
-/
def check_2d720dfe8d41_9 : Rule := ⟨"县级以上地方总工会、产业（行业）工会、区域性基层工会联合会", none, none, .entrust, "聘请", "人大代表、政协委员、专家学者、律师等作为本级工会劳动法律监督委员会顾问"⟩
theorem rule_2d720dfe8d41_9 (e : Evidence) (c : Claim) :
    review check_2d720dfe8d41_9 e c = .supported ↔ supported check_2d720dfe8d41_9 e c :=
  supported_iff check_2d720dfe8d41_9 e c
example : tests check_2d720dfe8d41_9 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第十五条（节选）　辩护律师可以要求会见在押的犯罪嫌疑人、被告人、罪犯，
可选申请及提议
-/
def check_bc4e25ffa328_15 : Rule := ⟨"辩护律师", none, none, .request, "要求", "会见在押的犯罪嫌疑人、被告人、罪犯"⟩
theorem rule_bc4e25ffa328_15 (e : Evidence) (c : Claim) :
    review check_bc4e25ffa328_15 e c = .supported ↔ supported check_bc4e25ffa328_15 e c :=
  supported_iff check_bc4e25ffa328_15 e c
example : tests check_bc4e25ffa328_15 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第十条（节选）　限制行为能力人征得其监护人同意或者由其监护人陪同，可以参加与其年龄、智力和身心状况相适应的志愿服务。
可选议事与提交程序
-/
def check_7e0768fe959d_10 : Rule := ⟨"限制行为能力人征得其监护人同意或者由其监护人陪同，", none, none, .convene, "参加", "与其年龄、智力和身心状况相适应的志愿服务"⟩
theorem rule_7e0768fe959d_10 (e : Evidence) (c : Claim) :
    review check_7e0768fe959d_10 e c = .supported ↔ supported check_7e0768fe959d_10 e c :=
  supported_iff check_7e0768fe959d_10 e c
example : tests check_7e0768fe959d_10 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第十六条（节选）　民族乡（镇）人民代表大会和人民政府在行使职权的时候，可以依照法律规定的权限采取适合民族特点的具体措施。
可选办理方式
-/
def check_3a2385d78f22_16 : Rule := ⟨"民族乡（镇）人民代表大会和人民政府在行使职权的时候，", none, some "依照法律规定的权限", .method, "采取", "适合民族特点的具体措施"⟩
theorem rule_3a2385d78f22_16 (e : Evidence) (c : Claim) :
    review check_3a2385d78f22_16 e c = .supported ↔ supported check_3a2385d78f22_16 e c :=
  supported_iff check_3a2385d78f22_16 e c
example : tests check_3a2385d78f22_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第三十一条（节选）　旅行社可以参与政府采购和服务外包，
可选组织及规划
-/
def check_a2d6edecef1c_31 : Rule := ⟨"旅行社", none, none, .organization, "参与", "政府采购和服务外包"⟩
theorem rule_a2d6edecef1c_31 (e : Evidence) (c : Claim) :
    review check_a2d6edecef1c_31 e c = .supported ↔ supported check_a2d6edecef1c_31 e c :=
  supported_iff check_a2d6edecef1c_31 e c
example : tests check_a2d6edecef1c_31 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第十条（节选）　接受婚前医学检查的当事人对医学检查结果有异议的，可以按本条例规定申请医学技术鉴定，
可选申请及提议
-/
def check_78aeaaba71f9_10 : Rule := ⟨"接受婚前医学检查的当事人对医学检查结果有异议的，", none, some "按本条例规定", .request, "申请", "医学技术鉴定"⟩
theorem rule_78aeaaba71f9_10 (e : Evidence) (c : Claim) :
    review check_78aeaaba71f9_10 e c = .supported ↔ supported check_78aeaaba71f9_10 e c :=
  supported_iff check_78aeaaba71f9_10 e c
example : tests check_78aeaaba71f9_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第十一条（节选）　医疗保健机构在边远山区可以开展巡回婚前保健服务。
可选组织及规划
-/
def check_78aeaaba71f9_11 : Rule := ⟨"医疗保健机构在边远山区", none, none, .organization, "开展", "巡回婚前保健服务"⟩
theorem rule_78aeaaba71f9_11 (e : Evidence) (c : Claim) :
    review check_78aeaaba71f9_11 e c = .supported ↔ supported check_78aeaaba71f9_11 e c :=
  supported_iff check_78aeaaba71f9_11 e c
example : tests check_78aeaaba71f9_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第十条（节选）　省人民政府建设主管部门根据本省实际情况，可以制定严于国家标准或者行业标准的地方民用建筑节能标准，
可选组织及规划
-/
def check_b8f215997880_10 : Rule := ⟨"省人民政府建设主管部门根据本省实际情况，", none, none, .organization, "制定", "严于国家标准或者行业标准的地方民用建筑节能标准"⟩
theorem rule_b8f215997880_10 (e : Evidence) (c : Claim) :
    review check_b8f215997880_10 e c = .supported ↔ supported check_b8f215997880_10 e c :=
  supported_iff check_b8f215997880_10 e c
example : tests check_b8f215997880_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第十五条（节选）　民用机场范围内的供水、排水、供电、供气、通信、道路等基础设施由机场建设项目法人负责建设，由民用机场运营人负责维护，可以委托供水、排水、供电、供气、通信专业经营单位和公路管理机构实行专业化运营维护。
可选委托、授权及邀请
-/
def check_31b9e74b77e8_15 : Rule := ⟨"民用机场范围内的供水、排水、供电、供气、通信、道路等基础设施由机场建设项目法人负责建设，由民用机场运营人负责维护，", none, none, .entrust, "委托", "供水、排水、供电、供气、通信专业经营单位和公路管理机构实行专业化运营维护"⟩
theorem rule_31b9e74b77e8_15 (e : Evidence) (c : Claim) :
    review check_31b9e74b77e8_15 e c = .supported ↔ supported check_31b9e74b77e8_15 e c :=
  supported_iff check_31b9e74b77e8_15 e c
example : tests check_31b9e74b77e8_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第五十一条（节选）　省人民政府可以根据本条例规定实施办法。
可选办理方式
-/
def check_7c2b09fcee1e_51 : Rule := ⟨"省人民政府", none, some "根据本条例规定", .method, "实施", "办法"⟩
theorem rule_7c2b09fcee1e_51 (e : Evidence) (c : Claim) :
    review check_7c2b09fcee1e_51 e c = .supported ↔ supported check_7c2b09fcee1e_51 e c :=
  supported_iff check_7c2b09fcee1e_51 e c
example : tests check_7c2b09fcee1e_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第五十三条（节选）　本省就涉及永定河流域水污染物排放地方标准加强与北京市、天津市的沟通协商，对国家水污染物排放标准中未作规定的项目，可以制定地方水污染物排放标准；
可选组织及规划
-/
def check_6f3c9167d9fc_53 : Rule := ⟨"本省就涉及永定河流域水污染物排放地方标准加强与北京市、天津市的沟通协商，对国家水污染物排放标准中未作规定的项目，", none, none, .organization, "制定", "地方水污染物排放标准"⟩
theorem rule_6f3c9167d9fc_53 (e : Evidence) (c : Claim) :
    review check_6f3c9167d9fc_53 e c = .supported ↔ supported check_6f3c9167d9fc_53 e c :=
  supported_iff check_6f3c9167d9fc_53 e c
example : tests check_6f3c9167d9fc_53 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第五十八条（节选）　对不能达成调解协议的，经营者或者消费者可以要求消费者权益保护委员会出具消费纠纷责任意见书。
可选申请及提议
-/
def check_e832468b6ebf_58 : Rule := ⟨"对不能达成调解协议的，经营者或者消费者", none, none, .request, "要求", "消费者权益保护委员会出具消费纠纷责任意见书"⟩
theorem rule_e832468b6ebf_58 (e : Evidence) (c : Claim) :
    review check_e832468b6ebf_58 e c = .supported ↔ supported check_e832468b6ebf_58 e c :=
  supported_iff check_e832468b6ebf_58 e c
example : tests check_e832468b6ebf_58 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第四十二条（节选）　对受客观条件限制，难以建成集中停放充电场所的，可以建设电动摩托车、电动自行车电池集中充电设施。
可选组织及规划
-/
def check_7f6d626aee9b_42 : Rule := ⟨"对受客观条件限制，难以建成集中停放充电场所的，", none, none, .organization, "建设", "电动摩托车、电动自行车电池集中充电设施"⟩
theorem rule_7f6d626aee9b_42 (e : Evidence) (c : Claim) :
    review check_7f6d626aee9b_42 e c = .supported ↔ supported check_7f6d626aee9b_42 e c :=
  supported_iff check_7f6d626aee9b_42 e c
example : tests check_7f6d626aee9b_42 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第三十七条（节选）　在特殊时段、特殊区域，港口所在地县级以上人民政府可以依法采取更为严格的噪声污染防治措施。
可选办理方式
-/
def check_abfd3a490c9c_37 : Rule := ⟨"在特殊时段、特殊区域，港口所在地县级以上人民政府", none, some "依法", .method, "采取", "更为严格的噪声污染防治措施"⟩
theorem rule_abfd3a490c9c_37 (e : Evidence) (c : Claim) :
    review check_abfd3a490c9c_37 e c = .supported ↔ supported check_abfd3a490c9c_37 e c :=
  supported_iff check_abfd3a490c9c_37 e c
example : tests check_abfd3a490c9c_37 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第十一条（节选）　省人民政府林业草原、标准化主管部门会同自然资源、水行政、住房城乡建设、生态环境、农业农村等有关部门，根据本省湿地管理需要，对国家标准未作规定的事项，可以依法制定地方标准，
可选组织及规划
-/
def check_a1e3bca57542_11 : Rule := ⟨"省人民政府林业草原、标准化主管部门会同自然资源、水行政、住房城乡建设、生态环境、农业农村等有关部门，根据本省湿地管理需要，对国家标准未作规定的事项，", none, some "依法", .organization, "制定", "地方标准"⟩
theorem rule_a1e3bca57542_11 (e : Evidence) (c : Claim) :
    review check_a1e3bca57542_11 e c = .supported ↔ supported check_a1e3bca57542_11 e c :=
  supported_iff check_a1e3bca57542_11 e c
example : tests check_a1e3bca57542_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第三十六条（节选）　获得国家无偿献血促进奖的单位和无偿献血先进市，可以优先推荐参评文明单位、文明城市。
可选申请及提议
-/
def check_f605177db084_36 : Rule := ⟨"获得国家无偿献血促进奖的单位和无偿献血先进市，", none, some "优先", .request, "推荐", "参评文明单位、文明城市"⟩
theorem rule_f605177db084_36 (e : Evidence) (c : Claim) :
    review check_f605177db084_36 e c = .supported ↔ supported check_f605177db084_36 e c :=
  supported_iff check_f605177db084_36 e c
example : tests check_f605177db084_36 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第五十二条（节选）　省人民政府可以根据本条例有关规定制定具体实施办法。
可选组织及规划
-/
def check_c80fa973b298_52 : Rule := ⟨"省人民政府", none, some "根据本条例有关规定", .organization, "制定", "具体实施办法"⟩
theorem rule_c80fa973b298_52 (e : Evidence) (c : Claim) :
    review check_c80fa973b298_52 e c = .supported ↔ supported check_c80fa973b298_52 e c :=
  supported_iff check_c80fa973b298_52 e c
example : tests check_c80fa973b298_52 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省社区矫正若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1
原文节选
第二十四条（节选）　社区矫正机构可以组织开展社区矫正对象社会关系修复，
可选组织及规划
-/
def check_6a4ee9848080_24 : Rule := ⟨"社区矫正机构", none, none, .organization, "组织开展", "社区矫正对象社会关系修复"⟩
theorem rule_6a4ee9848080_24 (e : Evidence) (c : Claim) :
    review check_6a4ee9848080_24 e c = .supported ↔ supported check_6a4ee9848080_24 e c :=
  supported_iff check_6a4ee9848080_24 e c
example : tests check_6a4ee9848080_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第六条（节选）　各市（地）、县（市、区）可以根据当地情况，建立相应的工作制度。
可选组织及规划
-/
def check_a84fe293e96d_6 : Rule := ⟨"各市（地）、县（市、区）", none, some "根据当地情况", .organization, "建立", "相应的工作制度"⟩
theorem rule_a84fe293e96d_6 (e : Evidence) (c : Claim) :
    review check_a84fe293e96d_6 e c = .supported ↔ supported check_a84fe293e96d_6 e c :=
  supported_iff check_a84fe293e96d_6 e c
example : tests check_a84fe293e96d_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第三十八条（节选）　有关部门、单位和团体可以设立科普奖励项目，
可选组织及规划
-/
def check_a84fe293e96d_38 : Rule := ⟨"有关部门、单位和团体", none, none, .organization, "设立", "科普奖励项目"⟩
theorem rule_a84fe293e96d_38 (e : Evidence) (c : Claim) :
    review check_a84fe293e96d_38 e c = .supported ↔ supported check_a84fe293e96d_38 e c :=
  supported_iff check_a84fe293e96d_38 e c
example : tests check_a84fe293e96d_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第三十四条（节选）　对需求目标明确、技术路线清晰、研究实力雄厚、组织优势明显的项目，可以采取定向择优或者定向委托等方式落实承担单位。
可选办理方式
-/
def check_cbd3cffa2f55_34 : Rule := ⟨"对需求目标明确、技术路线清晰、研究实力雄厚、组织优势明显的项目，", none, none, .method, "采取", "定向择优或者定向委托等方式落实承担单位"⟩
theorem rule_cbd3cffa2f55_34 (e : Evidence) (c : Claim) :
    review check_cbd3cffa2f55_34 e c = .supported ↔ supported check_cbd3cffa2f55_34 e c :=
  supported_iff check_cbd3cffa2f55_34 e c
example : tests check_cbd3cffa2f55_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第五十一条（节选）　企业开发新技术、新产品、新工艺发生的研究开发费用可以依法享受税前加计扣除政策。
可选办理方式
-/
def check_cbd3cffa2f55_51 : Rule := ⟨"企业开发新技术、新产品、新工艺发生的研究开发费用", none, some "依法", .method, "享受", "税前加计扣除政策"⟩
theorem rule_cbd3cffa2f55_51 (e : Evidence) (c : Claim) :
    review check_cbd3cffa2f55_51 e c = .supported ↔ supported check_cbd3cffa2f55_51 e c :=
  supported_iff check_cbd3cffa2f55_51 e c
example : tests check_cbd3cffa2f55_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第四十四条（节选）　县级以上人民政府及其有关部门对受突发事件影响较大的地区和行业，可以依法办理税收减免，
可选组织及规划
-/
def check_1479882e7e1d_44 : Rule := ⟨"县级以上人民政府及其有关部门对受突发事件影响较大的地区和行业，", none, some "依法", .organization, "办理", "税收减免"⟩
theorem rule_1479882e7e1d_44 (e : Evidence) (c : Claim) :
    review check_1479882e7e1d_44 e c = .supported ↔ supported check_1479882e7e1d_44 e c :=
  supported_iff check_1479882e7e1d_44 e c
example : tests check_1479882e7e1d_44 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第三十一条（节选）　企业事业单位和其他组织可以根据统计任务的需要，设置统计机构或者配备统计人员负责本单位的统计工作。
可选组织及规划
-/
def check_874a5b5acecb_31 : Rule := ⟨"企业事业单位和其他组织", none, some "根据统计任务的需要", .organization, "设置", "统计机构或者配备统计人员负责本单位的统计工作"⟩
theorem rule_874a5b5acecb_31 (e : Evidence) (c : Claim) :
    review check_874a5b5acecb_31 e c = .supported ↔ supported check_874a5b5acecb_31 e c :=
  supported_iff check_874a5b5acecb_31 e c
example : tests check_874a5b5acecb_31 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第五十六条（节选）　老年人与家庭成员因赡养、扶养或者住房、财产等发生纠纷，可以申请人民调解委员会或者其他有关组织进行调解，
可选申请及提议
-/
def check_278e2a2c3dd0_56 : Rule := ⟨"老年人与家庭成员因赡养、扶养或者住房、财产等发生纠纷，", none, none, .request, "申请", "人民调解委员会或者其他有关组织进行调解"⟩
theorem rule_278e2a2c3dd0_56 (e : Evidence) (c : Claim) :
    review check_278e2a2c3dd0_56 e c = .supported ↔ supported check_278e2a2c3dd0_56 e c :=
  supported_iff check_278e2a2c3dd0_56 e c
example : tests check_278e2a2c3dd0_56 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第四十三条（节选）　有条件的地区可以建立退役军人创业孵化基地、创业园区或者在有关基地和园区内划定专门区域，
可选组织及规划
-/
def check_9542cafb405c_43 : Rule := ⟨"有条件的地区", none, none, .organization, "建立", "退役军人创业孵化基地、创业园区或者在有关基地和园区内划定专门区域"⟩
theorem rule_9542cafb405c_43 (e : Evidence) (c : Claim) :
    review check_9542cafb405c_43 e c = .supported ↔ supported check_9542cafb405c_43 e c :=
  supported_iff check_9542cafb405c_43 e c
example : tests check_9542cafb405c_43 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第二十一条（节选）　已设置信报箱的，平常邮件可以实行插箱投递；
可选办理方式
-/
def check_65ee4754b1f2_21 : Rule := ⟨"已设置信报箱的，平常邮件", none, none, .method, "实行", "插箱投递"⟩
theorem rule_65ee4754b1f2_21 (e : Evidence) (c : Claim) :
    review check_65ee4754b1f2_21 e c = .supported ↔ supported check_65ee4754b1f2_21 e c :=
  supported_iff check_65ee4754b1f2_21 e c
example : tests check_65ee4754b1f2_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第十三条（节选）　稽察特派员办公室可以聘请有关专业技术人员参加稽察工作，
可选委托、授权及邀请
-/
def check_a0af615bae36_13 : Rule := ⟨"稽察特派员办公室", none, none, .entrust, "聘请", "有关专业技术人员参加稽察工作"⟩
theorem rule_a0af615bae36_13 (e : Evidence) (c : Claim) :
    review check_a0af615bae36_13 e c = .supported ↔ supported check_a0af615bae36_13 e c :=
  supported_iff check_a0af615bae36_13 e c
example : tests check_a0af615bae36_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第十九条（节选）　长城所在地县级人民政府或者其文物主管部门可以聘请长城保护员，
可选委托、授权及邀请
-/
def check_ef59704e481b_19 : Rule := ⟨"长城所在地县级人民政府或者其文物主管部门", none, none, .entrust, "聘请", "长城保护员"⟩
theorem rule_ef59704e481b_19 (e : Evidence) (c : Claim) :
    review check_ef59704e481b_19 e c = .supported ↔ supported check_ef59704e481b_19 e c :=
  supported_iff check_ef59704e481b_19 e c
example : tests check_ef59704e481b_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第二十六条（节选）　县级以上人民代表大会常务委员会听取和审议本级人民政府预算执行情况报告和预算方面其他专项工作报告前，人大财政经济委员会可以依法组织开展代表视察或者专题调查研究，
可选组织及规划
-/
def check_7de628630cf4_26 : Rule := ⟨"县级以上人民代表大会常务委员会听取和审议本级人民政府预算执行情况报告和预算方面其他专项工作报告前，人大财政经济委员会", none, some "依法", .organization, "组织开展", "代表视察或者专题调查研究"⟩
theorem rule_7de628630cf4_26 (e : Evidence) (c : Claim) :
    review check_7de628630cf4_26 e c = .supported ↔ supported check_7de628630cf4_26 e c :=
  supported_iff check_7de628630cf4_26 e c
example : tests check_7de628630cf4_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第四十九条（节选）　对小作坊、小餐饮、小摊点损害社会公共利益的行为，检察机关和有关社会组织可以依法提起公益诉讼。
可选申请及提议
-/
def check_aa22771d1c87_49 : Rule := ⟨"对小作坊、小餐饮、小摊点损害社会公共利益的行为，检察机关和有关社会组织", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_aa22771d1c87_49 (e : Evidence) (c : Claim) :
    review check_aa22771d1c87_49 e c = .supported ↔ supported check_aa22771d1c87_49 e c :=
  supported_iff check_aa22771d1c87_49 e c
example : tests check_aa22771d1c87_49 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第十七条（节选）　省人民政府根据白洋淀流域生态环境保护目标和污染防治需求，可以制定严于国家标准的白洋淀流域污染物排放地方标准，
可选组织及规划
-/
def check_907bf1a50a3d_17 : Rule := ⟨"省人民政府根据白洋淀流域生态环境保护目标和污染防治需求，", none, none, .organization, "制定", "严于国家标准的白洋淀流域污染物排放地方标准"⟩
theorem rule_907bf1a50a3d_17 (e : Evidence) (c : Claim) :
    review check_907bf1a50a3d_17 e c = .supported ↔ supported check_907bf1a50a3d_17 e c :=
  supported_iff check_907bf1a50a3d_17 e c
example : tests check_907bf1a50a3d_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第八十条（节选）　对污染白洋淀流域生态环境、破坏生态损害国家利益或者社会公共利益的，法律规定的有关机关和社会组织可以依法提起生态环境公益诉讼。
可选申请及提议
-/
def check_907bf1a50a3d_80 : Rule := ⟨"对污染白洋淀流域生态环境、破坏生态损害国家利益或者社会公共利益的，法律规定的有关机关和社会组织", none, some "依法", .request, "提起", "生态环境公益诉讼"⟩
theorem rule_907bf1a50a3d_80 (e : Evidence) (c : Claim) :
    review check_907bf1a50a3d_80 e c = .supported ↔ supported check_907bf1a50a3d_80 e c :=
  supported_iff check_907bf1a50a3d_80 e c
example : tests check_907bf1a50a3d_80 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
