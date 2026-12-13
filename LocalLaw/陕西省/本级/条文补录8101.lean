import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第五十二条（节选）　自贸试验区应当与其他自贸试验区建立协同开放机制，
与字限定与同案行为核对
-/
def check_614625c854e5_52 : Rule :=
  ⟨"自贸试验区", false, .withParty, "其他自贸试验区", "建立", "协同开放机制"⟩
theorem rule_614625c854e5_52 (e : Evidence) :
    review check_614625c854e5_52 e = .matched ↔ confirmed check_614625c854e5_52 e :=
  matched_iff check_614625c854e5_52 e
example : tests check_614625c854e5_52 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第三十条（节选）　组织和参与实施省重大科学技术项目和省重点项目的部门和单位，应当将专利管理纳入项目实施全过程。
将字限定与同案行为核对
-/
def check_f7f5119d8a14_30 : Rule :=
  ⟨"组织和参与实施省重大科学技术项目和省重点项目的部门和单位，", false, .object, "专利管理", "纳入", "项目实施全过程"⟩
theorem rule_f7f5119d8a14_30 (e : Evidence) :
    review check_f7f5119d8a14_30 e = .matched ↔ confirmed check_f7f5119d8a14_30 e :=
  matched_iff check_f7f5119d8a14_30 e
example : tests check_f7f5119d8a14_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第四十四条（节选）　省人民代表大会会议期间，代表十人以上书面联名，可以在主席团规定的时限内提出对省人民政府及其工作部门、省监察委员会、省高级人民法院、省人民检察院的质询案。
在字限定与同案行为核对
-/
def check_39dd36ea59f5_44 : Rule :=
  ⟨"省人民代表大会会议期间，代表十人以上书面联名，", true, .setting, "主席团规定的时限内", "提出", "对省人民政府及其工作部门、省监察委员会、省高级人民法院、省人民检察院的质询案"⟩
theorem rule_39dd36ea59f5_44 (e : Evidence) :
    review check_39dd36ea59f5_44 e = .matched ↔ confirmed check_39dd36ea59f5_44 e :=
  matched_iff check_39dd36ea59f5_44 e
example : tests check_39dd36ea59f5_44 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第七条（节选）　各级人民政府、司法行政部门及有关单位，应当对做出显著成绩的人民调解委员会和人民调解员进行表彰奖励。
对字限定与同案行为核对
-/
def check_5f75d21c9deb_7 : Rule :=
  ⟨"各级人民政府、司法行政部门及有关单位，", false, .regarding, "做出显著成绩的人民调解委员会和人民调解员", "进行", "表彰奖励"⟩
theorem rule_5f75d21c9deb_7 (e : Evidence) :
    review check_5f75d21c9deb_7 e = .matched ↔ confirmed check_5f75d21c9deb_7 e :=
  matched_iff check_5f75d21c9deb_7 e
example : tests check_5f75d21c9deb_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第四十八条（节选）　乡镇人民政府、街道办事处、村民委员会、居民委员会、企业事业单位，应当为相应的人民调解委员会提供必要的工作条件。
为字限定与同案行为核对
-/
def check_5f75d21c9deb_48 : Rule :=
  ⟨"乡镇人民政府、街道办事处、村民委员会、居民委员会、企业事业单位，", false, .forParty, "相应的人民调解委员会", "提供", "必要的工作条件"⟩
theorem rule_5f75d21c9deb_48 (e : Evidence) :
    review check_5f75d21c9deb_48 e = .matched ↔ confirmed check_5f75d21c9deb_48 e :=
  matched_iff check_5f75d21c9deb_48 e
example : tests check_5f75d21c9deb_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第三十五条（节选）　国家设立的研究开发机构、高等院校应当对从事科技成果转化、应用技术研究开发和基础研究的人员采取差异化的专业技术职称评聘和考核评价标准，
对字限定与同案行为核对
-/
def check_5ca6a00e416d_35 : Rule :=
  ⟨"国家设立的研究开发机构、高等院校", false, .regarding, "从事科技成果转化、应用技术研究开发和基础研究的人员", "采取", "差异化的专业技术职称评聘和考核评价标准"⟩
theorem rule_5ca6a00e416d_35 (e : Evidence) :
    review check_5ca6a00e416d_35 e = .matched ↔ confirmed check_5ca6a00e416d_35 e :=
  matched_iff check_5ca6a00e416d_35 e
example : tests check_5ca6a00e416d_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第三十九条（节选）　政府、社会、学校、家庭应当为未成年人健身创造条件，
为字限定与同案行为核对
-/
def check_754ec10b081f_39 : Rule :=
  ⟨"政府、社会、学校、家庭", false, .forParty, "未成年人健身", "创造", "条件"⟩
theorem rule_754ec10b081f_39 (e : Evidence) :
    review check_754ec10b081f_39 e = .matched ↔ confirmed check_754ec10b081f_39 e :=
  matched_iff check_754ec10b081f_39 e
example : tests check_754ec10b081f_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第三十六条（节选）　因工程建设需要将公路特定路段作为施工通道使用的，建设单位应当与公路管理机构、公路经营企业签订养护和修复协议，
与字限定与同案行为核对
-/
def check_d932bb9df816_36 : Rule :=
  ⟨"因工程建设需要将公路特定路段作为施工通道使用的，建设单位", false, .withParty, "公路管理机构、公路经营企业", "签订", "养护和修复协议"⟩
theorem rule_d932bb9df816_36 (e : Evidence) :
    review check_d932bb9df816_36 e = .matched ↔ confirmed check_d932bb9df816_36 e :=
  matched_iff check_d932bb9df816_36 e
example : tests check_d932bb9df816_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第三十五条（节选）　养老机构应当在醒目位置公示服务项目、收费标准和收费依据，
在字限定与同案行为核对
-/
def check_a2b3d4085241_35 : Rule :=
  ⟨"养老机构", false, .setting, "醒目位置", "公示", "服务项目、收费标准和收费依据"⟩
theorem rule_a2b3d4085241_35 (e : Evidence) :
    review check_a2b3d4085241_35 e = .matched ↔ confirmed check_a2b3d4085241_35 e :=
  matched_iff check_a2b3d4085241_35 e
example : tests check_a2b3d4085241_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第五十七条（节选）　设区的市、县（市、区）人民政府根据本地实际，可以对社会力量举办的非营利性养老服务机构给予运营补贴。
对字限定与同案行为核对
-/
def check_a2b3d4085241_57 : Rule :=
  ⟨"设区的市、县（市、区）人民政府根据本地实际，", true, .regarding, "社会力量举办的非营利性养老服务机构", "给予", "运营补贴"⟩
theorem rule_a2b3d4085241_57 (e : Evidence) :
    review check_a2b3d4085241_57 e = .matched ↔ confirmed check_a2b3d4085241_57 e :=
  matched_iff check_a2b3d4085241_57 e
example : tests check_a2b3d4085241_57 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第二十九条（节选）　华山风景名胜区管理机构应当与经营者签订合同，
与字限定与同案行为核对
-/
def check_c4b4f35d218b_29 : Rule :=
  ⟨"华山风景名胜区管理机构", false, .withParty, "经营者", "签订", "合同"⟩
theorem rule_c4b4f35d218b_29 (e : Evidence) :
    review check_c4b4f35d218b_29 e = .matched ↔ confirmed check_c4b4f35d218b_29 e :=
  matched_iff check_c4b4f35d218b_29 e
example : tests check_c4b4f35d218b_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第六十六条（节选）　省人民代表大会常务委员会法制工作委员会可以对省地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_83bf6fcfef56_66 : Rule :=
  ⟨"省人民代表大会常务委员会法制工作委员会", true, .regarding, "省地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_83bf6fcfef56_66 (e : Evidence) :
    review check_83bf6fcfef56_66 e = .matched ↔ confirmed check_83bf6fcfef56_66 e :=
  matched_iff check_83bf6fcfef56_66 e
example : tests check_83bf6fcfef56_66 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第七十一条（节选）　省人民代表大会常务委员会对报请批准的设区的市地方性法规，应当对其合法性进行审查，
对字限定与同案行为核对
-/
def check_83bf6fcfef56_71 : Rule :=
  ⟨"省人民代表大会常务委员会对报请批准的设区的市地方性法规，", false, .regarding, "其合法性", "进行", "审查"⟩
theorem rule_83bf6fcfef56_71 (e : Evidence) :
    review check_83bf6fcfef56_71 e = .matched ↔ confirmed check_83bf6fcfef56_71 e :=
  matched_iff check_83bf6fcfef56_71 e
example : tests check_83bf6fcfef56_71 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第三十五条（节选）　地方金融监督管理部门根据监管需要，可以与地方金融组织董事、监事、高级管理人员、控股股东、实际控制人、法定代表人等进行监管谈话，
与字限定与同案行为核对
-/
def check_7c3dff007c0a_35 : Rule :=
  ⟨"地方金融监督管理部门根据监管需要，", true, .withParty, "地方金融组织董事、监事、高级管理人员、控股股东、实际控制人、法定代表人等", "进行", "监管谈话"⟩
theorem rule_7c3dff007c0a_35 (e : Evidence) :
    review check_7c3dff007c0a_35 e = .matched ↔ confirmed check_7c3dff007c0a_35 e :=
  matched_iff check_7c3dff007c0a_35 e
example : tests check_7c3dff007c0a_35 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第四十一条（节选）　在乡、村庄规划区内进行乡镇企业、乡村公共服务设施和公益设施建设的，建设单位或者个人应当向乡、镇人民政府提出申请，
向字限定与同案行为核对
-/
def check_ec7ce2025d74_41 : Rule :=
  ⟨"在乡、村庄规划区内进行乡镇企业、乡村公共服务设施和公益设施建设的，建设单位或者个人", false, .toward, "乡、镇人民政府", "提出", "申请"⟩
theorem rule_ec7ce2025d74_41 (e : Evidence) :
    review check_ec7ce2025d74_41 e = .matched ↔ confirmed check_ec7ce2025d74_41 e :=
  matched_iff check_ec7ce2025d74_41 e
example : tests check_ec7ce2025d74_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第四十五条（节选）　建设单位或者个人在城市、镇规划区内进行临时建设，应当向设区的市、县（市）城乡规划主管部门申请取得临时用地规划许可证，
向字限定与同案行为核对
-/
def check_ec7ce2025d74_45 : Rule :=
  ⟨"建设单位或者个人在城市、镇规划区内进行临时建设，", false, .toward, "设区的市、县（市）城乡规划主管部门", "申请", "取得临时用地规划许可证"⟩
theorem rule_ec7ce2025d74_45 (e : Evidence) :
    review check_ec7ce2025d74_45 e = .matched ↔ confirmed check_ec7ce2025d74_45 e :=
  matched_iff check_ec7ce2025d74_45 e
example : tests check_ec7ce2025d74_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第二十六条（节选）　省人民政府应当与相邻省区建立省际间大气污染防治协作机制，
与字限定与同案行为核对
-/
def check_580eaeaf8397_26 : Rule :=
  ⟨"省人民政府", false, .withParty, "相邻省区", "建立", "省际间大气污染防治协作机制"⟩
theorem rule_580eaeaf8397_26 (e : Evidence) :
    review check_580eaeaf8397_26 e = .matched ↔ confirmed check_580eaeaf8397_26 e :=
  matched_iff check_580eaeaf8397_26 e
example : tests check_580eaeaf8397_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第四十四条（节选）　机动车船、非道路移动机械排放检验机构及其负责人应当对检验数据的真实性、准确性和完整性负责。
对字限定与同案行为核对
-/
def check_580eaeaf8397_44 : Rule :=
  ⟨"机动车船、非道路移动机械排放检验机构及其负责人", false, .regarding, "检验数据的真实性、准确性和完整性", "负责", ""⟩
theorem rule_580eaeaf8397_44 (e : Evidence) :
    review check_580eaeaf8397_44 e = .matched ↔ confirmed check_580eaeaf8397_44 e :=
  matched_iff check_580eaeaf8397_44 e
example : tests check_580eaeaf8397_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第三十六条（节选）　设区的市、县级人民代表大会常务委员会可以对本行政区域内的省级有关部门垂直管理的市、县（市、区）行政执法单位执法情况进行检查，
对字限定与同案行为核对
-/
def check_221747cf4789_36 : Rule :=
  ⟨"设区的市、县级人民代表大会常务委员会", true, .regarding, "本行政区域内的省级有关部门垂直管理的市、县（市、区）行政执法单位执法情况", "进行", "检查"⟩
theorem rule_221747cf4789_36 (e : Evidence) :
    review check_221747cf4789_36 e = .matched ↔ confirmed check_221747cf4789_36 e :=
  matched_iff check_221747cf4789_36 e
example : tests check_221747cf4789_36 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第四十四条（节选）　各级人民政府和用人单位应当为同级工会组织提供用于办公和开展活动的房屋、场地和设施等物质条件，
为字限定与同案行为核对
-/
def check_1e5dcf0eaa52_44 : Rule :=
  ⟨"各级人民政府和用人单位", false, .forParty, "同级工会组织", "提供", "用于办公和开展活动的房屋、场地和设施等物质条件"⟩
theorem rule_1e5dcf0eaa52_44 (e : Evidence) :
    review check_1e5dcf0eaa52_44 e = .matched ↔ confirmed check_1e5dcf0eaa52_44 e :=
  matched_iff check_1e5dcf0eaa52_44 e
example : tests check_1e5dcf0eaa52_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第三十二条（节选）　县级以上文化、体育部门应当将残疾人文化生活纳入公共文化服务体系建设，
将字限定与同案行为核对
-/
def check_bed25dc007e5_32 : Rule :=
  ⟨"县级以上文化、体育部门", false, .object, "残疾人文化生活", "纳入", "公共文化服务体系建设"⟩
theorem rule_bed25dc007e5_32 (e : Evidence) :
    review check_bed25dc007e5_32 e = .matched ↔ confirmed check_bed25dc007e5_32 e :=
  matched_iff check_bed25dc007e5_32 e
example : tests check_bed25dc007e5_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第四十条（节选）　学校、幼儿园周边道路应当在醒目位置设立提示标志，
在字限定与同案行为核对
-/
def check_d4eb0b0ee6bd_40 : Rule :=
  ⟨"学校、幼儿园周边道路", false, .setting, "醒目位置", "设立", "提示标志"⟩
theorem rule_d4eb0b0ee6bd_40 (e : Evidence) :
    review check_d4eb0b0ee6bd_40 e = .matched ↔ confirmed check_d4eb0b0ee6bd_40 e :=
  matched_iff check_d4eb0b0ee6bd_40 e
example : tests check_d4eb0b0ee6bd_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第二十五条（节选）　对有严重不良行为的未成年人，父母或者其他监护人、所在学校无力管教或者管教无效的，可以向教育部门提出申请，
向字限定与同案行为核对
-/
def check_77f92a76a749_25 : Rule :=
  ⟨"对有严重不良行为的未成年人，父母或者其他监护人、所在学校无力管教或者管教无效的，", true, .toward, "教育部门", "提出", "申请"⟩
theorem rule_77f92a76a749_25 (e : Evidence) :
    review check_77f92a76a749_25 e = .matched ↔ confirmed check_77f92a76a749_25 e :=
  matched_iff check_77f92a76a749_25 e
example : tests check_77f92a76a749_25 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第二十七条（节选）　建设单位与施工单位必须在建设工程竣工验收后三个月内办理工程结算手续。
在字限定与同案行为核对
-/
def check_7e62a9b07b49_27 : Rule :=
  ⟨"建设单位与施工单位", false, .setting, "建设工程竣工验收后三个月内", "办理", "工程结算手续"⟩
theorem rule_7e62a9b07b49_27 (e : Evidence) :
    review check_7e62a9b07b49_27 e = .matched ↔ confirmed check_7e62a9b07b49_27 e :=
  matched_iff check_7e62a9b07b49_27 e
example : tests check_7e62a9b07b49_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第二十二条（节选）　律师事务所应当在法定业务范围内开展业务活动。
在字限定与同案行为核对
-/
def check_90dd1051502b_22 : Rule :=
  ⟨"律师事务所", false, .setting, "法定业务范围内", "开展", "业务活动"⟩
theorem rule_90dd1051502b_22 (e : Evidence) :
    review check_90dd1051502b_22 e = .matched ↔ confirmed check_90dd1051502b_22 e :=
  matched_iff check_90dd1051502b_22 e
example : tests check_90dd1051502b_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第三十九条（节选）　旅行社应当与旅游者订立旅游合同，
与字限定与同案行为核对
-/
def check_115f71d614de_39 : Rule :=
  ⟨"旅行社", false, .withParty, "旅游者", "订立", "旅游合同"⟩
theorem rule_115f71d614de_39 (e : Evidence) :
    review check_115f71d614de_39 e = .matched ↔ confirmed check_115f71d614de_39 e :=
  matched_iff check_115f71d614de_39 e
example : tests check_115f71d614de_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第十四条（节选）　申请设立森林公园的，应当向省林业行政主管部门提出书面申请，
向字限定与同案行为核对
-/
def check_47c4715ba7f8_14 : Rule :=
  ⟨"申请设立森林公园的，", false, .toward, "省林业行政主管部门", "提出", "书面申请"⟩
theorem rule_47c4715ba7f8_14 (e : Evidence) :
    review check_47c4715ba7f8_14 e = .matched ↔ confirmed check_47c4715ba7f8_14 e :=
  matched_iff check_47c4715ba7f8_14 e
example : tests check_47c4715ba7f8_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第二十五条（节选）　已经实施的建设项目对气候资源造成重大不利影响的，县级以上气象主管机构应当向项目所在地人民政府提出整改建议，
向字限定与同案行为核对
-/
def check_d97334135891_25 : Rule :=
  ⟨"已经实施的建设项目对气候资源造成重大不利影响的，县级以上气象主管机构", false, .toward, "项目所在地人民政府", "提出", "整改建议"⟩
theorem rule_d97334135891_25 (e : Evidence) :
    review check_d97334135891_25 e = .matched ↔ confirmed check_d97334135891_25 e :=
  matched_iff check_d97334135891_25 e
example : tests check_d97334135891_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第十五条（节选）　经济管理部门应当对本系统、本行业的企业法定代表人和主要经营管理人员进行法律知识的培训和考核。
对字限定与同案行为核对
-/
def check_c5a4f7aee71e_15 : Rule :=
  ⟨"经济管理部门", false, .regarding, "本系统、本行业的企业法定代表人和主要经营管理人员", "进行", "法律知识的培训和考核"⟩
theorem rule_c5a4f7aee71e_15 (e : Evidence) :
    review check_c5a4f7aee71e_15 e = .matched ↔ confirmed check_c5a4f7aee71e_15 e :=
  matched_iff check_c5a4f7aee71e_15 e
example : tests check_c5a4f7aee71e_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第二十三条（节选）　工会、共青团、妇联等群众团体应当与有关部门、单位和家庭配合，
与字限定与同案行为核对
-/
def check_ef23a25d815c_23 : Rule :=
  ⟨"工会、共青团、妇联等群众团体", false, .withParty, "有关部门、单位和家庭", "配合", ""⟩
theorem rule_ef23a25d815c_23 (e : Evidence) :
    review check_ef23a25d815c_23 e = .matched ↔ confirmed check_ef23a25d815c_23 e :=
  matched_iff check_ef23a25d815c_23 e
example : tests check_ef23a25d815c_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第三十九条（节选）　省、设区的市人民政府应当在本级财政预算中安排节能专项资金，
在字限定与同案行为核对
-/
def check_4c1341e9c87e_39 : Rule :=
  ⟨"省、设区的市人民政府", false, .setting, "本级财政预算中", "安排", "节能专项资金"⟩
theorem rule_4c1341e9c87e_39 (e : Evidence) :
    review check_4c1341e9c87e_39 e = .matched ↔ confirmed check_4c1341e9c87e_39 e :=
  matched_iff check_4c1341e9c87e_39 e
example : tests check_4c1341e9c87e_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第四十四条（节选）　邮政企业、快递企业应当在营业场所设置明显标志，
在字限定与同案行为核对
-/
def check_1dd78c77459d_44 : Rule :=
  ⟨"邮政企业、快递企业", false, .setting, "营业场所", "设置", "明显标志"⟩
theorem rule_1dd78c77459d_44 (e : Evidence) :
    review check_1dd78c77459d_44 e = .matched ↔ confirmed check_1dd78c77459d_44 e :=
  matched_iff check_1dd78c77459d_44 e
example : tests check_1dd78c77459d_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第十六条（节选）　从事食品生产加工的小作坊应当向所在地县（市、区）市场监督管理部门提出申请，
向字限定与同案行为核对
-/
def check_24bcf4fbd2f5_16 : Rule :=
  ⟨"从事食品生产加工的小作坊", false, .toward, "所在地县（市、区）市场监督管理部门", "提出", "申请"⟩
theorem rule_24bcf4fbd2f5_16 (e : Evidence) :
    review check_24bcf4fbd2f5_16 e = .matched ↔ confirmed check_24bcf4fbd2f5_16 e :=
  matched_iff check_24bcf4fbd2f5_16 e
example : tests check_24bcf4fbd2f5_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
