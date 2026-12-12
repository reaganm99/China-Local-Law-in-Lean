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

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第十五条（节选）　对物业管理区域划定有争议的，物业所在地县级人民政府房地产行政主管部门应当征求物业所在地街道办事处、乡镇人民政府、相关业主、居民委员会、村民委员会的意见后确定。
条件义务
-/
def check_5f4a28452e50_15 : Clause := .duty "对物业管理区域划定有争议的" "物业所在地县级人民政府房地产行政主管部门" "征求物业所在地街道办事处、乡镇人民政府、相关业主、居民委员会、村民委员会的意见后确定"
theorem rule_5f4a28452e50_15 (f : Key → Fact) :
    evaluate check_5f4a28452e50_15 f = .opposed ↔ Opposed check_5f4a28452e50_15 f :=
  opposed_iff _ _
example : probes check_5f4a28452e50_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第三十九条（节选）　已建成的住宅小区未配套建设供水设施设备的，应当逐步推进分户计量装置等供水设施设备的配套建设。
条件义务
-/
def check_5f4a28452e50_39 : Clause := .duty "已建成的住宅小区未配套建设供水设施设备的" "" "逐步推进分户计量装置等供水设施设备的配套建设"
theorem rule_5f4a28452e50_39 (f : Key → Fact) :
    evaluate check_5f4a28452e50_39 f = .opposed ↔ Opposed check_5f4a28452e50_39 f :=
  opposed_iff _ _
example : probes check_5f4a28452e50_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第四十一条（节选）　物业服务合同期限届满或者依法终止的，原物业服务人不得以业主欠缴物业服务费、债权债务纠纷未解决、阶段工作未完成、存在未结诉讼、物业及设施设备权属存在争议、对业主组织和行政主管部门的决定有异议等理由拒绝、拖延办理项目交接和退出物业管理区域。
条件禁止
-/
def check_5f4a28452e50_41 : Clause := .ban "物业服务合同期限届满或者依法终止的" "原物业服务人" "以业主欠缴物业服务费、债权债务纠纷未解决、阶段工作未完成、存在未结诉讼、物业及设施设备权属存在争议、对业主组织和行政主管部门的决定有异议等理由拒绝、拖延办理项目交接和退出物业管理区域"
theorem rule_5f4a28452e50_41 (f : Key → Fact) :
    evaluate check_5f4a28452e50_41 f = .opposed ↔ Opposed check_5f4a28452e50_41 f :=
  opposed_iff _ _
example : probes check_5f4a28452e50_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第四十三条（节选）　物业服务人应当依法执行应急处置措施和其他管理措施，并协助开展相关工作。
并列义务
-/
def check_5f4a28452e50_43 : Clause := .both "物业服务人" "依法执行应急处置措施和其他管理措施" "协助开展相关工作"
theorem rule_5f4a28452e50_43 (f : Key → Fact) :
    evaluate check_5f4a28452e50_43 f = .opposed ↔ Opposed check_5f4a28452e50_43 f :=
  opposed_iff _ _
example : probes check_5f4a28452e50_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第十一条（节选）　市、英德市人民政府市场监督管理主管部门应当会同农业农村主管部门根据英德红茶地方标准制定包括英德红茶区域公用品牌的外在形态、内在品质、包装标识等内容的管理规范，并加快推广应用。
并列义务
-/
def check_91177504fb57_11 : Clause := .both "市、英德市人民政府市场监督管理主管部门" "会同农业农村主管部门根据英德红茶地方标准制定包括英德红茶区域公用品牌的外在形态、内在品质、包装标识等内容的管理规范" "加快推广应用"
theorem rule_91177504fb57_11 (f : Key → Fact) :
    evaluate check_91177504fb57_11 f = .opposed ↔ Opposed check_91177504fb57_11 f :=
  opposed_iff _ _
example : probes check_91177504fb57_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第四十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_90a8829823c6_40 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_90a8829823c6_40 (f : Key → Fact) :
    evaluate check_90a8829823c6_40 f = .opposed ↔ Opposed check_90a8829823c6_40 f :=
  opposed_iff _ _
example : probes check_90a8829823c6_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第四十九条（节选）　对有关的专门委员会的审议意见或者常务委员会有关工作机构的审查意见没有采纳的，应当向其反馈。
条件义务
-/
def check_90a8829823c6_49 : Clause := .duty "对有关的专门委员会的审议意见或者常务委员会有关工作机构的审查意见没有采纳的" "" "向其反馈"
theorem rule_90a8829823c6_49 (f : Key → Fact) :
    evaluate check_90a8829823c6_49 f = .opposed ↔ Opposed check_90a8829823c6_49 f :=
  opposed_iff _ _
example : probes check_90a8829823c6_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第六十五条（节选）　法规条文被修改的，应当公布新的法规文本。
条件义务
-/
def check_90a8829823c6_65 : Clause := .duty "法规条文被修改的" "" "公布新的法规文本"
theorem rule_90a8829823c6_65 (f : Key → Fact) :
    evaluate check_90a8829823c6_65 f = .opposed ↔ Opposed check_90a8829823c6_65 f :=
  opposed_iff _ _
example : probes check_90a8829823c6_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第七十七条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_90a8829823c6_77 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_90a8829823c6_77 (f : Key → Fact) :
    evaluate check_90a8829823c6_77 f = .opposed ↔ Opposed check_90a8829823c6_77 f :=
  opposed_iff _ _
example : probes check_90a8829823c6_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第十七条（节选）　网格长、网格员调整或者网格范围调整的，应当及时更新相关信息。
条件义务
-/
def check_8b3dcc4daedd_17 : Clause := .duty "网格长、网格员调整或者网格范围调整的" "" "及时更新相关信息"
theorem rule_8b3dcc4daedd_17 (f : Key → Fact) :
    evaluate check_8b3dcc4daedd_17 f = .opposed ↔ Opposed check_8b3dcc4daedd_17 f :=
  opposed_iff _ _
example : probes check_8b3dcc4daedd_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第二十三条（节选）　网格化联动部门应当在法定期限内完成网格服务管理事项处理，并将处理信息及时反馈同级网格化服务管理信息平台。
并列义务
-/
def check_8b3dcc4daedd_23 : Clause := .both "网格化联动部门" "在法定期限内完成网格服务管理事项处理" "将处理信息及时反馈同级网格化服务管理信息平台"
theorem rule_8b3dcc4daedd_23 (f : Key → Fact) :
    evaluate check_8b3dcc4daedd_23 f = .opposed ↔ Opposed check_8b3dcc4daedd_23 f :=
  opposed_iff _ _
example : probes check_8b3dcc4daedd_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第二十六条（节选）　网格化联动部门认为网格服务管理事项不属于本部门职责的，应当向同级城乡基层网格化服务管理工作主管部门（机构）报告并说明理由。
条件义务
-/
def check_8b3dcc4daedd_26 : Clause := .duty "网格化联动部门认为网格服务管理事项不属于本部门职责的" "" "向同级城乡基层网格化服务管理工作主管部门（机构）报告并说明理由"
theorem rule_8b3dcc4daedd_26 (f : Key → Fact) :
    evaluate check_8b3dcc4daedd_26 f = .opposed ↔ Opposed check_8b3dcc4daedd_26 f :=
  opposed_iff _ _
example : probes check_8b3dcc4daedd_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文节选
第十九条（节选）　建筑垃圾消纳场达到设计容量或者因其他原因无法继续消纳的，运营单位应当在停止消纳三十日前书面报告所在地县（市、区）人民政府建筑垃圾主管部门。
条件义务
-/
def check_2fe13f818a82_19 : Clause := .duty "建筑垃圾消纳场达到设计容量或者因其他原因无法继续消纳的" "运营单位" "在停止消纳三十日前书面报告所在地县（市、区）人民政府建筑垃圾主管部门"
theorem rule_2fe13f818a82_19 (f : Key → Fact) :
    evaluate check_2fe13f818a82_19 f = .opposed ↔ Opposed check_2fe13f818a82_19 f :=
  opposed_iff _ _
example : probes check_2fe13f818a82_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文节选
第二十一条（节选）　建设工程不具备现场综合利用条件的，应当及时对建筑垃圾进行清运。
条件义务
-/
def check_2fe13f818a82_21 : Clause := .duty "建设工程不具备现场综合利用条件的" "" "及时对建筑垃圾进行清运"
theorem rule_2fe13f818a82_21 (f : Key → Fact) :
    evaluate check_2fe13f818a82_21 f = .opposed ↔ Opposed check_2fe13f818a82_21 f :=
  opposed_iff _ _
example : probes check_2fe13f818a82_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第六条（节选）　市容和环境卫生行政主管部门应当及时依法对投诉、举报事项进行处理，并为投诉人、举报人保密。
并列义务
-/
def check_e48ce5b602c7_6 : Clause := .both "市容和环境卫生行政主管部门" "及时依法对投诉、举报事项进行处理" "为投诉人、举报人保密"
theorem rule_e48ce5b602c7_6 (f : Key → Fact) :
    evaluate check_e48ce5b602c7_6 f = .opposed ↔ Opposed check_e48ce5b602c7_6 f :=
  opposed_iff _ _
example : probes check_e48ce5b602c7_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第十一条（节选）　责任人发现市容和环境卫生责任区内市政公用设施、市政绿化植物以及其他单位或者个人所有的设备、设施存在倒塌、损坏、污浊、腐蚀、陈旧等不符合城市容貌标准或者环境卫生标准情形的，应当及时报告相关行政主管部门。
条件义务
-/
def check_e48ce5b602c7_11 : Clause := .duty "责任人发现市容和环境卫生责任区内市政公用设施、市政绿化植物以及其他单位或者个人所有的设备、设施存在倒塌、损坏、污浊、腐蚀、陈旧等不符合城市容貌标准或者环境卫生标准情形的" "" "及时报告相关行政主管部门"
theorem rule_e48ce5b602c7_11 (f : Key → Fact) :
    evaluate check_e48ce5b602c7_11 f = .opposed ↔ Opposed check_e48ce5b602c7_11 f :=
  opposed_iff _ _
example : probes check_e48ce5b602c7_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第二十一条（节选）　出现破损、锈蚀、脱落、移位的，所有人或者管理人应当及时更新、清理或者修复。
条件义务
-/
def check_e48ce5b602c7_21 : Clause := .duty "出现破损、锈蚀、脱落、移位的" "所有人或者管理人" "及时更新、清理或者修复"
theorem rule_e48ce5b602c7_21 (f : Key → Fact) :
    evaluate check_e48ce5b602c7_21 f = .opposed ↔ Opposed check_e48ce5b602c7_21 f :=
  opposed_iff _ _
example : probes check_e48ce5b602c7_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第七条（节选）　市、县（市、区）人民政府应当完善生活垃圾分类全过程的监督管理考核机制，并纳入政府考核指标。
并列义务
-/
def check_6192db53dcf2_7 : Clause := .both "市、县（市、区）人民政府" "完善生活垃圾分类全过程的监督管理考核机制" "纳入政府考核指标"
theorem rule_6192db53dcf2_7 (f : Key → Fact) :
    evaluate check_6192db53dcf2_7 f = .opposed ↔ Opposed check_6192db53dcf2_7 f :=
  opposed_iff _ _
example : probes check_6192db53dcf2_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第十三条（节选）　没有条件单独设置可回收物收集点的，应当与生活垃圾收集点合并设置。
条件义务
-/
def check_6192db53dcf2_13 : Clause := .duty "没有条件单独设置可回收物收集点的" "" "与生活垃圾收集点合并设置"
theorem rule_6192db53dcf2_13 (f : Key → Fact) :
    evaluate check_6192db53dcf2_13 f = .opposed ↔ Opposed check_6192db53dcf2_13 f :=
  opposed_iff _ _
example : probes check_6192db53dcf2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第十四条（节选）　市精神文明建设指导机构的办事机构应当定期调整重点治理清单内容，并向社会公布。
并列义务
-/
def check_d5f9d5512713_14 : Clause := .both "市精神文明建设指导机构的办事机构" "定期调整重点治理清单内容" "向社会公布"
theorem rule_d5f9d5512713_14 (f : Key → Fact) :
    evaluate check_d5f9d5512713_14 f = .opposed ↔ Opposed check_d5f9d5512713_14 f :=
  opposed_iff _ _
example : probes check_d5f9d5512713_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第二十七条（节选）　见义勇为人员及其亲属因其见义勇为行为产生民事权益纠纷请求法律援助的，法律援助机构应当及时提供援助。
条件义务
-/
def check_d5f9d5512713_27 : Clause := .duty "见义勇为人员及其亲属因其见义勇为行为产生民事权益纠纷请求法律援助的" "法律援助机构" "及时提供援助"
theorem rule_d5f9d5512713_27 (f : Key → Fact) :
    evaluate check_d5f9d5512713_27 f = .opposed ↔ Opposed check_d5f9d5512713_27 f :=
  opposed_iff _ _
example : probes check_d5f9d5512713_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第二十四条（节选）　市水行政主管部门和水文机构应当实时向相关流域管理机构通报辖区内水情、工情、险情、灾情以及水库调度计划，并接受相关流域管理机构提供的流域调度指令和相关技术指导。
并列义务
-/
def check_c983fd148268_24 : Clause := .both "市水行政主管部门和水文机构" "实时向相关流域管理机构通报辖区内水情、工情、险情、灾情以及水库调度计划" "接受相关流域管理机构提供的流域调度指令和相关技术指导"
theorem rule_c983fd148268_24 (f : Key → Fact) :
    evaluate check_c983fd148268_24 f = .opposed ↔ Opposed check_c983fd148268_24 f :=
  opposed_iff _ _
example : probes check_c983fd148268_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第十四条（节选）　进行农村村民住宅、乡镇企业、村庄公共设施、村庄公益事业和其他工程建设的，应当符合村庄规划。
条件义务
-/
def check_410b59294965_14 : Clause := .duty "进行农村村民住宅、乡镇企业、村庄公共设施、村庄公益事业和其他工程建设的" "" "符合村庄规划"
theorem rule_410b59294965_14 (f : Key → Fact) :
    evaluate check_410b59294965_14 f = .opposed ↔ Opposed check_410b59294965_14 f :=
  opposed_iff _ _
example : probes check_410b59294965_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第二十条（节选）　建设项目使用林地的，应当依法办理使用林地许可手续。
条件义务
-/
def check_410b59294965_20 : Clause := .duty "建设项目使用林地的" "" "依法办理使用林地许可手续"
theorem rule_410b59294965_20 (f : Key → Fact) :
    evaluate check_410b59294965_20 f = .opposed ↔ Opposed check_410b59294965_20 f :=
  opposed_iff _ _
example : probes check_410b59294965_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第二十五条（节选）　建设二层（含二层）以上建筑物的，应当由具有相应设计资质的单位进行设计或者选用自然资源主管部门、住房和城乡建设主管部门提供的通用设计、标准设计。
条件义务
-/
def check_410b59294965_25 : Clause := .duty "建设二层（含二层）以上建筑物的" "" "由具有相应设计资质的单位进行设计或者选用自然资源主管部门、住房和城乡建设主管部门提供的通用设计、标准设计"
theorem rule_410b59294965_25 (f : Key → Fact) :
    evaluate check_410b59294965_25 f = .opposed ↔ Opposed check_410b59294965_25 f :=
  opposed_iff _ _
example : probes check_410b59294965_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第十六条（节选）　建设项目施工和地质勘查确需临时使用周边耕地的，应当依法办理相关手续。
条件义务
-/
def check_c8a1bde6f8be_16 : Clause := .duty "建设项目施工和地质勘查确需临时使用周边耕地的" "" "依法办理相关手续"
theorem rule_c8a1bde6f8be_16 (f : Key → Fact) :
    evaluate check_c8a1bde6f8be_16 f = .opposed ↔ Opposed check_c8a1bde6f8be_16 f :=
  opposed_iff _ _
example : probes check_c8a1bde6f8be_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第九条（节选）　推荐或者申请列入非物质文化遗产代表性项目名录的，应当按照相关规定向文化主管部门提交申报材料。
条件义务
-/
def check_c8746c05a9b6_9 : Clause := .duty "推荐或者申请列入非物质文化遗产代表性项目名录的" "" "按照相关规定向文化主管部门提交申报材料"
theorem rule_c8746c05a9b6_9 (f : Key → Fact) :
    evaluate check_c8746c05a9b6_9 f = .opposed ↔ Opposed check_c8746c05a9b6_9 f :=
  opposed_iff _ _
example : probes check_c8746c05a9b6_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第二十六条（节选）　监督检查人员应当出示有效证件，并为被检查单位保守技术和商业秘密。
并列义务
-/
def check_7cddae4f5473_26 : Clause := .both "监督检查人员" "出示有效证件" "为被检查单位保守技术和商业秘密"
theorem rule_7cddae4f5473_26 (f : Key → Fact) :
    evaluate check_7cddae4f5473_26 f = .opposed ↔ Opposed check_7cddae4f5473_26 f :=
  opposed_iff _ _
example : probes check_7cddae4f5473_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
