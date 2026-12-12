import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第四条（节选）　县级以上地方各级人民政府应当加强对中小企业促进工作的领导，
加强工作
-/
def check_34ba5e16deec_4 : Rule := ⟨"县级以上地方各级人民政府", .strengthen, "对中小企业促进工作的领导"⟩
theorem rule_34ba5e16deec_4 (e : Evidence) :
    review check_34ba5e16deec_4 e = .missing ↔ gap check_34ba5e16deec_4 e :=
  gap_iff check_34ba5e16deec_4 e
example : tests check_34ba5e16deec_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第二十条（节选）　县级人民政府教育行政部门应当加强对农村地区学校和薄弱学校的师资队伍、教育教学设备的配置,改善其办学条件。
加强工作
-/
def check_605d6b3b40ef_20 : Rule := ⟨"县级人民政府教育行政部门", .strengthen, "对农村地区学校和薄弱学校的师资队伍、教育教学设备的配置,改善其办学条件"⟩
theorem rule_605d6b3b40ef_20 (e : Evidence) :
    review check_605d6b3b40ef_20 e = .missing ↔ gap check_605d6b3b40ef_20 e :=
  gap_iff check_605d6b3b40ef_20 e
example : tests check_605d6b3b40ef_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第四条（节选）　县级以上地方各级人民政府应当加强对土地管理工作的领导，
加强工作
-/
def check_151546df6503_4 : Rule := ⟨"县级以上地方各级人民政府", .strengthen, "对土地管理工作的领导"⟩
theorem rule_151546df6503_4 (e : Evidence) :
    review check_151546df6503_4 e = .missing ↔ gap check_151546df6503_4 e :=
  gap_iff check_151546df6503_4 e
example : tests check_151546df6503_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第八条（节选）　省、州（市）人民政府及其林业草原主管部门应当加强草畜平衡的指导、监督检查；
加强工作
-/
def check_ab01a316147c_8 : Rule := ⟨"省、州（市）人民政府及其林业草原主管部门", .strengthen, "草畜平衡的指导、监督检查"⟩
theorem rule_ab01a316147c_8 (e : Evidence) :
    review check_ab01a316147c_8 e = .missing ↔ gap check_ab01a316147c_8 e :=
  gap_iff check_ab01a316147c_8 e
example : tests check_ab01a316147c_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第四十条（节选）　地方各级人民政府应当加强农村住房规划建设管理，
加强工作
-/
def check_4f55605d201f_40 : Rule := ⟨"地方各级人民政府", .strengthen, "农村住房规划建设管理"⟩
theorem rule_4f55605d201f_40 (e : Evidence) :
    review check_4f55605d201f_40 e = .missing ↔ gap check_4f55605d201f_40 e :=
  gap_iff check_4f55605d201f_40 e
example : tests check_4f55605d201f_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第四十八条（节选）　县（市、区）、乡（镇）人民政府应当加强对村民自治组织规范化、制度化建设的指导和监督，
加强工作
-/
def check_4f55605d201f_48 : Rule := ⟨"县（市、区）、乡（镇）人民政府", .strengthen, "对村民自治组织规范化、制度化建设的指导和监督"⟩
theorem rule_4f55605d201f_48 (e : Evidence) :
    review check_4f55605d201f_48 e = .missing ↔ gap check_4f55605d201f_48 e :=
  gap_iff check_4f55605d201f_48 e
example : tests check_4f55605d201f_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第七条（节选）　县级以上地方各级人民政府应当加强对交通运输综合行政执法工作的领导，
加强工作
-/
def check_97e1d47f77c0_7 : Rule := ⟨"县级以上地方各级人民政府", .strengthen, "对交通运输综合行政执法工作的领导"⟩
theorem rule_97e1d47f77c0_7 (e : Evidence) :
    review check_97e1d47f77c0_7 e = .missing ↔ gap check_97e1d47f77c0_7 e :=
  gap_iff check_97e1d47f77c0_7 e
example : tests check_97e1d47f77c0_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第二十四条（节选）　承办单位应当加强对代表建议、批评和意见的综合分析，
加强工作
-/
def check_fd90b509d8b8_24 : Rule := ⟨"承办单位", .strengthen, "对代表建议、批评和意见的综合分析"⟩
theorem rule_fd90b509d8b8_24 (e : Evidence) :
    review check_fd90b509d8b8_24 e = .missing ↔ gap check_fd90b509d8b8_24 e :=
  gap_iff check_fd90b509d8b8_24 e
example : tests check_fd90b509d8b8_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第三十六条（节选）　省人民代表大会有关的专门委员会和常务委员会代表工作机构应当加强对办理工作的督促检查。
加强工作
-/
def check_9e9f764b8b56_36 : Rule := ⟨"省人民代表大会有关的专门委员会和常务委员会代表工作机构", .strengthen, "对办理工作的督促检查"⟩
theorem rule_9e9f764b8b56_36 (e : Evidence) :
    review check_9e9f764b8b56_36 e = .missing ↔ gap check_9e9f764b8b56_36 e :=
  gap_iff check_9e9f764b8b56_36 e
example : tests check_9e9f764b8b56_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第三十一条（节选）　口岸管理部门应当组织口岸经营服务企业编制口岸收费目录清单。
组织活动
-/
def check_09cb5b8524e2_31 : Rule := ⟨"口岸管理部门", .organize, "口岸经营服务企业编制口岸收费目录清单"⟩
theorem rule_09cb5b8524e2_31 (e : Evidence) :
    review check_09cb5b8524e2_31 e = .missing ↔ gap check_09cb5b8524e2_31 e :=
  gap_iff check_09cb5b8524e2_31 e
example : tests check_09cb5b8524e2_31 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第四条（节选）　省、市（州）人民政府应当加强对传统村落保护发展工作的领导，
加强工作
-/
def check_2faf9ab3acd2_4 : Rule := ⟨"省、市（州）人民政府", .strengthen, "对传统村落保护发展工作的领导"⟩
theorem rule_2faf9ab3acd2_4 (e : Evidence) :
    review check_2faf9ab3acd2_4 e = .missing ↔ gap check_2faf9ab3acd2_4 e :=
  gap_iff check_2faf9ab3acd2_4 e
example : tests check_2faf9ab3acd2_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第十四条（节选）　县级以上地方人民政府体育行政部门应当加强社会体育指导员的培训和管理，
加强工作
-/
def check_f25451725166_14 : Rule := ⟨"县级以上地方人民政府体育行政部门", .strengthen, "社会体育指导员的培训和管理"⟩
theorem rule_f25451725166_14 (e : Evidence) :
    review check_f25451725166_14 e = .missing ↔ gap check_f25451725166_14 e :=
  gap_iff check_f25451725166_14 e
example : tests check_f25451725166_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文节选
第二十四条（节选）　县级以上地方人民政府商务、交通运输、文化和旅游、广播电视等部门应当加强川菜文化宣传，
加强工作
-/
def check_330e0bd7a221_24 : Rule := ⟨"县级以上地方人民政府商务、交通运输、文化和旅游、广播电视等部门", .strengthen, "川菜文化宣传"⟩
theorem rule_330e0bd7a221_24 (e : Evidence) :
    review check_330e0bd7a221_24 e = .missing ↔ gap check_330e0bd7a221_24 e :=
  gap_iff check_330e0bd7a221_24 e
example : tests check_330e0bd7a221_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第十八条（节选）　地方各级人民政府、有关部门和单位应当组织引导律师、公证、司法鉴定、仲裁等法律服务机构、法律服务人员，
组织活动
-/
def check_711c07427cd1_18 : Rule := ⟨"地方各级人民政府、有关部门和单位", .organize, "引导律师、公证、司法鉴定、仲裁等法律服务机构、法律服务人员"⟩
theorem rule_711c07427cd1_18 (e : Evidence) :
    review check_711c07427cd1_18 e = .missing ↔ gap check_711c07427cd1_18 e :=
  gap_iff check_711c07427cd1_18 e
example : tests check_711c07427cd1_18 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第十八条（节选）　县级以上地方各级人民代表大会常务委员会应当加强对备案登记的规范性文件的主动审查工作，
加强工作
-/
def check_7247cfc6f78e_18 : Rule := ⟨"县级以上地方各级人民代表大会常务委员会", .strengthen, "对备案登记的规范性文件的主动审查工作"⟩
theorem rule_7247cfc6f78e_18 (e : Evidence) :
    review check_7247cfc6f78e_18 e = .missing ↔ gap check_7247cfc6f78e_18 e :=
  gap_iff check_7247cfc6f78e_18 e
example : tests check_7247cfc6f78e_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第四十九条（节选）　县级以上地方各级人民代表大会常务委员会应当加强备案审查队伍建设，
加强工作
-/
def check_7247cfc6f78e_49 : Rule := ⟨"县级以上地方各级人民代表大会常务委员会", .strengthen, "备案审查队伍建设"⟩
theorem rule_7247cfc6f78e_49 (e : Evidence) :
    review check_7247cfc6f78e_49 e = .missing ↔ gap check_7247cfc6f78e_49 e :=
  gap_iff check_7247cfc6f78e_49 e
example : tests check_7247cfc6f78e_49 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第五十条（节选）　县级以上地方各级人民代表大会常务委员会应当加强备案审查工作信息化建设。
加强工作
-/
def check_7247cfc6f78e_50 : Rule := ⟨"县级以上地方各级人民代表大会常务委员会", .strengthen, "备案审查工作信息化建设"⟩
theorem rule_7247cfc6f78e_50 (e : Evidence) :
    review check_7247cfc6f78e_50 e = .missing ↔ gap check_7247cfc6f78e_50 e :=
  gap_iff check_7247cfc6f78e_50 e
example : tests check_7247cfc6f78e_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第三十九条（节选）　嘉陵江流域县级以上地方人民政府水行政主管部门应当加强河道采砂的现场监督管理，
加强工作
-/
def check_2776517efd7d_39 : Rule := ⟨"嘉陵江流域县级以上地方人民政府水行政主管部门", .strengthen, "河道采砂的现场监督管理"⟩
theorem rule_2776517efd7d_39 (e : Evidence) :
    review check_2776517efd7d_39 e = .missing ↔ gap check_2776517efd7d_39 e :=
  gap_iff check_2776517efd7d_39 e
example : tests check_2776517efd7d_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位和基层群众性自治组织应当加强固体废物污染防治的宣传教育，
加强工作
-/
def check_4c3f3d7c25e8_7 : Rule := ⟨"国家机关、社会团体、企业事业单位和基层群众性自治组织", .strengthen, "固体废物污染防治的宣传教育"⟩
theorem rule_4c3f3d7c25e8_7 (e : Evidence) :
    review check_4c3f3d7c25e8_7 e = .missing ↔ gap check_4c3f3d7c25e8_7 e :=
  gap_iff check_4c3f3d7c25e8_7 e
example : tests check_4c3f3d7c25e8_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第二十八条（节选）　所在地生态环境、自然资源等主管部门应当加强对页岩气开发区域土壤污染防治的监督管理，
加强工作
-/
def check_bc2c28dcaf05_28 : Rule := ⟨"所在地生态环境、自然资源等主管部门", .strengthen, "对页岩气开发区域土壤污染防治的监督管理"⟩
theorem rule_bc2c28dcaf05_28 (e : Evidence) :
    review check_bc2c28dcaf05_28 e = .missing ↔ gap check_bc2c28dcaf05_28 e :=
  gap_iff check_bc2c28dcaf05_28 e
example : tests check_bc2c28dcaf05_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第四十七条（节选）　县（市、区）人民政府应当加强搬迁安置选址评估，
加强工作
-/
def check_8e7ec063d542_47 : Rule := ⟨"县（市、区）人民政府", .strengthen, "搬迁安置选址评估"⟩
theorem rule_8e7ec063d542_47 (e : Evidence) :
    review check_8e7ec063d542_47 e = .missing ↔ gap check_8e7ec063d542_47 e :=
  gap_iff check_8e7ec063d542_47 e
example : tests check_8e7ec063d542_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第十条（节选）　地方人民政府及机关、团体、企事业单位、学校、社区、村（居）民委员会应当加强城乡环境综合治理的宣传教育，
加强工作
-/
def check_3b3cf57934b0_10 : Rule := ⟨"地方人民政府及机关、团体、企事业单位、学校、社区、村（居）民委员会", .strengthen, "城乡环境综合治理的宣传教育"⟩
theorem rule_3b3cf57934b0_10 (e : Evidence) :
    review check_3b3cf57934b0_10 e = .missing ↔ gap check_3b3cf57934b0_10 e :=
  gap_iff check_3b3cf57934b0_10 e
example : tests check_3b3cf57934b0_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第三十七条（节选）　集贸市场责任人应当加强市场管理，
加强工作
-/
def check_3b3cf57934b0_37 : Rule := ⟨"集贸市场责任人", .strengthen, "市场管理"⟩
theorem rule_3b3cf57934b0_37 (e : Evidence) :
    review check_3b3cf57934b0_37 e = .missing ↔ gap check_3b3cf57934b0_37 e :=
  gap_iff check_3b3cf57934b0_37 e
example : tests check_3b3cf57934b0_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第十六条（节选）　市（州）人民政府应当组织相关单位对社会稳定风险分析报告进行评估，
组织活动
-/
def check_eec87d4dc73c_16 : Rule := ⟨"市（州）人民政府", .organize, "相关单位对社会稳定风险分析报告进行评估"⟩
theorem rule_eec87d4dc73c_16 (e : Evidence) :
    review check_eec87d4dc73c_16 e = .missing ↔ gap check_eec87d4dc73c_16 e :=
  gap_iff check_eec87d4dc73c_16 e
example : tests check_eec87d4dc73c_16 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第二十九条（节选）　林业主管部门应当加强对木材运输的监督管理。
加强工作
-/
def check_0b15e21c1158_29 : Rule := ⟨"林业主管部门", .strengthen, "对木材运输的监督管理"⟩
theorem rule_0b15e21c1158_29 (e : Evidence) :
    review check_0b15e21c1158_29 e = .missing ↔ gap check_0b15e21c1158_29 e :=
  gap_iff check_0b15e21c1158_29 e
example : tests check_0b15e21c1158_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第十三条（节选）　社区居民委员会、村民委员会应当组织开展安全生产宣传教育活动，
组织开展活动
-/
def check_57de30009e03_13 : Rule := ⟨"社区居民委员会、村民委员会", .organizeConduct, "安全生产宣传教育活动"⟩
theorem rule_57de30009e03_13 (e : Evidence) :
    review check_57de30009e03_13 e = .missing ↔ gap check_57de30009e03_13 e :=
  gap_iff check_57de30009e03_13 e
example : tests check_57de30009e03_13 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第十一条（节选）　省和相关市（州）、县（市、区）人民政府应当加强对历史悠久、享有盛誉、具有代表性的川剧艺术品牌的保护。
加强工作
-/
def check_4f733ee067d6_11 : Rule := ⟨"省和相关市（州）、县（市、区）人民政府", .strengthen, "对历史悠久、享有盛誉、具有代表性的川剧艺术品牌的保护"⟩
theorem rule_4f733ee067d6_11 (e : Evidence) :
    review check_4f733ee067d6_11 e = .missing ↔ gap check_4f733ee067d6_11 e :=
  gap_iff check_4f733ee067d6_11 e
example : tests check_4f733ee067d6_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第十五条（节选）　省人民政府应当组织省级有关部门适时依法对政务服务事项进行清理和调整。
组织活动
-/
def check_30b9508c6962_15 : Rule := ⟨"省人民政府", .organize, "省级有关部门适时依法对政务服务事项进行清理和调整"⟩
theorem rule_30b9508c6962_15 (e : Evidence) :
    review check_30b9508c6962_15 e = .missing ↔ gap check_30b9508c6962_15 e :=
  gap_iff check_30b9508c6962_15 e
example : tests check_30b9508c6962_15 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第三条（节选）　县级以上地方各级人民政府应当加强对数据工作的领导，
加强工作
-/
def check_183c35c39f87_3 : Rule := ⟨"县级以上地方各级人民政府", .strengthen, "对数据工作的领导"⟩
theorem rule_183c35c39f87_3 (e : Evidence) :
    review check_183c35c39f87_3 e = .missing ↔ gap check_183c35c39f87_3 e :=
  gap_iff check_183c35c39f87_3 e
example : tests check_183c35c39f87_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第十五条（节选）　机关、团体、企业事业单位和其他组织应当加强涉及民生、政务、经济、文化、人事等类别专业档案管理。
加强工作
-/
def check_0228fd29d47e_15 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .strengthen, "涉及民生、政务、经济、文化、人事等类别专业档案管理"⟩
theorem rule_0228fd29d47e_15 (e : Evidence) :
    review check_0228fd29d47e_15 e = .missing ↔ gap check_0228fd29d47e_15 e :=
  gap_iff check_0228fd29d47e_15 e
example : tests check_0228fd29d47e_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第二十七条（节选）　县级以上地方各级档案主管部门应当加强统筹协调，
加强工作
-/
def check_0228fd29d47e_27 : Rule := ⟨"县级以上地方各级档案主管部门", .strengthen, "统筹协调"⟩
theorem rule_0228fd29d47e_27 (e : Evidence) :
    review check_0228fd29d47e_27 e = .missing ↔ gap check_0228fd29d47e_27 e :=
  gap_iff check_0228fd29d47e_27 e
example : tests check_0228fd29d47e_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第三十七条（节选）　机关、群团组织、国有企业事业单位应当加强对履行职责过程中形成的电子文件的管理，
加强工作
-/
def check_0228fd29d47e_37 : Rule := ⟨"机关、群团组织、国有企业事业单位", .strengthen, "对履行职责过程中形成的电子文件的管理"⟩
theorem rule_0228fd29d47e_37 (e : Evidence) :
    review check_0228fd29d47e_37 e = .missing ↔ gap check_0228fd29d47e_37 e :=
  gap_iff check_0228fd29d47e_37 e
example : tests check_0228fd29d47e_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第十九条（节选）　地方各级人民政府应当加强对中国共产党领导各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的红色资源的保护和传承，
加强工作
-/
def check_3442ad3a94db_19 : Rule := ⟨"地方各级人民政府", .strengthen, "对中国共产党领导各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的红色资源的保护和传承"⟩
theorem rule_3442ad3a94db_19 (e : Evidence) :
    review check_3442ad3a94db_19 e = .missing ↔ gap check_3442ad3a94db_19 e :=
  gap_iff check_3442ad3a94db_19 e
example : tests check_3442ad3a94db_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第三十七条（节选）　县级以上地方各级人民政府水行政主管部门应当加强水资源调度信息化管理，
加强工作
-/
def check_f870708159c4_37 : Rule := ⟨"县级以上地方各级人民政府水行政主管部门", .strengthen, "水资源调度信息化管理"⟩
theorem rule_f870708159c4_37 (e : Evidence) :
    review check_f870708159c4_37 e = .missing ↔ gap check_f870708159c4_37 e :=
  gap_iff check_f870708159c4_37 e
example : tests check_f870708159c4_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第二十九条（节选）　县级以上地方人民政府应当组织生态环境等主管部门开展本行政区域沱江流域的排污口调查，
组织活动
-/
def check_faf4e3e98b56_29 : Rule := ⟨"县级以上地方人民政府", .organize, "生态环境等主管部门开展本行政区域沱江流域的排污口调查"⟩
theorem rule_faf4e3e98b56_29 (e : Evidence) :
    review check_faf4e3e98b56_29 e = .missing ↔ gap check_faf4e3e98b56_29 e :=
  gap_iff check_faf4e3e98b56_29 e
example : tests check_faf4e3e98b56_29 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第三十九条（节选）　县级以上地方人民政府农业农村主管部门应当加强对水产养殖业的监督管理和指导，
加强工作
-/
def check_faf4e3e98b56_39 : Rule := ⟨"县级以上地方人民政府农业农村主管部门", .strengthen, "对水产养殖业的监督管理和指导"⟩
theorem rule_faf4e3e98b56_39 (e : Evidence) :
    review check_faf4e3e98b56_39 e = .missing ↔ gap check_faf4e3e98b56_39 e :=
  gap_iff check_faf4e3e98b56_39 e
example : tests check_faf4e3e98b56_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第三十四条（节选）　检察机关应当加强对河湖管理保护工作的法律监督，
加强工作
-/
def check_f73a5d331b4b_34 : Rule := ⟨"检察机关", .strengthen, "对河湖管理保护工作的法律监督"⟩
theorem rule_f73a5d331b4b_34 (e : Evidence) :
    review check_f73a5d331b4b_34 e = .missing ↔ gap check_f73a5d331b4b_34 e :=
  gap_iff check_f73a5d331b4b_34 e
example : tests check_f73a5d331b4b_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第五条（节选）　省、凉山彝族自治州（以下简称自治州）、盐源县（以下简称县）和泸沽湖镇（以下简称镇）人民政府应当加强泸沽湖生态环境保护和绿色发展的宣传教育。
加强工作
-/
def check_1c156a77d699_5 : Rule := ⟨"省、凉山彝族自治州（以下简称自治州）、盐源县（以下简称县）和泸沽湖镇（以下简称镇）人民政府", .strengthen, "泸沽湖生态环境保护和绿色发展的宣传教育"⟩
theorem rule_1c156a77d699_5 (e : Evidence) :
    review check_1c156a77d699_5 e = .missing ↔ gap check_1c156a77d699_5 e :=
  gap_iff check_1c156a77d699_5 e
example : tests check_1c156a77d699_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第三十八条（节选）　县、镇人民政府及泸沽湖管理机构应当开展水土流失综合治理，
开展活动
-/
def check_1c156a77d699_38 : Rule := ⟨"县、镇人民政府及泸沽湖管理机构", .conduct, "水土流失综合治理"⟩
theorem rule_1c156a77d699_38 (e : Evidence) :
    review check_1c156a77d699_38 e = .missing ↔ gap check_1c156a77d699_38 e :=
  gap_iff check_1c156a77d699_38 e
example : tests check_1c156a77d699_38 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第四十五条（节选）　县级以上地方人民政府测绘地理信息主管部门应当加强测绘市场的统一监管，
加强工作
-/
def check_1e26ca2df728_45 : Rule := ⟨"县级以上地方人民政府测绘地理信息主管部门", .strengthen, "测绘市场的统一监管"⟩
theorem rule_1e26ca2df728_45 (e : Evidence) :
    review check_1e26ca2df728_45 e = .missing ↔ gap check_1e26ca2df728_45 e :=
  gap_iff check_1e26ca2df728_45 e
example : tests check_1e26ca2df728_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第三十五条（节选）　公共交通运营单位应当加强对工作人员的消防安全教育培训，
加强工作
-/
def check_f0d06874fe7c_35 : Rule := ⟨"公共交通运营单位", .strengthen, "对工作人员的消防安全教育培训"⟩
theorem rule_f0d06874fe7c_35 (e : Evidence) :
    review check_f0d06874fe7c_35 e = .missing ↔ gap check_f0d06874fe7c_35 e :=
  gap_iff check_f0d06874fe7c_35 e
example : tests check_f0d06874fe7c_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第八条（节选）　地方各级人民政府和县级以上地方人民政府有关部门应当加强湿地保护宣传教育和科学知识普及工作，
加强工作
-/
def check_885e8e373a45_8 : Rule := ⟨"地方各级人民政府和县级以上地方人民政府有关部门", .strengthen, "湿地保护宣传教育和科学知识普及工作"⟩
theorem rule_885e8e373a45_8 (e : Evidence) :
    review check_885e8e373a45_8 e = .missing ↔ gap check_885e8e373a45_8 e :=
  gap_iff check_885e8e373a45_8 e
example : tests check_885e8e373a45_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第五十九条（节选）　燃气经营企业应当加强安全生产标准化建设。
加强工作
-/
def check_ce5c5d4d2554_59 : Rule := ⟨"燃气经营企业", .strengthen, "安全生产标准化建设"⟩
theorem rule_ce5c5d4d2554_59 (e : Evidence) :
    review check_ce5c5d4d2554_59 e = .missing ↔ gap check_ce5c5d4d2554_59 e :=
  gap_iff check_ce5c5d4d2554_59 e
example : tests check_ce5c5d4d2554_59 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第五十九条（节选）　县级以上地方人民政府卫生健康、住房城乡建设、市场监管、医疗保障、疾病预防控制、药品监督管理等主管部门应当加强爱国卫生与健康促进工作的监督管理，
加强工作
-/
def check_8e0aa98900ac_59 : Rule := ⟨"县级以上地方人民政府卫生健康、住房城乡建设、市场监管、医疗保障、疾病预防控制、药品监督管理等主管部门", .strengthen, "爱国卫生与健康促进工作的监督管理"⟩
theorem rule_8e0aa98900ac_59 (e : Evidence) :
    review check_8e0aa98900ac_59 e = .missing ↔ gap check_8e0aa98900ac_59 e :=
  gap_iff check_8e0aa98900ac_59 e
example : tests check_8e0aa98900ac_59 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第七十条（节选）　乡（镇）人民政府应当加强对非规模化畜禽养殖的监督管理，
加强工作
-/
def check_e344322d1fe5_70 : Rule := ⟨"乡（镇）人民政府", .strengthen, "对非规模化畜禽养殖的监督管理"⟩
theorem rule_e344322d1fe5_70 (e : Evidence) :
    review check_e344322d1fe5_70 e = .missing ↔ gap check_e344322d1fe5_70 e :=
  gap_iff check_e344322d1fe5_70 e
example : tests check_e344322d1fe5_70 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第七条（节选）　地方各级人民政府及其有关部门、村（居）民委员会、相关企业应当组织开展电力设施保护、供用电秩序维护和依法用电、安全用电知识的宣传、教育。
组织开展活动
-/
def check_3d0f2a230e2c_7 : Rule := ⟨"地方各级人民政府及其有关部门、村（居）民委员会、相关企业", .organizeConduct, "电力设施保护、供用电秩序维护和依法用电、安全用电知识的宣传、教育"⟩
theorem rule_3d0f2a230e2c_7 (e : Evidence) :
    review check_3d0f2a230e2c_7 e = .missing ↔ gap check_3d0f2a230e2c_7 e :=
  gap_iff check_3d0f2a230e2c_7 e
example : tests check_3d0f2a230e2c_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第四条（节选）　省人民政府应当加强对全省社会保障卡一卡通工作的组织领导，
加强工作
-/
def check_8b2d32049fc0_4 : Rule := ⟨"省人民政府", .strengthen, "对全省社会保障卡一卡通工作的组织领导"⟩
theorem rule_8b2d32049fc0_4 (e : Evidence) :
    review check_8b2d32049fc0_4 e = .missing ↔ gap check_8b2d32049fc0_4 e :=
  gap_iff check_8b2d32049fc0_4 e
example : tests check_8b2d32049fc0_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第二十五条（节选）　影视生产、发行和放映单位应当加强科普影视制品的制作、发行和放映；
加强工作
-/
def check_25cf2ed37aa3_25 : Rule := ⟨"影视生产、发行和放映单位", .strengthen, "科普影视制品的制作、发行和放映"⟩
theorem rule_25cf2ed37aa3_25 (e : Evidence) :
    review check_25cf2ed37aa3_25 e = .missing ↔ gap check_25cf2ed37aa3_25 e :=
  gap_iff check_25cf2ed37aa3_25 e
example : tests check_25cf2ed37aa3_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第六十条（节选）　省人民政府应当组织科学技术、发展改革、经济和信息化、财政、教育、审计、国有资产监督管理等部门和机构建立健全科技成果转化的尽职免责工作机制。
组织活动
-/
def check_f741a7a60715_60 : Rule := ⟨"省人民政府", .organize, "科学技术、发展改革、经济和信息化、财政、教育、审计、国有资产监督管理等部门和机构建立健全科技成果转化的尽职免责工作机制"⟩
theorem rule_f741a7a60715_60 (e : Evidence) :
    review check_f741a7a60715_60 e = .missing ↔ gap check_f741a7a60715_60 e :=
  gap_iff check_f741a7a60715_60 e
example : tests check_f741a7a60715_60 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第三十条（节选）　纠纷化解单位、组织应当加强协调配合，
加强工作
-/
def check_626c251a338b_30 : Rule := ⟨"纠纷化解单位、组织", .strengthen, "协调配合"⟩
theorem rule_626c251a338b_30 (e : Evidence) :
    review check_626c251a338b_30 e = .missing ↔ gap check_626c251a338b_30 e :=
  gap_iff check_626c251a338b_30 e
example : tests check_626c251a338b_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第十六条（节选）　成都市、资阳市人民政府应当加强张家岩水库至老鹰水库的调水工程沿线的污染综合治理。
加强工作
-/
def check_e9444439b58a_16 : Rule := ⟨"成都市、资阳市人民政府", .strengthen, "张家岩水库至老鹰水库的调水工程沿线的污染综合治理"⟩
theorem rule_e9444439b58a_16 (e : Evidence) :
    review check_e9444439b58a_16 e = .missing ↔ gap check_e9444439b58a_16 e :=
  gap_iff check_e9444439b58a_16 e
example : tests check_e9444439b58a_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第九条（节选）　县级以上地方人民政府有关部门、群团组织及行业组织应当加强对职业教育的宣传，
加强工作
-/
def check_3198c03cb11b_9 : Rule := ⟨"县级以上地方人民政府有关部门、群团组织及行业组织", .strengthen, "对职业教育的宣传"⟩
theorem rule_3198c03cb11b_9 (e : Evidence) :
    review check_3198c03cb11b_9 e = .missing ↔ gap check_3198c03cb11b_9 e :=
  gap_iff check_3198c03cb11b_9 e
example : tests check_3198c03cb11b_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第十条（节选）　城市人民政府应当组织相关部门制定公共汽车客运、出租汽车客运发展规划，
组织活动
-/
def check_64d4165d6897_10 : Rule := ⟨"城市人民政府", .organize, "相关部门制定公共汽车客运、出租汽车客运发展规划"⟩
theorem rule_64d4165d6897_10 (e : Evidence) :
    review check_64d4165d6897_10 e = .missing ↔ gap check_64d4165d6897_10 e :=
  gap_iff check_64d4165d6897_10 e
example : tests check_64d4165d6897_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第十五条（节选）　灌区内地方各级人民政府应当加强对岁修工作的领导。
加强工作
-/
def check_5cd03b01ac95_15 : Rule := ⟨"灌区内地方各级人民政府", .strengthen, "对岁修工作的领导"⟩
theorem rule_5cd03b01ac95_15 (e : Evidence) :
    review check_5cd03b01ac95_15 e = .missing ↔ gap check_5cd03b01ac95_15 e :=
  gap_iff check_5cd03b01ac95_15 e
example : tests check_5cd03b01ac95_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第十九条（节选）　灌区内地方各级人民政府应当加强对都江堰水利工程及其附属设施的保护，
加强工作
-/
def check_5cd03b01ac95_19 : Rule := ⟨"灌区内地方各级人民政府", .strengthen, "对都江堰水利工程及其附属设施的保护"⟩
theorem rule_5cd03b01ac95_19 (e : Evidence) :
    review check_5cd03b01ac95_19 e = .missing ↔ gap check_5cd03b01ac95_19 e :=
  gap_iff check_5cd03b01ac95_19 e
example : tests check_5cd03b01ac95_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第二十二条（节选）　省人民政府有关部门应当开展酒类知名品牌和地理标志产品专用标志的建设和保护工作，
开展活动
-/
def check_c970b2b2d406_22 : Rule := ⟨"省人民政府有关部门", .conduct, "酒类知名品牌和地理标志产品专用标志的建设和保护工作"⟩
theorem rule_c970b2b2d406_22 (e : Evidence) :
    review check_c970b2b2d406_22 e = .missing ↔ gap check_c970b2b2d406_22 e :=
  gap_iff check_c970b2b2d406_22 e
example : tests check_c970b2b2d406_22 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第九条（节选）　铁路沿线县级以上地方人民政府及有关部门、铁路监督管理机构、铁路建设单位、铁路运输企业应当加强铁路安全有关法律法规和安全生产知识的宣传教育，
加强工作
-/
def check_48c372b2187b_9 : Rule := ⟨"铁路沿线县级以上地方人民政府及有关部门、铁路监督管理机构、铁路建设单位、铁路运输企业", .strengthen, "铁路安全有关法律法规和安全生产知识的宣传教育"⟩
theorem rule_48c372b2187b_9 (e : Evidence) :
    review check_48c372b2187b_9 e = .missing ↔ gap check_48c372b2187b_9 e :=
  gap_iff check_48c372b2187b_9 e
example : tests check_48c372b2187b_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第二十六条（节选）　铁路道口所在地县级以上地方人民政府道路管理部门应当加强铁路道口警示标志、铁路道口路段标线的设置和维护，
加强工作
-/
def check_48c372b2187b_26 : Rule := ⟨"铁路道口所在地县级以上地方人民政府道路管理部门", .strengthen, "铁路道口警示标志、铁路道口路段标线的设置和维护"⟩
theorem rule_48c372b2187b_26 (e : Evidence) :
    review check_48c372b2187b_26 e = .missing ↔ gap check_48c372b2187b_26 e :=
  gap_iff check_48c372b2187b_26 e
example : tests check_48c372b2187b_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第三十二条（节选）　县级以上地方人民政府和铁路运输企业应当加强铁路线路沿线巡查，
加强工作
-/
def check_48c372b2187b_32 : Rule := ⟨"县级以上地方人民政府和铁路运输企业", .strengthen, "铁路线路沿线巡查"⟩
theorem rule_48c372b2187b_32 (e : Evidence) :
    review check_48c372b2187b_32 e = .missing ↔ gap check_48c372b2187b_32 e :=
  gap_iff check_48c372b2187b_32 e
example : tests check_48c372b2187b_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第十二条（节选）　阆中市人民政府、阆中古城保护管理机构应当开展古城保护的宣传教育活动，
开展活动
-/
def check_0ee331bcb530_12 : Rule := ⟨"阆中市人民政府、阆中古城保护管理机构", .conduct, "古城保护的宣传教育活动"⟩
theorem rule_0ee331bcb530_12 (e : Evidence) :
    review check_0ee331bcb530_12 e = .missing ↔ gap check_0ee331bcb530_12 e :=
  gap_iff check_0ee331bcb530_12 e
example : tests check_0ee331bcb530_12 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第五十四条（节选）　气象、水利、国土资源、卫生、环境保护等有关部门以及工程设施的经营管理单位应当加强对灾害监测、预防和应急处置的工作。
加强工作
-/
def check_e6dde9287e30_54 : Rule := ⟨"气象、水利、国土资源、卫生、环境保护等有关部门以及工程设施的经营管理单位", .strengthen, "对灾害监测、预防和应急处置的工作"⟩
theorem rule_e6dde9287e30_54 (e : Evidence) :
    review check_e6dde9287e30_54 e = .missing ↔ gap check_e6dde9287e30_54 e :=
  gap_iff check_e6dde9287e30_54 e
example : tests check_e6dde9287e30_54 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第八条（节选）　县级以上地方人民政府应当加强对非物质文化遗产保护工作的宣传，
加强工作
-/
def check_250e377c926c_8 : Rule := ⟨"县级以上地方人民政府", .strengthen, "对非物质文化遗产保护工作的宣传"⟩
theorem rule_250e377c926c_8 (e : Evidence) :
    review check_250e377c926c_8 e = .missing ↔ gap check_250e377c926c_8 e :=
  gap_iff check_250e377c926c_8 e
example : tests check_250e377c926c_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第二十二条（节选）　县级以上地方人民政府文化主管部门应当组织专家评审小组和专家评审委员会，
组织活动
-/
def check_250e377c926c_22 : Rule := ⟨"县级以上地方人民政府文化主管部门", .organize, "专家评审小组和专家评审委员会"⟩
theorem rule_250e377c926c_22 (e : Evidence) :
    review check_250e377c926c_22 e = .missing ↔ gap check_250e377c926c_22 e :=
  gap_iff check_250e377c926c_22 e
example : tests check_250e377c926c_22 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第十五条（节选）　省人民政府及其财政、发展改革部门应当开展非税收入情况的评估和项目、标准的清理，
开展活动
-/
def check_9285a0a8458d_15 : Rule := ⟨"省人民政府及其财政、发展改革部门", .conduct, "非税收入情况的评估和项目、标准的清理"⟩
theorem rule_9285a0a8458d_15 (e : Evidence) :
    review check_9285a0a8458d_15 e = .missing ↔ gap check_9285a0a8458d_15 e :=
  gap_iff check_9285a0a8458d_15 e
example : tests check_9285a0a8458d_15 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第十四条（节选）　省人民政府、宜宾市人民政府应当加强三江新区重大项目用地保障，
加强工作
-/
def check_0f9fd624a703_14 : Rule := ⟨"省人民政府、宜宾市人民政府", .strengthen, "三江新区重大项目用地保障"⟩
theorem rule_0f9fd624a703_14 (e : Evidence) :
    review check_0f9fd624a703_14 e = .missing ↔ gap check_0f9fd624a703_14 e :=
  gap_iff check_0f9fd624a703_14 e
example : tests check_0f9fd624a703_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
