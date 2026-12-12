import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第十六条（节选）　省人民政府水行政主管部门应当制定县级以上行政区域的地下水取水总量控制指标和地下水水位控制指标，
同一记录办理事项核对
-/
def check_128de23a49b2_16 : Rule :=
  ⟨"省人民政府水行政主管部门应当", false, .actMake, "县级以上行政区域的地下水取水总量控制指标和地下水水位控制指标"⟩
theorem rule_128de23a49b2_16 (e : Evidence) :
    review check_128de23a49b2_16 e = .matched ↔ backed check_128de23a49b2_16 e :=
  matched_iff check_128de23a49b2_16 e
example : tests check_128de23a49b2_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第八十三条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_acb76ce5812d_83 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_acb76ce5812d_83 (e : Evidence) :
    review check_acb76ce5812d_83 e = .matched ↔ backed check_acb76ce5812d_83 e :=
  matched_iff check_acb76ce5812d_83 e
example : tests check_acb76ce5812d_83 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第八条（节选）　单位、家庭和个人应当遵守生活垃圾分类规定，
同一记录办理事项核对
-/
def check_8b9a2175b1ed_8 : Rule :=
  ⟨"单位、家庭和个人应当", false, .actObserve, "生活垃圾分类规定"⟩
theorem rule_8b9a2175b1ed_8 (e : Evidence) :
    review check_8b9a2175b1ed_8 e = .matched ↔ backed check_8b9a2175b1ed_8 e :=
  matched_iff check_8b9a2175b1ed_8 e
example : tests check_8b9a2175b1ed_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第四十五条（节选）　县级以上人民政府城乡规划主管部门根据建设项目的性质、规模和城乡规划要求，可以组织现场踏勘，
同一记录可选事项核对
-/
def check_0713ee63705a_45 : Rule :=
  ⟨"县级以上人民政府城乡规划主管部门根据建设项目的性质、规模和城乡规划要求，可以", true, .actOrganize, "现场踏勘"⟩
theorem rule_0713ee63705a_45 (e : Evidence) :
    review check_0713ee63705a_45 e = .matched ↔ backed check_0713ee63705a_45 e :=
  matched_iff check_0713ee63705a_45 e
example : tests check_0713ee63705a_45 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第十二条（节选）　国家机关、人民团体、企事业单位和其他社会组织应当健全完善社会心理疏导和危机干预机制，
同一记录办理事项核对
-/
def check_e8c1c5396bf2_12 : Rule :=
  ⟨"国家机关、人民团体、企事业单位和其他社会组织应当", false, .actStrengthen, "完善社会心理疏导和危机干预机制"⟩
theorem rule_e8c1c5396bf2_12 (e : Evidence) :
    review check_e8c1c5396bf2_12 e = .matched ↔ backed check_e8c1c5396bf2_12 e :=
  matched_iff check_e8c1c5396bf2_12 e
example : tests check_e8c1c5396bf2_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第五十条（节选）　向大气排放二噁英等持久性有机污染物或者从事废弃物焚烧活动的企业事业单位和其他生产经营者，应当采取减少大气污染物排放的技术和工艺，
同一记录办理事项核对
-/
def check_72943cdb3206_50 : Rule :=
  ⟨"向大气排放二噁英等持久性有机污染物或者从事废弃物焚烧活动的企业事业单位和其他生产经营者，应当", false, .actTake, "减少大气污染物排放的技术和工艺"⟩
theorem rule_72943cdb3206_50 (e : Evidence) :
    review check_72943cdb3206_50 e = .matched ↔ backed check_72943cdb3206_50 e :=
  matched_iff check_72943cdb3206_50 e
example : tests check_72943cdb3206_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第十九条（节选）　必要时,妇女联合会可以邀请劳动保障行政部门、媒体等相关组织参与约谈，
同一记录可选事项核对
-/
def check_efb3addc320f_19 : Rule :=
  ⟨"必要时,妇女联合会可以", true, .actInvite, "劳动保障行政部门、媒体等相关组织参与约谈"⟩
theorem rule_efb3addc320f_19 (e : Evidence) :
    review check_efb3addc320f_19 e = .matched ↔ backed check_efb3addc320f_19 e :=
  matched_iff check_efb3addc320f_19 e
example : tests check_efb3addc320f_19 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第八条（节选）　生产经营单位制定或者修改有关安全生产的规章制度，应当听取工会意见。
同一记录办理事项核对
-/
def check_16c5d607e5bb_8 : Rule :=
  ⟨"生产经营单位制定或者修改有关安全生产的规章制度，应当", false, .actHear, "工会意见"⟩
theorem rule_16c5d607e5bb_8 (e : Evidence) :
    review check_16c5d607e5bb_8 e = .matched ↔ backed check_16c5d607e5bb_8 e :=
  matched_iff check_16c5d607e5bb_8 e
example : tests check_16c5d607e5bb_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第十五条（节选）　宗教院校应当接受省宗教事务部门管理，
同一记录办理事项核对
-/
def check_111af4b3a8ea_15 : Rule :=
  ⟨"宗教院校应当", false, .actUndergo, "省宗教事务部门管理"⟩
theorem rule_111af4b3a8ea_15 (e : Evidence) :
    review check_111af4b3a8ea_15 e = .matched ↔ backed check_111af4b3a8ea_15 e :=
  matched_iff check_111af4b3a8ea_15 e
example : tests check_111af4b3a8ea_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第五十八条（节选）　乡镇人民政府、街道办事处应当履行宗教事务管理职责，
同一记录办理事项核对
-/
def check_111af4b3a8ea_58 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当", false, .actFulfill, "宗教事务管理职责"⟩
theorem rule_111af4b3a8ea_58 (e : Evidence) :
    review check_111af4b3a8ea_58 e = .matched ↔ backed check_111af4b3a8ea_58 e :=
  matched_iff check_111af4b3a8ea_58 e
example : tests check_111af4b3a8ea_58 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第三十二条（节选）　教师应当遵守职业道德，
同一记录办理事项核对
-/
def check_f9114d1f9da8_32 : Rule :=
  ⟨"教师应当", false, .actObserve, "职业道德"⟩
theorem rule_f9114d1f9da8_32 (e : Evidence) :
    review check_f9114d1f9da8_32 e = .matched ↔ backed check_f9114d1f9da8_32 e :=
  matched_iff check_f9114d1f9da8_32 e
example : tests check_f9114d1f9da8_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第九条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_ba99343dfed8_9 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_ba99343dfed8_9 (e : Evidence) :
    review check_ba99343dfed8_9 e = .matched ↔ backed check_ba99343dfed8_9 e :=
  matched_iff check_ba99343dfed8_9 e
example : tests check_ba99343dfed8_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第二十三条（节选）　县级以上的各级人民代表大会代表，可以参加下级人民代表大会代表的代表小组活动。
同一记录可选事项核对
-/
def check_ba99343dfed8_23 : Rule :=
  ⟨"县级以上的各级人民代表大会代表，可以", true, .actAttend, "下级人民代表大会代表的代表小组活动"⟩
theorem rule_ba99343dfed8_23 (e : Evidence) :
    review check_ba99343dfed8_23 e = .matched ↔ backed check_ba99343dfed8_23 e :=
  matched_iff check_ba99343dfed8_23 e
example : tests check_ba99343dfed8_23 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第三十六条（节选）　县级以上的各级人民代表大会常务委员会或者乡镇的人民代表大会主席团应当建立本级人民代表大会代表活动经费规范管理使用制度，
同一记录办理事项核对
-/
def check_ba99343dfed8_36 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会或者乡镇的人民代表大会主席团应当", false, .actBuild, "本级人民代表大会代表活动经费规范管理使用制度"⟩
theorem rule_ba99343dfed8_36 (e : Evidence) :
    review check_ba99343dfed8_36 e = .matched ↔ backed check_ba99343dfed8_36 e :=
  matched_iff check_ba99343dfed8_36 e
example : tests check_ba99343dfed8_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文节选
第十八条（节选）　农业科研单位、有关学校、群众性科技组织以及其他单位和个人进行农业技术推广活动，应当接受农业技术推广行政部门的指导和管理。
同一记录办理事项核对
-/
def check_f2771b2e03d4_18 : Rule :=
  ⟨"农业科研单位、有关学校、群众性科技组织以及其他单位和个人进行农业技术推广活动，应当", false, .actUndergo, "农业技术推广行政部门的指导和管理"⟩
theorem rule_f2771b2e03d4_18 (e : Evidence) :
    review check_f2771b2e03d4_18 e = .matched ↔ backed check_f2771b2e03d4_18 e :=
  matched_iff check_f2771b2e03d4_18 e
example : tests check_f2771b2e03d4_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第十九条（节选）　公民对不按照国家通用语言文字的规范和标准使用语言文字的，可以提出批评和建议，
同一记录可选事项核对
-/
def check_e8c2bda906c2_19 : Rule :=
  ⟨"公民对不按照国家通用语言文字的规范和标准使用语言文字的，可以", true, .actPropose, "批评和建议"⟩
theorem rule_e8c2bda906c2_19 (e : Evidence) :
    review check_e8c2bda906c2_19 e = .matched ↔ backed check_e8c2bda906c2_19 e :=
  matched_iff check_e8c2bda906c2_19 e
example : tests check_e8c2bda906c2_19 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第二十七条（节选）　县级以上人民政府应当建立健全公共就业服务体系，
同一记录办理事项核对
-/
def check_72cbf271705b_27 : Rule :=
  ⟨"县级以上人民政府应当", false, .actBuildAndImprove, "公共就业服务体系"⟩
theorem rule_72cbf271705b_27 (e : Evidence) :
    review check_72cbf271705b_27 e = .matched ↔ backed check_72cbf271705b_27 e :=
  matched_iff check_72cbf271705b_27 e
example : tests check_72cbf271705b_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第四十五条（节选）　当事人可以申请劳动争议仲裁，
同一记录可选事项核对
-/
def check_a3679e52960b_45 : Rule :=
  ⟨"当事人可以", true, .actApplyFor, "劳动争议仲裁"⟩
theorem rule_a3679e52960b_45 (e : Evidence) :
    review check_a3679e52960b_45 e = .matched ↔ backed check_a3679e52960b_45 e :=
  matched_iff check_a3679e52960b_45 e
example : tests check_a3679e52960b_45 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第十六条（节选）　需要在文物保护单位的保护范围和建设控制地带内建设建筑物、构筑物和其他设施的，应当履行审批程序，
同一记录办理事项核对
-/
def check_b2b559d2d279_16 : Rule :=
  ⟨"需要在文物保护单位的保护范围和建设控制地带内建设建筑物、构筑物和其他设施的，应当", false, .actFulfill, "审批程序"⟩
theorem rule_b2b559d2d279_16 (e : Evidence) :
    review check_b2b559d2d279_16 e = .matched ↔ backed check_b2b559d2d279_16 e :=
  matched_iff check_b2b559d2d279_16 e
example : tests check_b2b559d2d279_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第十九条（节选）　文物行政主管部门与使用国有文物保护单位的组织或者个人应当签订文物保护责任书，
同一记录办理事项核对
-/
def check_b2b559d2d279_19 : Rule :=
  ⟨"文物行政主管部门与使用国有文物保护单位的组织或者个人应当", false, .actSign, "文物保护责任书"⟩
theorem rule_b2b559d2d279_19 (e : Evidence) :
    review check_b2b559d2d279_19 e = .matched ↔ backed check_b2b559d2d279_19 e :=
  matched_iff check_b2b559d2d279_19 e
example : tests check_b2b559d2d279_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第二十四条（节选）　古建筑、石窟寺及其附属物具有文物标本价值或者主体结构存在安全隐患、可能危及人身和文物安全的，应当设置警示标志，
同一记录办理事项核对
-/
def check_b2b559d2d279_24 : Rule :=
  ⟨"古建筑、石窟寺及其附属物具有文物标本价值或者主体结构存在安全隐患、可能危及人身和文物安全的，应当", false, .actSetUp, "警示标志"⟩
theorem rule_b2b559d2d279_24 (e : Evidence) :
    review check_b2b559d2d279_24 e = .matched ↔ backed check_b2b559d2d279_24 e :=
  matched_iff check_b2b559d2d279_24 e
example : tests check_b2b559d2d279_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第三条（节选）　其他部门所属的气象台站，应当接受同级人民政府气象主管机构对其气象工作的指导、监督和行业管理。
同一记录办理事项核对
-/
def check_39d6bb55eb58_3 : Rule :=
  ⟨"其他部门所属的气象台站，应当", false, .actUndergo, "同级人民政府气象主管机构对其气象工作的指导、监督和行业管理"⟩
theorem rule_39d6bb55eb58_3 (e : Evidence) :
    review check_39d6bb55eb58_3 e = .matched ↔ backed check_39d6bb55eb58_3 e :=
  matched_iff check_39d6bb55eb58_3 e
example : tests check_39d6bb55eb58_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第十五条（节选）　城市主要道路的人行道，应当设置方便残疾人通行的盲道、缘石坡道。
同一记录办理事项核对
-/
def check_50416c5d08e1_15 : Rule :=
  ⟨"城市主要道路的人行道，应当", false, .actSetUp, "方便残疾人通行的盲道、缘石坡道"⟩
theorem rule_50416c5d08e1_15 (e : Evidence) :
    review check_50416c5d08e1_15 e = .matched ↔ backed check_50416c5d08e1_15 e :=
  matched_iff check_50416c5d08e1_15 e
example : tests check_50416c5d08e1_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第十一条（节选）　县级以上人民政府每年应当安排一定比例的福利彩票公益金用于居家养老服务。
同一记录办理事项核对
-/
def check_4a5cec0e75f6_11 : Rule :=
  ⟨"县级以上人民政府每年应当", false, .actArrange, "一定比例的福利彩票公益金用于居家养老服务"⟩
theorem rule_4a5cec0e75f6_11 (e : Evidence) :
    review check_4a5cec0e75f6_11 e = .matched ↔ backed check_4a5cec0e75f6_11 e :=
  matched_iff check_4a5cec0e75f6_11 e
example : tests check_4a5cec0e75f6_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第二十四条（节选）　投诉举报人应当遵守用人单位的生产经营管理秩序，
同一记录办理事项核对
-/
def check_2d720dfe8d41_24 : Rule :=
  ⟨"投诉举报人应当", false, .actObserve, "用人单位的生产经营管理秩序"⟩
theorem rule_2d720dfe8d41_24 (e : Evidence) :
    review check_2d720dfe8d41_24 e = .matched ↔ backed check_2d720dfe8d41_24 e :=
  matched_iff check_2d720dfe8d41_24 e
example : tests check_2d720dfe8d41_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第三十条（节选）　用人单位应当提供必要条件，
同一记录办理事项核对
-/
def check_2d720dfe8d41_30 : Rule :=
  ⟨"用人单位应当", false, .actSupply, "必要条件"⟩
theorem rule_2d720dfe8d41_30 (e : Evidence) :
    review check_2d720dfe8d41_30 e = .matched ↔ backed check_2d720dfe8d41_30 e :=
  matched_iff check_2d720dfe8d41_30 e
example : tests check_2d720dfe8d41_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第三条（节选）　律师执业应当遵守宪法和法律，
同一记录办理事项核对
-/
def check_bc4e25ffa328_3 : Rule :=
  ⟨"律师执业应当", false, .actObserve, "宪法和法律"⟩
theorem rule_bc4e25ffa328_3 (e : Evidence) :
    review check_bc4e25ffa328_3 e = .matched ↔ backed check_bc4e25ffa328_3 e :=
  matched_iff check_bc4e25ffa328_3 e
example : tests check_bc4e25ffa328_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第八条（节选）　广播、电视、报刊、网站等媒体应当开展志愿服务公益宣传，
同一记录办理事项核对
-/
def check_7e0768fe959d_8 : Rule :=
  ⟨"广播、电视、报刊、网站等媒体应当", false, .actCarryOut, "志愿服务公益宣传"⟩
theorem rule_7e0768fe959d_8 (e : Evidence) :
    review check_7e0768fe959d_8 e = .matched ↔ backed check_7e0768fe959d_8 e :=
  matched_iff check_7e0768fe959d_8 e
example : tests check_7e0768fe959d_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第七条（节选）　从事技术交易活动，应当遵循自愿、平等、互利有偿和诚实信用的原则，
同一记录办理事项核对
-/
def check_e3ca36c8df5f_7 : Rule :=
  ⟨"从事技术交易活动，应当", false, .actFollow, "自愿、平等、互利有偿和诚实信用的原则"⟩
theorem rule_e3ca36c8df5f_7 (e : Evidence) :
    review check_e3ca36c8df5f_7 e = .matched ↔ backed check_e3ca36c8df5f_7 e :=
  matched_iff check_e3ca36c8df5f_7 e
example : tests check_e3ca36c8df5f_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第三十四条（节选）　经营清真食品、肉食、饮食单位的主要负责人和关键岗位工作人员中，应当配备有关的少数民族人员。
同一记录办理事项核对
-/
def check_3a2385d78f22_34 : Rule :=
  ⟨"经营清真食品、肉食、饮食单位的主要负责人和关键岗位工作人员中，应当", false, .actEquip, "有关的少数民族人员"⟩
theorem rule_3a2385d78f22_34 (e : Evidence) :
    review check_3a2385d78f22_34 e = .matched ↔ backed check_3a2385d78f22_34 e :=
  matched_iff check_3a2385d78f22_34 e
example : tests check_3a2385d78f22_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第三条（节选）　发展数字经济应当遵循创新引领、融合发展，
同一记录办理事项核对
-/
def check_85c95cf21135_3 : Rule :=
  ⟨"发展数字经济应当", false, .actFollow, "创新引领、融合发展"⟩
theorem rule_85c95cf21135_3 (e : Evidence) :
    review check_85c95cf21135_3 e = .matched ↔ backed check_85c95cf21135_3 e :=
  matched_iff check_85c95cf21135_3 e
example : tests check_85c95cf21135_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第二十二条（节选）　新闻记者应当遵守新闻工作纪律和职业道德，
同一记录办理事项核对
-/
def check_8a75f6250797_22 : Rule :=
  ⟨"新闻记者应当", false, .actObserve, "新闻工作纪律和职业道德"⟩
theorem rule_8a75f6250797_22 (e : Evidence) :
    review check_8a75f6250797_22 e = .matched ↔ backed check_8a75f6250797_22 e :=
  matched_iff check_8a75f6250797_22 e
example : tests check_8a75f6250797_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第三十三条（节选）　承担旅游运输的车辆、船舶，应当配备符合规定的驾驶员、船员以及安全设施设备，
同一记录办理事项核对
-/
def check_a2d6edecef1c_33 : Rule :=
  ⟨"承担旅游运输的车辆、船舶，应当", false, .actEquip, "符合规定的驾驶员、船员以及安全设施设备"⟩
theorem rule_a2d6edecef1c_33 (e : Evidence) :
    review check_a2d6edecef1c_33 e = .matched ↔ backed check_a2d6edecef1c_33 e :=
  matched_iff check_a2d6edecef1c_33 e
example : tests check_a2d6edecef1c_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第二十二条（节选）　在投票选举前，村民选举委员会应当组织候选人向选民介绍履行职责设想，
同一记录办理事项核对
-/
def check_861609c9625e_22 : Rule :=
  ⟨"在投票选举前，村民选举委员会应当", false, .actOrganize, "候选人向选民介绍履行职责设想"⟩
theorem rule_861609c9625e_22 (e : Evidence) :
    review check_861609c9625e_22 e = .matched ↔ backed check_861609c9625e_22 e :=
  matched_iff check_861609c9625e_22 e
example : tests check_861609c9625e_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第十六条（节选）　村集体经济组织或者村民委员会应当建立健全财务开支审批制度，
同一记录办理事项核对
-/
def check_59bcded3f42a_16 : Rule :=
  ⟨"村集体经济组织或者村民委员会应当", false, .actBuildAndImprove, "财务开支审批制度"⟩
theorem rule_59bcded3f42a_16 (e : Evidence) :
    review check_59bcded3f42a_16 e = .matched ↔ backed check_59bcded3f42a_16 e :=
  matched_iff check_59bcded3f42a_16 e
example : tests check_59bcded3f42a_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第二十三条（节选）　村集体经济组织或者村民委员会应当建立固定资产折旧制度。
同一记录办理事项核对
-/
def check_59bcded3f42a_23 : Rule :=
  ⟨"村集体经济组织或者村民委员会应当", false, .actBuild, "固定资产折旧制度"⟩
theorem rule_59bcded3f42a_23 (e : Evidence) :
    review check_59bcded3f42a_23 e = .matched ↔ backed check_59bcded3f42a_23 e :=
  matched_iff check_59bcded3f42a_23 e
example : tests check_59bcded3f42a_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第三十六条（节选）　国家档案馆应当建立馆藏档案开放审核协同机制，
同一记录办理事项核对
-/
def check_eba6ccc7c2d7_36 : Rule :=
  ⟨"国家档案馆应当", false, .actBuild, "馆藏档案开放审核协同机制"⟩
theorem rule_eba6ccc7c2d7_36 (e : Evidence) :
    review check_eba6ccc7c2d7_36 e = .matched ↔ backed check_eba6ccc7c2d7_36 e :=
  matched_iff check_eba6ccc7c2d7_36 e
example : tests check_eba6ccc7c2d7_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第十四条（节选）　县级以上人民政府应当安排民用建筑节能资金，
同一记录办理事项核对
-/
def check_b8f215997880_14 : Rule :=
  ⟨"县级以上人民政府应当", false, .actArrange, "民用建筑节能资金"⟩
theorem rule_b8f215997880_14 (e : Evidence) :
    review check_b8f215997880_14 e = .matched ↔ backed check_b8f215997880_14 e :=
  matched_iff check_b8f215997880_14 e
example : tests check_b8f215997880_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第三条（节选）　实施民用建筑装饰装修（以下简称建筑装饰装修）活动，应当遵守城乡规划、工程质量、安全生产、环境保护、消防、节能、人防、物业管理等有关法律法规和标准，
同一记录办理事项核对
-/
def check_a922e41480ae_3 : Rule :=
  ⟨"实施民用建筑装饰装修（以下简称建筑装饰装修）活动，应当", false, .actObserve, "城乡规划、工程质量、安全生产、环境保护、消防、节能、人防、物业管理等有关法律法规和标准"⟩
theorem rule_a922e41480ae_3 (e : Evidence) :
    review check_a922e41480ae_3 e = .matched ↔ backed check_a922e41480ae_3 e :=
  matched_iff check_a922e41480ae_3 e
example : tests check_a922e41480ae_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第二十五条（节选）　进入民用机场范围内的车辆应当遵守机场管理秩序，
同一记录办理事项核对
-/
def check_31b9e74b77e8_25 : Rule :=
  ⟨"进入民用机场范围内的车辆应当", false, .actObserve, "机场管理秩序"⟩
theorem rule_31b9e74b77e8_25 (e : Evidence) :
    review check_31b9e74b77e8_25 e = .matched ↔ backed check_31b9e74b77e8_25 e :=
  matched_iff check_31b9e74b77e8_25 e
example : tests check_31b9e74b77e8_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第五十五条（节选）　查封、扣押、冻结涉案财物，应当遵守法定权限、条件和程序，
同一记录办理事项核对
-/
def check_f6a8a87281b7_55 : Rule :=
  ⟨"查封、扣押、冻结涉案财物，应当", false, .actObserve, "法定权限、条件和程序"⟩
theorem rule_f6a8a87281b7_55 (e : Evidence) :
    review check_f6a8a87281b7_55 e = .matched ↔ backed check_f6a8a87281b7_55 e :=
  matched_iff check_f6a8a87281b7_55 e
example : tests check_f6a8a87281b7_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第三十三条（节选）　兴建地下工程设施或者进行地热开发、地下勘探、采矿等活动，应当采取防护性措施，
同一记录办理事项核对
-/
def check_2fc163dd2369_33 : Rule :=
  ⟨"兴建地下工程设施或者进行地热开发、地下勘探、采矿等活动，应当", false, .actTake, "防护性措施"⟩
theorem rule_2fc163dd2369_33 (e : Evidence) :
    review check_2fc163dd2369_33 e = .matched ↔ backed check_2fc163dd2369_33 e :=
  matched_iff check_2fc163dd2369_33 e
example : tests check_2fc163dd2369_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第六十三条（节选）　召回期间，应当提供代用品，
同一记录办理事项核对
-/
def check_e832468b6ebf_63 : Rule :=
  ⟨"召回期间，应当", false, .actSupply, "代用品"⟩
theorem rule_e832468b6ebf_63 (e : Evidence) :
    review check_e832468b6ebf_63 e = .matched ↔ backed check_e832468b6ebf_63 e :=
  matched_iff check_e832468b6ebf_63 e
example : tests check_e832468b6ebf_63 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第四十八条（节选）　渔业船舶所有者、经营者为企业的，还应当配备渔业船舶安全生产管理人员，
同一记录办理事项核对
-/
def check_aadfa7586b43_48 : Rule :=
  ⟨"渔业船舶所有者、经营者为企业的，还应当", false, .actEquip, "渔业船舶安全生产管理人员"⟩
theorem rule_aadfa7586b43_48 (e : Evidence) :
    review check_aadfa7586b43_48 e = .matched ↔ backed check_aadfa7586b43_48 e :=
  matched_iff check_aadfa7586b43_48 e
example : tests check_aadfa7586b43_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第二十二条（节选）　禁止吸烟场所的所在单位应当建立健全禁止吸烟的管理制度，
同一记录办理事项核对
-/
def check_b40629d06a8d_22 : Rule :=
  ⟨"禁止吸烟场所的所在单位应当", false, .actBuildAndImprove, "禁止吸烟的管理制度"⟩
theorem rule_b40629d06a8d_22 (e : Evidence) :
    review check_b40629d06a8d_22 e = .matched ↔ backed check_b40629d06a8d_22 e :=
  matched_iff check_b40629d06a8d_22 e
example : tests check_b40629d06a8d_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第十三条（节选）　报刊、广播电视、网络等媒体应当开展献血公益宣传，
同一记录办理事项核对
-/
def check_f605177db084_13 : Rule :=
  ⟨"报刊、广播电视、网络等媒体应当", false, .actCarryOut, "献血公益宣传"⟩
theorem rule_f605177db084_13 (e : Evidence) :
    review check_f605177db084_13 e = .matched ↔ backed check_f605177db084_13 e :=
  matched_iff check_f605177db084_13 e
example : tests check_f605177db084_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第三十条（节选）　村（居）民委员会、建设管理单位、物业服务企业应当落实安全管理责任，
同一记录办理事项核对
-/
def check_5929cc01053f_30 : Rule :=
  ⟨"村（居）民委员会、建设管理单位、物业服务企业应当", false, .actImplement, "安全管理责任"⟩
theorem rule_5929cc01053f_30 (e : Evidence) :
    review check_5929cc01053f_30 e = .matched ↔ backed check_5929cc01053f_30 e :=
  matched_iff check_5929cc01053f_30 e
example : tests check_5929cc01053f_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第二十六条（节选）　开采矿产资源必须遵守森林、草原、土地、水土保持和环境保护法律、法规，
同一记录办理事项核对
-/
def check_b5e7776a47e1_26 : Rule :=
  ⟨"开采矿产资源必须", false, .actObserve, "森林、草原、土地、水土保持和环境保护法律、法规"⟩
theorem rule_b5e7776a47e1_26 (e : Evidence) :
    review check_b5e7776a47e1_26 e = .matched ↔ backed check_b5e7776a47e1_26 e :=
  matched_iff check_b5e7776a47e1_26 e
example : tests check_b5e7776a47e1_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第三十五条（节选）　矿山企业和个体采矿户应当接受地质矿产主管部门和有关主管部门的监督检查，
同一记录办理事项核对
-/
def check_b5e7776a47e1_35 : Rule :=
  ⟨"矿山企业和个体采矿户应当", false, .actUndergo, "地质矿产主管部门和有关主管部门的监督检查"⟩
theorem rule_b5e7776a47e1_35 (e : Evidence) :
    review check_b5e7776a47e1_35 e = .matched ↔ backed check_b5e7776a47e1_35 e :=
  matched_iff check_b5e7776a47e1_35 e
example : tests check_b5e7776a47e1_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第四条（节选）　社会信用信息的归集、披露、使用应当遵循合法、安全、及时、真实的原则，
同一记录办理事项核对
-/
def check_c80fa973b298_4 : Rule :=
  ⟨"社会信用信息的归集、披露、使用应当", false, .actFollow, "合法、安全、及时、真实的原则"⟩
theorem rule_c80fa973b298_4 (e : Evidence) :
    review check_c80fa973b298_4 e = .matched ↔ backed check_c80fa973b298_4 e :=
  matched_iff check_c80fa973b298_4 e
example : tests check_c80fa973b298_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第十四条（节选）　新闻出版、广播电视、报刊和网络等媒体应当开展常态化公益禁毒宣传，
同一记录办理事项核对
-/
def check_4797477adf6c_14 : Rule :=
  ⟨"新闻出版、广播电视、报刊和网络等媒体应当", false, .actCarryOut, "常态化公益禁毒宣传"⟩
theorem rule_4797477adf6c_14 (e : Evidence) :
    review check_4797477adf6c_14 e = .matched ↔ backed check_4797477adf6c_14 e :=
  matched_iff check_4797477adf6c_14 e
example : tests check_4797477adf6c_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第三十条（节选）　各有关部门、团体和企业事业单位在各自的工作中，应当安排必要的人力、物力、财力用于科普工作，
同一记录办理事项核对
-/
def check_a84fe293e96d_30 : Rule :=
  ⟨"各有关部门、团体和企业事业单位在各自的工作中，应当", false, .actArrange, "必要的人力、物力、财力用于科普工作"⟩
theorem rule_a84fe293e96d_30 (e : Evidence) :
    review check_a84fe293e96d_30 e = .matched ↔ backed check_a84fe293e96d_30 e :=
  matched_iff check_a84fe293e96d_30 e
example : tests check_a84fe293e96d_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第十九条（节选）　终身教育培训机构应当完善办学条件、提高教育培训质量、落实各项办学承诺，
同一记录办理事项核对
-/
def check_1b439d67e303_19 : Rule :=
  ⟨"终身教育培训机构应当", false, .actImprove, "办学条件、提高教育培训质量、落实各项办学承诺"⟩
theorem rule_1b439d67e303_19 (e : Evidence) :
    review check_1b439d67e303_19 e = .matched ↔ backed check_1b439d67e303_19 e :=
  matched_iff check_1b439d67e303_19 e
example : tests check_1b439d67e303_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省网络虚假信息治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
原文节选
第十条（节选）　网络信息服务提供者应当履行网络信息内容管理主体责任，
同一记录办理事项核对
-/
def check_995bdd4c388d_10 : Rule :=
  ⟨"网络信息服务提供者应当", false, .actFulfill, "网络信息内容管理主体责任"⟩
theorem rule_995bdd4c388d_10 (e : Evidence) :
    review check_995bdd4c388d_10 e = .matched ↔ backed check_995bdd4c388d_10 e :=
  matched_iff check_995bdd4c388d_10 e
example : tests check_995bdd4c388d_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省网络虚假信息治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
原文节选
第十九条（节选）　县级以上网信部门和有关主管部门应当履行网络信息安全监督管理职责，
同一记录办理事项核对
-/
def check_995bdd4c388d_19 : Rule :=
  ⟨"县级以上网信部门和有关主管部门应当", false, .actFulfill, "网络信息安全监督管理职责"⟩
theorem rule_995bdd4c388d_19 (e : Evidence) :
    review check_995bdd4c388d_19 e = .matched ↔ backed check_995bdd4c388d_19 e :=
  matched_iff check_995bdd4c388d_19 e
example : tests check_995bdd4c388d_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第七条（节选）　本省创设的行政许可和临时性行政许可，应当明确规定行政许可的实施机关、条件、程序和期限。
同一记录办理事项核对
-/
def check_2575c7f92102_7 : Rule :=
  ⟨"本省创设的行政许可和临时性行政许可，应当", false, .actSpecify, "规定行政许可的实施机关、条件、程序和期限"⟩
theorem rule_2575c7f92102_7 (e : Evidence) :
    review check_2575c7f92102_7 e = .matched ↔ backed check_2575c7f92102_7 e :=
  matched_iff check_2575c7f92102_7 e
example : tests check_2575c7f92102_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第二十一条（节选）　新增检测项目应当申请单项计量认证。
同一记录办理事项核对
-/
def check_e319d6a5d829_21 : Rule :=
  ⟨"新增检测项目应当", false, .actApplyFor, "单项计量认证"⟩
theorem rule_e319d6a5d829_21 (e : Evidence) :
    review check_e319d6a5d829_21 e = .matched ↔ backed check_e319d6a5d829_21 e :=
  matched_iff check_e319d6a5d829_21 e
example : tests check_e319d6a5d829_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第七条（节选）　县级以上人民政府及其有关部门、道路运输经营者应当落实道路运输安全责任，
同一记录办理事项核对
-/
def check_58bf283e4050_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门、道路运输经营者应当", false, .actImplement, "道路运输安全责任"⟩
theorem rule_58bf283e4050_7 (e : Evidence) :
    review check_58bf283e4050_7 e = .matched ↔ backed check_58bf283e4050_7 e :=
  matched_iff check_58bf283e4050_7 e
example : tests check_58bf283e4050_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第三十九条（节选）　邮政企业、快递企业制定含有格式条款的合同、单据应当遵循公平原则。
同一记录办理事项核对
-/
def check_65ee4754b1f2_39 : Rule :=
  ⟨"邮政企业、快递企业制定含有格式条款的合同、单据应当", false, .actFollow, "公平原则"⟩
theorem rule_65ee4754b1f2_39 (e : Evidence) :
    review check_65ee4754b1f2_39 e = .matched ↔ backed check_65ee4754b1f2_39 e :=
  matched_iff check_65ee4754b1f2_39 e
example : tests check_65ee4754b1f2_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第十四条（节选）　被稽察单位应当接受稽察特派员依法进行的稽察，
同一记录办理事项核对
-/
def check_a0af615bae36_14 : Rule :=
  ⟨"被稽察单位应当", false, .actUndergo, "稽察特派员依法进行的稽察"⟩
theorem rule_a0af615bae36_14 (e : Evidence) :
    review check_a0af615bae36_14 e = .matched ↔ backed check_a0af615bae36_14 e :=
  matched_iff check_a0af615bae36_14 e
example : tests check_a0af615bae36_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第十四条（节选）　长城所在地县级以上人民政府制定本行政区域的国民经济和社会发展规划、国土空间规划以及相关专项规划，应当落实长城保护规划规定的保护措施。
同一记录办理事项核对
-/
def check_ef59704e481b_14 : Rule :=
  ⟨"长城所在地县级以上人民政府制定本行政区域的国民经济和社会发展规划、国土空间规划以及相关专项规划，应当", false, .actImplement, "长城保护规划规定的保护措施"⟩
theorem rule_ef59704e481b_14 (e : Evidence) :
    review check_ef59704e481b_14 e = .matched ↔ backed check_ef59704e481b_14 e :=
  matched_iff check_ef59704e481b_14 e
example : tests check_ef59704e481b_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第十二条（节选）　特大桥梁、蓄能电站、核电站、高速铁路和超限高层建筑物、构筑物，应当设置强震动监测设施。
同一记录办理事项核对
-/
def check_61f683a2d737_12 : Rule :=
  ⟨"特大桥梁、蓄能电站、核电站、高速铁路和超限高层建筑物、构筑物，应当", false, .actSetUp, "强震动监测设施"⟩
theorem rule_61f683a2d737_12 (e : Evidence) :
    review check_61f683a2d737_12 e = .matched ↔ backed check_61f683a2d737_12 e :=
  matched_iff check_61f683a2d737_12 e
example : tests check_61f683a2d737_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第三十二条（节选）　高速铁路、城市轻轨、地铁、枢纽变电站、输油输气设施、核设施等建设工程和可能发生严重次生灾害的建设工程，应当设置地震紧急自动处置技术系统。
同一记录办理事项核对
-/
def check_61f683a2d737_32 : Rule :=
  ⟨"高速铁路、城市轻轨、地铁、枢纽变电站、输油输气设施、核设施等建设工程和可能发生严重次生灾害的建设工程，应当", false, .actSetUp, "地震紧急自动处置技术系统"⟩
theorem rule_61f683a2d737_32 (e : Evidence) :
    review check_61f683a2d737_32 e = .matched ↔ backed check_61f683a2d737_32 e :=
  matched_iff check_61f683a2d737_32 e
example : tests check_61f683a2d737_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第十一条（节选）　非煤矿山开发建设项目，应当遵守法律法规对禁止建设区域的规定。
同一记录办理事项核对
-/
def check_7508e01623e8_11 : Rule :=
  ⟨"非煤矿山开发建设项目，应当", false, .actObserve, "法律法规对禁止建设区域的规定"⟩
theorem rule_7508e01623e8_11 (e : Evidence) :
    review check_7508e01623e8_11 e = .matched ↔ backed check_7508e01623e8_11 e :=
  matched_iff check_7508e01623e8_11 e
example : tests check_7508e01623e8_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第十八条（节选）　县级以上人民政府应当建立健全非物质文化遗产代表性项目的代表性传承人政策扶持机制，
同一记录办理事项核对
-/
def check_0930f9e5febf_18 : Rule :=
  ⟨"县级以上人民政府应当", false, .actBuildAndImprove, "非物质文化遗产代表性项目的代表性传承人政策扶持机制"⟩
theorem rule_0930f9e5febf_18 (e : Evidence) :
    review check_0930f9e5febf_18 e = .matched ↔ backed check_0930f9e5febf_18 e :=
  matched_iff check_0930f9e5febf_18 e
example : tests check_0930f9e5febf_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第二十六条（节选）　各级各类公共文化机构、有关高等院校和科研单位、非物质文化遗产学术研究机构和保护工作机构、利用财政性资金设立的文艺表演团体和演出场所经营单位，应当开展非物质文化遗产的收集、整理、研究、学术交流和非物质文化遗产代表性项目的传承、传播活动。
同一记录办理事项核对
-/
def check_0930f9e5febf_26 : Rule :=
  ⟨"各级各类公共文化机构、有关高等院校和科研单位、非物质文化遗产学术研究机构和保护工作机构、利用财政性资金设立的文艺表演团体和演出场所经营单位，应当", false, .actCarryOut, "非物质文化遗产的收集、整理、研究、学术交流和非物质文化遗产代表性项目的传承、传播活动"⟩
theorem rule_0930f9e5febf_26 (e : Evidence) :
    review check_0930f9e5febf_26 e = .matched ↔ backed check_0930f9e5febf_26 e :=
  matched_iff check_0930f9e5febf_26 e
example : tests check_0930f9e5febf_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第五十三条（节选）　各级政府设立的各类开发区（管理区、工业园区等）应当编制预算，
同一记录办理事项核对
-/
def check_7de628630cf4_53 : Rule :=
  ⟨"各级政府设立的各类开发区（管理区、工业园区等）应当", false, .actPrepare, "预算"⟩
theorem rule_7de628630cf4_53 (e : Evidence) :
    review check_7de628630cf4_53 e = .matched ↔ backed check_7de628630cf4_53 e :=
  matched_iff check_7de628630cf4_53 e
example : tests check_7de628630cf4_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第九条（节选）　雄安新区管理委员会应当健全综合行政执法体制，
同一记录办理事项核对
-/
def check_c3cbbfd622d8_9 : Rule :=
  ⟨"雄安新区管理委员会应当", false, .actStrengthen, "综合行政执法体制"⟩
theorem rule_c3cbbfd622d8_9 (e : Evidence) :
    review check_c3cbbfd622d8_9 e = .matched ↔ backed check_c3cbbfd622d8_9 e :=
  matched_iff check_c3cbbfd622d8_9 e
example : tests check_c3cbbfd622d8_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第五十九条（节选）　雄安新区应当建立以居家为基础、社区为依托、机构为支撑，
同一记录办理事项核对
-/
def check_c3cbbfd622d8_59 : Rule :=
  ⟨"雄安新区应当", false, .actBuild, "以居家为基础、社区为依托、机构为支撑"⟩
theorem rule_c3cbbfd622d8_59 (e : Evidence) :
    review check_c3cbbfd622d8_59 e = .matched ↔ backed check_c3cbbfd622d8_59 e :=
  matched_iff check_c3cbbfd622d8_59 e
example : tests check_c3cbbfd622d8_59 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第六条（节选）　轨道快线运营单位（以下简称运营单位）应当履行运营安全主体责任，
同一记录办理事项核对
-/
def check_0c61d0d66c1f_6 : Rule :=
  ⟨"轨道快线运营单位（以下简称运营单位）应当", false, .actFulfill, "运营安全主体责任"⟩
theorem rule_0c61d0d66c1f_6 (e : Evidence) :
    review check_0c61d0d66c1f_6 e = .matched ↔ backed check_0c61d0d66c1f_6 e :=
  matched_iff check_0c61d0d66c1f_6 e
example : tests check_0c61d0d66c1f_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第十六条（节选）　轨道快线安全保护区内的地下管线所有权人或者管理人应当履行安全主体责任，
同一记录办理事项核对
-/
def check_0c61d0d66c1f_16 : Rule :=
  ⟨"轨道快线安全保护区内的地下管线所有权人或者管理人应当", false, .actFulfill, "安全主体责任"⟩
theorem rule_0c61d0d66c1f_16 (e : Evidence) :
    review check_0c61d0d66c1f_16 e = .matched ↔ backed check_0c61d0d66c1f_16 e :=
  matched_iff check_0c61d0d66c1f_16 e
example : tests check_0c61d0d66c1f_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第二十四条（节选）　在自然保护区开展无人机等低空飞行活动，应当接受自然保护区管理机构的管理。
同一记录办理事项核对
-/
def check_98953e5f8e97_24 : Rule :=
  ⟨"在自然保护区开展无人机等低空飞行活动，应当", false, .actUndergo, "自然保护区管理机构的管理"⟩
theorem rule_98953e5f8e97_24 (e : Evidence) :
    review check_98953e5f8e97_24 e = .matched ↔ backed check_98953e5f8e97_24 e :=
  matched_iff check_98953e5f8e97_24 e
example : tests check_98953e5f8e97_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
