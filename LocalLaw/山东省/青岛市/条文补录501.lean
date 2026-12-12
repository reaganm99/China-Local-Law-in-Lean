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

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第五条（节选）　编制完成后，应当向社会公布。
阶段义务
-/
def check_ac34d7313b31_5 : Clause := .duty "编制完成后" "" "向社会公布"
theorem rule_ac34d7313b31_5 (f : Key → Fact) :
    evaluate check_ac34d7313b31_5 f = .opposed ↔ Opposed check_ac34d7313b31_5 f :=
  opposed_iff _ _
example : probes check_ac34d7313b31_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第十四条（节选）　规划主管部门在核发中小学校建设用地规划许可证、建设工程规划许可证前，应当征求教育行政部门的意见。
阶段义务
-/
def check_ac34d7313b31_14 : Clause := .duty "规划主管部门在核发中小学校建设用地规划许可证、建设工程规划许可证前" "" "征求教育行政部门的意见"
theorem rule_ac34d7313b31_14 (f : Key → Fact) :
    evaluate check_ac34d7313b31_14 f = .opposed ↔ Opposed check_ac34d7313b31_14 f :=
  opposed_iff _ _
example : probes check_ac34d7313b31_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第二十九条（节选）　未经政府有关部门批准，中小学校不得改变校舍场地的房屋结构和用途。
批准或同意等前提
-/
def check_ac34d7313b31_29 : Clause := .ban "未经政府有关部门批准" "中小学校" "改变校舍场地的房屋结构和用途"
theorem rule_ac34d7313b31_29 (f : Key → Fact) :
    evaluate check_ac34d7313b31_29 f = .opposed ↔ Opposed check_ac34d7313b31_29 f :=
  opposed_iff _ _
example : probes check_ac34d7313b31_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第二十四条（节选）　主办单位答复代表时，应当向代表说明协办单位的办理意见。
阶段义务
-/
def check_7c242b95790f_24 : Clause := .duty "主办单位答复代表时" "" "向代表说明协办单位的办理意见"
theorem rule_7c242b95790f_24 (f : Key → Fact) :
    evaluate check_7c242b95790f_24 f = .opposed ↔ Opposed check_7c242b95790f_24 f :=
  opposed_iff _ _
example : probes check_7c242b95790f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第二十条（节选）　实施价格干预措施的情形消除后，应当及时解除并向社会公告。
阶段义务
-/
def check_236e3f1c5b66_20 : Clause := .duty "实施价格干预措施的情形消除后" "" "及时解除并向社会公告"
theorem rule_236e3f1c5b66_20 (f : Key → Fact) :
    evaluate check_236e3f1c5b66_20 f = .opposed ↔ Opposed check_236e3f1c5b66_20 f :=
  opposed_iff _ _
example : probes check_236e3f1c5b66_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第九条（节选）　价格监测定点单位指定后，应当向社会公布。
阶段义务
-/
def check_daec50664faf_9 : Clause := .duty "价格监测定点单位指定后" "" "向社会公布"
theorem rule_daec50664faf_9 (f : Key → Fact) :
    evaluate check_daec50664faf_9 f = .opposed ↔ Opposed check_daec50664faf_9 f :=
  opposed_iff _ _
example : probes check_daec50664faf_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第十五条（节选）　价格监测定点单位所经营商品和服务价格出现异常波动征兆或者已发生异常波动时，应当及时报告价格主管部门。
阶段义务
-/
def check_daec50664faf_15 : Clause := .duty "价格监测定点单位所经营商品和服务价格出现异常波动征兆或者已发生异常波动时" "" "及时报告价格主管部门"
theorem rule_daec50664faf_15 (f : Key → Fact) :
    evaluate check_daec50664faf_15 f = .opposed ↔ Opposed check_daec50664faf_15 f :=
  opposed_iff _ _
example : probes check_daec50664faf_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第三十九条（节选）　规范性文件提交司法行政部门进行合法性审查时，应当附具公平竞争审查意见。
阶段义务
-/
def check_b9ee649dd88f_39 : Clause := .duty "规范性文件提交司法行政部门进行合法性审查时" "" "附具公平竞争审查意见"
theorem rule_b9ee649dd88f_39 (f : Key → Fact) :
    evaluate check_b9ee649dd88f_39 f = .opposed ↔ Opposed check_b9ee649dd88f_39 f :=
  opposed_iff _ _
example : probes check_b9ee649dd88f_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第十三条（节选）　负责建设项目投资管理的部门在审查供热工程项目申请时，应当征求供热、城乡建设行政主管部门的意见。
阶段义务
-/
def check_9ebeece0cf03_13 : Clause := .duty "负责建设项目投资管理的部门在审查供热工程项目申请时" "" "征求供热、城乡建设行政主管部门的意见"
theorem rule_9ebeece0cf03_13 (f : Key → Fact) :
    evaluate check_9ebeece0cf03_13 f = .opposed ↔ Opposed check_9ebeece0cf03_13 f :=
  opposed_iff _ _
example : probes check_9ebeece0cf03_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第十七条（节选）　实行供热的新建住宅和公共建筑以及既有住宅节能改造时，应当安装供热系统调控装置、用热计量装置和室内温度调控装置。
阶段义务
-/
def check_9ebeece0cf03_17 : Clause := .duty "实行供热的新建住宅和公共建筑以及既有住宅节能改造时" "" "安装供热系统调控装置、用热计量装置和室内温度调控装置"
theorem rule_9ebeece0cf03_17 (f : Key → Fact) :
    evaluate check_9ebeece0cf03_17 f = .opposed ↔ Opposed check_9ebeece0cf03_17 f :=
  opposed_iff _ _
example : probes check_9ebeece0cf03_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第三十八条（节选）　供热平均单位成本波动超过一定幅度时，价格主管部门应当适度调整热价。
阶段义务
-/
def check_9ebeece0cf03_38 : Clause := .duty "供热平均单位成本波动超过一定幅度时" "价格主管部门" "适度调整热价"
theorem rule_9ebeece0cf03_38 (f : Key → Fact) :
    evaluate check_9ebeece0cf03_38 f = .opposed ↔ Opposed check_9ebeece0cf03_38 f :=
  opposed_iff _ _
example : probes check_9ebeece0cf03_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第二十二条（节选）　因城市建设需要拆除时，应当无条件拆除。
阶段义务
-/
def check_709e18a77cb9_22 : Clause := .duty "因城市建设需要拆除时" "" "无条件拆除"
theorem rule_709e18a77cb9_22 (f : Key → Fact) :
    evaluate check_709e18a77cb9_22 f = .opposed ↔ Opposed check_709e18a77cb9_22 f :=
  opposed_iff _ _
example : probes check_709e18a77cb9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第二十五条（节选）　重要建设项目的建设单位在编制规划设计方案时，应当按照规定对项目影响范围内路段和交叉口交通影响程度、交通组织管理、停车场配置、出入口设置等进行交通影响评价。
阶段义务
-/
def check_709e18a77cb9_25 : Clause := .duty "重要建设项目的建设单位在编制规划设计方案时" "" "按照规定对项目影响范围内路段和交叉口交通影响程度、交通组织管理、停车场配置、出入口设置等进行交通影响评价"
theorem rule_709e18a77cb9_25 (f : Key → Fact) :
    evaluate check_709e18a77cb9_25 f = .opposed ↔ Opposed check_709e18a77cb9_25 f :=
  opposed_iff _ _
example : probes check_709e18a77cb9_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第二十三条（节选）　常务委员会会议第一次审议地方性法规案后，常务委员会法制工作机构应当将地方性法规草案发送有关机关、组织和专家征求意见。
阶段义务
-/
def check_031b63057dbd_23 : Clause := .duty "常务委员会会议第一次审议地方性法规案后" "常务委员会法制工作机构" "将地方性法规草案发送有关机关、组织和专家征求意见"
theorem rule_031b63057dbd_23 (f : Key → Fact) :
    evaluate check_031b63057dbd_23 f = .opposed ↔ Opposed check_031b63057dbd_23 f :=
  opposed_iff _ _
example : probes check_031b63057dbd_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第十一条（节选）　区（市）人民政府在实施历史地段更新改造和乡村建设前，应当组织对有保护价值的建筑物、构筑物进行调查。
阶段义务
-/
def check_be1e75f810e4_11 : Clause := .duty "区（市）人民政府在实施历史地段更新改造和乡村建设前" "" "组织对有保护价值的建筑物、构筑物进行调查"
theorem rule_be1e75f810e4_11 (f : Key → Fact) :
    evaluate check_be1e75f810e4_11 f = .opposed ↔ Opposed check_be1e75f810e4_11 f :=
  opposed_iff _ _
example : probes check_be1e75f810e4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第十七条（节选）　历史建筑和传统风貌建筑经依法认定后，不得擅自调整或者撤销。
阶段禁止
-/
def check_be1e75f810e4_17 : Clause := .ban "历史建筑和传统风貌建筑经依法认定后" "" "擅自调整或者撤销"
theorem rule_be1e75f810e4_17 (f : Key → Fact) :
    evaluate check_be1e75f810e4_17 f = .opposed ↔ Opposed check_be1e75f810e4_17 f :=
  opposed_iff _ _
example : probes check_be1e75f810e4_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第二十四条（节选）　保护责任人在接到书面告知书后，应当履行保护责任。
阶段义务
-/
def check_be1e75f810e4_24 : Clause := .duty "保护责任人在接到书面告知书后" "" "履行保护责任"
theorem rule_be1e75f810e4_24 (f : Key → Fact) :
    evaluate check_be1e75f810e4_24 f = .opposed ↔ Opposed check_be1e75f810e4_24 f :=
  opposed_iff _ _
example : probes check_be1e75f810e4_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第七条（节选）　涉及商品流通市场建设的控制性详细规划报送审批前，应当征求商品流通主管部门、公安交通管理部门的意见。
阶段义务
-/
def check_6334d38d8d0a_7 : Clause := .duty "涉及商品流通市场建设的控制性详细规划报送审批前" "" "征求商品流通主管部门、公安交通管理部门的意见"
theorem rule_6334d38d8d0a_7 (f : Key → Fact) :
    evaluate check_6334d38d8d0a_7 f = .opposed ↔ Opposed check_6334d38d8d0a_7 f :=
  opposed_iff _ _
example : probes check_6334d38d8d0a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第十四条（节选）　市或者区（市）人民政府在作出房屋征收决定前，应当组织相关部门按照有关规定对拟实施的房屋征收进行社会稳定风险评估。
阶段义务
-/
def check_a5073362bb07_14 : Clause := .duty "市或者区（市）人民政府在作出房屋征收决定前" "" "组织相关部门按照有关规定对拟实施的房屋征收进行社会稳定风险评估"
theorem rule_a5073362bb07_14 (f : Key → Fact) :
    evaluate check_a5073362bb07_14 f = .opposed ↔ Opposed check_a5073362bb07_14 f :=
  opposed_iff _ _
example : probes check_a5073362bb07_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第二十五条（节选）　地下空间建设项目竣工验收后，建设单位应当在三个月内将符合规定的建设工程档案移交城建档案管理机构。
阶段义务
-/
def check_6ec6308781b3_25 : Clause := .duty "地下空间建设项目竣工验收后" "建设单位" "在三个月内将符合规定的建设工程档案移交城建档案管理机构"
theorem rule_6ec6308781b3_25 (f : Key → Fact) :
    evaluate check_6ec6308781b3_25 f = .opposed ↔ Opposed check_6ec6308781b3_25 f :=
  opposed_iff _ _
example : probes check_6ec6308781b3_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第七条（节选）　城市总体规划、镇总体规划、控制性详细规划、专项规划、特定区域规划和重要地块的修建性详细规划在报送审批前，应当提交城乡规划委员会审议。
阶段义务
-/
def check_01de1bcc0d36_7 : Clause := .duty "城市总体规划、镇总体规划、控制性详细规划、专项规划、特定区域规划和重要地块的修建性详细规划在报送审批前" "" "提交城乡规划委员会审议"
theorem rule_01de1bcc0d36_7 (f : Key → Fact) :
    evaluate check_01de1bcc0d36_7 f = .opposed ↔ Opposed check_01de1bcc0d36_7 f :=
  opposed_iff _ _
example : probes check_01de1bcc0d36_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第二十七条（节选）　建设单位或者个人在取得土地使用权证或者其他使用土地的证明文件前，应当向城乡规划主管部门申请核发建设用地规划许可证。
阶段义务
-/
def check_01de1bcc0d36_27 : Clause := .duty "建设单位或者个人在取得土地使用权证或者其他使用土地的证明文件前" "" "向城乡规划主管部门申请核发建设用地规划许可证"
theorem rule_01de1bcc0d36_27 (f : Key → Fact) :
    evaluate check_01de1bcc0d36_27 f = .opposed ↔ Opposed check_01de1bcc0d36_27 f :=
  opposed_iff _ _
example : probes check_01de1bcc0d36_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第三十五条（节选）　未经城乡规划主管部门批准，不得改变临时建筑的使用功能。
批准或同意等前提
-/
def check_01de1bcc0d36_35 : Clause := .ban "未经城乡规划主管部门批准" "" "改变临时建筑的使用功能"
theorem rule_01de1bcc0d36_35 (f : Key → Fact) :
    evaluate check_01de1bcc0d36_35 f = .opposed ↔ Opposed check_01de1bcc0d36_35 f :=
  opposed_iff _ _
example : probes check_01de1bcc0d36_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第四十四条（节选）　建设工程投入使用前，建设单位或者个人应当向城乡规划主管部门申请规划验收。
阶段义务
-/
def check_01de1bcc0d36_44 : Clause := .duty "建设工程投入使用前" "建设单位或者个人" "向城乡规划主管部门申请规划验收"
theorem rule_01de1bcc0d36_44 (f : Key → Fact) :
    evaluate check_01de1bcc0d36_44 f = .opposed ↔ Opposed check_01de1bcc0d36_44 f :=
  opposed_iff _ _
example : probes check_01de1bcc0d36_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第十一条（节选）　建设单位在报送建设工程设计方案时，应当将建设区域的地下管线现状资料作为附属材料。
阶段义务
-/
def check_73108cbece54_11 : Clause := .duty "建设单位在报送建设工程设计方案时" "" "将建设区域的地下管线现状资料作为附属材料"
theorem rule_73108cbece54_11 (f : Key → Fact) :
    evaluate check_73108cbece54_11 f = .opposed ↔ Opposed check_73108cbece54_11 f :=
  opposed_iff _ _
example : probes check_73108cbece54_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第二十条（节选）　有关主管部门在核发施工许可证时，应当审查施工地段既有地下管线的安全保护措施。
阶段义务
-/
def check_73108cbece54_20 : Clause := .duty "有关主管部门在核发施工许可证时" "" "审查施工地段既有地下管线的安全保护措施"
theorem rule_73108cbece54_20 (f : Key → Fact) :
    evaluate check_73108cbece54_20 f = .opposed ↔ Opposed check_73108cbece54_20 f :=
  opposed_iff _ _
example : probes check_73108cbece54_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第二十一条（节选）　涉及地下管线的建设工程施工前，建设单位应当将建设区域的地下管线现状资料送相关地下管线管理维护单位确认。
阶段义务
-/
def check_73108cbece54_21 : Clause := .duty "涉及地下管线的建设工程施工前" "建设单位" "将建设区域的地下管线现状资料送相关地下管线管理维护单位确认"
theorem rule_73108cbece54_21 (f : Key → Fact) :
    evaluate check_73108cbece54_21 f = .opposed ↔ Opposed check_73108cbece54_21 f :=
  opposed_iff _ _
example : probes check_73108cbece54_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第三十五条（节选）　地下管线工程建设单位办理规划许可或者占用、挖掘道路审批手续时，城建档案管理机构应当将工程竣工后需移交的工程档案内容和要求告知建设单位。
阶段义务
-/
def check_73108cbece54_35 : Clause := .duty "地下管线工程建设单位办理规划许可或者占用、挖掘道路审批手续时" "城建档案管理机构" "将工程竣工后需移交的工程档案内容和要求告知建设单位"
theorem rule_73108cbece54_35 (f : Key → Fact) :
    evaluate check_73108cbece54_35 f = .opposed ↔ Opposed check_73108cbece54_35 f :=
  opposed_iff _ _
example : probes check_73108cbece54_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第三十七条（节选）　建筑工程建设单位移交建筑工程竣工档案时，应当一并移交建筑工程地下综合管线竣工图等档案。
阶段义务
-/
def check_73108cbece54_37 : Clause := .duty "建筑工程建设单位移交建筑工程竣工档案时" "" "一并移交建筑工程地下综合管线竣工图等档案"
theorem rule_73108cbece54_37 (f : Key → Fact) :
    evaluate check_73108cbece54_37 f = .opposed ↔ Opposed check_73108cbece54_37 f :=
  opposed_iff _ _
example : probes check_73108cbece54_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第十六条（节选）　城乡规划主管部门在审批城市绿地内的游憩、服务、管理设施等工程建设规划许可时，应当征求城市园林绿化行政主管部门的意见。
阶段义务
-/
def check_12abdb80a507_16 : Clause := .duty "城乡规划主管部门在审批城市绿地内的游憩、服务、管理设施等工程建设规划许可时" "" "征求城市园林绿化行政主管部门的意见"
theorem rule_12abdb80a507_16 (f : Key → Fact) :
    evaluate check_12abdb80a507_16 f = .opposed ↔ Opposed check_12abdb80a507_16 f :=
  opposed_iff _ _
example : probes check_12abdb80a507_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第二十一条（节选）　绿化工程项目和含有配套绿化工程的建设项目开工前，建设单位应当到城市园林绿化行政主管部门办理绿化工程质量监督手续。
阶段义务
-/
def check_12abdb80a507_21 : Clause := .duty "绿化工程项目和含有配套绿化工程的建设项目开工前" "建设单位" "到城市园林绿化行政主管部门办理绿化工程质量监督手续"
theorem rule_12abdb80a507_21 (f : Key → Fact) :
    evaluate check_12abdb80a507_21 f = .opposed ↔ Opposed check_12abdb80a507_21 f :=
  opposed_iff _ _
example : probes check_12abdb80a507_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第三十六条（节选）　未经市城乡规划主管部门批准，不得改变建筑物、构筑物的原有色调。
批准或同意等前提
-/
def check_f8e0212388ad_36 : Clause := .ban "未经市城乡规划主管部门批准" "" "改变建筑物、构筑物的原有色调"
theorem rule_f8e0212388ad_36 (f : Key → Fact) :
    evaluate check_f8e0212388ad_36 f = .opposed ↔ Opposed check_f8e0212388ad_36 f :=
  opposed_iff _ _
example : probes check_f8e0212388ad_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第四十条（节选）　建设项目开工前，建设单位应当查明工程建设范围内地下排水设施的相关情况。
阶段义务
-/
def check_4b3429cc2146_40 : Clause := .duty "建设项目开工前" "建设单位" "查明工程建设范围内地下排水设施的相关情况"
theorem rule_4b3429cc2146_40 (f : Key → Fact) :
    evaluate check_4b3429cc2146_40 f = .opposed ↔ Opposed check_4b3429cc2146_40 f :=
  opposed_iff _ _
example : probes check_4b3429cc2146_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第十七条（节选）　因点炉、出现故障停炉或者其他原因不能正常使用时，应当及时采取措施防治大气污染并同时向当地生态环境主管部门报告。
阶段义务
-/
def check_1f8d1c09cb9c_17 : Clause := .duty "因点炉、出现故障停炉或者其他原因不能正常使用时" "" "及时采取措施防治大气污染并同时向当地生态环境主管部门报告"
theorem rule_1f8d1c09cb9c_17 (f : Key → Fact) :
    evaluate check_1f8d1c09cb9c_17 f = .opposed ↔ Opposed check_1f8d1c09cb9c_17 f :=
  opposed_iff _ _
example : probes check_1f8d1c09cb9c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第三十条（节选）　发生突发事件时，应当优先保护幼儿的安全。
阶段义务
-/
def check_a2ace94286c2_30 : Clause := .duty "发生突发事件时" "" "优先保护幼儿的安全"
theorem rule_a2ace94286c2_30 (f : Key → Fact) :
    evaluate check_a2ace94286c2_30 f = .opposed ↔ Opposed check_a2ace94286c2_30 f :=
  opposed_iff _ _
example : probes check_a2ace94286c2_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第四十五条（节选）　村民委员会、居民委员会发现其所在区域内的生产经营单位存在事故隐患或者安全生产违法行为时，应当向当地人民政府或者有关部门报告。
阶段义务
-/
def check_95956739203e_45 : Clause := .duty "村民委员会、居民委员会发现其所在区域内的生产经营单位存在事故隐患或者安全生产违法行为时" "" "向当地人民政府或者有关部门报告"
theorem rule_95956739203e_45 (f : Key → Fact) :
    evaluate check_95956739203e_45 f = .opposed ↔ Opposed check_95956739203e_45 f :=
  opposed_iff _ _
example : probes check_95956739203e_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第六十条（节选）　有关部门和事故发生单位接到事故调查报告后，应当在规定时限内将有关责任人员和单位的处理情况、事故整改和防范措施的落实情况书面报送组织事故调查的部门。
阶段义务
-/
def check_95956739203e_60 : Clause := .duty "有关部门和事故发生单位接到事故调查报告后" "" "在规定时限内将有关责任人员和单位的处理情况、事故整改和防范措施的落实情况书面报送组织事故调查的部门"
theorem rule_95956739203e_60 (f : Key → Fact) :
    evaluate check_95956739203e_60 f = .opposed ↔ Opposed check_95956739203e_60 f :=
  opposed_iff _ _
example : probes check_95956739203e_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第二十五条（节选）　有关部门在查处违法行为后，必须将处理结果向老龄工作机构通报。
阶段义务
-/
def check_18ac2ae92b39_25 : Clause := .duty "有关部门在查处违法行为后" "" "将处理结果向老龄工作机构通报"
theorem rule_18ac2ae92b39_25 (f : Key → Fact) :
    evaluate check_18ac2ae92b39_25 f = .opposed ↔ Opposed check_18ac2ae92b39_25 f :=
  opposed_iff _ _
example : probes check_18ac2ae92b39_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第十四条（节选）　确定村（居）民住宅建设区域时，应当同时考虑村（居）民生产、就业等需求。
阶段义务
-/
def check_2825c2053589_14 : Clause := .duty "确定村（居）民住宅建设区域时" "" "同时考虑村（居）民生产、就业等需求"
theorem rule_2825c2053589_14 (f : Key → Fact) :
    evaluate check_2825c2053589_14 f = .opposed ↔ Opposed check_2825c2053589_14 f :=
  opposed_iff _ _
example : probes check_2825c2053589_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第三十一条（节选）　动物卫生监督机构接到检疫申报后，应当及时指派官方兽医到现场实施检疫。
阶段义务
-/
def check_628777519e11_31 : Clause := .duty "动物卫生监督机构接到检疫申报后" "" "及时指派官方兽医到现场实施检疫"
theorem rule_628777519e11_31 (f : Key → Fact) :
    evaluate check_628777519e11_31 f = .opposed ↔ Opposed check_628777519e11_31 f :=
  opposed_iff _ _
example : probes check_628777519e11_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第七条（节选）　未经许可，任何单位和个人不得从事机动车驾驶员培训经营活动。
批准或同意等前提
-/
def check_9b9ed1827e16_7 : Clause := .ban "未经许可" "任何单位和个人" "从事机动车驾驶员培训经营活动"
theorem rule_9b9ed1827e16_7 (f : Key → Fact) :
    evaluate check_9b9ed1827e16_7 f = .opposed ↔ Opposed check_9b9ed1827e16_7 f :=
  opposed_iff _ _
example : probes check_9b9ed1827e16_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第二十七条（节选）　森林火灾发生后，当地森林防火指挥机构应当及时组织进行森林火灾情况调查。
阶段义务
-/
def check_2dab0be2905e_27 : Clause := .duty "森林火灾发生后" "当地森林防火指挥机构" "及时组织进行森林火灾情况调查"
theorem rule_2dab0be2905e_27 (f : Key → Fact) :
    evaluate check_2dab0be2905e_27 f = .opposed ↔ Opposed check_2dab0be2905e_27 f :=
  opposed_iff _ _
example : probes check_2dab0be2905e_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第二十六条（节选）　实施政府采购时，应当对残疾人集中就业机构和超比例安置残疾人用人单位给予扶持。
阶段义务
-/
def check_99d386e0fb91_26 : Clause := .duty "实施政府采购时" "" "对残疾人集中就业机构和超比例安置残疾人用人单位给予扶持"
theorem rule_99d386e0fb91_26 (f : Key → Fact) :
    evaluate check_99d386e0fb91_26 f = .opposed ↔ Opposed check_99d386e0fb91_26 f :=
  opposed_iff _ _
example : probes check_99d386e0fb91_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第二十七条（节选）　有关部门、镇人民政府、街道办事处以及居民委员会、村民委员会在收到气象主管机构所属气象台站发布的气象灾害预警信息后，应当及时在本行业、本系统、本辖区内广泛传播。
阶段义务
-/
def check_b8060134f688_27 : Clause := .duty "有关部门、镇人民政府、街道办事处以及居民委员会、村民委员会在收到气象主管机构所属气象台站发布的气象灾害预警信息后" "" "及时在本行业、本系统、本辖区内广泛传播"
theorem rule_b8060134f688_27 (f : Key → Fact) :
    evaluate check_b8060134f688_27 f = .opposed ↔ Opposed check_b8060134f688_27 f :=
  opposed_iff _ _
example : probes check_b8060134f688_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第二十条（节选）　建设项目施工期间，建设单位应当按照有关规定落实防汛安全措施。
阶段义务
-/
def check_a4849ce809c9_20 : Clause := .duty "建设项目施工期间" "建设单位" "按照有关规定落实防汛安全措施"
theorem rule_a4849ce809c9_20 (f : Key → Fact) :
    evaluate check_a4849ce809c9_20 f = .opposed ↔ Opposed check_a4849ce809c9_20 f :=
  opposed_iff _ _
example : probes check_a4849ce809c9_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第二十一条（节选）　建设项目竣工后，建设单位应当按照河道恢复方案清除施工废弃物及相关阻水障碍物。
阶段义务
-/
def check_a4849ce809c9_21 : Clause := .duty "建设项目竣工后" "建设单位" "按照河道恢复方案清除施工废弃物及相关阻水障碍物"
theorem rule_a4849ce809c9_21 (f : Key → Fact) :
    evaluate check_a4849ce809c9_21 f = .opposed ↔ Opposed check_a4849ce809c9_21 f :=
  opposed_iff _ _
example : probes check_a4849ce809c9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第二十二条（节选）　建设项目竣工验收时，河道主管机关应当参加竣工验收。
阶段义务
-/
def check_a4849ce809c9_22 : Clause := .duty "建设项目竣工验收时" "河道主管机关" "参加竣工验收"
theorem rule_a4849ce809c9_22 (f : Key → Fact) :
    evaluate check_a4849ce809c9_22 f = .opposed ↔ Opposed check_a4849ce809c9_22 f :=
  opposed_iff _ _
example : probes check_a4849ce809c9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第十四条（节选）　建设项目施工过程中，应当保护地质地貌、森林植被、河流水系、文物古迹等自然资源和人文景观的原有风貌。
阶段义务
-/
def check_a10912f5ae98_14 : Clause := .duty "建设项目施工过程中" "" "保护地质地貌、森林植被、河流水系、文物古迹等自然资源和人文景观的原有风貌"
theorem rule_a10912f5ae98_14 (f : Key → Fact) :
    evaluate check_a10912f5ae98_14 f = .opposed ↔ Opposed check_a10912f5ae98_14 f :=
  opposed_iff _ _
example : probes check_a10912f5ae98_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第三十五条（节选）　活动结束后，应当及时清理场地、恢复原状。
阶段义务
-/
def check_a10912f5ae98_35 : Clause := .duty "活动结束后" "" "及时清理场地、恢复原状"
theorem rule_a10912f5ae98_35 (f : Key → Fact) :
    evaluate check_a10912f5ae98_35 f = .opposed ↔ Opposed check_a10912f5ae98_35 f :=
  opposed_iff _ _
example : probes check_a10912f5ae98_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第二十二条（节选）　当气象、海洋部门发布的海上风浪预报等级超过海洋牧场平台抗风浪等级时，所有人员应当撤离。
阶段义务
-/
def check_639bd327ba7c_22 : Clause := .duty "当气象、海洋部门发布的海上风浪预报等级超过海洋牧场平台抗风浪等级时" "所有人员" "撤离"
theorem rule_639bd327ba7c_22 (f : Key → Fact) :
    evaluate check_639bd327ba7c_22 f = .opposed ↔ Opposed check_639bd327ba7c_22 f :=
  opposed_iff _ _
example : probes check_639bd327ba7c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第七条（节选）　进行新区建设、旧区改造时，应当按照城乡规划和燃气设施专项规划配套建设燃气设施或者预留燃气设施建设用地。
阶段义务
-/
def check_802428894222_7 : Clause := .duty "进行新区建设、旧区改造时" "" "按照城乡规划和燃气设施专项规划配套建设燃气设施或者预留燃气设施建设用地"
theorem rule_802428894222_7 (f : Key → Fact) :
    evaluate check_802428894222_7 f = .opposed ↔ Opposed check_802428894222_7 f :=
  opposed_iff _ _
example : probes check_802428894222_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第二十七条（节选）　燃气用户支付所欠费用后，燃气经营者应当及时恢复供气。
阶段义务
-/
def check_802428894222_27 : Clause := .duty "燃气用户支付所欠费用后" "燃气经营者" "及时恢复供气"
theorem rule_802428894222_27 (f : Key → Fact) :
    evaluate check_802428894222_27 f = .opposed ↔ Opposed check_802428894222_27 f :=
  opposed_iff _ _
example : probes check_802428894222_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第三十八条（节选）　涉及燃气设施的建设工程施工前，建设单位或者施工单位应当查明施工范围内燃气设施相关情况。
阶段义务
-/
def check_802428894222_38 : Clause := .duty "涉及燃气设施的建设工程施工前" "建设单位或者施工单位" "查明施工范围内燃气设施相关情况"
theorem rule_802428894222_38 (f : Key → Fact) :
    evaluate check_802428894222_38 f = .opposed ↔ Opposed check_802428894222_38 f :=
  opposed_iff _ _
example : probes check_802428894222_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第二十七条（节选）　业主代表在参加会议前，应当就业主大会拟讨论的事项征求其所代表的业主意见。
阶段义务
-/
def check_8eaa158c8689_27 : Clause := .duty "业主代表在参加会议前" "" "就业主大会拟讨论的事项征求其所代表的业主意见"
theorem rule_8eaa158c8689_27 (f : Key → Fact) :
    evaluate check_8eaa158c8689_27 f = .opposed ↔ Opposed check_8eaa158c8689_27 f :=
  opposed_iff _ _
example : probes check_8eaa158c8689_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第七十九条（节选）　专业经营单位对专业经营设施设备进行维修、养护、更新时，业主、物业服务人应当予以配合。
阶段义务
-/
def check_8eaa158c8689_79 : Clause := .duty "专业经营单位对专业经营设施设备进行维修、养护、更新时" "业主、物业服务人" "予以配合"
theorem rule_8eaa158c8689_79 (f : Key → Fact) :
    evaluate check_8eaa158c8689_79 f = .opposed ↔ Opposed check_8eaa158c8689_79 f :=
  opposed_iff _ _
example : probes check_8eaa158c8689_79 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第八十三条（节选）　有关行政主管部门在接到物业服务人、业主或者有关当事人的报告或者投诉后，应当及时依法处理。
阶段义务
-/
def check_8eaa158c8689_83 : Clause := .duty "有关行政主管部门在接到物业服务人、业主或者有关当事人的报告或者投诉后" "" "及时依法处理"
theorem rule_8eaa158c8689_83 (f : Key → Fact) :
    evaluate check_8eaa158c8689_83 f = .opposed ↔ Opposed check_8eaa158c8689_83 f :=
  opposed_iff _ _
example : probes check_8eaa158c8689_83 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第七条（节选）　不动产登记机关办理房屋、土地权利登记时，应当查验有关单位、个人提交的完税凭证或者减免税证明。
阶段义务
-/
def check_d320533aa587_7 : Clause := .duty "不动产登记机关办理房屋、土地权利登记时" "" "查验有关单位、个人提交的完税凭证或者减免税证明"
theorem rule_d320533aa587_7 (f : Key → Fact) :
    evaluate check_d320533aa587_7 f = .opposed ↔ Opposed check_d320533aa587_7 f :=
  opposed_iff _ _
example : probes check_d320533aa587_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第十条（节选）　海事管理机构办理船舶登记手续和受理年度船舶登记信息报告时，应当查验有关单位、个人提交的完税凭证或者减免税证明。
阶段义务
-/
def check_d320533aa587_10 : Clause := .duty "海事管理机构办理船舶登记手续和受理年度船舶登记信息报告时" "" "查验有关单位、个人提交的完税凭证或者减免税证明"
theorem rule_d320533aa587_10 (f : Key → Fact) :
    evaluate check_d320533aa587_10 f = .opposed ↔ Opposed check_d320533aa587_10 f :=
  opposed_iff _ _
example : probes check_d320533aa587_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第十一条（节选）　有关商业银行和住房公积金管理机构办理商品房贷款手续时，应当查验购房者提供的由税务机关监制的房地产业预收款专用票据。
阶段义务
-/
def check_d320533aa587_11 : Clause := .duty "有关商业银行和住房公积金管理机构办理商品房贷款手续时" "" "查验购房者提供的由税务机关监制的房地产业预收款专用票据"
theorem rule_d320533aa587_11 (f : Key → Fact) :
    evaluate check_d320533aa587_11 f = .opposed ↔ Opposed check_d320533aa587_11 f :=
  opposed_iff _ _
example : probes check_d320533aa587_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第十二条（节选）　有关金融机构在税务机关对纳税人、扣缴义务人的开立账户情况、存款账户或者税收违法案件涉嫌人员的储蓄存款依法实施查询、冻结存款、扣缴税款时，应当依法予以协助。
阶段义务
-/
def check_d320533aa587_12 : Clause := .duty "有关金融机构在税务机关对纳税人、扣缴义务人的开立账户情况、存款账户或者税收违法案件涉嫌人员的储蓄存款依法实施查询、冻结存款、扣缴税款时" "" "依法予以协助"
theorem rule_d320533aa587_12 (f : Key → Fact) :
    evaluate check_d320533aa587_12 f = .opposed ↔ Opposed check_d320533aa587_12 f :=
  opposed_iff _ _
example : probes check_d320533aa587_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第十六条（节选）　税务机关依法向有关部门、单位调查纳税人、扣缴义务人和其他当事人与纳税或者代扣代缴、代收代缴税款有关的情况时，有关部门、单位应当向税务机关及时、准确提供有关资料以及证明材料。
阶段义务
-/
def check_d320533aa587_16 : Clause := .duty "税务机关依法向有关部门、单位调查纳税人、扣缴义务人和其他当事人与纳税或者代扣代缴、代收代缴税款有关的情况时" "有关部门、单位" "向税务机关及时、准确提供有关资料以及证明材料"
theorem rule_d320533aa587_16 (f : Key → Fact) :
    evaluate check_d320533aa587_16 f = .opposed ↔ Opposed check_d320533aa587_16 f :=
  opposed_iff _ _
example : probes check_d320533aa587_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第十九条（节选）　职业学校评聘教师专业技术职务（职称）时，应当将教师的专业经验、技能水平、教学实绩、技术开发能力等作为重要依据。
阶段义务
-/
def check_7b4a8b7eb0a5_19 : Clause := .duty "职业学校评聘教师专业技术职务（职称）时" "" "将教师的专业经验、技能水平、教学实绩、技术开发能力等作为重要依据"
theorem rule_7b4a8b7eb0a5_19 (f : Key → Fact) :
    evaluate check_7b4a8b7eb0a5_19 f = .opposed ↔ Opposed check_7b4a8b7eb0a5_19 f :=
  opposed_iff _ _
example : probes check_7b4a8b7eb0a5_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第二十八条（节选）　查处机关送达限期拆除违法建设决定书、发布限期拆除公告后，当事人应当在规定期限内自行拆除、恢复原状。
阶段义务
-/
def check_c24146af72c0_28 : Clause := .duty "查处机关送达限期拆除违法建设决定书、发布限期拆除公告后" "当事人" "在规定期限内自行拆除、恢复原状"
theorem rule_c24146af72c0_28 (f : Key → Fact) :
    evaluate check_c24146af72c0_28 f = .opposed ↔ Opposed check_c24146af72c0_28 f :=
  opposed_iff _ _
example : probes check_c24146af72c0_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第二十四条（节选）　市、区（市）人民政府及有关部门在组织编制控制性详细规划和年度建设用地供应计划时，应当保障金融建设用地。
阶段义务
-/
def check_c7aa265ed432_24 : Clause := .duty "市、区（市）人民政府及有关部门在组织编制控制性详细规划和年度建设用地供应计划时" "" "保障金融建设用地"
theorem rule_c7aa265ed432_24 (f : Key → Fact) :
    evaluate check_c7aa265ed432_24 f = .opposed ↔ Opposed check_c7aa265ed432_24 f :=
  opposed_iff _ _
example : probes check_c7aa265ed432_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第六条（节选）　市人民代表大会财政经济委员会、市人民代表大会常务委员会预算工作机构开展预算审查监督相关工作时，应当邀请市人民代表大会代表和有关方面代表参加。
阶段义务
-/
def check_b6efe121ab1a_6 : Clause := .duty "市人民代表大会财政经济委员会、市人民代表大会常务委员会预算工作机构开展预算审查监督相关工作时" "" "邀请市人民代表大会代表和有关方面代表参加"
theorem rule_b6efe121ab1a_6 (f : Key → Fact) :
    evaluate check_b6efe121ab1a_6 f = .opposed ↔ Opposed check_b6efe121ab1a_6 f :=
  opposed_iff _ _
example : probes check_b6efe121ab1a_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第十一条（节选）　市人民政府在出台关系全市经济社会发展全局和群众切身利益的重大财政政策前，应当向市人民代表大会常务委员会报告。
阶段义务
-/
def check_b6efe121ab1a_11 : Clause := .duty "市人民政府在出台关系全市经济社会发展全局和群众切身利益的重大财政政策前" "" "向市人民代表大会常务委员会报告"
theorem rule_b6efe121ab1a_11 (f : Key → Fact) :
    evaluate check_b6efe121ab1a_11 f = .opposed ↔ Opposed check_b6efe121ab1a_11 f :=
  opposed_iff _ _
example : probes check_b6efe121ab1a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第三十四条（节选）　市人民政府审计部门编制年度审计项目计划时，应当征求市人民代表大会常务委员会预算工作机构的意见。
阶段义务
-/
def check_b6efe121ab1a_34 : Clause := .duty "市人民政府审计部门编制年度审计项目计划时" "" "征求市人民代表大会常务委员会预算工作机构的意见"
theorem rule_b6efe121ab1a_34 (f : Key → Fact) :
    evaluate check_b6efe121ab1a_34 f = .opposed ↔ Opposed check_b6efe121ab1a_34 f :=
  opposed_iff _ _
example : probes check_b6efe121ab1a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第三十四条（节选）　水务主管部门接到报告后，应当通报生态环境、卫生健康等部门。
阶段义务
-/
def check_018cd44129b4_34 : Clause := .duty "水务主管部门接到报告后" "" "通报生态环境、卫生健康等部门"
theorem rule_018cd44129b4_34 (f : Key → Fact) :
    evaluate check_018cd44129b4_34 f = .opposed ↔ Opposed check_018cd44129b4_34 f :=
  opposed_iff _ _
example : probes check_018cd44129b4_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
