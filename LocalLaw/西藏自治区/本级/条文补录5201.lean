import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第三条（节选）　自治区人大常委会的人事任免工作，实行民主集中制，严格依照法律规定进行。
单类引用要求核对
-/
def check_6075cdd2f89f_3 : Rule :=
  ⟨"自治区人大常委会的人事任免工作，实行民主集中制，严格", "依照法律规定", .laws, none, "进行"⟩
theorem rule_6075cdd2f89f_3 (e : Evidence) :
    review check_6075cdd2f89f_3 e = .conforms ↔ aligned check_6075cdd2f89f_3 e :=
  aligned_iff check_6075cdd2f89f_3 e
example : tests check_6075cdd2f89f_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第十四条（节选）　司法鉴定的收费项目和收费标准，按照自治区有关规定执行。
单类引用要求核对
-/
def check_81acc089d611_14 : Rule :=
  ⟨"司法鉴定的收费项目和收费标准，", "按照自治区有关规定", .regional, none, "执行"⟩
theorem rule_81acc089d611_14 (e : Evidence) :
    review check_81acc089d611_14 e = .conforms ↔ aligned check_81acc089d611_14 e :=
  aligned_iff check_81acc089d611_14 e
example : tests check_81acc089d611_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第八条（节选）　县级以上人民政府按照国家和自治区有关规定，对在国家固边兴边富民行动示范区创建工作中做出突出贡献的组织和个人给予表彰、奖励。
两类引用要求核对
-/
def check_a6a525d62e0b_8 : Rule :=
  ⟨"县级以上人民政府", "按照国家和自治区有关规定", .national, (some .regional), "对在国家固边兴边富民行动示范区创建工作中做出突出贡献的组织和个人给予表彰、奖励"⟩
theorem rule_a6a525d62e0b_8 (e : Evidence) :
    review check_a6a525d62e0b_8 e = .conforms ↔ aligned check_a6a525d62e0b_8 e :=
  aligned_iff check_a6a525d62e0b_8 e
example : tests check_a6a525d62e0b_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第十九条（节选）　宗教活动场所的设立、变更、注销，按照国家有关规定执行。
单类引用要求核对
-/
def check_72b689561d53_19 : Rule :=
  ⟨"宗教活动场所的设立、变更、注销，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_72b689561d53_19 (e : Evidence) :
    review check_72b689561d53_19 e = .conforms ↔ aligned check_72b689561d53_19 e :=
  aligned_iff check_72b689561d53_19 e
example : tests check_72b689561d53_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第四十二条（节选）　宗教活动场所内有信教公民参加的宗教活动，按照自治区有关规定向乡镇人民政府或者县级以上宗教事务部门报告活动的时间、地点、规模。
单类引用要求核对
-/
def check_72b689561d53_42 : Rule :=
  ⟨"宗教活动场所内有信教公民参加的宗教活动，", "按照自治区有关规定", .regional, none, "向乡镇人民政府或者县级以上宗教事务部门报告活动的时间、地点、规模"⟩
theorem rule_72b689561d53_42 (e : Evidence) :
    review check_72b689561d53_42 e = .conforms ↔ aligned check_72b689561d53_42 e :=
  aligned_iff check_72b689561d53_42 e
example : tests check_72b689561d53_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第四十六条（节选）　自治区按照国家和自治区有关规定设立义务教育基金，加强对社会组织和个人向义务教育捐赠的资金、设备、教材等的管理。
两类引用要求核对
-/
def check_b7c3d480147a_46 : Rule :=
  ⟨"自治区", "按照国家和自治区有关规定", .national, (some .regional), "设立义务教育基金，加强对社会组织和个人向义务教育捐赠的资金、设备、教材等的管理"⟩
theorem rule_b7c3d480147a_46 (e : Evidence) :
    review check_b7c3d480147a_46 e = .conforms ↔ aligned check_b7c3d480147a_46 e :=
  aligned_iff check_b7c3d480147a_46 e
example : tests check_b7c3d480147a_46 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第二条（节选）　各级人民代表大会代表是各级国家权力机关的组成人员，依照法律规定选举产生，每届任期五年。
单类引用要求核对
-/
def check_0dd80e945d31_2 : Rule :=
  ⟨"各级人民代表大会代表是各级国家权力机关的组成人员，", "依照法律规定", .laws, none, "选举产生，每届任期五年"⟩
theorem rule_0dd80e945d31_2 (e : Evidence) :
    review check_0dd80e945d31_2 e = .conforms ↔ aligned check_0dd80e945d31_2 e :=
  aligned_iff check_0dd80e945d31_2 e
example : tests check_0dd80e945d31_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第十一条（节选）　县级以上人民政府及其有关部门对在维护国家安全工作中做出突出贡献的个人和组织，按照国家和自治区有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_c64de994d8bc_11 : Rule :=
  ⟨"县级以上人民政府及其有关部门对在维护国家安全工作中做出突出贡献的个人和组织，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰、奖励"⟩
theorem rule_c64de994d8bc_11 (e : Evidence) :
    review check_c64de994d8bc_11 e = .conforms ↔ aligned check_c64de994d8bc_11 e :=
  aligned_iff check_c64de994d8bc_11 e
example : tests check_c64de994d8bc_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第三十二条（节选）　设区的市（地区）或者县（区、市）人民政府应当统筹合理安排集体经营性建设用地布局和用途，按照国家和自治区有关规定，推进集体经营性建设用地以出让、出租、作价（出资）入股等方式交由单位或者个人有偿使用。
两类引用要求核对
-/
def check_b0e19c782bc7_32 : Rule :=
  ⟨"设区的市（地区）或者县（区、市）人民政府应当统筹合理安排集体经营性建设用地布局和用途，", "按照国家和自治区有关规定", .national, (some .regional), "推进集体经营性建设用地以出让、出租、作价（出资）入股等方式交由单位或者个人有偿使用"⟩
theorem rule_b0e19c782bc7_32 (e : Evidence) :
    review check_b0e19c782bc7_32 e = .conforms ↔ aligned check_b0e19c782bc7_32 e :=
  aligned_iff check_b0e19c782bc7_32 e
example : tests check_b0e19c782bc7_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第十一条（节选）　对在维护未成年人合法权益、创作及编译有利于未成年人健康成长的文化作品等保护未成年人工作中有显著成绩的组织和个人，按照国家和自治区有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_4bf38e4a815f_11 : Rule :=
  ⟨"对在维护未成年人合法权益、创作及编译有利于未成年人健康成长的文化作品等保护未成年人工作中有显著成绩的组织和个人，", "按照国家和自治区有关规定", .national, (some .regional), "给予表彰和奖励"⟩
theorem rule_4bf38e4a815f_11 (e : Evidence) :
    review check_4bf38e4a815f_11 e = .conforms ↔ aligned check_4bf38e4a815f_11 e :=
  aligned_iff check_4bf38e4a815f_11 e
example : tests check_4bf38e4a815f_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第四十条（节选）　携带、运输、邮寄档案或者其复制件出境的，依照国家有关规定办理。
单类引用要求核对
-/
def check_2baa97a9bbce_40 : Rule :=
  ⟨"携带、运输、邮寄档案或者其复制件出境的，", "依照国家有关规定", .national, none, "办理"⟩
theorem rule_2baa97a9bbce_40 (e : Evidence) :
    review check_2baa97a9bbce_40 e = .conforms ↔ aligned check_2baa97a9bbce_40 e :=
  aligned_iff check_2baa97a9bbce_40 e
example : tests check_2baa97a9bbce_40 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第四十一条（节选）　各级综合档案馆应当按照国家有关规定分期分批向社会开放档案,并公布开放档案的目录。
单类引用要求核对
-/
def check_2baa97a9bbce_41 : Rule :=
  ⟨"各级综合档案馆应当", "按照国家有关规定", .national, none, "分期分批向社会开放档案,并公布开放档案的目录"⟩
theorem rule_2baa97a9bbce_41 (e : Evidence) :
    review check_2baa97a9bbce_41 e = .conforms ↔ aligned check_2baa97a9bbce_41 e :=
  aligned_iff check_2baa97a9bbce_41 e
example : tests check_2baa97a9bbce_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第二十九条（节选）　特殊教育津贴按照国家和自治区有关规定执行。
两类引用要求核对
-/
def check_1dfd55235607_29 : Rule :=
  ⟨"特殊教育津贴", "按照国家和自治区有关规定", .national, (some .regional), "执行"⟩
theorem rule_1dfd55235607_29 (e : Evidence) :
    review check_1dfd55235607_29 e = .conforms ↔ aligned check_1dfd55235607_29 e :=
  aligned_iff check_1dfd55235607_29 e
example : tests check_1dfd55235607_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第五十三条（节选）　对于国际河流的开发、利用、保护按照国家有关规定执行。
单类引用要求核对
-/
def check_2a384ddce6c1_53 : Rule :=
  ⟨"对于国际河流的开发、利用、保护", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_2a384ddce6c1_53 (e : Evidence) :
    review check_2a384ddce6c1_53 e = .conforms ↔ aligned check_2a384ddce6c1_53 e :=
  aligned_iff check_2a384ddce6c1_53 e
example : tests check_2a384ddce6c1_53 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第二十九条（节选）　社会力量设立的科学技术研究开发机构有权按照国家有关规定，平等竞争和参与实施利用财政性资金设立的科学技术计划项目。
单类引用要求核对
-/
def check_54079843570b_29 : Rule :=
  ⟨"社会力量设立的科学技术研究开发机构有权", "按照国家有关规定", .national, none, "平等竞争和参与实施利用财政性资金设立的科学技术计划项目"⟩
theorem rule_54079843570b_29 (e : Evidence) :
    review check_54079843570b_29 e = .conforms ↔ aligned check_54079843570b_29 e :=
  aligned_iff check_54079843570b_29 e
example : tests check_54079843570b_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第三十五条（节选）　自治区人民政府人力资源社会保障等相关部门对业绩突出、做出重要贡献的科学技术人员，可以依照自治区有关规定破格申报专业技术职务。
单类引用要求核对
-/
def check_54079843570b_35 : Rule :=
  ⟨"自治区人民政府人力资源社会保障等相关部门对业绩突出、做出重要贡献的科学技术人员，可以", "依照自治区有关规定", .regional, none, "破格申报专业技术职务"⟩
theorem rule_54079843570b_35 (e : Evidence) :
    review check_54079843570b_35 e = .conforms ↔ aligned check_54079843570b_35 e :=
  aligned_iff check_54079843570b_35 e
example : tests check_54079843570b_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第三十五条（节选）　海关、税务、交通运输等部门应当对红十字会接受境内外捐赠的用于救灾救助和公益事业的物资，按照国家规定优先办理有关手续，减免相关税费。
单类引用要求核对
-/
def check_6a78d5be8e88_35 : Rule :=
  ⟨"海关、税务、交通运输等部门应当对红十字会接受境内外捐赠的用于救灾救助和公益事业的物资，", "按照国家规定", .national, none, "优先办理有关手续，减免相关税费"⟩
theorem rule_6a78d5be8e88_35 (e : Evidence) :
    review check_6a78d5be8e88_35 e = .conforms ↔ aligned check_6a78d5be8e88_35 e :=
  aligned_iff check_6a78d5be8e88_35 e
example : tests check_6a78d5be8e88_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第三十三条（节选）　县级以上人民政府有关部门统计调查取得的统计资料，由本部门按照国家及自治区有关规定公布。
两类引用要求核对
-/
def check_e43192586c54_33 : Rule :=
  ⟨"县级以上人民政府有关部门统计调查取得的统计资料，由本部门", "按照国家及自治区有关规定", .national, (some .regional), "公布"⟩
theorem rule_e43192586c54_33 (e : Evidence) :
    review check_e43192586c54_33 e = .conforms ↔ aligned check_e43192586c54_33 e :=
  aligned_iff check_e43192586c54_33 e
example : tests check_e43192586c54_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第二十二条（节选）　职业学校、职业培训机构的专业课教师和实习指导教师根据国家、自治区有关规定，实行教师职务和专业技术职务双职称制，聘任后享受相应的待遇。
两类引用要求核对
-/
def check_35d7427320a8_22 : Rule :=
  ⟨"职业学校、职业培训机构的专业课教师和实习指导教师", "根据国家、自治区有关规定", .national, (some .regional), "实行教师职务和专业技术职务双职称制，聘任后享受相应的待遇"⟩
theorem rule_35d7427320a8_22 (e : Evidence) :
    review check_35d7427320a8_22 e = .conforms ↔ aligned check_35d7427320a8_22 e :=
  aligned_iff check_35d7427320a8_22 e
example : tests check_35d7427320a8_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第九条（节选）　从事建筑活动的勘察、设计、施工、监理、招标代理、工程质量检测、造价咨询等单位，应当按照国家和自治区有关规定，在自治区人民政府住房和城乡建设主管部门信息化监管平台登记单位、从业人员等相关信息。
两类引用要求核对
-/
def check_06ac4c5cfcec_9 : Rule :=
  ⟨"从事建筑活动的勘察、设计、施工、监理、招标代理、工程质量检测、造价咨询等单位，应当", "按照国家和自治区有关规定", .national, (some .regional), "在自治区人民政府住房和城乡建设主管部门信息化监管平台登记单位、从业人员等相关信息"⟩
theorem rule_06ac4c5cfcec_9 (e : Evidence) :
    review check_06ac4c5cfcec_9 e = .conforms ↔ aligned check_06ac4c5cfcec_9 e :=
  aligned_iff check_06ac4c5cfcec_9 e
example : tests check_06ac4c5cfcec_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第四十六条（节选）　建设工程安全生产事故的报告和调查处理，按照国家和自治区的有关规定执行。
两类引用要求核对
-/
def check_0fc350cb0dbe_46 : Rule :=
  ⟨"建设工程安全生产事故的报告和调查处理，", "按照国家和自治区的有关规定", .national, (some .regional), "执行"⟩
theorem rule_0fc350cb0dbe_46 (e : Evidence) :
    review check_0fc350cb0dbe_46 e = .conforms ↔ aligned check_0fc350cb0dbe_46 e :=
  aligned_iff check_0fc350cb0dbe_46 e
example : tests check_0fc350cb0dbe_46 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第四十二条（节选）　旅游经营者经营高风险专项旅游项目，应当按照国家和自治区有关规定取得经营许可。
两类引用要求核对
-/
def check_88912db05c36_42 : Rule :=
  ⟨"旅游经营者经营高风险专项旅游项目，应当", "按照国家和自治区有关规定", .national, (some .regional), "取得经营许可"⟩
theorem rule_88912db05c36_42 (e : Evidence) :
    review check_88912db05c36_42 e = .conforms ↔ aligned check_88912db05c36_42 e :=
  aligned_iff check_88912db05c36_42 e
example : tests check_88912db05c36_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第三十三条（节选）　气象有偿服务的范围、项目、收费等，按照国家有关规定执行。
单类引用要求核对
-/
def check_dab0a617fa17_33 : Rule :=
  ⟨"气象有偿服务的范围、项目、收费等，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_dab0a617fa17_33 (e : Evidence) :
    review check_dab0a617fa17_33 e = .conforms ↔ aligned check_dab0a617fa17_33 e :=
  aligned_iff check_dab0a617fa17_33 e
example : tests check_dab0a617fa17_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第三十二条（节选）　城镇污水集中处理设施的运营单位按照国家规定向排污者提供污水处理的有偿服务，收取污水处理费用，保证污水集中处理设施的正常运行。
单类引用要求核对
-/
def check_1b3607fc53e0_32 : Rule :=
  ⟨"城镇污水集中处理设施的运营单位", "按照国家规定", .national, none, "向排污者提供污水处理的有偿服务，收取污水处理费用，保证污水集中处理设施的正常运行"⟩
theorem rule_1b3607fc53e0_32 (e : Evidence) :
    review check_1b3607fc53e0_32 e = .conforms ↔ aligned check_1b3607fc53e0_32 e :=
  aligned_iff check_1b3607fc53e0_32 e
example : tests check_1b3607fc53e0_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第四十六条（节选）　在本自治区居住的香港特别行政区居民、澳门特别行政区居民、台湾地区居民、外国人、无国籍人的服务和管理工作，按照国家有关规定执行。
单类引用要求核对
-/
def check_485bb695aa8b_46 : Rule :=
  ⟨"在本自治区居住的香港特别行政区居民、澳门特别行政区居民、台湾地区居民、外国人、无国籍人的服务和管理工作，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_485bb695aa8b_46 (e : Evidence) :
    review check_485bb695aa8b_46 e = .conforms ↔ aligned check_485bb695aa8b_46 e :=
  aligned_iff check_485bb695aa8b_46 e
example : tests check_485bb695aa8b_46 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第二十四条（节选）　从事测绘活动的专业技术人员应当具备相应的执业资格条件，按照国家有关规定开展测绘执业活动。
单类引用要求核对
-/
def check_b60c080c7ac0_24 : Rule :=
  ⟨"从事测绘活动的专业技术人员应当具备相应的执业资格条件，", "按照国家有关规定", .national, none, "开展测绘执业活动"⟩
theorem rule_b60c080c7ac0_24 (e : Evidence) :
    review check_b60c080c7ac0_24 e = .conforms ↔ aligned check_b60c080c7ac0_24 e :=
  aligned_iff check_b60c080c7ac0_24 e
example : tests check_b60c080c7ac0_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第八条（节选）　攀登海拔七千米以上山峰，登山活动发起单位应当按照国家规定，向国务院体育主管部门申请登山许可。
单类引用要求核对
-/
def check_f134837770a5_8 : Rule :=
  ⟨"攀登海拔七千米以上山峰，登山活动发起单位应当", "按照国家规定", .national, none, "向国务院体育主管部门申请登山许可"⟩
theorem rule_f134837770a5_8 (e : Evidence) :
    review check_f134837770a5_8 e = .conforms ↔ aligned check_f134837770a5_8 e :=
  aligned_iff check_f134837770a5_8 e
example : tests check_f134837770a5_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第二十三条（节选）　勘查报告和其他有价值的勘查资料，按照国家有关规定有偿使用。
单类引用要求核对
-/
def check_94352a7cabee_23 : Rule :=
  ⟨"勘查报告和其他有价值的勘查资料，", "按照国家有关规定", .national, none, "有偿使用"⟩
theorem rule_94352a7cabee_23 (e : Evidence) :
    review check_94352a7cabee_23 e = .conforms ↔ aligned check_94352a7cabee_23 e :=
  aligned_iff check_94352a7cabee_23 e
example : tests check_94352a7cabee_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第四十九条（节选）　行政复议、审计监督等监督活动依照有关法律、法规的规定进行。
两类引用要求核对
-/
def check_d6e4d08b4c84_49 : Rule :=
  ⟨"行政复议、审计监督等监督活动", "依照有关法律、法规的规定", .laws, (some .regulations), "进行"⟩
theorem rule_d6e4d08b4c84_49 (e : Evidence) :
    review check_d6e4d08b4c84_49 e = .conforms ↔ aligned check_d6e4d08b4c84_49 e :=
  aligned_iff check_d6e4d08b4c84_49 e
example : tests check_d6e4d08b4c84_49 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
