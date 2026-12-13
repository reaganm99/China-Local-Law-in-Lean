import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第三十八条（节选）　市、县（市、区）市场监督管理部门应当对居家养老服务机构的收费进行监督检查，
对字限定与同案行为核对
-/
def check_d74f3835b931_38 : Rule :=
  ⟨"市、县（市、区）市场监督管理部门", false, .regarding, "居家养老服务机构的收费", "进行", "监督检查"⟩
theorem rule_d74f3835b931_38 (e : Evidence) :
    review check_d74f3835b931_38 e = .matched ↔ confirmed check_d74f3835b931_38 e :=
  matched_iff check_d74f3835b931_38 e
example : tests check_d74f3835b931_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第七条（节选）　县级以上地方人民政府及有关行政管理部门应当为中小企业创造平等的市场准入条件，
为字限定与同案行为核对
-/
def check_26a4d8af53d9_7 : Rule :=
  ⟨"县级以上地方人民政府及有关行政管理部门", false, .forParty, "中小企业", "创造", "平等的市场准入条件"⟩
theorem rule_26a4d8af53d9_7 (e : Evidence) :
    review check_26a4d8af53d9_7 e = .matched ↔ confirmed check_26a4d8af53d9_7 e :=
  matched_iff check_26a4d8af53d9_7 e
example : tests check_26a4d8af53d9_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第三十八条（节选）　抵押登记部门办理抵押登记，应当向抵押权人出具抵押证明书。
向字限定与同案行为核对
-/
def check_2e6325da2d62_38 : Rule :=
  ⟨"抵押登记部门办理抵押登记，", false, .toward, "抵押权人", "出具", "抵押证明书"⟩
theorem rule_2e6325da2d62_38 (e : Evidence) :
    review check_2e6325da2d62_38 e = .matched ↔ confirmed check_2e6325da2d62_38 e :=
  matched_iff check_2e6325da2d62_38 e
example : tests check_2e6325da2d62_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第三十四条（节选）　城乡供水主管部门根据特许经营协议，定期组织中介机构、专家、用户对城镇供水单位的运营情况进行监测评估，保障城镇供水的质量和效率，评价结果应当向社会公布。
向字限定与同案行为核对
-/
def check_0188c5294eeb_34 : Rule :=
  ⟨"城乡供水主管部门根据特许经营协议，定期组织中介机构、专家、用户对城镇供水单位的运营情况进行监测评估，保障城镇供水的质量和效率，评价结果", false, .toward, "社会", "公布", ""⟩
theorem rule_0188c5294eeb_34 (e : Evidence) :
    review check_0188c5294eeb_34 e = .matched ↔ confirmed check_0188c5294eeb_34 e :=
  matched_iff check_0188c5294eeb_34 e
example : tests check_0188c5294eeb_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第七条（节选）　地方各级人民政府应当对多元化解纠纷工作所需经费给予必要的支持和保障，
对字限定与同案行为核对
-/
def check_9f21feb486e4_7 : Rule :=
  ⟨"地方各级人民政府", false, .regarding, "多元化解纠纷工作所需经费", "给予", "必要的支持和保障"⟩
theorem rule_9f21feb486e4_7 (e : Evidence) :
    review check_9f21feb486e4_7 e = .matched ↔ confirmed check_9f21feb486e4_7 e :=
  matched_iff check_9f21feb486e4_7 e
example : tests check_9f21feb486e4_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第四十三条（节选）　一方当事人不履行或者不适当履行债权文书的，对方当事人可以向有管辖权的人民法院申请执行。
向字限定与同案行为核对
-/
def check_9f21feb486e4_43 : Rule :=
  ⟨"一方当事人不履行或者不适当履行债权文书的，对方当事人", true, .toward, "有管辖权的人民法院", "申请", "执行"⟩
theorem rule_9f21feb486e4_43 (e : Evidence) :
    review check_9f21feb486e4_43 e = .matched ↔ confirmed check_9f21feb486e4_43 e :=
  matched_iff check_9f21feb486e4_43 e
example : tests check_9f21feb486e4_43 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第八条（节选）　会计机构、会计人员应当对原始凭证的真实性、合法性、完整性进行审核，
对字限定与同案行为核对
-/
def check_f07590512103_8 : Rule :=
  ⟨"会计机构、会计人员", false, .regarding, "原始凭证的真实性、合法性、完整性", "进行", "审核"⟩
theorem rule_f07590512103_8 (e : Evidence) :
    review check_f07590512103_8 e = .matched ↔ confirmed check_f07590512103_8 e :=
  matched_iff check_f07590512103_8 e
example : tests check_f07590512103_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第十八条（节选）　公民和新闻媒体可以对社会用语用字进行监督，
对字限定与同案行为核对
-/
def check_7c0a4edf3beb_18 : Rule :=
  ⟨"公民和新闻媒体", true, .regarding, "社会用语用字", "进行", "监督"⟩
theorem rule_7c0a4edf3beb_18 (e : Evidence) :
    review check_7c0a4edf3beb_18 e = .matched ↔ confirmed check_7c0a4edf3beb_18 e :=
  matched_iff check_7c0a4edf3beb_18 e
example : tests check_7c0a4edf3beb_18 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第四十九条（节选）　县级以上地方人民政府及其有关部门，应当为同级地方工会、产业工会提供办公和开展活动的场所、设施。
为字限定与同案行为核对
-/
def check_e6a3cf3b0c02_49 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门，", false, .forParty, "同级地方工会、产业工会", "提供", "办公和开展活动的场所、设施"⟩
theorem rule_e6a3cf3b0c02_49 (e : Evidence) :
    review check_e6a3cf3b0c02_49 e = .matched ↔ confirmed check_e6a3cf3b0c02_49 e :=
  matched_iff check_e6a3cf3b0c02_49 e
example : tests check_e6a3cf3b0c02_49 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第三十一条（节选）　各级残疾人就业服务机构是公共就业服务机构的组成部分，应当为残疾人免费提供就业服务。
为字限定与同案行为核对
-/
def check_1b7ae0a399a8_31 : Rule :=
  ⟨"各级残疾人就业服务机构是公共就业服务机构的组成部分，", false, .forParty, "残疾人免费", "提供", "就业服务"⟩
theorem rule_1b7ae0a399a8_31 (e : Evidence) :
    review check_1b7ae0a399a8_31 e = .matched ↔ confirmed check_1b7ae0a399a8_31 e :=
  matched_iff check_1b7ae0a399a8_31 e
example : tests check_1b7ae0a399a8_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第三十一条（节选）　国家机关、社会团体、企业事业单位应当将家教家风建设纳入精神文明创建活动。
将字限定与同案行为核对
-/
def check_a6192947366f_31 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位", false, .object, "家教家风建设", "纳入", "精神文明创建活动"⟩
theorem rule_a6192947366f_31 (e : Evidence) :
    review check_a6192947366f_31 e = .matched ↔ confirmed check_a6192947366f_31 e :=
  matched_iff check_a6192947366f_31 e
example : tests check_a6192947366f_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第二十六条（节选）　科技部门应当为民族乡、民族村的科学技术推广应用提供服务，
为字限定与同案行为核对
-/
def check_1c6b2fd5b196_26 : Rule :=
  ⟨"科技部门", false, .forParty, "民族乡、民族村的科学技术推广应用", "提供", "服务"⟩
theorem rule_1c6b2fd5b196_26 (e : Evidence) :
    review check_1c6b2fd5b196_26 e = .matched ↔ confirmed check_1c6b2fd5b196_26 e :=
  matched_iff check_1c6b2fd5b196_26 e
example : tests check_1c6b2fd5b196_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第十六条（节选）　居民小组组长和居民代表的选举应当与居民委员会选举结合进行，
与字限定与同案行为核对
-/
def check_0e1c11fbaba7_16 : Rule :=
  ⟨"居民小组组长和居民代表的选举", false, .withParty, "居民委员会选举", "结合", "进行"⟩
theorem rule_0e1c11fbaba7_16 (e : Evidence) :
    review check_0e1c11fbaba7_16 e = .matched ↔ confirmed check_0e1c11fbaba7_16 e :=
  matched_iff check_0e1c11fbaba7_16 e
example : tests check_0e1c11fbaba7_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第三十三条（节选）　居民委员会成员可以向居民委员会提出辞职申请，
向字限定与同案行为核对
-/
def check_0e1c11fbaba7_33 : Rule :=
  ⟨"居民委员会成员", true, .toward, "居民委员会", "提出", "辞职申请"⟩
theorem rule_0e1c11fbaba7_33 (e : Evidence) :
    review check_0e1c11fbaba7_33 e = .matched ↔ confirmed check_0e1c11fbaba7_33 e :=
  matched_iff check_0e1c11fbaba7_33 e
example : tests check_0e1c11fbaba7_33 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第三十九条（节选）　县级以上地方人民政府建设行政主管部门和交通、水利等有关行政主管部门应当对工程质量进行监督检查，
对字限定与同案行为核对
-/
def check_e9cdd2da3691_39 : Rule :=
  ⟨"县级以上地方人民政府建设行政主管部门和交通、水利等有关行政主管部门", false, .regarding, "工程质量", "进行", "监督检查"⟩
theorem rule_e9cdd2da3691_39 (e : Evidence) :
    review check_e9cdd2da3691_39 e = .matched ↔ confirmed check_e9cdd2da3691_39 e :=
  matched_iff check_e9cdd2da3691_39 e
example : tests check_e9cdd2da3691_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第三十一条（节选）　村民小组长和村民代表的选举应当与村民委员会选举结合进行，
与字限定与同案行为核对
-/
def check_ef70b5ebcc81_31 : Rule :=
  ⟨"村民小组长和村民代表的选举", false, .withParty, "村民委员会选举", "结合", "进行"⟩
theorem rule_ef70b5ebcc81_31 (e : Evidence) :
    review check_ef70b5ebcc81_31 e = .matched ↔ confirmed check_ef70b5ebcc81_31 e :=
  matched_iff check_ef70b5ebcc81_31 e
example : tests check_ef70b5ebcc81_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第二十九条（节选）　现有房屋所有人（包括国家授权的经营管理人），必须在房屋所在地县级以上人民政府规定的期限内申请办理登记手续，
在字限定与同案行为核对
-/
def check_75a7ddc08d4e_29 : Rule :=
  ⟨"现有房屋所有人（包括国家授权的经营管理人），", false, .setting, "房屋所在地县级以上人民政府规定的期限内", "申请", "办理登记手续"⟩
theorem rule_75a7ddc08d4e_29 (e : Evidence) :
    review check_75a7ddc08d4e_29 e = .matched ↔ confirmed check_75a7ddc08d4e_29 e :=
  matched_iff check_75a7ddc08d4e_29 e
example : tests check_75a7ddc08d4e_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第十六条（节选）　武夷山国家公园管理机构应当与国家公园所在地县（市、区）人民政府及其有关部门、乡（镇）人民政府、街道办事处分级建立联合保护机制，
与字限定与同案行为核对
-/
def check_3111ea86d4ef_16 : Rule :=
  ⟨"武夷山国家公园管理机构", false, .withParty, "国家公园所在地县（市、区）人民政府及其有关部门、乡（镇）人民政府、街道办事处分级", "建立", "联合保护机制"⟩
theorem rule_3111ea86d4ef_16 (e : Evidence) :
    review check_3111ea86d4ef_16 e = .matched ↔ confirmed check_3111ea86d4ef_16 e :=
  matched_iff check_3111ea86d4ef_16 e
example : tests check_3111ea86d4ef_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第四十九条（节选）　武夷山国家公园管理机构经批准可以与国内外国家公园管理机构和其他组织、团体建立交流合作机制，
与字限定与同案行为核对
-/
def check_3111ea86d4ef_49 : Rule :=
  ⟨"武夷山国家公园管理机构经批准", true, .withParty, "国内外国家公园管理机构和其他组织、团体", "建立", "交流合作机制"⟩
theorem rule_3111ea86d4ef_49 (e : Evidence) :
    review check_3111ea86d4ef_49 e = .matched ↔ confirmed check_3111ea86d4ef_49 e :=
  matched_iff check_3111ea86d4ef_49 e
example : tests check_3111ea86d4ef_49 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第八条（节选）　建设单位在办理新建项目建设工程规划许可证时，应当向县（市、区）人民政府物业管理主管部门提出划分物业服务区域申请，
向字限定与同案行为核对
-/
def check_52156570acf2_8 : Rule :=
  ⟨"建设单位在办理新建项目建设工程规划许可证时，", false, .toward, "县（市、区）人民政府物业管理主管部门", "提出", "划分物业服务区域申请"⟩
theorem rule_52156570acf2_8 (e : Evidence) :
    review check_52156570acf2_8 e = .matched ↔ confirmed check_52156570acf2_8 e :=
  matched_iff check_52156570acf2_8 e
example : tests check_52156570acf2_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第三十八条（节选）　经营者应当与风景名胜区管理机构签订经营合同，
与字限定与同案行为核对
-/
def check_73e408255b19_38 : Rule :=
  ⟨"经营者", false, .withParty, "风景名胜区管理机构", "签订", "经营合同"⟩
theorem rule_73e408255b19_38 (e : Evidence) :
    review check_73e408255b19_38 e = .matched ↔ confirmed check_73e408255b19_38 e :=
  matched_iff check_73e408255b19_38 e
example : tests check_73e408255b19_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第八十四条（节选）　食品生产经营企业在食品生产经营许可证有效期内连续停止生产经营一年以上、食品生产加工小作坊在登记证书有效期内连续停止生产经营三个月以上的，在恢复生产经营之前，应当向所在地县级人民政府食品安全监督管理部门报告。
向字限定与同案行为核对
-/
def check_13c31f72871c_84 : Rule :=
  ⟨"食品生产经营企业在食品生产经营许可证有效期内连续停止生产经营一年以上、食品生产加工小作坊在登记证书有效期内连续停止生产经营三个月以上的，在恢复生产经营之前，", false, .toward, "所在地县级人民政府食品安全监督管理部门", "报告", ""⟩
theorem rule_13c31f72871c_84 (e : Evidence) :
    review check_13c31f72871c_84 e = .matched ↔ confirmed check_13c31f72871c_84 e :=
  matched_iff check_13c31f72871c_84 e
example : tests check_13c31f72871c_84 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
