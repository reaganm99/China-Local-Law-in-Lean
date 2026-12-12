import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第八条（节选）　本市有关部门在编制港口、机场、铁路等专项规划时，应当征求市口岸服务部门意见。
阶段义务
-/
def check_762eb46939fe_8 : Clause := .duty "本市有关部门在编制港口、机场、铁路等专项规划时" "" "征求市口岸服务部门意见"
theorem rule_762eb46939fe_8 (f : Key → Fact) :
    evaluate check_762eb46939fe_8 f = .opposed ↔ Opposed check_762eb46939fe_8 f :=
  opposed_iff _ _
example : probes check_762eb46939fe_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第二十二条（节选）　市知识产权局在作出专利侵权纠纷处理决定前，应当对有关证据予以核实。
阶段义务
-/
def check_2bfa62861a85_22 : Clause := .duty "市知识产权局在作出专利侵权纠纷处理决定前" "" "对有关证据予以核实"
theorem rule_2bfa62861a85_22 (f : Key → Fact) :
    evaluate check_2bfa62861a85_22 f = .opposed ↔ Opposed check_2bfa62861a85_22 f :=
  opposed_iff _ _
example : probes check_2bfa62861a85_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第五十三条（节选）　对政府举办的其他医疗机构开展考核评价等工作时，应当包含中医药内容。
阶段义务
-/
def check_081afdb5775d_53 : Clause := .duty "对政府举办的其他医疗机构开展考核评价等工作时" "" "包含中医药内容"
theorem rule_081afdb5775d_53 (f : Key → Fact) :
    evaluate check_081afdb5775d_53 f = .opposed ↔ Opposed check_081afdb5775d_53 f :=
  opposed_iff _ _
example : probes check_081afdb5775d_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第十三条（节选）　学生伤害事故发生后，学校应当在二十四小时内将有关情况报告学校所在地的区教育行政部门。
阶段义务
-/
def check_911c981b2ee7_13 : Clause := .duty "学生伤害事故发生后" "学校" "在二十四小时内将有关情况报告学校所在地的区教育行政部门"
theorem rule_911c981b2ee7_13 (f : Key → Fact) :
    evaluate check_911c981b2ee7_13 f = .opposed ↔ Opposed check_911c981b2ee7_13 f :=
  opposed_iff _ _
example : probes check_911c981b2ee7_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第十五条（节选）　有关行政管理部门在编制和实施产业、住宅、交通、科学技术、教育、文化、卫生、人力资源社会保障等专业规划时，应当与区域人口发展规划相适应。
阶段义务
-/
def check_638d23623fa4_15 : Clause := .duty "有关行政管理部门在编制和实施产业、住宅、交通、科学技术、教育、文化、卫生、人力资源社会保障等专业规划时" "" "与区域人口发展规划相适应"
theorem rule_638d23623fa4_15 (f : Key → Fact) :
    evaluate check_638d23623fa4_15 f = .opposed ↔ Opposed check_638d23623fa4_15 f :=
  opposed_iff _ _
example : probes check_638d23623fa4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第四十二条（节选）　各级人民政府和各有关部门在制定老年保障制度和措施时，应当体现对独生子女父母的优先照顾。
阶段义务
-/
def check_638d23623fa4_42 : Clause := .duty "各级人民政府和各有关部门在制定老年保障制度和措施时" "" "体现对独生子女父母的优先照顾"
theorem rule_638d23623fa4_42 (f : Key → Fact) :
    evaluate check_638d23623fa4_42 f = .opposed ↔ Opposed check_638d23623fa4_42 f :=
  opposed_iff _ _
example : probes check_638d23623fa4_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第十八条（节选）　主办单位答复代表时，应当向代表说明会办单位的办理意见。
阶段义务
-/
def check_51bcb0cf8e0a_18 : Clause := .duty "主办单位答复代表时" "" "向代表说明会办单位的办理意见"
theorem rule_51bcb0cf8e0a_18 (f : Key → Fact) :
    evaluate check_51bcb0cf8e0a_18 f = .opposed ↔ Opposed check_51bcb0cf8e0a_18 f :=
  opposed_iff _ _
example : probes check_51bcb0cf8e0a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第十九条（节选）　市人民代表大会常务委员会会议审议代表议案审议结果的报告时，应当邀请提出议案的领衔代表列席会议。
阶段义务
-/
def check_8b14ba6289a5_19 : Clause := .duty "市人民代表大会常务委员会会议审议代表议案审议结果的报告时" "" "邀请提出议案的领衔代表列席会议"
theorem rule_8b14ba6289a5_19 (f : Key → Fact) :
    evaluate check_8b14ba6289a5_19 f = .opposed ↔ Opposed check_8b14ba6289a5_19 f :=
  opposed_iff _ _
example : probes check_8b14ba6289a5_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第二十条（节选）　本市有关机关、组织在办理代表议案审议结果报告时，应当听取市人民代表大会有关专门委员会和提出议案的领衔代表对拟办方案的意见。
阶段义务
-/
def check_8b14ba6289a5_20 : Clause := .duty "本市有关机关、组织在办理代表议案审议结果报告时" "" "听取市人民代表大会有关专门委员会和提出议案的领衔代表对拟办方案的意见"
theorem rule_8b14ba6289a5_20 (f : Key → Fact) :
    evaluate check_8b14ba6289a5_20 f = .opposed ↔ Opposed check_8b14ba6289a5_20 f :=
  opposed_iff _ _
example : probes check_8b14ba6289a5_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第二十一条（节选）　市人民代表大会常务委员会会议审议本市有关机关、组织办理情况的报告和再次办理情况的报告时，应当邀请提出议案的领衔代表列席会议。
阶段义务
-/
def check_8b14ba6289a5_21 : Clause := .duty "市人民代表大会常务委员会会议审议本市有关机关、组织办理情况的报告和再次办理情况的报告时" "" "邀请提出议案的领衔代表列席会议"
theorem rule_8b14ba6289a5_21 (f : Key → Fact) :
    evaluate check_8b14ba6289a5_21 f = .opposed ↔ Opposed check_8b14ba6289a5_21 f :=
  opposed_iff _ _
example : probes check_8b14ba6289a5_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第十五条（节选）　分组审议后，必要时人事任免工作委员会应当向市人大常委会全体会议报告分组审议的情况。
阶段义务
-/
def check_01c31fa0278a_15 : Clause := .duty "分组审议后" "必要时人事任免工作委员会" "向市人大常委会全体会议报告分组审议的情况"
theorem rule_01c31fa0278a_15 (f : Key → Fact) :
    evaluate check_01c31fa0278a_15 f = .opposed ↔ Opposed check_01c31fa0278a_15 f :=
  opposed_iff _ _
example : probes check_01c31fa0278a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第二十三条（节选）　政府研究出台重大工程项目或者涉及民生的重大举措前，应当听取代表的意见建议。
阶段义务
-/
def check_e21a86e8a194_23 : Clause := .duty "政府研究出台重大工程项目或者涉及民生的重大举措前" "" "听取代表的意见建议"
theorem rule_e21a86e8a194_23 (f : Key → Fact) :
    evaluate check_e21a86e8a194_23 f = .opposed ↔ Opposed check_e21a86e8a194_23 f :=
  opposed_iff _ _
example : probes check_e21a86e8a194_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第七十六条（节选）　地方性法规、政府规章、行政规范性文件公布时，应当同步进行宣传解读。
阶段义务
-/
def check_9f983cac7d49_76 : Clause := .duty "地方性法规、政府规章、行政规范性文件公布时" "" "同步进行宣传解读"
theorem rule_9f983cac7d49_76 (f : Key → Fact) :
    evaluate check_9f983cac7d49_76 f = .opposed ↔ Opposed check_9f983cac7d49_76 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第七十七条（节选）　起草涉及企业等经营主体经济活动的地方性法规、政府规章、规范性文件以及具体政策措施时，应当按照有关规定进行公平竞争审查、宏观政策取向一致性评估。
阶段义务
-/
def check_9f983cac7d49_77 : Clause := .duty "起草涉及企业等经营主体经济活动的地方性法规、政府规章、规范性文件以及具体政策措施时" "" "按照有关规定进行公平竞争审查、宏观政策取向一致性评估"
theorem rule_9f983cac7d49_77 (f : Key → Fact) :
    evaluate check_9f983cac7d49_77 f = .opposed ↔ Opposed check_9f983cac7d49_77 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第八十六条（节选）　企业等经营主体在本市办理设立、变更、备案等登记注册业务或者申报年报时，市场监管部门应当告知其填报法律文书送达地址。
阶段义务
-/
def check_9f983cac7d49_86 : Clause := .duty "企业等经营主体在本市办理设立、变更、备案等登记注册业务或者申报年报时" "市场监管部门" "告知其填报法律文书送达地址"
theorem rule_9f983cac7d49_86 (f : Key → Fact) :
    evaluate check_9f983cac7d49_86 f = .opposed ↔ Opposed check_9f983cac7d49_86 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_86 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第三十七条（节选）　举办单位在会展活动开始前，应当对参展单位有关展品的知识产权证书、海关通关文件、地图展品的审图号等进行查验。
阶段义务
-/
def check_56181f5cf451_37 : Clause := .duty "举办单位在会展活动开始前" "" "对参展单位有关展品的知识产权证书、海关通关文件、地图展品的审图号等进行查验"
theorem rule_56181f5cf451_37 (f : Key → Fact) :
    evaluate check_56181f5cf451_37 f = .opposed ↔ Opposed check_56181f5cf451_37 f :=
  opposed_iff _ _
example : probes check_56181f5cf451_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第三十九条（节选）　选聘物业服务企业前，业主委员会应当拟订选聘方案。
阶段义务
-/
def check_8951bc663b8b_39 : Clause := .duty "选聘物业服务企业前" "业主委员会" "拟订选聘方案"
theorem rule_8951bc663b8b_39 (f : Key → Fact) :
    evaluate check_8951bc663b8b_39 f = .opposed ↔ Opposed check_8951bc663b8b_39 f :=
  opposed_iff _ _
example : probes check_8951bc663b8b_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第五十七条（节选）　物业服务企业对装饰装修活动进行巡查时，业主、使用人或者装饰装修施工人员应当予以配合。
阶段义务
-/
def check_8951bc663b8b_57 : Clause := .duty "物业服务企业对装饰装修活动进行巡查时" "业主、使用人或者装饰装修施工人员" "予以配合"
theorem rule_8951bc663b8b_57 (f : Key → Fact) :
    evaluate check_8951bc663b8b_57 f = .opposed ↔ Opposed check_8951bc663b8b_57 f :=
  opposed_iff _ _
example : probes check_8951bc663b8b_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第五十九条（节选）　有关行政管理部门在接到物业服务企业的报告后，应当依法对违法行为予以制止或者处理。
阶段义务
-/
def check_8951bc663b8b_59 : Clause := .duty "有关行政管理部门在接到物业服务企业的报告后" "" "依法对违法行为予以制止或者处理"
theorem rule_8951bc663b8b_59 (f : Key → Fact) :
    evaluate check_8951bc663b8b_59 f = .opposed ↔ Opposed check_8951bc663b8b_59 f :=
  opposed_iff _ _
example : probes check_8951bc663b8b_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第七十三条（节选）　发生危及房屋安全等紧急情况时，物业服务企业或者自行管理执行机构应当立即采取应急防范措施。
阶段义务
-/
def check_8951bc663b8b_73 : Clause := .duty "发生危及房屋安全等紧急情况时" "物业服务企业或者自行管理执行机构" "立即采取应急防范措施"
theorem rule_8951bc663b8b_73 (f : Key → Fact) :
    evaluate check_8951bc663b8b_73 f = .opposed ↔ Opposed check_8951bc663b8b_73 f :=
  opposed_iff _ _
example : probes check_8951bc663b8b_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第十二条（节选）　市公积金管委会在拟订住房公积金的缴存比例、确定住房公积金的最高贷款额度等重大事项前，应当采取座谈会、听证会等形式或者通过媒体广泛听取单位和职工的意见。
阶段义务
-/
def check_0ef1299d72aa_12 : Clause := .duty "市公积金管委会在拟订住房公积金的缴存比例、确定住房公积金的最高贷款额度等重大事项前" "" "采取座谈会、听证会等形式或者通过媒体广泛听取单位和职工的意见"
theorem rule_0ef1299d72aa_12 (f : Key → Fact) :
    evaluate check_0ef1299d72aa_12 f = .opposed ↔ Opposed check_0ef1299d72aa_12 f :=
  opposed_iff _ _
example : probes check_0ef1299d72aa_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第八条（节选）　编制年度住宅用地供应计划时，应当单列租赁住房用地供应计划。
阶段义务
-/
def check_c9246deba8e8_8 : Clause := .duty "编制年度住宅用地供应计划时" "" "单列租赁住房用地供应计划"
theorem rule_c9246deba8e8_8 (f : Key → Fact) :
    evaluate check_c9246deba8e8_8 f = .opposed ↔ Opposed check_c9246deba8e8_8 f :=
  opposed_iff _ _
example : probes check_c9246deba8e8_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第四十四条（节选）　规划资源、住房城乡建设管理部门在编制有关控制性详细规划以及开展公共体育设施规划设计审核和竣工验收备案时，应当按照规定征求同级体育部门意见。
阶段义务
-/
def check_5ebc768aea75_44 : Clause := .duty "规划资源、住房城乡建设管理部门在编制有关控制性详细规划以及开展公共体育设施规划设计审核和竣工验收备案时" "" "按照规定征求同级体育部门意见"
theorem rule_5ebc768aea75_44 (f : Key → Fact) :
    evaluate check_5ebc768aea75_44 f = .opposed ↔ Opposed check_5ebc768aea75_44 f :=
  opposed_iff _ _
example : probes check_5ebc768aea75_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第十六条（节选）　供水工程竣工后，应当按照国家有关规定进行验收。
阶段义务
-/
def check_40a5d7374c2c_16 : Clause := .duty "供水工程竣工后" "" "按照国家有关规定进行验收"
theorem rule_40a5d7374c2c_16 (f : Key → Fact) :
    evaluate check_40a5d7374c2c_16 f = .opposed ↔ Opposed check_40a5d7374c2c_16 f :=
  opposed_iff _ _
example : probes check_40a5d7374c2c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第十四条（节选）　用户在使用大型科学仪器设施时，应当遵守管理单位的操作规范。
阶段义务
-/
def check_3530722c2e52_14 : Clause := .duty "用户在使用大型科学仪器设施时" "" "遵守管理单位的操作规范"
theorem rule_3530722c2e52_14 (f : Key → Fact) :
    evaluate check_3530722c2e52_14 f = .opposed ↔ Opposed check_3530722c2e52_14 f :=
  opposed_iff _ _
example : probes check_3530722c2e52_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第二十九条（节选）　科技、教育、人力资源社会保障等部门在制定科技人才相关规划、计划和政策时，应当对科技成果转化人才的培养和引进等作出规定。
阶段义务
-/
def check_b064a02fb8d5_29 : Clause := .duty "科技、教育、人力资源社会保障等部门在制定科技人才相关规划、计划和政策时" "" "对科技成果转化人才的培养和引进等作出规定"
theorem rule_b064a02fb8d5_29 (f : Key → Fact) :
    evaluate check_b064a02fb8d5_29 f = .opposed ↔ Opposed check_b064a02fb8d5_29 f :=
  opposed_iff _ _
example : probes check_b064a02fb8d5_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文节选
第十七条（节选）　中止供电的原因消除后，电力企业应当尽快恢复供电。
阶段义务
-/
def check_6db54d7417f6_17 : Clause := .duty "中止供电的原因消除后" "电力企业" "尽快恢复供电"
theorem rule_6db54d7417f6_17 (f : Key → Fact) :
    evaluate check_6db54d7417f6_17 f = .opposed ↔ Opposed check_6db54d7417f6_17 f :=
  opposed_iff _ _
example : probes check_6db54d7417f6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第二十五条（节选）　信访工作人员的人身自由和安全受到威胁等侵害时，当地公安部门应当及时依法处理。
阶段义务
-/
def check_aed97cad5d74_25 : Clause := .duty "信访工作人员的人身自由和安全受到威胁等侵害时" "当地公安部门" "及时依法处理"
theorem rule_aed97cad5d74_25 (f : Key → Fact) :
    evaluate check_aed97cad5d74_25 f = .opposed ↔ Opposed check_aed97cad5d74_25 f :=
  opposed_iff _ _
example : probes check_aed97cad5d74_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第三十九条（节选）　本市发生公共卫生事件后，市人民政府或者市卫生健康部门应当及时向可能受到危害的区域省级人民政府或者卫生健康部门通报。
阶段义务
-/
def check_ebc060a6c84f_39 : Clause := .duty "本市发生公共卫生事件后" "市人民政府或者市卫生健康部门" "及时向可能受到危害的区域省级人民政府或者卫生健康部门通报"
theorem rule_ebc060a6c84f_39 (f : Key → Fact) :
    evaluate check_ebc060a6c84f_39 f = .opposed ↔ Opposed check_ebc060a6c84f_39 f :=
  opposed_iff _ _
example : probes check_ebc060a6c84f_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第五十八条（节选）　公共卫生事件消除或者被有效控制后，应当适时解除应急处理状态。
阶段义务
-/
def check_ebc060a6c84f_58 : Clause := .duty "公共卫生事件消除或者被有效控制后" "" "适时解除应急处理状态"
theorem rule_ebc060a6c84f_58 (f : Key → Fact) :
    evaluate check_ebc060a6c84f_58 f = .opposed ↔ Opposed check_ebc060a6c84f_58 f :=
  opposed_iff _ _
example : probes check_ebc060a6c84f_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第二十三条（节选）　经营者在营运过程中，应当在规定的站点安排上下客。
阶段义务
-/
def check_af824487afce_23 : Clause := .duty "经营者在营运过程中" "" "在规定的站点安排上下客"
theorem rule_af824487afce_23 (f : Key → Fact) :
    evaluate check_af824487afce_23 f = .opposed ↔ Opposed check_af824487afce_23 f :=
  opposed_iff _ _
example : probes check_af824487afce_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第二十八条（节选）　经营者向乘客收取营运费用后，应当出具由市交通行政管理部门和市税务部门认可的等额车票凭证。
阶段义务
-/
def check_af824487afce_28 : Clause := .duty "经营者向乘客收取营运费用后" "" "出具由市交通行政管理部门和市税务部门认可的等额车票凭证"
theorem rule_af824487afce_28 (f : Key → Fact) :
    evaluate check_af824487afce_28 f = .opposed ↔ Opposed check_af824487afce_28 f :=
  opposed_iff _ _
example : probes check_af824487afce_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第二十六条（节选）　改建、扩建公路时，施工单位应当在施工路段两端设置明显施工标志、安全标志。
阶段义务
-/
def check_a738fb39af4d_26 : Clause := .duty "改建、扩建公路时" "施工单位" "在施工路段两端设置明显施工标志、安全标志"
theorem rule_a738fb39af4d_26 (f : Key → Fact) :
    evaluate check_a738fb39af4d_26 f = .opposed ↔ Opposed check_a738fb39af4d_26 f :=
  opposed_iff _ _
example : probes check_a738fb39af4d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第三十七条（节选）　未经许可，不得开展犬只养殖、诊疗活动。
批准或同意等前提
-/
def check_bd4abe27c286_37 : Clause := .ban "未经许可" "" "开展犬只养殖、诊疗活动"
theorem rule_bd4abe27c286_37 (f : Key → Fact) :
    evaluate check_bd4abe27c286_37 f = .opposed ↔ Opposed check_bd4abe27c286_37 f :=
  opposed_iff _ _
example : probes check_bd4abe27c286_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第三十六条（节选）　用户承租车辆后，不得擅自转租或者利用承租的车辆从事营运活动。
阶段禁止
-/
def check_b73823c17155_36 : Clause := .ban "用户承租车辆后" "" "擅自转租或者利用承租的车辆从事营运活动"
theorem rule_b73823c17155_36 (f : Key → Fact) :
    evaluate check_b73823c17155_36 f = .opposed ↔ Opposed check_b73823c17155_36 f :=
  opposed_iff _ _
example : probes check_b73823c17155_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第三十条（节选）　法制委员会审议地方性法规案时，应当邀请有关的专门委员会的成员列席会议。
阶段义务
-/
def check_46784262d050_30 : Clause := .duty "法制委员会审议地方性法规案时" "" "邀请有关的专门委员会的成员列席会议"
theorem rule_46784262d050_30 (f : Key → Fact) :
    evaluate check_46784262d050_30 f = .opposed ↔ Opposed check_46784262d050_30 f :=
  opposed_iff _ _
example : probes check_46784262d050_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第五十七条（节选）　提出浦东新区法规案时，应当对变通法律、行政法规、部门规章等的情况以及制度创新情况作出说明。
阶段义务
-/
def check_46784262d050_57 : Clause := .duty "提出浦东新区法规案时" "" "对变通法律、行政法规、部门规章等的情况以及制度创新情况作出说明"
theorem rule_46784262d050_57 (f : Key → Fact) :
    evaluate check_46784262d050_57 f = .opposed ↔ Opposed check_46784262d050_57 f :=
  opposed_iff _ _
example : probes check_46784262d050_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第五十八条（节选）　常务委员会会议审议浦东新区法规案时，应当邀请浦东新区人民代表大会常务委员会、浦东新区人民政府有关负责人列席。
阶段义务
-/
def check_46784262d050_58 : Clause := .duty "常务委员会会议审议浦东新区法规案时" "" "邀请浦东新区人民代表大会常务委员会、浦东新区人民政府有关负责人列席"
theorem rule_46784262d050_58 (f : Key → Fact) :
    evaluate check_46784262d050_58 f = .opposed ↔ Opposed check_46784262d050_58 f :=
  opposed_iff _ _
example : probes check_46784262d050_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第七十一条（节选）　地方性法规案提请市人民代表大会或者常务委员会审议前，提出法规案的国家机关和部门应当对法规草案中重大问题的不同意见进行协调。
阶段义务
-/
def check_46784262d050_71 : Clause := .duty "地方性法规案提请市人民代表大会或者常务委员会审议前" "提出法规案的国家机关和部门" "对法规草案中重大问题的不同意见进行协调"
theorem rule_46784262d050_71 (f : Key → Fact) :
    evaluate check_46784262d050_71 f = .opposed ↔ Opposed check_46784262d050_71 f :=
  opposed_iff _ _
example : probes check_46784262d050_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第二十三条（节选）　本市区或者乡、镇人民代表大会代表选举期间，选举委员会应当依法做好华侨选民登记工作。
阶段义务
-/
def check_16b1c498444e_23 : Clause := .duty "本市区或者乡、镇人民代表大会代表选举期间" "选举委员会" "依法做好华侨选民登记工作"
theorem rule_16b1c498444e_23 (f : Key → Fact) :
    evaluate check_16b1c498444e_23 f = .opposed ↔ Opposed check_16b1c498444e_23 f :=
  opposed_iff _ _
example : probes check_16b1c498444e_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第十一条（节选）　在市人民政府批准确定前，应当将保护对象的初步名单公示征求社会意见。
阶段义务
-/
def check_2fb566997ab1_11 : Clause := .duty "在市人民政府批准确定前" "" "将保护对象的初步名单公示征求社会意见"
theorem rule_2fb566997ab1_11 (f : Key → Fact) :
    evaluate check_2fb566997ab1_11 f = .opposed ↔ Opposed check_2fb566997ab1_11 f :=
  opposed_iff _ _
example : probes check_2fb566997ab1_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第十九条（节选）　市规划资源管理部门审批时，应当征求市房屋管理部门的意见。
阶段义务
-/
def check_2fb566997ab1_19 : Clause := .duty "市规划资源管理部门审批时" "" "征求市房屋管理部门的意见"
theorem rule_2fb566997ab1_19 (f : Key → Fact) :
    evaluate check_2fb566997ab1_19 f = .opposed ↔ Opposed check_2fb566997ab1_19 f :=
  opposed_iff _ _
example : probes check_2fb566997ab1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第二十四条（节选）　实施房屋征收前，区人民政府应当组织区房屋管理、规划资源等管理部门对征收范围内的优秀历史建筑和需要保留的历史建筑进行核对。
阶段义务
-/
def check_2fb566997ab1_24 : Clause := .duty "实施房屋征收前" "区人民政府" "组织区房屋管理、规划资源等管理部门对征收范围内的优秀历史建筑和需要保留的历史建筑进行核对"
theorem rule_2fb566997ab1_24 (f : Key → Fact) :
    evaluate check_2fb566997ab1_24 f = .opposed ↔ Opposed check_2fb566997ab1_24 f :=
  opposed_iff _ _
example : probes check_2fb566997ab1_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第二十六条（节选）　市规划资源管理部门审批时，应当征求市房屋管理部门的意见。
阶段义务
-/
def check_2fb566997ab1_26 : Clause := .duty "市规划资源管理部门审批时" "" "征求市房屋管理部门的意见"
theorem rule_2fb566997ab1_26 (f : Key → Fact) :
    evaluate check_2fb566997ab1_26 f = .opposed ↔ Opposed check_2fb566997ab1_26 f :=
  opposed_iff _ _
example : probes check_2fb566997ab1_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第四十一条（节选）　市规划资源管理部门在核发建设工程规划许可证之前，应当征得市房屋管理部门的同意。
阶段义务
-/
def check_2fb566997ab1_41 : Clause := .duty "市规划资源管理部门在核发建设工程规划许可证之前" "" "征得市房屋管理部门的同意"
theorem rule_2fb566997ab1_41 (f : Key → Fact) :
    evaluate check_2fb566997ab1_41 f = .opposed ↔ Opposed check_2fb566997ab1_41 f :=
  opposed_iff _ _
example : probes check_2fb566997ab1_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第二十四条（节选）　监督检查部门工作人员监督检查不正当竞争行为时，应当出示检查证件。
阶段义务
-/
def check_e8af45c92c0a_24 : Clause := .duty "监督检查部门工作人员监督检查不正当竞争行为时" "" "出示检查证件"
theorem rule_e8af45c92c0a_24 (f : Key → Fact) :
    evaluate check_e8af45c92c0a_24 f = .opposed ↔ Opposed check_e8af45c92c0a_24 f :=
  opposed_iff _ _
example : probes check_e8af45c92c0a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
原文节选
第十四条（节选）　政府有关部门在审批安全控制区域内的新建、改建、扩建等项目时，应当告知建设单位先行提出涉及国家安全事项建设项目的许可申请。
阶段义务
-/
def check_13ae36e893e8_14 : Clause := .duty "政府有关部门在审批安全控制区域内的新建、改建、扩建等项目时" "" "告知建设单位先行提出涉及国家安全事项建设项目的许可申请"
theorem rule_13ae36e893e8_14 (f : Key → Fact) :
    evaluate check_13ae36e893e8_14 f = .opposed ↔ Opposed check_13ae36e893e8_14 f :=
  opposed_iff _ _
example : probes check_13ae36e893e8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第十三条（节选）　本市编制国土空间详细规划、海岸带综合保护与利用规划时，应当保障绿色转型相关工程项目用地用海需求。
阶段义务
-/
def check_0805a830aefd_13 : Clause := .duty "本市编制国土空间详细规划、海岸带综合保护与利用规划时" "" "保障绿色转型相关工程项目用地用海需求"
theorem rule_0805a830aefd_13 (f : Key → Fact) :
    evaluate check_0805a830aefd_13 f = .opposed ↔ Opposed check_0805a830aefd_13 f :=
  opposed_iff _ _
example : probes check_0805a830aefd_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第三十四条（节选）　在提请本级人民代表大会常务委员会审查和批准前，发展改革部门应当按照规定将调整方案送本级人民代表大会财政经济委员会开展初步审查。
阶段义务
-/
def check_0cdb7b1f3301_34 : Clause := .duty "在提请本级人民代表大会常务委员会审查和批准前" "发展改革部门" "按照规定将调整方案送本级人民代表大会财政经济委员会开展初步审查"
theorem rule_0cdb7b1f3301_34 (f : Key → Fact) :
    evaluate check_0cdb7b1f3301_34 f = .opposed ↔ Opposed check_0cdb7b1f3301_34 f :=
  opposed_iff _ _
example : probes check_0cdb7b1f3301_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第三十二条（节选）　常务委员会审议国有资产管理情况报告时，应当重点审议贯彻落实国家和本市关于国有资产管理决策部署工作情况、有关法律法规实施情况、重大问题整改落实和工作推进情况等内容。
阶段义务
-/
def check_c63def2813fc_32 : Clause := .duty "常务委员会审议国有资产管理情况报告时" "" "重点审议贯彻落实国家和本市关于国有资产管理决策部署工作情况、有关法律法规实施情况、重大问题整改落实和工作推进情况等内容"
theorem rule_c63def2813fc_32 (f : Key → Fact) :
    evaluate check_c63def2813fc_32 f = .opposed ↔ Opposed check_c63def2813fc_32 f :=
  opposed_iff _ _
example : probes check_c63def2813fc_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第三十三条（节选）　常务委员会审议政府债务管理情况报告时，应当重点审议贯彻落实国家和本市关于政府债务决策部署工作情况、政府债务规模情况、政府债务资金投向和使用情况、政府债务管理情况和政府债务风险防控情况等内容。
阶段义务
-/
def check_c63def2813fc_33 : Clause := .duty "常务委员会审议政府债务管理情况报告时" "" "重点审议贯彻落实国家和本市关于政府债务决策部署工作情况、政府债务规模情况、政府债务资金投向和使用情况、政府债务管理情况和政府债务风险防控情况等内容"
theorem rule_c63def2813fc_33 (f : Key → Fact) :
    evaluate check_c63def2813fc_33 f = .opposed ↔ Opposed check_c63def2813fc_33 f :=
  opposed_iff _ _
example : probes check_c63def2813fc_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市商品包装物减量若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d786bd28914b5
原文节选
第九条（节选）　市场监督管理部门组织开展商品包装监督检查时，其他政府相关部门应当协同做好监督检查工作。
阶段义务
-/
def check_53a8a738416f_9 : Clause := .duty "市场监督管理部门组织开展商品包装监督检查时" "其他政府相关部门" "协同做好监督检查工作"
theorem rule_53a8a738416f_9 (f : Key → Fact) :
    evaluate check_53a8a738416f_9 f = .opposed ↔ Opposed check_53a8a738416f_9 f :=
  opposed_iff _ _
example : probes check_53a8a738416f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第二十七条（节选）　地下建设工程竣工规划验收前，建设单位应当提请城建档案管理机构对地下建设工程档案进行专项预验收。
阶段义务
-/
def check_4e0a855a74b7_27 : Clause := .duty "地下建设工程竣工规划验收前" "建设单位" "提请城建档案管理机构对地下建设工程档案进行专项预验收"
theorem rule_4e0a855a74b7_27 (f : Key → Fact) :
    evaluate check_4e0a855a74b7_27 f = .opposed ↔ Opposed check_4e0a855a74b7_27 f :=
  opposed_iff _ _
example : probes check_4e0a855a74b7_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第二十八条（节选）　地下空间的房地产权利人在办理房地产登记前，应当委托有关机构开展地下空间地籍调查和房屋权属调查。
阶段义务
-/
def check_4e0a855a74b7_28 : Clause := .duty "地下空间的房地产权利人在办理房地产登记前" "" "委托有关机构开展地下空间地籍调查和房屋权属调查"
theorem rule_4e0a855a74b7_28 (f : Key → Fact) :
    evaluate check_4e0a855a74b7_28 f = .opposed ↔ Opposed check_4e0a855a74b7_28 f :=
  opposed_iff _ _
example : probes check_4e0a855a74b7_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第三十二条（节选）　地方金融管理部门收到地方金融组织的报告后，应当立即开展风险研判、评估。
阶段义务
-/
def check_973b23b2ff80_32 : Clause := .duty "地方金融管理部门收到地方金融组织的报告后" "" "立即开展风险研判、评估"
theorem rule_973b23b2ff80_32 (f : Key → Fact) :
    evaluate check_973b23b2ff80_32 f = .opposed ↔ Opposed check_973b23b2ff80_32 f :=
  opposed_iff _ _
example : probes check_973b23b2ff80_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第二十七条（节选）　深基坑工程施工结束后，建设单位应当将地面沉降影响监测资料汇交至市规划资源行政管理部门。
阶段义务
-/
def check_655bb45f217c_27 : Clause := .duty "深基坑工程施工结束后" "建设单位" "将地面沉降影响监测资料汇交至市规划资源行政管理部门"
theorem rule_655bb45f217c_27 (f : Key → Fact) :
    evaluate check_655bb45f217c_27 f = .opposed ↔ Opposed check_655bb45f217c_27 f :=
  opposed_iff _ _
example : probes check_655bb45f217c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第十九条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_f9563f9fdfd6_19 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_f9563f9fdfd6_19 (f : Key → Fact) :
    evaluate check_f9563f9fdfd6_19 f = .opposed ↔ Opposed check_f9563f9fdfd6_19 f :=
  opposed_iff _ _
example : probes check_f9563f9fdfd6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第三十三条（节选）　规划行政管理部门受理申请后，应当当场作出决定。
阶段义务
-/
def check_f9563f9fdfd6_33 : Clause := .duty "规划行政管理部门受理申请后" "" "当场作出决定"
theorem rule_f9563f9fdfd6_33 (f : Key → Fact) :
    evaluate check_f9563f9fdfd6_33 f = .opposed ↔ Opposed check_f9563f9fdfd6_33 f :=
  opposed_iff _ _
example : probes check_f9563f9fdfd6_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第十四条（节选）　确定更新区域时，应当优先考虑居住环境差、市政基础设施和公共服务设施薄弱、存在重大安全隐患、历史风貌整体提升需求强烈以及现有土地用途、建筑物使用功能、产业结构不适应经济社会发展等区域。
阶段义务
-/
def check_6b4826a0ef79_14 : Clause := .duty "确定更新区域时" "" "优先考虑居住环境差、市政基础设施和公共服务设施薄弱、存在重大安全隐患、历史风貌整体提升需求强烈以及现有土地用途、建筑物使用功能、产业结构不适应经济社会发展等区域"
theorem rule_6b4826a0ef79_14 (f : Key → Fact) :
    evaluate check_6b4826a0ef79_14 f = .opposed ↔ Opposed check_6b4826a0ef79_14 f :=
  opposed_iff _ _
example : probes check_6b4826a0ef79_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第五条（节选）　审批部门在审批控制性详细规划时，应当征求市建设行政管理部门的意见。
阶段义务
-/
def check_228b198d9dc6_5 : Clause := .duty "审批部门在审批控制性详细规划时" "" "征求市建设行政管理部门的意见"
theorem rule_228b198d9dc6_5 (f : Key → Fact) :
    evaluate check_228b198d9dc6_5 f = .opposed ↔ Opposed check_228b198d9dc6_5 f :=
  opposed_iff _ _
example : probes check_228b198d9dc6_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第九条（节选）　新建、改建、扩建快速路、主干路、次干路时，建设单位应当按照有关规定同步建设监控城市道路运行和安全状况的信息管理设施（以下简称城市道路信息管理设施）。
阶段义务
-/
def check_228b198d9dc6_9 : Clause := .duty "新建、改建、扩建快速路、主干路、次干路时" "建设单位" "按照有关规定同步建设监控城市道路运行和安全状况的信息管理设施（以下简称城市道路信息管理设施）"
theorem rule_228b198d9dc6_9 (f : Key → Fact) :
    evaluate check_228b198d9dc6_9 f = .opposed ↔ Opposed check_228b198d9dc6_9 f :=
  opposed_iff _ _
example : probes check_228b198d9dc6_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第十条（节选）　新建快速路、主干路、次干路时，建设单位应当在城市道路交叉口设置管线过路预埋管道。
阶段义务
-/
def check_228b198d9dc6_10 : Clause := .duty "新建快速路、主干路、次干路时" "建设单位" "在城市道路交叉口设置管线过路预埋管道"
theorem rule_228b198d9dc6_10 (f : Key → Fact) :
    evaluate check_228b198d9dc6_10 f = .opposed ↔ Opposed check_228b198d9dc6_10 f :=
  opposed_iff _ _
example : probes check_228b198d9dc6_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第十二条（节选）　城市道路建设工程施工前，市市管处或者区、县市政工程管理部门应当会同公安交通管理部门共同制定疏导交通的措施。
阶段义务
-/
def check_228b198d9dc6_12 : Clause := .duty "城市道路建设工程施工前" "市市管处或者区、县市政工程管理部门" "会同公安交通管理部门共同制定疏导交通的措施"
theorem rule_228b198d9dc6_12 (f : Key → Fact) :
    evaluate check_228b198d9dc6_12 f = .opposed ↔ Opposed check_228b198d9dc6_12 f :=
  opposed_iff _ _
example : probes check_228b198d9dc6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第十七条（节选）　城市道路遭受损坏影响交通和安全时，市市管处和区、县市政工程管理部门应当及时组织维修。
阶段义务
-/
def check_228b198d9dc6_17 : Clause := .duty "城市道路遭受损坏影响交通和安全时" "市市管处和区、县市政工程管理部门" "及时组织维修"
theorem rule_228b198d9dc6_17 (f : Key → Fact) :
    evaluate check_228b198d9dc6_17 f = .opposed ↔ Opposed check_228b198d9dc6_17 f :=
  opposed_iff _ _
example : probes check_228b198d9dc6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第二十八条（节选）　设置单位自行废除或者迁移设施时，应当及时恢复城市道路原状。
阶段义务
-/
def check_228b198d9dc6_28 : Clause := .duty "设置单位自行废除或者迁移设施时" "" "及时恢复城市道路原状"
theorem rule_228b198d9dc6_28 (f : Key → Fact) :
    evaluate check_228b198d9dc6_28 f = .opposed ↔ Opposed check_228b198d9dc6_28 f :=
  opposed_iff _ _
example : probes check_228b198d9dc6_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第三十六条（节选）　城市道路发生事故或者紧急情况时，市建设行政管理部门或者区、县市政工程管理部门应当按照应急预案组织实施应急处置和救援。
阶段义务
-/
def check_228b198d9dc6_36 : Clause := .duty "城市道路发生事故或者紧急情况时" "市建设行政管理部门或者区、县市政工程管理部门" "按照应急预案组织实施应急处置和救援"
theorem rule_228b198d9dc6_36 (f : Key → Fact) :
    evaluate check_228b198d9dc6_36 f = .opposed ↔ Opposed check_228b198d9dc6_36 f :=
  opposed_iff _ _
example : probes check_228b198d9dc6_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第三十八条（节选）　市规划管理部门审核调整前，应当征求市公安交通管理部门的意见。
阶段义务
-/
def check_228b198d9dc6_38 : Clause := .duty "市规划管理部门审核调整前" "" "征求市公安交通管理部门的意见"
theorem rule_228b198d9dc6_38 (f : Key → Fact) :
    evaluate check_228b198d9dc6_38 f = .opposed ↔ Opposed check_228b198d9dc6_38 f :=
  opposed_iff _ _
example : probes check_228b198d9dc6_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第二十九条（节选）　出现重污染天气时，市人民政府应当及时启动应急预案。
阶段义务
-/
def check_8cf39f0bccc5_29 : Clause := .duty "出现重污染天气时" "市人民政府" "及时启动应急预案"
theorem rule_8cf39f0bccc5_29 (f : Key → Fact) :
    evaluate check_8cf39f0bccc5_29 f = .opposed ↔ Opposed check_8cf39f0bccc5_29 f :=
  opposed_iff _ _
example : probes check_8cf39f0bccc5_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第三十四条（节选）　各级人民政府在规划和建设基础设施、开展城市更新、推进新城等重点区域建设时，应当按照相关规定配建保护妇女隐私、满足妇女需要的公共厕所和母婴室等公共设施。
阶段义务
-/
def check_60170d42a2fb_34 : Clause := .duty "各级人民政府在规划和建设基础设施、开展城市更新、推进新城等重点区域建设时" "" "按照相关规定配建保护妇女隐私、满足妇女需要的公共厕所和母婴室等公共设施"
theorem rule_60170d42a2fb_34 (f : Key → Fact) :
    evaluate check_60170d42a2fb_34 f = .opposed ↔ Opposed check_60170d42a2fb_34 f :=
  opposed_iff _ _
example : probes check_60170d42a2fb_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第四十二条（节选）　用人单位在录（聘）用女职工时，应当依法与其签订劳动（聘用）合同或者服务协议。
阶段义务
-/
def check_60170d42a2fb_42 : Clause := .duty "用人单位在录（聘）用女职工时" "" "依法与其签订劳动（聘用）合同或者服务协议"
theorem rule_60170d42a2fb_42 (f : Key → Fact) :
    evaluate check_60170d42a2fb_42 f = .opposed ↔ Opposed check_60170d42a2fb_42 f :=
  opposed_iff _ _
example : probes check_60170d42a2fb_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第五十六条（节选）　少数民族代表执行代表职务时，有关部门应当在语言文字、生活习惯等方面给予必要的帮助和照顾。
阶段义务
-/
def check_862463fa6200_56 : Clause := .duty "少数民族代表执行代表职务时" "有关部门" "在语言文字、生活习惯等方面给予必要的帮助和照顾"
theorem rule_862463fa6200_56 (f : Key → Fact) :
    evaluate check_862463fa6200_56 f = .opposed ↔ Opposed check_862463fa6200_56 f :=
  opposed_iff _ _
example : probes check_862463fa6200_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第十九条（节选）　租赁合同终止时，承租人应当将房屋退还出租房屋的归侨、侨眷。
阶段义务
-/
def check_ddbce27c6e02_19 : Clause := .duty "租赁合同终止时" "承租人" "将房屋退还出租房屋的归侨、侨眷"
theorem rule_ddbce27c6e02_19 (f : Key → Fact) :
    evaluate check_ddbce27c6e02_19 f = .opposed ↔ Opposed check_ddbce27c6e02_19 f :=
  opposed_iff _ _
example : probes check_ddbce27c6e02_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第三十条（节选）　市应急联动中心接警后，应当立即予以核实。
阶段义务
-/
def check_65cd11a7a5ee_30 : Clause := .duty "市应急联动中心接警后" "" "立即予以核实"
theorem rule_65cd11a7a5ee_30 (f : Key → Fact) :
    evaluate check_65cd11a7a5ee_30 f = .opposed ↔ Opposed check_65cd11a7a5ee_30 f :=
  opposed_iff _ _
example : probes check_65cd11a7a5ee_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第十九条（节选）　建设工程竣工验收时，建设单位应当对抗震设防情况一并组织验收。
阶段义务
-/
def check_5883591698f6_19 : Clause := .duty "建设工程竣工验收时" "建设单位" "对抗震设防情况一并组织验收"
theorem rule_5883591698f6_19 (f : Key → Fact) :
    evaluate check_5883591698f6_19 f = .opposed ↔ Opposed check_5883591698f6_19 f :=
  opposed_iff _ _
example : probes check_5883591698f6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第二十一条（节选）　未经市人民政府批准，不得在人民广场和外滩举行集会、游行、示威。
批准或同意等前提
-/
def check_eb353d980f9d_21 : Clause := .ban "未经市人民政府批准" "" "在人民广场和外滩举行集会、游行、示威"
theorem rule_eb353d980f9d_21 (f : Key → Fact) :
    evaluate check_eb353d980f9d_21 f = .opposed ↔ Opposed check_eb353d980f9d_21 f :=
  opposed_iff _ _
example : probes check_eb353d980f9d_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第二十四条（节选）　审计组实施审计或者专项审计调查后，应当提出审计报告。
阶段义务
-/
def check_6bc15019d46f_24 : Clause := .duty "审计组实施审计或者专项审计调查后" "" "提出审计报告"
theorem rule_6bc15019d46f_24 (f : Key → Fact) :
    evaluate check_6bc15019d46f_24 f = .opposed ↔ Opposed check_6bc15019d46f_24 f :=
  opposed_iff _ _
example : probes check_6bc15019d46f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第二十七条（节选）　审计机关在跟踪审计过程中，应当出具阶段性审计报告。
阶段义务
-/
def check_6bc15019d46f_27 : Clause := .duty "审计机关在跟踪审计过程中" "" "出具阶段性审计报告"
theorem rule_6bc15019d46f_27 (f : Key → Fact) :
    evaluate check_6bc15019d46f_27 f = .opposed ↔ Opposed check_6bc15019d46f_27 f :=
  opposed_iff _ _
example : probes check_6bc15019d46f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第二十一条（节选）　街道办事处或者乡镇人民政府、房屋行政管理部门接到报告后，应当及时依法调查处理。
阶段义务
-/
def check_142b5a1330fc_21 : Clause := .duty "街道办事处或者乡镇人民政府、房屋行政管理部门接到报告后" "" "及时依法调查处理"
theorem rule_142b5a1330fc_21 (f : Key → Fact) :
    evaluate check_142b5a1330fc_21 f = .opposed ↔ Opposed check_142b5a1330fc_21 f :=
  opposed_iff _ _
example : probes check_142b5a1330fc_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第二十三条（节选）　企业、事业单位、社会组织起草劳动合同文本时，应当征求本单位工会的意见。
阶段义务
-/
def check_104aa92e6ec7_23 : Clause := .duty "企业、事业单位、社会组织起草劳动合同文本时" "" "征求本单位工会的意见"
theorem rule_104aa92e6ec7_23 (f : Key → Fact) :
    evaluate check_104aa92e6ec7_23 f = .opposed ↔ Opposed check_104aa92e6ec7_23 f :=
  opposed_iff _ _
example : probes check_104aa92e6ec7_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第十条（节选）　本市举办重大活动以及重大节日期间，市绿化市容部门应当会同有关部门以及相关区人民政府制定市容环境卫生服务保障专项方案并组织实施。
阶段义务
-/
def check_99d08ad3a950_10 : Clause := .duty "本市举办重大活动以及重大节日期间" "市绿化市容部门" "会同有关部门以及相关区人民政府制定市容环境卫生服务保障专项方案并组织实施"
theorem rule_99d08ad3a950_10 (f : Key → Fact) :
    evaluate check_99d08ad3a950_10 f = .opposed ↔ Opposed check_99d08ad3a950_10 f :=
  opposed_iff _ _
example : probes check_99d08ad3a950_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第三十七条（节选）　规划资源部门在审核设计方案时，应当征询绿化市容部门的意见。
阶段义务
-/
def check_99d08ad3a950_37 : Clause := .duty "规划资源部门在审核设计方案时" "" "征询绿化市容部门的意见"
theorem rule_99d08ad3a950_37 (f : Key → Fact) :
    evaluate check_99d08ad3a950_37 f = .opposed ↔ Opposed check_99d08ad3a950_37 f :=
  opposed_iff _ _
example : probes check_99d08ad3a950_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第十九条（节选）　规划资源行政管理部门在组织编制居民住宅区所在区域的控制性详细规划时，应当按照国家和本市有关规定征求同级体育行政管理部门的意见。
阶段义务
-/
def check_35b03af98b37_19 : Clause := .duty "规划资源行政管理部门在组织编制居民住宅区所在区域的控制性详细规划时" "" "按照国家和本市有关规定征求同级体育行政管理部门的意见"
theorem rule_35b03af98b37_19 (f : Key → Fact) :
    evaluate check_35b03af98b37_19 f = .opposed ↔ Opposed check_35b03af98b37_19 f :=
  opposed_iff _ _
example : probes check_35b03af98b37_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市市级预算审查监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511
原文节选
第五条（节选）　市人民代表大会常务委员会（以下简称市人大常委会）对预算执行情况进行监督时，市人民政府及有关预算部门、单位应当如实报告情况和提供必要的材料。
阶段义务
-/
def check_ac82bcee2ac5_5 : Clause := .duty "市人民代表大会常务委员会（以下简称市人大常委会）对预算执行情况进行监督时" "市人民政府及有关预算部门、单位" "如实报告情况和提供必要的材料"
theorem rule_ac82bcee2ac5_5 (f : Key → Fact) :
    evaluate check_ac82bcee2ac5_5 f = .opposed ↔ Opposed check_ac82bcee2ac5_5 f :=
  opposed_iff _ _
example : probes check_ac82bcee2ac5_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第三十条（节选）　国家和本市规定的危险性较大的分部工程、分项工程施工时，项目负责人、专职安全管理人员应当进行现场监督。
阶段义务
-/
def check_d7062fcb715b_30 : Clause := .duty "国家和本市规定的危险性较大的分部工程、分项工程施工时" "项目负责人、专职安全管理人员" "进行现场监督"
theorem rule_d7062fcb715b_30 (f : Key → Fact) :
    evaluate check_d7062fcb715b_30 f = .opposed ↔ Opposed check_d7062fcb715b_30 f :=
  opposed_iff _ _
example : probes check_d7062fcb715b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第三十九条（节选）　事故现场处置完毕后，施工单位应当制定并落实整改和防范措施。
阶段义务
-/
def check_d7062fcb715b_39 : Clause := .duty "事故现场处置完毕后" "施工单位" "制定并落实整改和防范措施"
theorem rule_d7062fcb715b_39 (f : Key → Fact) :
    evaluate check_d7062fcb715b_39 f = .opposed ↔ Opposed check_d7062fcb715b_39 f :=
  opposed_iff _ _
example : probes check_d7062fcb715b_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第五十六条（节选）　在审批施工许可时，建设行政管理部门和其他有关部门应当对开工前需要落实的建设工程质量和安全控制措施进行现场检查。
阶段义务
-/
def check_d7062fcb715b_56 : Clause := .duty "在审批施工许可时" "建设行政管理部门和其他有关部门" "对开工前需要落实的建设工程质量和安全控制措施进行现场检查"
theorem rule_d7062fcb715b_56 (f : Key → Fact) :
    evaluate check_d7062fcb715b_56 f = .opposed ↔ Opposed check_d7062fcb715b_56 f :=
  opposed_iff _ _
example : probes check_d7062fcb715b_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第四十三条（节选）　收缴罚款时，应当出具市财政局统一印制的罚没款收据。
阶段义务
-/
def check_881baf7c18cf_43 : Clause := .duty "收缴罚款时" "" "出具市财政局统一印制的罚没款收据"
theorem rule_881baf7c18cf_43 (f : Key → Fact) :
    evaluate check_881baf7c18cf_43 f = .opposed ↔ Opposed check_881baf7c18cf_43 f :=
  opposed_iff _ _
example : probes check_881baf7c18cf_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第二十四条（节选）　志愿服务组织安排志愿者从事有安全风险的志愿服务活动时，应当为志愿者办理必要的人身保险。
阶段义务
-/
def check_bfa4b7a34e12_24 : Clause := .duty "志愿服务组织安排志愿者从事有安全风险的志愿服务活动时" "" "为志愿者办理必要的人身保险"
theorem rule_bfa4b7a34e12_24 (f : Key → Fact) :
    evaluate check_bfa4b7a34e12_24 f = .opposed ↔ Opposed check_bfa4b7a34e12_24 f :=
  opposed_iff _ _
example : probes check_bfa4b7a34e12_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第二十条（节选）　院前急救人员根据调度指令到达现场后，应当根据患者病情采取相应的急救措施。
阶段义务
-/
def check_28c4a859cadc_20 : Clause := .duty "院前急救人员根据调度指令到达现场后" "" "根据患者病情采取相应的急救措施"
theorem rule_28c4a859cadc_20 (f : Key → Fact) :
    evaluate check_28c4a859cadc_20 f = .opposed ↔ Opposed check_28c4a859cadc_20 f :=
  opposed_iff _ _
example : probes check_28c4a859cadc_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第三十一条（节选）　未经卫生健康行政部门批准，不得关、停急诊科室。
批准或同意等前提
-/
def check_28c4a859cadc_31 : Clause := .ban "未经卫生健康行政部门批准" "" "关、停急诊科室"
theorem rule_28c4a859cadc_31 (f : Key → Fact) :
    evaluate check_28c4a859cadc_31 f = .opposed ↔ Opposed check_28c4a859cadc_31 f :=
  opposed_iff _ _
example : probes check_28c4a859cadc_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第十二条（节选）　违法建筑强制拆除后，拆违实施部门应当和街道办事处或者镇人民政府对当事人做好相关工作。
阶段义务
-/
def check_074fa8033073_12 : Clause := .duty "违法建筑强制拆除后" "拆违实施部门" "和街道办事处或者镇人民政府对当事人做好相关工作"
theorem rule_074fa8033073_12 (f : Key → Fact) :
    evaluate check_074fa8033073_12 f = .opposed ↔ Opposed check_074fa8033073_12 f :=
  opposed_iff _ _
example : probes check_074fa8033073_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第四十一条（节选）　施工期间，应当采取临时排水措施。
阶段义务
-/
def check_efc9d9465cf8_41 : Clause := .duty "施工期间" "" "采取临时排水措施"
theorem rule_efc9d9465cf8_41 (f : Key → Fact) :
    evaluate check_efc9d9465cf8_41 f = .opposed ↔ Opposed check_efc9d9465cf8_41 f :=
  opposed_iff _ _
example : probes check_efc9d9465cf8_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第十六条（节选）　市规划资源、水务（海洋）等部门和区人民政府在组织编制有关国土空间规划时，应当统筹保障上海国际航运中心建设用地和水域等资源需求。
阶段义务
-/
def check_508530a13f21_16 : Clause := .duty "市规划资源、水务（海洋）等部门和区人民政府在组织编制有关国土空间规划时" "" "统筹保障上海国际航运中心建设用地和水域等资源需求"
theorem rule_508530a13f21_16 (f : Key → Fact) :
    evaluate check_508530a13f21_16 f = .opposed ↔ Opposed check_508530a13f21_16 f :=
  opposed_iff _ _
example : probes check_508530a13f21_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第十七条（节选）　演出队、时装表演队和演出人员在营业性文化娱乐场所演出时，应当携带《演出许可证》。
阶段义务
-/
def check_108575d75441_17 : Clause := .duty "演出队、时装表演队和演出人员在营业性文化娱乐场所演出时" "" "携带《演出许可证》"
theorem rule_108575d75441_17 (f : Key → Fact) :
    evaluate check_108575d75441_17 f = .opposed ↔ Opposed check_108575d75441_17 f :=
  opposed_iff _ _
example : probes check_108575d75441_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市新建住宅交付使用许可规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786d36d81ab1
原文节选
第四条（节选）　新建住宅建设工程竣工并经有关部门验收合格后，住宅建设单位应当向区房屋行政管理部门申请新建住宅交付使用许可。
阶段义务
-/
def check_9f837567d3ad_4 : Clause := .duty "新建住宅建设工程竣工并经有关部门验收合格后" "住宅建设单位" "向区房屋行政管理部门申请新建住宅交付使用许可"
theorem rule_9f837567d3ad_4 (f : Key → Fact) :
    evaluate check_9f837567d3ad_4 f = .opposed ↔ Opposed check_9f837567d3ad_4 f :=
  opposed_iff _ _
example : probes check_9f837567d3ad_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第十条（节选）　本市编制和调整土地利用总体规划、城乡规划和海洋功能区规划时，应当充分考虑相关旅游项目、设施的空间布局、建设用地以及用海和海岸线占用需求。
阶段义务
-/
def check_e522a675232f_10 : Clause := .duty "本市编制和调整土地利用总体规划、城乡规划和海洋功能区规划时" "" "充分考虑相关旅游项目、设施的空间布局、建设用地以及用海和海岸线占用需求"
theorem rule_e522a675232f_10 (f : Key → Fact) :
    evaluate check_e522a675232f_10 f = .opposed ↔ Opposed check_e522a675232f_10 f :=
  opposed_iff _ _
example : probes check_e522a675232f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第二十一条（节选）　有关组织机构在协调安排年度展览计划时，应当优先考虑规模大、国际化程度高、对旅游业促进作用明显的展览项目。
阶段义务
-/
def check_e522a675232f_21 : Clause := .duty "有关组织机构在协调安排年度展览计划时" "" "优先考虑规模大、国际化程度高、对旅游业促进作用明显的展览项目"
theorem rule_e522a675232f_21 (f : Key → Fact) :
    evaluate check_e522a675232f_21 f = .opposed ↔ Opposed check_e522a675232f_21 f :=
  opposed_iff _ _
example : probes check_e522a675232f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第二十五条（节选）　城市道路、商业区各种路口、出入口和人行横道处有高差时，应当设置缘石坡道。
阶段义务
-/
def check_8ffd735b1987_25 : Clause := .duty "城市道路、商业区各种路口、出入口和人行横道处有高差时" "" "设置缘石坡道"
theorem rule_8ffd735b1987_25 (f : Key → Fact) :
    evaluate check_8ffd735b1987_25 f = .opposed ↔ Opposed check_8ffd735b1987_25 f :=
  opposed_iff _ _
example : probes check_8ffd735b1987_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第三十七条（节选）　各级人民政府及其有关部门发布涉及自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件信息时，应当同步采取语音、文字、手语等无障碍方式。
阶段义务
-/
def check_8ffd735b1987_37 : Clause := .duty "各级人民政府及其有关部门发布涉及自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件信息时" "" "同步采取语音、文字、手语等无障碍方式"
theorem rule_8ffd735b1987_37 (f : Key → Fact) :
    evaluate check_8ffd735b1987_37 f = .opposed ↔ Opposed check_8ffd735b1987_37 f :=
  opposed_iff _ _
example : probes check_8ffd735b1987_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第六十九条（节选）　有关部门接到意见、建议和投诉举报后，应当及时核实处理并予以答复。
阶段义务
-/
def check_8ffd735b1987_69 : Clause := .duty "有关部门接到意见、建议和投诉举报后" "" "及时核实处理并予以答复"
theorem rule_8ffd735b1987_69 (f : Key → Fact) :
    evaluate check_8ffd735b1987_69 f = .opposed ↔ Opposed check_8ffd735b1987_69 f :=
  opposed_iff _ _
example : probes check_8ffd735b1987_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第十九条（节选）　进口博览会场馆周边停车场（库）在进口博览会举办期间，应当按照交通部门要求向公众开放。
阶段义务
-/
def check_ef47906d77e0_19 : Clause := .duty "进口博览会场馆周边停车场（库）在进口博览会举办期间" "" "按照交通部门要求向公众开放"
theorem rule_ef47906d77e0_19 (f : Key → Fact) :
    evaluate check_ef47906d77e0_19 f = .opposed ↔ Opposed check_ef47906d77e0_19 f :=
  opposed_iff _ _
example : probes check_ef47906d77e0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第二十八条（节选）　公墓和骨灰堂出售墓穴、骨灰存放格位时，应当与购买者签订购销合同。
阶段义务
-/
def check_39929d89fc2b_28 : Clause := .duty "公墓和骨灰堂出售墓穴、骨灰存放格位时" "" "与购买者签订购销合同"
theorem rule_39929d89fc2b_28 (f : Key → Fact) :
    evaluate check_39929d89fc2b_28 f = .opposed ↔ Opposed check_39929d89fc2b_28 f :=
  opposed_iff _ _
example : probes check_39929d89fc2b_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第二十四条（节选）　婚姻登记机关在办理结婚登记时，应当查验《婚前医学检查证明》或者《母婴保健医学技术鉴定证明》。
阶段义务
-/
def check_014077948906_24 : Clause := .duty "婚姻登记机关在办理结婚登记时" "" "查验《婚前医学检查证明》或者《母婴保健医学技术鉴定证明》"
theorem rule_014077948906_24 (f : Key → Fact) :
    evaluate check_014077948906_24 f = .opposed ↔ Opposed check_014077948906_24 f :=
  opposed_iff _ _
example : probes check_014077948906_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第四十六条（节选）　市母婴保健医学技术鉴定委员会在作出鉴定结论后，应当出具《母婴保健医学技术鉴定证明》。
阶段义务
-/
def check_014077948906_46 : Clause := .duty "市母婴保健医学技术鉴定委员会在作出鉴定结论后" "" "出具《母婴保健医学技术鉴定证明》"
theorem rule_014077948906_46 (f : Key → Fact) :
    evaluate check_014077948906_46 f = .opposed ↔ Opposed check_014077948906_46 f :=
  opposed_iff _ _
example : probes check_014077948906_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第六条（节选）　在编制、修订机场总体规划时，机场管理机构应当征求市建设交通、交通港口行政管理部门的意见。
阶段义务
-/
def check_a263785f8cf4_6 : Clause := .duty "在编制、修订机场总体规划时" "机场管理机构" "征求市建设交通、交通港口行政管理部门的意见"
theorem rule_a263785f8cf4_6 (f : Key → Fact) :
    evaluate check_a263785f8cf4_6 f = .opposed ↔ Opposed check_a263785f8cf4_6 f :=
  opposed_iff _ _
example : probes check_a263785f8cf4_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第五十四条（节选）　机场管理机构执法人员在进行调查、检查时，应当向当事人出示执法身份证件。
阶段义务
-/
def check_a263785f8cf4_54 : Clause := .duty "机场管理机构执法人员在进行调查、检查时" "" "向当事人出示执法身份证件"
theorem rule_a263785f8cf4_54 (f : Key → Fact) :
    evaluate check_a263785f8cf4_54 f = .opposed ↔ Opposed check_a263785f8cf4_54 f :=
  opposed_iff _ _
example : probes check_a263785f8cf4_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第二十四条（节选）　有关部门接到灾害、灾害性事故的报告或者报警后，应当立即报告本级人民政府并按照应急预案实施救援。
阶段义务
-/
def check_aca421d320bd_24 : Clause := .duty "有关部门接到灾害、灾害性事故的报告或者报警后" "" "立即报告本级人民政府并按照应急预案实施救援"
theorem rule_aca421d320bd_24 (f : Key → Fact) :
    evaluate check_aca421d320bd_24 f = .opposed ↔ Opposed check_aca421d320bd_24 f :=
  opposed_iff _ _
example : probes check_aca421d320bd_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第十三条（节选）　气象主管机构和水务（海洋）、生态环境、农业农村以及民航等行业主管部门设置气象设施时，相关组织和个人应当予以配合。
阶段义务
-/
def check_3d1bc764b829_13 : Clause := .duty "气象主管机构和水务（海洋）、生态环境、农业农村以及民航等行业主管部门设置气象设施时" "相关组织和个人" "予以配合"
theorem rule_3d1bc764b829_13 (f : Key → Fact) :
    evaluate check_3d1bc764b829_13 f = .opposed ↔ Opposed check_3d1bc764b829_13 f :=
  opposed_iff _ _
example : probes check_3d1bc764b829_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第二十五条（节选）　船舶、设施、航空器及人员在水上遇险后，应当采取一切有效措施进行自救。
阶段义务
-/
def check_c2f81e80b2e6_25 : Clause := .duty "船舶、设施、航空器及人员在水上遇险后" "" "采取一切有效措施进行自救"
theorem rule_c2f81e80b2e6_25 (f : Key → Fact) :
    evaluate check_c2f81e80b2e6_25 f = .opposed ↔ Opposed check_c2f81e80b2e6_25 f :=
  opposed_iff _ _
example : probes check_c2f81e80b2e6_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第三十一条（节选）　未经搜救中心或者搜救分中心同意，参加搜救的船舶、设施、航空器及人员不得擅自退出水上搜救行动。
批准或同意等前提
-/
def check_c2f81e80b2e6_31 : Clause := .ban "未经搜救中心或者搜救分中心同意" "参加搜救的船舶、设施、航空器及人员" "擅自退出水上搜救行动"
theorem rule_c2f81e80b2e6_31 (f : Key → Fact) :
    evaluate check_c2f81e80b2e6_31 f = .opposed ↔ Opposed check_c2f81e80b2e6_31 f :=
  opposed_iff _ _
example : probes check_c2f81e80b2e6_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第四条（节选）　在工业园区控制性详细规划组织编制时，水务行政管理部门应当进行水资源论证。
阶段义务
-/
def check_fd9a52212196_4 : Clause := .duty "在工业园区控制性详细规划组织编制时" "水务行政管理部门" "进行水资源论证"
theorem rule_fd9a52212196_4 (f : Key → Fact) :
    evaluate check_fd9a52212196_4 f = .opposed ↔ Opposed check_fd9a52212196_4 f :=
  opposed_iff _ _
example : probes check_fd9a52212196_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第七条（节选）　市水务行政管理部门在编制供水专项规划时，应当对自来水深度净化处理提出明确要求。
阶段义务
-/
def check_fd9a52212196_7 : Clause := .duty "市水务行政管理部门在编制供水专项规划时" "" "对自来水深度净化处理提出明确要求"
theorem rule_fd9a52212196_7 (f : Key → Fact) :
    evaluate check_fd9a52212196_7 f = .opposed ↔ Opposed check_fd9a52212196_7 f :=
  opposed_iff _ _
example : probes check_fd9a52212196_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第四十五条（节选）　收缴罚款和没收财物时，应当出具市财政部门统一制发的收据。
阶段义务
-/
def check_8e8be50d9280_45 : Clause := .duty "收缴罚款和没收财物时" "" "出具市财政部门统一制发的收据"
theorem rule_8e8be50d9280_45 (f : Key → Fact) :
    evaluate check_8e8be50d9280_45 f = .opposed ↔ Opposed check_8e8be50d9280_45 f :=
  opposed_iff _ _
example : probes check_8e8be50d9280_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第十三条（节选）　河道行政主管部门提出通航河道蓝线方案前，应当征求航道行政管理部门的意见。
阶段义务
-/
def check_b15b03ef2e8b_13 : Clause := .duty "河道行政主管部门提出通航河道蓝线方案前" "" "征求航道行政管理部门的意见"
theorem rule_b15b03ef2e8b_13 (f : Key → Fact) :
    evaluate check_b15b03ef2e8b_13 f = .opposed ↔ Opposed check_b15b03ef2e8b_13 f :=
  opposed_iff _ _
example : probes check_b15b03ef2e8b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第三十一条（节选）　水闸运行、通航、纳潮、排涝、引清调水时，应当保障防汛安全及区域内船舶的通航安全。
阶段义务
-/
def check_b15b03ef2e8b_31 : Clause := .duty "水闸运行、通航、纳潮、排涝、引清调水时" "" "保障防汛安全及区域内船舶的通航安全"
theorem rule_b15b03ef2e8b_31 (f : Key → Fact) :
    evaluate check_b15b03ef2e8b_31 f = .opposed ↔ Opposed check_b15b03ef2e8b_31 f :=
  opposed_iff _ _
example : probes check_b15b03ef2e8b_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第四十八条（节选）　本市国家机关制定关于消费者权益的地方性法规、政府规章、政策和地方标准时，应当听取消费者、消保委以及相关消费者组织等的意见。
阶段义务
-/
def check_f4f5dee5a30b_48 : Clause := .duty "本市国家机关制定关于消费者权益的地方性法规、政府规章、政策和地方标准时" "" "听取消费者、消保委以及相关消费者组织等的意见"
theorem rule_f4f5dee5a30b_48 (f : Key → Fact) :
    evaluate check_f4f5dee5a30b_48 f = .opposed ↔ Opposed check_f4f5dee5a30b_48 f :=
  opposed_iff _ _
example : probes check_f4f5dee5a30b_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第三十二条（节选）　公众聚集场所在投入使用或者营业前，建设单位或者使用单位应当向所在地消防救援机构申请消防安全检查。
阶段义务
-/
def check_7fa2c991aff9_32 : Clause := .duty "公众聚集场所在投入使用或者营业前" "建设单位或者使用单位" "向所在地消防救援机构申请消防安全检查"
theorem rule_7fa2c991aff9_32 (f : Key → Fact) :
    evaluate check_7fa2c991aff9_32 f = .opposed ↔ Opposed check_7fa2c991aff9_32 f :=
  opposed_iff _ _
example : probes check_7fa2c991aff9_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第四十九条（节选）　未经采取临时查封措施的消防救援机构同意，不得拆封或者使用被查封的场所、部位。
批准或同意等前提
-/
def check_7fa2c991aff9_49 : Clause := .ban "未经采取临时查封措施的消防救援机构同意" "" "拆封或者使用被查封的场所、部位"
theorem rule_7fa2c991aff9_49 (f : Key → Fact) :
    evaluate check_7fa2c991aff9_49 f = .opposed ↔ Opposed check_7fa2c991aff9_49 f :=
  opposed_iff _ _
example : probes check_7fa2c991aff9_49 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第五十二条（节选）　未经市消防救援机构同意，不得撤销专职消防队。
批准或同意等前提
-/
def check_7fa2c991aff9_52 : Clause := .ban "未经市消防救援机构同意" "" "撤销专职消防队"
theorem rule_7fa2c991aff9_52 (f : Key → Fact) :
    evaluate check_7fa2c991aff9_52 f = .opposed ↔ Opposed check_7fa2c991aff9_52 f :=
  opposed_iff _ _
example : probes check_7fa2c991aff9_52 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第十五条（节选）　采供血机构和医疗机构对献血的公民进行献血健康检查时，必须核对公民的有效身份证件。
阶段义务
-/
def check_467b73f31d73_15 : Clause := .duty "采供血机构和医疗机构对献血的公民进行献血健康检查时" "" "核对公民的有效身份证件"
theorem rule_467b73f31d73_15 (f : Key → Fact) :
    evaluate check_467b73f31d73_15 f = .opposed ↔ Opposed check_467b73f31d73_15 f :=
  opposed_iff _ _
example : probes check_467b73f31d73_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第三十六条（节选）　收缴罚款和没收财物时，应当出具市财政部门统一制发的专用票据。
阶段义务
-/
def check_467b73f31d73_36 : Clause := .duty "收缴罚款和没收财物时" "" "出具市财政部门统一制发的专用票据"
theorem rule_467b73f31d73_36 (f : Key → Fact) :
    evaluate check_467b73f31d73_36 f = .opposed ↔ Opposed check_467b73f31d73_36 f :=
  opposed_iff _ _
example : probes check_467b73f31d73_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第十七条（节选）　本市发展改革、规划资源和其他有关行政管理部门编制土地利用、区域开发建设等规划以及进行城市布局、产业结构调整时，应当符合环境功能区划的要求。
阶段义务
-/
def check_5065a928fc91_17 : Clause := .duty "本市发展改革、规划资源和其他有关行政管理部门编制土地利用、区域开发建设等规划以及进行城市布局、产业结构调整时" "" "符合环境功能区划的要求"
theorem rule_5065a928fc91_17 (f : Key → Fact) :
    evaluate check_5065a928fc91_17 f = .opposed ↔ Opposed check_5065a928fc91_17 f :=
  opposed_iff _ _
example : probes check_5065a928fc91_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第三十五条（节选）　市和区生态环境部门在审查规划环境影响评价时，应当综合考虑区域生态承载能力、行业排污总量等因素。
阶段义务
-/
def check_5065a928fc91_35 : Clause := .duty "市和区生态环境部门在审查规划环境影响评价时" "" "综合考虑区域生态承载能力、行业排污总量等因素"
theorem rule_5065a928fc91_35 (f : Key → Fact) :
    evaluate check_5065a928fc91_35 f = .opposed ↔ Opposed check_5065a928fc91_35 f :=
  opposed_iff _ _
example : probes check_5065a928fc91_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第五十四条（节选）　船舶在上海港口水域航行、作业、靠泊时，应当符合本市船舶排放相关要求。
阶段义务
-/
def check_5065a928fc91_54 : Clause := .duty "船舶在上海港口水域航行、作业、靠泊时" "" "符合本市船舶排放相关要求"
theorem rule_5065a928fc91_54 (f : Key → Fact) :
    evaluate check_5065a928fc91_54 f = .opposed ↔ Opposed check_5065a928fc91_54 f :=
  opposed_iff _ _
example : probes check_5065a928fc91_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第十七条（节选）　未经本人书面授权，不得查询信息主体非公开的社会信用信息。
批准或同意等前提
-/
def check_a75a1106ebe2_17 : Clause := .ban "未经本人书面授权" "" "查询信息主体非公开的社会信用信息"
theorem rule_a75a1106ebe2_17 (f : Key → Fact) :
    evaluate check_a75a1106ebe2_17 f = .opposed ↔ Opposed check_a75a1106ebe2_17 f :=
  opposed_iff _ _
example : probes check_a75a1106ebe2_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第二十八条（节选）　主要农作物品种和主要林木品种在推广前，应当依照国家有关规定通过品种审定。
阶段义务
-/
def check_9e25e61ea8fc_28 : Clause := .duty "主要农作物品种和主要林木品种在推广前" "" "依照国家有关规定通过品种审定"
theorem rule_9e25e61ea8fc_28 (f : Key → Fact) :
    evaluate check_9e25e61ea8fc_28 f = .opposed ↔ Opposed check_9e25e61ea8fc_28 f :=
  opposed_iff _ _
example : probes check_9e25e61ea8fc_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第三十条（节选）　列入国家非主要农作物登记目录的品种在推广前，应当依照国家规定进行登记。
阶段义务
-/
def check_9e25e61ea8fc_30 : Clause := .duty "列入国家非主要农作物登记目录的品种在推广前" "" "依照国家规定进行登记"
theorem rule_9e25e61ea8fc_30 (f : Key → Fact) :
    evaluate check_9e25e61ea8fc_30 f = .opposed ↔ Opposed check_9e25e61ea8fc_30 f :=
  opposed_iff _ _
example : probes check_9e25e61ea8fc_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第二十一条（节选）　在发生自然灾害、事故灾难、公共卫生事件和社会安全事件等可能影响公众心理健康的突发事件时，市卫生计生部门应当及时组织精神卫生服务机构以及社会组织、志愿者为有需求的公众提供心理援助。
阶段义务
-/
def check_fa1fa3a5574d_21 : Clause := .duty "在发生自然灾害、事故灾难、公共卫生事件和社会安全事件等可能影响公众心理健康的突发事件时" "市卫生计生部门" "及时组织精神卫生服务机构以及社会组织、志愿者为有需求的公众提供心理援助"
theorem rule_fa1fa3a5574d_21 (f : Key → Fact) :
    evaluate check_fa1fa3a5574d_21 f = .opposed ↔ Opposed check_fa1fa3a5574d_21 f :=
  opposed_iff _ _
example : probes check_fa1fa3a5574d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第三十三条（节选）　规划资源、生态环境、文化旅游等部门在组织编制国土空间规划以及环境保护、文化旅游发展等专项规划时，应当体现红色资源保护利用的要求。
阶段义务
-/
def check_37432314a98e_33 : Clause := .duty "规划资源、生态环境、文化旅游等部门在组织编制国土空间规划以及环境保护、文化旅游发展等专项规划时" "" "体现红色资源保护利用的要求"
theorem rule_37432314a98e_33 (f : Key → Fact) :
    evaluate check_37432314a98e_33 f = .opposed ↔ Opposed check_37432314a98e_33 f :=
  opposed_iff _ _
example : probes check_37432314a98e_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第十一条（节选）　规划管理部门在编制控制性详细规划时，应当会同同级绿化管理部门在公园绿地周边划定一定范围的控制区。
阶段义务
-/
def check_56ed3d6c96c9_11 : Clause := .duty "规划管理部门在编制控制性详细规划时" "" "会同同级绿化管理部门在公园绿地周边划定一定范围的控制区"
theorem rule_56ed3d6c96c9_11 (f : Key → Fact) :
    evaluate check_56ed3d6c96c9_11 f = .opposed ↔ Opposed check_56ed3d6c96c9_11 f :=
  opposed_iff _ _
example : probes check_56ed3d6c96c9_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第十六条（节选）　新建、扩建道路时，应当种植行道树。
阶段义务
-/
def check_56ed3d6c96c9_16 : Clause := .duty "新建、扩建道路时" "" "种植行道树"
theorem rule_56ed3d6c96c9_16 (f : Key → Fact) :
    evaluate check_56ed3d6c96c9_16 f = .opposed ↔ Opposed check_56ed3d6c96c9_16 f :=
  opposed_iff _ _
example : probes check_56ed3d6c96c9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第二十条（节选）　绿化工程开工前，建设单位应当向建设工程管理机构申请领取建设工程施工许可证。
阶段义务
-/
def check_56ed3d6c96c9_20 : Clause := .duty "绿化工程开工前" "建设单位" "向建设工程管理机构申请领取建设工程施工许可证"
theorem rule_56ed3d6c96c9_20 (f : Key → Fact) :
    evaluate check_56ed3d6c96c9_20 f = .opposed ↔ Opposed check_56ed3d6c96c9_20 f :=
  opposed_iff _ _
example : probes check_56ed3d6c96c9_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第二十八条（节选）　既有公共建筑改建、扩建、装饰装修以及住宅小区综合改造时，应当因地制宜采取建筑绿色改造的技术措施。
阶段义务
-/
def check_83b95ecc25f1_28 : Clause := .duty "既有公共建筑改建、扩建、装饰装修以及住宅小区综合改造时" "" "因地制宜采取建筑绿色改造的技术措施"
theorem rule_83b95ecc25f1_28 (f : Key → Fact) :
    evaluate check_83b95ecc25f1_28 f = .opposed ↔ Opposed check_83b95ecc25f1_28 f :=
  opposed_iff _ _
example : probes check_83b95ecc25f1_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第十二条（节选）　在人民代表大会闭会期间，必须经常务委员会组成人员的过半数通过。
阶段义务
-/
def check_a0cea540447a_12 : Clause := .duty "在人民代表大会闭会期间" "" "经常务委员会组成人员的过半数通过"
theorem rule_a0cea540447a_12 (f : Key → Fact) :
    evaluate check_a0cea540447a_12 f = .opposed ↔ Opposed check_a0cea540447a_12 f :=
  opposed_iff _ _
example : probes check_a0cea540447a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第四十五条（节选）　市和区人力资源社会保障行政管理部门与同级工会对企业执行劳动保障法律法规情况开展联合监督检查时，应当检查企业实行职工代表大会制度的情况。
阶段义务
-/
def check_2e3e8cbd58a1_45 : Clause := .duty "市和区人力资源社会保障行政管理部门与同级工会对企业执行劳动保障法律法规情况开展联合监督检查时" "" "检查企业实行职工代表大会制度的情况"
theorem rule_2e3e8cbd58a1_45 (f : Key → Fact) :
    evaluate check_2e3e8cbd58a1_45 f = .opposed ↔ Opposed check_2e3e8cbd58a1_45 f :=
  opposed_iff _ _
example : probes check_2e3e8cbd58a1_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第三十五条（节选）　市和区规划行政管理部门在编制城市详细规划时，应当在建筑物的布局、形状、朝向、通风和绿化等方面考虑建筑节能的要求。
阶段义务
-/
def check_0ed908e1adff_35 : Clause := .duty "市和区规划行政管理部门在编制城市详细规划时" "" "在建筑物的布局、形状、朝向、通风和绿化等方面考虑建筑节能的要求"
theorem rule_0ed908e1adff_35 (f : Key → Fact) :
    evaluate check_0ed908e1adff_35 f = .opposed ↔ Opposed check_0ed908e1adff_35 f :=
  opposed_iff _ _
example : probes check_0ed908e1adff_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第三十七条（节选）　市和区住房城乡建设行政管理部门在施工图设计文件审查备案、核发施工许可证和开展安全质量监督时，应当加强对建设工程执行建筑节能标准情况的监督检查。
阶段义务
-/
def check_0ed908e1adff_37 : Clause := .duty "市和区住房城乡建设行政管理部门在施工图设计文件审查备案、核发施工许可证和开展安全质量监督时" "" "加强对建设工程执行建筑节能标准情况的监督检查"
theorem rule_0ed908e1adff_37 (f : Key → Fact) :
    evaluate check_0ed908e1adff_37 f = .opposed ↔ Opposed check_0ed908e1adff_37 f :=
  opposed_iff _ _
example : probes check_0ed908e1adff_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第三十四条（节选）　有关国家机关在制定、修改或者废止涉及行业利益、产业发展的地方性法规、规章、规范性文件、技术标准或者行业发展规划时，应当听取相关行业协会商会的意见。
阶段义务
-/
def check_3795c534d58a_34 : Clause := .duty "有关国家机关在制定、修改或者废止涉及行业利益、产业发展的地方性法规、规章、规范性文件、技术标准或者行业发展规划时" "" "听取相关行业协会商会的意见"
theorem rule_3795c534d58a_34 (f : Key → Fact) :
    evaluate check_3795c534d58a_34 f = .opposed ↔ Opposed check_3795c534d58a_34 f :=
  opposed_iff _ _
example : probes check_3795c534d58a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第十二条（节选）　区人民政府对其职能部门、区人民政府职能部门对其派出机构和机构主要负责人进行考核时，应当将群众满意度评价和街道办事处意见作为重要依据。
阶段义务
-/
def check_bc3d8a37042e_12 : Clause := .duty "区人民政府对其职能部门、区人民政府职能部门对其派出机构和机构主要负责人进行考核时" "" "将群众满意度评价和街道办事处意见作为重要依据"
theorem rule_bc3d8a37042e_12 (f : Key → Fact) :
    evaluate check_bc3d8a37042e_12 f = .opposed ↔ Opposed check_bc3d8a37042e_12 f :=
  opposed_iff _ _
example : probes check_bc3d8a37042e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第十三条（节选）　相关区人民政府和市规划资源行政管理部门在编制轨道交通车站所在区域的控制性详细规划时，应当预留换乘枢纽、公共汽（电）车和出租汽车站点、停车场、公共厕所等公共交通和公共设施用地。
阶段义务
-/
def check_a0188ff8101d_13 : Clause := .duty "相关区人民政府和市规划资源行政管理部门在编制轨道交通车站所在区域的控制性详细规划时" "" "预留换乘枢纽、公共汽（电）车和出租汽车站点、停车场、公共厕所等公共交通和公共设施用地"
theorem rule_a0188ff8101d_13 (f : Key → Fact) :
    evaluate check_a0188ff8101d_13 f = .opposed ↔ Opposed check_a0188ff8101d_13 f :=
  opposed_iff _ _
example : probes check_a0188ff8101d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
