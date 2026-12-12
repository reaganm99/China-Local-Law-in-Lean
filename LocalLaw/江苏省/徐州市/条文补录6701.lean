import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第八条（节选）　必要时，还可以邀请政府法制机构和县（市）、区人大常委会的有关负责人、有关方面专家以及公民参加活动。
同一记录可选事项核对
-/
def check_a9f430f5395c_8 : Rule :=
  ⟨"必要时，还可以", true, .actInvite, "政府法制机构和县（市）、区人大常委会的有关负责人、有关方面专家以及公民参加活动"⟩
theorem rule_a9f430f5395c_8 (e : Evidence) :
    review check_a9f430f5395c_8 e = .matched ↔ backed check_a9f430f5395c_8 e :=
  matched_iff check_a9f430f5395c_8 e
example : tests check_a9f430f5395c_8 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第十一条（节选）　执法检查前，执法检查组应当召开会议，
同一记录办理事项核对
-/
def check_a9f430f5395c_11 : Rule :=
  ⟨"执法检查前，执法检查组应当", false, .actConvene, "会议"⟩
theorem rule_a9f430f5395c_11 (e : Evidence) :
    review check_a9f430f5395c_11 e = .matched ↔ backed check_a9f430f5395c_11 e :=
  matched_iff check_a9f430f5395c_11 e
example : tests check_a9f430f5395c_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第七十条（节选）　物业专项维修资金的增值收益，扣除业主房屋分户账滚存资金（利息）和必要管理费用的剩余部分，可以建立物业专项维修资金统筹分账，
同一记录可选事项核对
-/
def check_80715d826da0_70 : Rule :=
  ⟨"物业专项维修资金的增值收益，扣除业主房屋分户账滚存资金（利息）和必要管理费用的剩余部分，可以", true, .actBuild, "物业专项维修资金统筹分账"⟩
theorem rule_80715d826da0_70 (e : Evidence) :
    review check_80715d826da0_70 e = .matched ↔ backed check_80715d826da0_70 e :=
  matched_iff check_80715d826da0_70 e
example : tests check_80715d826da0_70 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文节选
第六条（节选）　体育彩票公益金应当安排一定的比例用于公共体育设施，
同一记录办理事项核对
-/
def check_92fbde378dae_6 : Rule :=
  ⟨"体育彩票公益金应当", false, .actArrange, "一定的比例用于公共体育设施"⟩
theorem rule_92fbde378dae_6 (e : Evidence) :
    review check_92fbde378dae_6 e = .matched ↔ backed check_92fbde378dae_6 e :=
  matched_iff check_92fbde378dae_6 e
example : tests check_92fbde378dae_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第十八条（节选）　被监督检查的单位和个人应当接受监督检查，
同一记录办理事项核对
-/
def check_98023ace6ed6_18 : Rule :=
  ⟨"被监督检查的单位和个人应当", false, .actUndergo, "监督检查"⟩
theorem rule_98023ace6ed6_18 (e : Evidence) :
    review check_98023ace6ed6_18 e = .matched ↔ backed check_98023ace6ed6_18 e :=
  matched_iff check_98023ace6ed6_18 e
example : tests check_98023ace6ed6_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第二十条（节选）　提出地方性法规修正案，还应当提交修改前后的对照文本。
同一记录办理事项核对
-/
def check_c2deb917b3d7_20 : Rule :=
  ⟨"提出地方性法规修正案，还应当", false, .actSubmit, "修改前后的对照文本"⟩
theorem rule_c2deb917b3d7_20 (e : Evidence) :
    review check_c2deb917b3d7_20 e = .matched ↔ backed check_c2deb917b3d7_20 e :=
  matched_iff check_c2deb917b3d7_20 e
example : tests check_c2deb917b3d7_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第六十五条（节选）　编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，可以开展立法协商，
同一记录可选事项核对
-/
def check_c2deb917b3d7_65 : Rule :=
  ⟨"编制立法规划、立法计划，起草、修改法律关系复杂或者存在重大意见分歧的法规草案，可以", true, .actCarryOut, "立法协商"⟩
theorem rule_c2deb917b3d7_65 (e : Evidence) :
    review check_c2deb917b3d7_65 e = .matched ↔ backed check_c2deb917b3d7_65 e :=
  matched_iff check_c2deb917b3d7_65 e
example : tests check_c2deb917b3d7_65 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第七条（节选）　市、县（市、区）人民政府及其相关部门应当组织开展历史文化名城保护的宣传教育，
同一记录办理事项核对
-/
def check_ce53811ab09c_7 : Rule :=
  ⟨"市、县（市、区）人民政府及其相关部门应当", false, .actOrganizeWork, "历史文化名城保护的宣传教育"⟩
theorem rule_ce53811ab09c_7 (e : Evidence) :
    review check_ce53811ab09c_7 e = .matched ↔ backed check_ce53811ab09c_7 e :=
  matched_iff check_ce53811ab09c_7 e
example : tests check_ce53811ab09c_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文节选
第十六条（节选）　采矿者对生产过程中发生的突水点，应当采取封堵等措施；
同一记录办理事项核对
-/
def check_72edbd6f5322_16 : Rule :=
  ⟨"采矿者对生产过程中发生的突水点，应当", false, .actTake, "封堵等措施"⟩
theorem rule_72edbd6f5322_16 (e : Evidence) :
    review check_72edbd6f5322_16 e = .matched ↔ backed check_72edbd6f5322_16 e :=
  matched_iff check_72edbd6f5322_16 e
example : tests check_72edbd6f5322_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第十九条（节选）　城市地下空间建设用地用于商业、娱乐等经营性项目的，或者同一地下空间建设用地有两个以上意向用地者的，应当采取招标、拍卖、挂牌等公开竞价的方式出让地下空间建设用地使用权。
同一记录办理事项核对
-/
def check_54790fd5b64a_19 : Rule :=
  ⟨"城市地下空间建设用地用于商业、娱乐等经营性项目的，或者同一地下空间建设用地有两个以上意向用地者的，应当", false, .actTake, "招标、拍卖、挂牌等公开竞价的方式出让地下空间建设用地使用权"⟩
theorem rule_54790fd5b64a_19 (e : Evidence) :
    review check_54790fd5b64a_19 e = .matched ↔ backed check_54790fd5b64a_19 e :=
  matched_iff check_54790fd5b64a_19 e
example : tests check_54790fd5b64a_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第三十一条（节选）　园林绿化主管部门应当设立保护标志，
同一记录办理事项核对
-/
def check_8d4a2f4ec2d1_31 : Rule :=
  ⟨"园林绿化主管部门应当", false, .actCreate, "保护标志"⟩
theorem rule_8d4a2f4ec2d1_31 (e : Evidence) :
    review check_8d4a2f4ec2d1_31 e = .matched ↔ backed check_8d4a2f4ec2d1_31 e :=
  matched_iff check_8d4a2f4ec2d1_31 e
example : tests check_8d4a2f4ec2d1_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第三十一条（节选）　市、县（市）、区教育主管部门和中小学（幼儿园）应当建立完善教学管理规范，
同一记录办理事项核对
-/
def check_66676db82969_31 : Rule :=
  ⟨"市、县（市）、区教育主管部门和中小学（幼儿园）应当", false, .actBuild, "完善教学管理规范"⟩
theorem rule_66676db82969_31 (e : Evidence) :
    review check_66676db82969_31 e = .matched ↔ backed check_66676db82969_31 e :=
  matched_iff check_66676db82969_31 e
example : tests check_66676db82969_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第三条（节选）　旅游业发展应当遵循社会效益、经济效益和生态效益相统一的原则，
同一记录办理事项核对
-/
def check_fd78f67ece92_3 : Rule :=
  ⟨"旅游业发展应当", false, .actFollow, "社会效益、经济效益和生态效益相统一的原则"⟩
theorem rule_fd78f67ece92_3 (e : Evidence) :
    review check_fd78f67ece92_3 e = .matched ↔ backed check_fd78f67ece92_3 e :=
  matched_iff check_fd78f67ece92_3 e
example : tests check_fd78f67ece92_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第六条（节选）　镇人民政府或者街道办事处，应当配合有关部门做好本辖区内旅游资源保护利用、旅游产业促进、旅游安全监督、旅游秩序维护、旅游纠纷处理和文明旅游宣传等工作。
同一记录办理事项核对
-/
def check_fd78f67ece92_6 : Rule :=
  ⟨"镇人民政府或者街道办事处，应当", false, .actAssist, "有关部门做好本辖区内旅游资源保护利用、旅游产业促进、旅游安全监督、旅游秩序维护、旅游纠纷处理和文明旅游宣传等工作"⟩
theorem rule_fd78f67ece92_6 (e : Evidence) :
    review check_fd78f67ece92_6 e = .matched ↔ backed check_fd78f67ece92_6 e :=
  matched_iff check_fd78f67ece92_6 e
example : tests check_fd78f67ece92_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第七条（节选）　旅游者、旅游经营者及其从业人员在旅游活动中应当遵守文明旅游公约，
同一记录办理事项核对
-/
def check_fd78f67ece92_7 : Rule :=
  ⟨"旅游者、旅游经营者及其从业人员在旅游活动中应当", false, .actObserve, "文明旅游公约"⟩
theorem rule_fd78f67ece92_7 (e : Evidence) :
    review check_fd78f67ece92_7 e = .matched ↔ backed check_fd78f67ece92_7 e :=
  matched_iff check_fd78f67ece92_7 e
example : tests check_fd78f67ece92_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文节选
第五条（节选）　机关、团体、企业事业单位和其他组织应当履行档案工作主体责任，
同一记录办理事项核对
-/
def check_e55ba3290d47_5 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织应当", false, .actFulfill, "档案工作主体责任"⟩
theorem rule_e55ba3290d47_5 (e : Evidence) :
    review check_e55ba3290d47_5 e = .matched ↔ backed check_e55ba3290d47_5 e :=
  matched_iff check_e55ba3290d47_5 e
example : tests check_e55ba3290d47_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第十四条（节选）　河道管理范围内的铁路、公路、桥梁、码头、管道、输电线路、通信电缆等设施的所有权人应当设置明显安全保护范围标志。
同一记录办理事项核对
-/
def check_0080b88d8c11_14 : Rule :=
  ⟨"河道管理范围内的铁路、公路、桥梁、码头、管道、输电线路、通信电缆等设施的所有权人应当", false, .actSetUp, "明显安全保护范围标志"⟩
theorem rule_0080b88d8c11_14 (e : Evidence) :
    review check_0080b88d8c11_14 e = .matched ↔ backed check_0080b88d8c11_14 e :=
  matched_iff check_0080b88d8c11_14 e
example : tests check_0080b88d8c11_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第十二条（节选）　城市应当开展创建卫生城市活动，
同一记录办理事项核对
-/
def check_e049e6c4dd10_12 : Rule :=
  ⟨"城市应当", false, .actCarryOut, "创建卫生城市活动"⟩
theorem rule_e049e6c4dd10_12 (e : Evidence) :
    review check_e049e6c4dd10_12 e = .matched ↔ backed check_e049e6c4dd10_12 e :=
  matched_iff check_e049e6c4dd10_12 e
example : tests check_e049e6c4dd10_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第十四条（节选）　乡（镇）、村应当开展普及科学卫生保健知识、改水改厕和粪便无害化处理工作，
同一记录办理事项核对
-/
def check_e049e6c4dd10_14 : Rule :=
  ⟨"乡（镇）、村应当", false, .actCarryOut, "普及科学卫生保健知识、改水改厕和粪便无害化处理工作"⟩
theorem rule_e049e6c4dd10_14 (e : Evidence) :
    review check_e049e6c4dd10_14 e = .matched ↔ backed check_e049e6c4dd10_14 e :=
  matched_iff check_e049e6c4dd10_14 e
example : tests check_e049e6c4dd10_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第二十条（节选）　各类调解工作，应当遵循有关调解期限规定，
同一记录办理事项核对
-/
def check_a94ebaa7eec6_20 : Rule :=
  ⟨"各类调解工作，应当", false, .actFollow, "有关调解期限规定"⟩
theorem rule_a94ebaa7eec6_20 (e : Evidence) :
    review check_a94ebaa7eec6_20 e = .matched ↔ backed check_a94ebaa7eec6_20 e :=
  matched_iff check_a94ebaa7eec6_20 e
example : tests check_a94ebaa7eec6_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文节选
第七条（节选）　广播、电视、网络、报刊等媒体应当开展多种形式的老年教育宣传工作。
同一记录办理事项核对
-/
def check_b254fc823888_7 : Rule :=
  ⟨"广播、电视、网络、报刊等媒体应当", false, .actCarryOut, "多种形式的老年教育宣传工作"⟩
theorem rule_b254fc823888_7 (e : Evidence) :
    review check_b254fc823888_7 e = .matched ↔ backed check_b254fc823888_7 e :=
  matched_iff check_b254fc823888_7 e
example : tests check_b254fc823888_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第二十七条（节选）　设立在本市行政区域内实行垂直领导或者国家及省直属单位的行政执法活动，应当接受所在地县级以上人民政府的监督。
同一记录办理事项核对
-/
def check_e3947e19bafc_27 : Rule :=
  ⟨"设立在本市行政区域内实行垂直领导或者国家及省直属单位的行政执法活动，应当", false, .actUndergo, "所在地县级以上人民政府的监督"⟩
theorem rule_e3947e19bafc_27 (e : Evidence) :
    review check_e3947e19bafc_27 e = .matched ↔ backed check_e3947e19bafc_27 e :=
  matched_iff check_e3947e19bafc_27 e
example : tests check_e3947e19bafc_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
