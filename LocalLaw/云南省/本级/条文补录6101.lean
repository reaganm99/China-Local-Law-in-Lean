import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《云南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e090971f77
原文节选
第八条（节选）　乡、民族乡、镇的人民代表大会主席团常务主席的职责是：（一）召集并主持主席团会议；（二）做好主席团会议的筹备工作；
列举前两项归类核对
-/
def check_d5ca48b12460_8 : Rule :=
  ⟨"乡、民族乡、镇的人民代表大会主席团常务主席的职责是", .member, "召集并主持主席团会议", "做好主席团会议的筹备工作"⟩
theorem rule_d5ca48b12460_8 (e : Evidence) (i : Position) :
    review check_d5ca48b12460_8 e i = .listed ↔
    e.applies check_d5ca48b12460_8 i (words check_d5ca48b12460_8 i) = .yes ∧
    e.fact check_d5ca48b12460_8 i (words check_d5ca48b12460_8 i) = .yes :=
  positive_iff check_d5ca48b12460_8 e i
example : tests check_d5ca48b12460_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第十一条（节选）　昆明市人民政府、楚雄州人民政府承担云龙水库保护管理职责的机构分别负责本行政区域内云龙水库保护和管理的具体工作，履行下列主要职责：（一）组织编制云龙水库保护的专项规划；（二）制定并组织实施云龙水库保护的措施和方案；
列举前两项归类核对
-/
def check_59a511bca632_11 : Rule :=
  ⟨"昆明市人民政府、楚雄州人民政府承担云龙水库保护管理职责的机构分别负责本行政区域内云龙水库保护和管理的具体工作，履行下列主要职责", .member, "组织编制云龙水库保护的专项规划", "制定并组织实施云龙水库保护的措施和方案"⟩
theorem rule_59a511bca632_11 (e : Evidence) (i : Position) :
    review check_59a511bca632_11 e i = .listed ↔
    e.applies check_59a511bca632_11 i (words check_59a511bca632_11 i) = .yes ∧
    e.fact check_59a511bca632_11 i (words check_59a511bca632_11 i) = .yes :=
  positive_iff check_59a511bca632_11 e i
example : tests check_59a511bca632_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第四条（节选）　县级以上人事行政部门是本行政区域内人才市场的主管部门，其主要职责是：（一）贯彻有关人才市场管理的法律、法规和政策；（二）制定人才市场发展规划及人才交流场所的管理规则；
列举前两项归类核对
-/
def check_0f5246af47fb_4 : Rule :=
  ⟨"县级以上人事行政部门是本行政区域内人才市场的主管部门，其主要职责是", .member, "贯彻有关人才市场管理的法律、法规和政策", "制定人才市场发展规划及人才交流场所的管理规则"⟩
theorem rule_0f5246af47fb_4 (e : Evidence) (i : Position) :
    review check_0f5246af47fb_4 e i = .listed ↔
    e.applies check_0f5246af47fb_4 i (words check_0f5246af47fb_4 i) = .yes ∧
    e.fact check_0f5246af47fb_4 i (words check_0f5246af47fb_4 i) = .yes :=
  positive_iff check_0f5246af47fb_4 e i
example : tests check_0f5246af47fb_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第八条（节选）　人才中介组织的业务范围是：（一）收集、整理、贮存、提供人才信息；（二）提供有关人才流动方面的咨询服务；
列举前两项归类核对
-/
def check_0f5246af47fb_8 : Rule :=
  ⟨"人才中介组织的业务范围是", .member, "收集、整理、贮存、提供人才信息", "提供有关人才流动方面的咨询服务"⟩
theorem rule_0f5246af47fb_8 (e : Evidence) (i : Position) :
    review check_0f5246af47fb_8 e i = .listed ↔
    e.applies check_0f5246af47fb_8 i (words check_0f5246af47fb_8 i) = .yes ∧
    e.fact check_0f5246af47fb_8 i (words check_0f5246af47fb_8 i) = .yes :=
  positive_iff check_0f5246af47fb_8 e i
example : tests check_0f5246af47fb_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第十六条（节选）　省人大常委会应当为省人大代表依法履职提供必要的保障和服务：（一）组织学习培训，交流代表履职经验；（二）宣传代表履职的先进事迹；
列举前两项分别核对
-/
def check_801d57c97d13_16 : Rule :=
  ⟨"省人大常委会应当为省人大代表依法履职提供必要的保障和服务", .must, "组织学习培训，交流代表履职经验", "宣传代表履职的先进事迹"⟩
theorem rule_801d57c97d13_16 (e : Evidence) (i : Position) :
    review check_801d57c97d13_16 e i = .fulfilled ↔
    e.applies check_801d57c97d13_16 i (words check_801d57c97d13_16 i) = .yes ∧
    e.fact check_801d57c97d13_16 i (words check_801d57c97d13_16 i) = .yes :=
  positive_iff check_801d57c97d13_16 e i
example : tests check_801d57c97d13_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第三十一条（节选）　供用电合同一般包括下列内容：（一）供电企业和用户的名称或者姓名、住所；（二）供电方式、供电质量、供电时间、计量方式和中断供电通知的送达方式；
列举前两项归类核对
-/
def check_84dfb87b5f1a_31 : Rule :=
  ⟨"供用电合同一般包括下列内容", .member, "供电企业和用户的名称或者姓名、住所", "供电方式、供电质量、供电时间、计量方式和中断供电通知的送达方式"⟩
theorem rule_84dfb87b5f1a_31 (e : Evidence) (i : Position) :
    review check_84dfb87b5f1a_31 e i = .listed ↔
    e.applies check_84dfb87b5f1a_31 i (words check_84dfb87b5f1a_31 i) = .yes ∧
    e.fact check_84dfb87b5f1a_31 i (words check_84dfb87b5f1a_31 i) = .yes :=
  positive_iff check_84dfb87b5f1a_31 e i
example : tests check_84dfb87b5f1a_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第二十九条（节选）　公共图书馆应当免费向社会公众提供下列基本服务：（一）文献信息查询、借阅；（二）阅览室、自习室等公共空间设施场地开放；
列举前两项分别核对
-/
def check_3da02191aee0_29 : Rule :=
  ⟨"公共图书馆应当免费向社会公众提供下列基本服务", .must, "文献信息查询、借阅", "阅览室、自习室等公共空间设施场地开放"⟩
theorem rule_3da02191aee0_29 (e : Evidence) (i : Position) :
    review check_3da02191aee0_29 e i = .fulfilled ↔
    e.applies check_3da02191aee0_29 i (words check_3da02191aee0_29 i) = .yes ∧
    e.fact check_3da02191aee0_29 i (words check_3da02191aee0_29 i) = .yes :=
  positive_iff check_3da02191aee0_29 e i
example : tests check_3da02191aee0_29 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第十一条（节选）　乡（镇）农业机械管理服务站的主要职责是：（一）宣传贯彻国家有关农业机械的法律、法规；（二）组织当地农业机械农田作业，抗灾救灾；
列举前两项归类核对
-/
def check_98bcad48424e_11 : Rule :=
  ⟨"乡（镇）农业机械管理服务站的主要职责是", .member, "宣传贯彻国家有关农业机械的法律、法规", "组织当地农业机械农田作业，抗灾救灾"⟩
theorem rule_98bcad48424e_11 (e : Evidence) (i : Position) :
    review check_98bcad48424e_11 e i = .listed ↔
    e.applies check_98bcad48424e_11 i (words check_98bcad48424e_11 i) = .yes ∧
    e.fact check_98bcad48424e_11 i (words check_98bcad48424e_11 i) = .yes :=
  positive_iff check_98bcad48424e_11 e i
example : tests check_98bcad48424e_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第三十二条（节选）　农村公路规划、建设、养护和管理资金来源主要包括：（一）国家补助的专项资金；（二）各级人民政府安排的财政性资金；
列举前两项归类核对
-/
def check_d68e3d3cfcfe_32 : Rule :=
  ⟨"农村公路规划、建设、养护和管理资金来源主要包括", .member, "国家补助的专项资金", "各级人民政府安排的财政性资金"⟩
theorem rule_d68e3d3cfcfe_32 (e : Evidence) (i : Position) :
    review check_d68e3d3cfcfe_32 e i = .listed ↔
    e.applies check_d68e3d3cfcfe_32 i (words check_d68e3d3cfcfe_32 i) = .yes ∧
    e.fact check_d68e3d3cfcfe_32 i (words check_d68e3d3cfcfe_32 i) = .yes :=
  positive_iff check_d68e3d3cfcfe_32 e i
example : tests check_d68e3d3cfcfe_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第二十五条（节选）　对规范性文件进行审查，应当重点审查以下内容：（一）是否符合党中央的重大决策部署和国家重大改革方向；（二）是否超越权限，减损公民、法人和其他组织权利或者增加其义务；
列举前两项分别核对
-/
def check_82e591382a37_25 : Rule :=
  ⟨"对规范性文件进行审查，应当重点审查以下内容", .must, "是否符合党中央的重大决策部署和国家重大改革方向", "是否超越权限，减损公民、法人和其他组织权利或者增加其义务"⟩
theorem rule_82e591382a37_25 (e : Evidence) (i : Position) :
    review check_82e591382a37_25 e i = .fulfilled ↔
    e.applies check_82e591382a37_25 i (words check_82e591382a37_25 i) = .yes ∧
    e.fact check_82e591382a37_25 i (words check_82e591382a37_25 i) = .yes :=
  positive_iff check_82e591382a37_25 e i
example : tests check_82e591382a37_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第十条（节选）　未成年人的父母或者其他监护人应当履行下列监护职责：（一）为未成年人提供生活、健康、安全等方面的保障；（二）关注未成年人的生理、心理状况和情感需求，对进入青春期的未成年人正确地给予生理上、心理上的教育和指导；
列举前两项分别核对
-/
def check_56303d26da9f_10 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当履行下列监护职责", .must, "为未成年人提供生活、健康、安全等方面的保障", "关注未成年人的生理、心理状况和情感需求，对进入青春期的未成年人正确地给予生理上、心理上的教育和指导"⟩
theorem rule_56303d26da9f_10 (e : Evidence) (i : Position) :
    review check_56303d26da9f_10 e i = .fulfilled ↔
    e.applies check_56303d26da9f_10 i (words check_56303d26da9f_10 i) = .yes ∧
    e.fact check_56303d26da9f_10 i (words check_56303d26da9f_10 i) = .yes :=
  positive_iff check_56303d26da9f_10 e i
example : tests check_56303d26da9f_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第四条（节选）　县级以上人民政府广播电视行政主管部门负责本行政区域内的广播电视管理工作，主要职责是：（一）组织实施与广播电视工作有关的法律、法规；（二）监督、管理广播电视机构，组织、管理广播电视宣传工作；
列举前两项归类核对
-/
def check_729dd2e81900_4 : Rule :=
  ⟨"县级以上人民政府广播电视行政主管部门负责本行政区域内的广播电视管理工作，主要职责是", .member, "组织实施与广播电视工作有关的法律、法规", "监督、管理广播电视机构，组织、管理广播电视宣传工作"⟩
theorem rule_729dd2e81900_4 (e : Evidence) (i : Position) :
    review check_729dd2e81900_4 e i = .listed ↔
    e.applies check_729dd2e81900_4 i (words check_729dd2e81900_4 i) = .yes ∧
    e.fact check_729dd2e81900_4 i (words check_729dd2e81900_4 i) = .yes :=
  positive_iff check_729dd2e81900_4 e i
example : tests check_729dd2e81900_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第五条（节选）　其主要职责是：（一）组织并监督实施国家及省有关建筑市场管理的法律、法规、规章和标准、规范；（二）依照法定权限拟订建筑市场管理的规章和标准，制定有关的规范性文件；
列举前两项归类核对
-/
def check_5ef6de54a6c4_5 : Rule :=
  ⟨"其主要职责是", .member, "组织并监督实施国家及省有关建筑市场管理的法律、法规、规章和标准、规范", "依照法定权限拟订建筑市场管理的规章和标准，制定有关的规范性文件"⟩
theorem rule_5ef6de54a6c4_5 (e : Evidence) (i : Position) :
    review check_5ef6de54a6c4_5 e i = .listed ↔
    e.applies check_5ef6de54a6c4_5 i (words check_5ef6de54a6c4_5 i) = .yes ∧
    e.fact check_5ef6de54a6c4_5 i (words check_5ef6de54a6c4_5 i) = .yes :=
  positive_iff check_5ef6de54a6c4_5 e i
example : tests check_5ef6de54a6c4_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第十四条（节选）　下列建设工程勘察、设计应当公开招标发包：（一）全部使用国有资金投资或者国有资金占主导地位的建设工程；（二）法律、法规规定应当公开招标的其他建设工程。
列举前两项分别核对
-/
def check_15849bb47fa9_14 : Rule :=
  ⟨"下列建设工程勘察、设计应当公开招标发包", .must, "全部使用国有资金投资或者国有资金占主导地位的建设工程", "法律、法规规定应当公开招标的其他建设工程"⟩
theorem rule_15849bb47fa9_14 (e : Evidence) (i : Position) :
    review check_15849bb47fa9_14 e i = .fulfilled ↔
    e.applies check_15849bb47fa9_14 i (words check_15849bb47fa9_14 i) = .yes ∧
    e.fact check_15849bb47fa9_14 i (words check_15849bb47fa9_14 i) = .yes :=
  positive_iff check_15849bb47fa9_14 e i
example : tests check_15849bb47fa9_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第六条（节选）　其主要职责是：（一）贯彻实施国家和省有关建设工程招标投标的法律、法规和政策；（二）审查招标文件、招标条件和招标单位资格；
列举前两项归类核对
-/
def check_573adf6dec53_6 : Rule :=
  ⟨"其主要职责是", .member, "贯彻实施国家和省有关建设工程招标投标的法律、法规和政策", "审查招标文件、招标条件和招标单位资格"⟩
theorem rule_573adf6dec53_6 (e : Evidence) (i : Position) :
    review check_573adf6dec53_6 e i = .listed ↔
    e.applies check_573adf6dec53_6 i (words check_573adf6dec53_6 i) = .yes ∧
    e.fact check_573adf6dec53_6 i (words check_573adf6dec53_6 i) = .yes :=
  positive_iff check_573adf6dec53_6 e i
example : tests check_573adf6dec53_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第九条（节选）　建设工程质量监督机构的主要职责是：（一）依据有关法律、法规、规章和技术标准、规范、规程，对建设工程质量进行综合监督检查；（二）负责核查与受监督建设工程有关的勘察、设计、施工、建设、监理和建筑构配件、金属结构门窗生产等单位的资质，并对其质量保证体系的完善和实施进行监督；
列举前两项归类核对
-/
def check_4b13c7f8c6f2_9 : Rule :=
  ⟨"建设工程质量监督机构的主要职责是", .member, "依据有关法律、法规、规章和技术标准、规范、规程，对建设工程质量进行综合监督检查", "负责核查与受监督建设工程有关的勘察、设计、施工、建设、监理和建筑构配件、金属结构门窗生产等单位的资质，并对其质量保证体系的完善和实施进行监督"⟩
theorem rule_4b13c7f8c6f2_9 (e : Evidence) (i : Position) :
    review check_4b13c7f8c6f2_9 e i = .listed ↔
    e.applies check_4b13c7f8c6f2_9 i (words check_4b13c7f8c6f2_9 i) = .yes ∧
    e.fact check_4b13c7f8c6f2_9 i (words check_4b13c7f8c6f2_9 i) = .yes :=
  positive_iff check_4b13c7f8c6f2_9 e i
example : tests check_4b13c7f8c6f2_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第三十一条（节选）　县级以上人民政府林木种子管理机构应当为林木品种选育者以及林木种子生产经营者、使用者提供以下服务：（一）引导林木种子生产经营者开展标准化生产和规模经营；（二）组织开展林木品种选育，林木良种生产和使用等技术咨询和培训；
列举前两项分别核对
-/
def check_b940776861cd_31 : Rule :=
  ⟨"县级以上人民政府林木种子管理机构应当为林木品种选育者以及林木种子生产经营者、使用者提供以下服务", .must, "引导林木种子生产经营者开展标准化生产和规模经营", "组织开展林木品种选育，林木良种生产和使用等技术咨询和培训"⟩
theorem rule_b940776861cd_31 (e : Evidence) (i : Position) :
    review check_b940776861cd_31 e i = .fulfilled ↔
    e.applies check_b940776861cd_31 i (words check_b940776861cd_31 i) = .yes ∧
    e.fact check_b940776861cd_31 i (words check_b940776861cd_31 i) = .yes :=
  positive_iff check_b940776861cd_31 e i
example : tests check_b940776861cd_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第五十三条（节选）　县级以上档案主管部门应当对下列档案管理情况重点监督检查：（一）具有永久保存价值的档案；（二）重要会议、重要工作、重大活动和突发事件的档案；
列举前两项分别核对
-/
def check_771023c484ae_53 : Rule :=
  ⟨"县级以上档案主管部门应当对下列档案管理情况重点监督检查", .must, "具有永久保存价值的档案", "重要会议、重要工作、重大活动和突发事件的档案"⟩
theorem rule_771023c484ae_53 (e : Evidence) (i : Position) :
    review check_771023c484ae_53 e i = .fulfilled ↔
    e.applies check_771023c484ae_53 i (words check_771023c484ae_53 i) = .yes ∧
    e.fact check_771023c484ae_53 i (words check_771023c484ae_53 i) = .yes :=
  positive_iff check_771023c484ae_53 e i
example : tests check_771023c484ae_53 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第二十三条（节选）　各级卫生健康行政主管部门主管本行政区域内的母婴保健工作，其主要职责是：（一）组织实施国家有关法律、法规；（二）制定本行政区域内母婴保健工作规划；
列举前两项归类核对
-/
def check_edad8907ec2f_23 : Rule :=
  ⟨"各级卫生健康行政主管部门主管本行政区域内的母婴保健工作，其主要职责是", .member, "组织实施国家有关法律、法规", "制定本行政区域内母婴保健工作规划"⟩
theorem rule_edad8907ec2f_23 (e : Evidence) (i : Position) :
    review check_edad8907ec2f_23 e i = .listed ↔
    e.applies check_edad8907ec2f_23 i (words check_edad8907ec2f_23 i) = .yes ∧
    e.fact check_edad8907ec2f_23 i (words check_edad8907ec2f_23 i) = .yes :=
  positive_iff check_edad8907ec2f_23 e i
example : tests check_edad8907ec2f_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第四条（节选）　县级以上气象主管部门负责本行政区域内的气象工作，承担气象工作的行政管理职能，其主要职责是：（一）宣传、贯彻执行气象法律、法规；（二）制定并组织实施地方气象事业发展规划和计划；
列举前两项归类核对
-/
def check_c062fce615cc_4 : Rule :=
  ⟨"县级以上气象主管部门负责本行政区域内的气象工作，承担气象工作的行政管理职能，其主要职责是", .member, "宣传、贯彻执行气象法律、法规", "制定并组织实施地方气象事业发展规划和计划"⟩
theorem rule_c062fce615cc_4 (e : Evidence) (i : Position) :
    review check_c062fce615cc_4 e i = .listed ↔
    e.applies check_c062fce615cc_4 i (words check_c062fce615cc_4 i) = .yes ∧
    e.fact check_c062fce615cc_4 i (words check_c062fce615cc_4 i) = .yes :=
  positive_iff check_c062fce615cc_4 e i
example : tests check_c062fce615cc_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第二十五条（节选）　对列入名录的湿地，县级以上人民政府应当明确有关部门或者负责湿地保护工作的机构（以下统称湿地保护机构）开展下列工作：（一）宣传、实施湿地保护有关的法律、法规；（二）开展湿地的监测、修复、科研以及湿地知识的普及等工作；
列举前两项分别核对
-/
def check_bef07a7c59a9_25 : Rule :=
  ⟨"对列入名录的湿地，县级以上人民政府应当明确有关部门或者负责湿地保护工作的机构（以下统称湿地保护机构）开展下列工作", .must, "宣传、实施湿地保护有关的法律、法规", "开展湿地的监测、修复、科研以及湿地知识的普及等工作"⟩
theorem rule_bef07a7c59a9_25 (e : Evidence) (i : Position) :
    review check_bef07a7c59a9_25 e i = .fulfilled ↔
    e.applies check_bef07a7c59a9_25 i (words check_bef07a7c59a9_25 i) = .yes ∧
    e.fact check_bef07a7c59a9_25 i (words check_bef07a7c59a9_25 i) = .yes :=
  positive_iff check_bef07a7c59a9_25 e i
example : tests check_bef07a7c59a9_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第六十七条（节选）　资金来源包括：（一）各级财政专项资金；（二）贷款、捐赠资金；
列举前两项归类核对
-/
def check_d6c95ee6fdca_67 : Rule :=
  ⟨"资金来源包括", .member, "各级财政专项资金", "贷款、捐赠资金"⟩
theorem rule_d6c95ee6fdca_67 (e : Evidence) (i : Position) :
    review check_d6c95ee6fdca_67 e i = .listed ↔
    e.applies check_d6c95ee6fdca_67 i (words check_d6c95ee6fdca_67 i) = .yes ∧
    e.fact check_d6c95ee6fdca_67 i (words check_d6c95ee6fdca_67 i) = .yes :=
  positive_iff check_d6c95ee6fdca_67 e i
example : tests check_d6c95ee6fdca_67 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第七条（节选）　澄江化石地管理机构的主要职责：（一）宣传、贯彻执行有关法律法规和政策；（二）实施保护规划和管理办法；
列举前两项归类核对
-/
def check_f3783eef4937_7 : Rule :=
  ⟨"澄江化石地管理机构的主要职责", .member, "宣传、贯彻执行有关法律法规和政策", "实施保护规划和管理办法"⟩
theorem rule_f3783eef4937_7 (e : Evidence) (i : Position) :
    review check_f3783eef4937_7 e i = .listed ↔
    e.applies check_f3783eef4937_7 i (words check_f3783eef4937_7 i) = .yes ∧
    e.fact check_f3783eef4937_7 i (words check_f3783eef4937_7 i) = .yes :=
  positive_iff check_f3783eef4937_7 e i
example : tests check_f3783eef4937_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第三十三条（节选）　县级以上人民政府应当通过下列方式促进与保障红十字会开展工作：（一）支持县级以上红十字会开展防灾救灾、应急救护、人道救助和志愿服务等工作，按照规定将有关项目列入政府购买服务的范围；（二）安排社会福利事业彩票公益金支持扶老、助残、救孤、济困等人道救助公益项目；
列举前两项分别核对
-/
def check_73c3d006b287_33 : Rule :=
  ⟨"县级以上人民政府应当通过下列方式促进与保障红十字会开展工作", .must, "支持县级以上红十字会开展防灾救灾、应急救护、人道救助和志愿服务等工作，按照规定将有关项目列入政府购买服务的范围", "安排社会福利事业彩票公益金支持扶老、助残、救孤、济困等人道救助公益项目"⟩
theorem rule_73c3d006b287_33 (e : Evidence) (i : Position) :
    review check_73c3d006b287_33 e i = .fulfilled ↔
    e.applies check_73c3d006b287_33 i (words check_73c3d006b287_33 i) = .yes ∧
    e.fact check_73c3d006b287_33 i (words check_73c3d006b287_33 i) = .yes :=
  positive_iff check_73c3d006b287_33 e i
example : tests check_73c3d006b287_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第十二条（节选）　职工代表应当履行的义务：（一）学习有关法律、法规、政策，提高政治、文化、技术业务素质和参与民主管理的能力；（二）联系职工群众，了解职工生产生活情况，反映职工的意见和要求，代表职工合法利益，做好职工代表大会交办的各项工作；
列举前两项分别核对
-/
def check_70e25de10976_12 : Rule :=
  ⟨"职工代表应当履行的义务", .must, "学习有关法律、法规、政策，提高政治、文化、技术业务素质和参与民主管理的能力", "联系职工群众，了解职工生产生活情况，反映职工的意见和要求，代表职工合法利益，做好职工代表大会交办的各项工作"⟩
theorem rule_70e25de10976_12 (e : Evidence) (i : Position) :
    review check_70e25de10976_12 e i = .fulfilled ↔
    e.applies check_70e25de10976_12 i (words check_70e25de10976_12 i) = .yes ∧
    e.fact check_70e25de10976_12 i (words check_70e25de10976_12 i) = .yes :=
  positive_iff check_70e25de10976_12 e i
example : tests check_70e25de10976_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第五十一条（节选）　县级以上人民政府应当组织地震、住房城乡建设、民政、财政、审计和监察等部门对下列工作进行监督检查：（一）防震减灾规划的编制与实施；（二）建设工程抗震设防措施与管理；
列举前两项分别核对
-/
def check_d4cbab675a47_51 : Rule :=
  ⟨"县级以上人民政府应当组织地震、住房城乡建设、民政、财政、审计和监察等部门对下列工作进行监督检查", .must, "防震减灾规划的编制与实施", "建设工程抗震设防措施与管理"⟩
theorem rule_d4cbab675a47_51 (e : Evidence) (i : Position) :
    review check_d4cbab675a47_51 e i = .fulfilled ↔
    e.applies check_d4cbab675a47_51 i (words check_d4cbab675a47_51 i) = .yes ∧
    e.fact check_d4cbab675a47_51 i (words check_d4cbab675a47_51 i) = .yes :=
  positive_iff check_d4cbab675a47_51 e i
example : tests check_d4cbab675a47_51 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第六十条（节选）　资金来源包括：（一）各级财政专项资金；（二）贷款、捐赠资金；
列举前两项归类核对
-/
def check_a6c1c93fcfac_60 : Rule :=
  ⟨"资金来源包括", .member, "各级财政专项资金", "贷款、捐赠资金"⟩
theorem rule_a6c1c93fcfac_60 (e : Evidence) (i : Position) :
    review check_a6c1c93fcfac_60 e i = .listed ↔
    e.applies check_a6c1c93fcfac_60 i (words check_a6c1c93fcfac_60 i) = .yes ∧
    e.fact check_a6c1c93fcfac_60 i (words check_a6c1c93fcfac_60 i) = .yes :=
  positive_iff check_a6c1c93fcfac_60 e i
example : tests check_a6c1c93fcfac_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第五条（节选）　集体合同包括下列内容：（一）劳动报酬；（二）工作时间；
列举前两项归类核对
-/
def check_400fe869816a_5 : Rule :=
  ⟨"集体合同包括下列内容", .member, "劳动报酬", "工作时间"⟩
theorem rule_400fe869816a_5 (e : Evidence) (i : Position) :
    review check_400fe869816a_5 e i = .listed ↔
    e.applies check_400fe869816a_5 i (words check_400fe869816a_5 i) = .yes ∧
    e.fact check_400fe869816a_5 i (words check_400fe869816a_5 i) = .yes :=
  positive_iff check_400fe869816a_5 e i
example : tests check_400fe869816a_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第三十条（节选）　预算执行情况监督的主要内容：（一）执行预算法等相关法律、法规和本级人民代表大会及其常务委员会有关预算决议、决定的情况；（二）推进财税体制改革情况，重点收支政策措施贯彻落实、重点领域财政资金分配使用、重大投资项目预算执行和绩效的情况；
列举前两项归类核对
-/
def check_e7cdf2e70fbc_30 : Rule :=
  ⟨"预算执行情况监督的主要内容", .member, "执行预算法等相关法律、法规和本级人民代表大会及其常务委员会有关预算决议、决定的情况", "推进财税体制改革情况，重点收支政策措施贯彻落实、重点领域财政资金分配使用、重大投资项目预算执行和绩效的情况"⟩
theorem rule_e7cdf2e70fbc_30 (e : Evidence) (i : Position) :
    review check_e7cdf2e70fbc_30 e i = .listed ↔
    e.applies check_e7cdf2e70fbc_30 i (words check_e7cdf2e70fbc_30 i) = .yes ∧
    e.fact check_e7cdf2e70fbc_30 i (words check_e7cdf2e70fbc_30 i) = .yes :=
  positive_iff check_e7cdf2e70fbc_30 e i
example : tests check_e7cdf2e70fbc_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第十三条（节选）　未成年人的父母或者其他监护人对未成年人的预防犯罪教育负有直接责任，应当依法履行下列监护职责：（一）树立优良家风，培养未成年人规则意识和是非观念，养成良好思想、品行、习惯；（二）加强与未成年人沟通交流，关注未成年人生理、心理特点和成长规律，对其成长中遇到的问题及时给予帮助和疏导；
列举前两项分别核对
-/
def check_ad2cf94bfbcd_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人对未成年人的预防犯罪教育负有直接责任，应当依法履行下列监护职责", .must, "树立优良家风，培养未成年人规则意识和是非观念，养成良好思想、品行、习惯", "加强与未成年人沟通交流，关注未成年人生理、心理特点和成长规律，对其成长中遇到的问题及时给予帮助和疏导"⟩
theorem rule_ad2cf94bfbcd_13 (e : Evidence) (i : Position) :
    review check_ad2cf94bfbcd_13 e i = .fulfilled ↔
    e.applies check_ad2cf94bfbcd_13 i (words check_ad2cf94bfbcd_13 i) = .yes ∧
    e.fact check_ad2cf94bfbcd_13 i (words check_ad2cf94bfbcd_13 i) = .yes :=
  positive_iff check_ad2cf94bfbcd_13 e i
example : tests check_ad2cf94bfbcd_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
