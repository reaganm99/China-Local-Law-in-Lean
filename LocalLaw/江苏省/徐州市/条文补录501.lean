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

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文节选
第十七条（节选）　代表在收到答复件后，应当在市人民代表大会代表建议网上办理平台及时填写《代表建议、批评和意见办理情况征求意见表》。
阶段义务
-/
def check_521b9a902060_17 : Clause := .duty "代表在收到答复件后" "" "在市人民代表大会代表建议网上办理平台及时填写《代表建议、批评和意见办理情况征求意见表》"
theorem rule_521b9a902060_17 (f : Key → Fact) :
    evaluate check_521b9a902060_17 f = .opposed ↔ Opposed check_521b9a902060_17 f :=
  opposed_iff _ _
example : probes check_521b9a902060_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第五十八条（节选）　新建住宅物业管理区域内的供水、供电、供气、供热、通信、有线电视等专业经营设施设备竣工验收后，建设单位应当依法将其移交给专业经营单位负责管理。
阶段义务
-/
def check_80715d826da0_58 : Clause := .duty "新建住宅物业管理区域内的供水、供电、供气、供热、通信、有线电视等专业经营设施设备竣工验收后" "建设单位" "依法将其移交给专业经营单位负责管理"
theorem rule_80715d826da0_58 (f : Key → Fact) :
    evaluate check_80715d826da0_58 f = .opposed ↔ Opposed check_80715d826da0_58 f :=
  opposed_iff _ _
example : probes check_80715d826da0_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第五十九条（节选）　常务委员会作出解释前，应当征求省人民代表大会常务委员会法制工作委员会的意见。
阶段义务
-/
def check_c2deb917b3d7_59 : Clause := .duty "常务委员会作出解释前" "" "征求省人民代表大会常务委员会法制工作委员会的意见"
theorem rule_c2deb917b3d7_59 (f : Key → Fact) :
    evaluate check_c2deb917b3d7_59 f = .opposed ↔ Opposed check_c2deb917b3d7_59 f :=
  opposed_iff _ _
example : probes check_c2deb917b3d7_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第六十三条（节选）　法制工作委员会进行研究时，应当征求有关专门委员会、常务委员会有关工作机构、市人民政府法制机构、有关部门等方面的意见。
阶段义务
-/
def check_c2deb917b3d7_63 : Clause := .duty "法制工作委员会进行研究时" "" "征求有关专门委员会、常务委员会有关工作机构、市人民政府法制机构、有关部门等方面的意见"
theorem rule_c2deb917b3d7_63 (f : Key → Fact) :
    evaluate check_c2deb917b3d7_63 f = .opposed ↔ Opposed check_c2deb917b3d7_63 f :=
  opposed_iff _ _
example : probes check_c2deb917b3d7_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第九条（节选）　有关部门接到举报后，应当及时处理。
阶段义务
-/
def check_ce53811ab09c_9 : Clause := .duty "有关部门接到举报后" "" "及时处理"
theorem rule_ce53811ab09c_9 (f : Key → Fact) :
    evaluate check_ce53811ab09c_9 f = .opposed ↔ Opposed check_ce53811ab09c_9 f :=
  opposed_iff _ _
example : probes check_ce53811ab09c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文节选
第九条（节选）　施工单位在井管安装、井壁回填、洗井、抽水试验等重要工序前，应当告知水行政主管部门到现场检查。
阶段义务
-/
def check_72edbd6f5322_9 : Clause := .duty "施工单位在井管安装、井壁回填、洗井、抽水试验等重要工序前" "" "告知水行政主管部门到现场检查"
theorem rule_72edbd6f5322_9 (f : Key → Fact) :
    evaluate check_72edbd6f5322_9 f = .opposed ↔ Opposed check_72edbd6f5322_9 f :=
  opposed_iff _ _
example : probes check_72edbd6f5322_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第二十二条（节选）　土地储备机构在实施土地储备计划前，应当向自然资源和规划主管部门征求相关用地的规划意见。
阶段义务
-/
def check_759c76a728db_22 : Clause := .duty "土地储备机构在实施土地储备计划前" "" "向自然资源和规划主管部门征求相关用地的规划意见"
theorem rule_759c76a728db_22 (f : Key → Fact) :
    evaluate check_759c76a728db_22 f = .opposed ↔ Opposed check_759c76a728db_22 f :=
  opposed_iff _ _
example : probes check_759c76a728db_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第三十五条（节选）　建设工程放线前，建设单位或者个人应当在施工现场醒目位置设置建设工程规划许可公示牌。
阶段义务
-/
def check_759c76a728db_35 : Clause := .duty "建设工程放线前" "建设单位或者个人" "在施工现场醒目位置设置建设工程规划许可公示牌"
theorem rule_759c76a728db_35 (f : Key → Fact) :
    evaluate check_759c76a728db_35 f = .opposed ↔ Opposed check_759c76a728db_35 f :=
  opposed_iff _ _
example : probes check_759c76a728db_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第四十一条（节选）　应急救援队伍接到市、县（市、区）人民政府及其相关部门的救援命令或者签有应急救援协议的生产经营单位的救援请求后，应当立即参加生产安全事故应急救援。
阶段义务
-/
def check_5de143724a26_41 : Clause := .duty "应急救援队伍接到市、县（市、区）人民政府及其相关部门的救援命令或者签有应急救援协议的生产经营单位的救援请求后" "" "立即参加生产安全事故应急救援"
theorem rule_5de143724a26_41 (f : Key → Fact) :
    evaluate check_5de143724a26_41 f = .opposed ↔ Opposed check_5de143724a26_41 f :=
  opposed_iff _ _
example : probes check_5de143724a26_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第二十八条（节选）　房地产开发企业交付统一进行装饰装修的商品房时，应当向买受人提供装饰装修工程竣工图、室内空气质量抽样检测报告和包含装饰装修内容的质量保证书、使用说明书。
阶段义务
-/
def check_b363c780c26b_28 : Clause := .duty "房地产开发企业交付统一进行装饰装修的商品房时" "" "向买受人提供装饰装修工程竣工图、室内空气质量抽样检测报告和包含装饰装修内容的质量保证书、使用说明书"
theorem rule_b363c780c26b_28 (f : Key → Fact) :
    evaluate check_b363c780c26b_28 f = .opposed ↔ Opposed check_b363c780c26b_28 f :=
  opposed_iff _ _
example : probes check_b363c780c26b_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第二十九条（节选）　快递从业人员上门服务时，应当按照快递服务标准要求穿着标记快递服务品牌标识的服装并佩戴工号牌。
阶段义务
-/
def check_6d93102ff9e3_29 : Clause := .duty "快递从业人员上门服务时" "" "按照快递服务标准要求穿着标记快递服务品牌标识的服装并佩戴工号牌"
theorem rule_6d93102ff9e3_29 (f : Key → Fact) :
    evaluate check_6d93102ff9e3_29 f = .opposed ↔ Opposed check_6d93102ff9e3_29 f :=
  opposed_iff _ _
example : probes check_6d93102ff9e3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第二十三条（节选）　新建房屋交付使用前，建设单位应当按照规定将房屋竣工资料移交前期物业服务企业。
阶段义务
-/
def check_63d14417e4a3_23 : Clause := .duty "新建房屋交付使用前" "建设单位" "按照规定将房屋竣工资料移交前期物业服务企业"
theorem rule_63d14417e4a3_23 (f : Key → Fact) :
    evaluate check_63d14417e4a3_23 f = .opposed ↔ Opposed check_63d14417e4a3_23 f :=
  opposed_iff _ _
example : probes check_63d14417e4a3_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第二十三条（节选）　排水行政主管部门和生态环境部门在接到报告后，应当立即核查处置。
阶段义务
-/
def check_a5a38bfea25f_23 : Clause := .duty "排水行政主管部门和生态环境部门在接到报告后" "" "立即核查处置"
theorem rule_a5a38bfea25f_23 (f : Key → Fact) :
    evaluate check_a5a38bfea25f_23 f = .opposed ↔ Opposed check_a5a38bfea25f_23 f :=
  opposed_iff _ _
example : probes check_a5a38bfea25f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第十八条（节选）　发展和改革、财政、住房和城乡建设、交通运输、农业农村、水务、体育、生态环境等部门在扶持产业发展和安排专项资金时，应当对旅游融合项目予以支持和引导。
阶段义务
-/
def check_fd78f67ece92_18 : Clause := .duty "发展和改革、财政、住房和城乡建设、交通运输、农业农村、水务、体育、生态环境等部门在扶持产业发展和安排专项资金时" "" "对旅游融合项目予以支持和引导"
theorem rule_fd78f67ece92_18 (f : Key → Fact) :
    evaluate check_fd78f67ece92_18 f = .opposed ↔ Opposed check_fd78f67ece92_18 f :=
  opposed_iff _ _
example : probes check_fd78f67ece92_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第八条（节选）　监事会成员在开展民主理财活动期间，村集体经济组织应当按照规定支付其误工补贴。
阶段义务
-/
def check_430f518651dd_8 : Clause := .duty "监事会成员在开展民主理财活动期间" "村集体经济组织" "按照规定支付其误工补贴"
theorem rule_430f518651dd_8 (f : Key → Fact) :
    evaluate check_430f518651dd_8 f = .opposed ↔ Opposed check_430f518651dd_8 f :=
  opposed_iff _ _
example : probes check_430f518651dd_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第二十八条（节选）　村集体经济组织负责人任期内和离任时，应当对其经济责任进行审计。
阶段义务
-/
def check_430f518651dd_28 : Clause := .duty "村集体经济组织负责人任期内和离任时" "" "对其经济责任进行审计"
theorem rule_430f518651dd_28 (f : Key → Fact) :
    evaluate check_430f518651dd_28 f = .opposed ↔ Opposed check_430f518651dd_28 f :=
  opposed_iff _ _
example : probes check_430f518651dd_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第四十四条（节选）　工程设施竣工验收时，应当有水行政主管部门参加。
阶段义务
-/
def check_1e49854159e3_44 : Clause := .duty "工程设施竣工验收时" "" "有水行政主管部门参加"
theorem rule_1e49854159e3_44 (f : Key → Fact) :
    evaluate check_1e49854159e3_44 f = .opposed ↔ Opposed check_1e49854159e3_44 f :=
  opposed_iff _ _
example : probes check_1e49854159e3_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第十一条（节选）　对既有建筑的外墙外保温系统实施改造时，应当符合工程建设消防技术标准。
阶段义务
-/
def check_352ab8a51149_11 : Clause := .duty "对既有建筑的外墙外保温系统实施改造时" "" "符合工程建设消防技术标准"
theorem rule_352ab8a51149_11 (f : Key → Fact) :
    evaluate check_352ab8a51149_11 f = .opposed ↔ Opposed check_352ab8a51149_11 f :=
  opposed_iff _ _
example : probes check_352ab8a51149_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第二十八条（节选）　未经消防救援机构同意，任何人员不得进入、清理封闭的火灾现场。
批准或同意等前提
-/
def check_352ab8a51149_28 : Clause := .ban "未经消防救援机构同意" "任何人员" "进入、清理封闭的火灾现场"
theorem rule_352ab8a51149_28 (f : Key → Fact) :
    evaluate check_352ab8a51149_28 f = .opposed ↔ Opposed check_352ab8a51149_28 f :=
  opposed_iff _ _
example : probes check_352ab8a51149_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第三十九条（节选）　社会应急救援队伍参与灭火和应急救援行动时，应当服从统一调度指挥。
阶段义务
-/
def check_87418de26d2b_39 : Clause := .duty "社会应急救援队伍参与灭火和应急救援行动时" "" "服从统一调度指挥"
theorem rule_87418de26d2b_39 (f : Key → Fact) :
    evaluate check_87418de26d2b_39 f = .opposed ↔ Opposed check_87418de26d2b_39 f :=
  opposed_iff _ _
example : probes check_87418de26d2b_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第九条（节选）　有关部门和单位接到举报后，应当依法及时处理。
阶段义务
-/
def check_735915ceab09_9 : Clause := .duty "有关部门和单位接到举报后" "" "依法及时处理"
theorem rule_735915ceab09_9 (f : Key → Fact) :
    evaluate check_735915ceab09_9 f = .opposed ↔ Opposed check_735915ceab09_9 f :=
  opposed_iff _ _
example : probes check_735915ceab09_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第九条（节选）　市、县（市、区）人民政府作出行政许可、行政强制、重大行政处罚等行政行为决定前，应当由本级人民政府法制工作机构提出是否合法、适当的意见。
阶段义务
-/
def check_e3947e19bafc_9 : Clause := .duty "市、县（市、区）人民政府作出行政许可、行政强制、重大行政处罚等行政行为决定前" "" "由本级人民政府法制工作机构提出是否合法、适当的意见"
theorem rule_e3947e19bafc_9 (f : Key → Fact) :
    evaluate check_e3947e19bafc_9 f = .opposed ↔ Opposed check_e3947e19bafc_9 f :=
  opposed_iff _ _
example : probes check_e3947e19bafc_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第十一条（节选）　法律、法规、规章在施行一年后，主要负责执行的行政执法部门应当向本级人民政府报告执行情况。
阶段义务
-/
def check_e3947e19bafc_11 : Clause := .duty "法律、法规、规章在施行一年后" "主要负责执行的行政执法部门" "向本级人民政府报告执行情况"
theorem rule_e3947e19bafc_11 (f : Key → Fact) :
    evaluate check_e3947e19bafc_11 f = .opposed ↔ Opposed check_e3947e19bafc_11 f :=
  opposed_iff _ _
example : probes check_e3947e19bafc_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第十九条（节选）　轨道交通线网规划批准后，应当设立规划线路控制保护区。
阶段义务
-/
def check_9394495c249c_19 : Clause := .duty "轨道交通线网规划批准后" "" "设立规划线路控制保护区"
theorem rule_9394495c249c_19 (f : Key → Fact) :
    evaluate check_9394495c249c_19 f = .opposed ↔ Opposed check_9394495c249c_19 f :=
  opposed_iff _ _
example : probes check_9394495c249c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
