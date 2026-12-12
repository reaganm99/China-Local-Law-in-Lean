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

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第六条（节选）　中小学校、幼儿园布局专项规划在报送审批前，应当采取论证会或者听证会、将专项规划文本向社会公示等方式征求专家和公众的意见。
阶段义务
-/
def check_664e89766914_6 : Clause := .duty "中小学校、幼儿园布局专项规划在报送审批前" "" "采取论证会或者听证会、将专项规划文本向社会公示等方式征求专家和公众的意见"
theorem rule_664e89766914_6 (f : Key → Fact) :
    evaluate check_664e89766914_6 f = .opposed ↔ Opposed check_664e89766914_6 f :=
  opposed_iff _ _
example : probes check_664e89766914_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第十五条（节选）　规划行政部门在编制新区开发规划时，应当按照中小学校、幼儿园布局专项规划预留中小学校、幼儿园建设用地。
阶段义务
-/
def check_664e89766914_15 : Clause := .duty "规划行政部门在编制新区开发规划时" "" "按照中小学校、幼儿园布局专项规划预留中小学校、幼儿园建设用地"
theorem rule_664e89766914_15 (f : Key → Fact) :
    evaluate check_664e89766914_15 f = .opposed ↔ Opposed check_664e89766914_15 f :=
  opposed_iff _ _
example : probes check_664e89766914_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文节选
第六条（节选）　市、县（市）人民政府在新区开发时，应当按照国家规定标准配套规划和建设与新区人口相适应的中小学校。
阶段义务
-/
def check_22dbd4157278_6 : Clause := .duty "市、县（市）人民政府在新区开发时" "" "按照国家规定标准配套规划和建设与新区人口相适应的中小学校"
theorem rule_22dbd4157278_6 (f : Key → Fact) :
    evaluate check_22dbd4157278_6 f = .opposed ↔ Opposed check_22dbd4157278_6 f :=
  opposed_iff _ _
example : probes check_22dbd4157278_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文节选
第十条（节选）　企业、事业单位分离自办中小学校时，应当将学校全部用地和有关设施移交所属教育行政管理部门。
阶段义务
-/
def check_22dbd4157278_10 : Clause := .duty "企业、事业单位分离自办中小学校时" "" "将学校全部用地和有关设施移交所属教育行政管理部门"
theorem rule_22dbd4157278_10 (f : Key → Fact) :
    evaluate check_22dbd4157278_10 f = .opposed ↔ Opposed check_22dbd4157278_10 f :=
  opposed_iff _ _
example : probes check_22dbd4157278_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第十五条（节选）　集会、游行、示威结束时，应当将队伍带到解散地解散。
阶段义务
-/
def check_833d1365f39a_15 : Clause := .duty "集会、游行、示威结束时" "" "将队伍带到解散地解散"
theorem rule_833d1365f39a_15 (f : Key → Fact) :
    evaluate check_833d1365f39a_15 f = .opposed ↔ Opposed check_833d1365f39a_15 f :=
  opposed_iff _ _
example : probes check_833d1365f39a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第二十六条（节选）　未经批准，不得擅自新建、改建、扩建、翻建农村自建房。
批准或同意等前提
-/
def check_76cfd516c917_26 : Clause := .ban "未经批准" "" "擅自新建、改建、扩建、翻建农村自建房"
theorem rule_76cfd516c917_26 (f : Key → Fact) :
    evaluate check_76cfd516c917_26 f = .opposed ↔ Opposed check_76cfd516c917_26 f :=
  opposed_iff _ _
example : probes check_76cfd516c917_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第十三条（节选）　动物卫生监督机构接到检疫申报后，应当及时对申报材料进行审查。
阶段义务
-/
def check_6db6170ec30e_13 : Clause := .duty "动物卫生监督机构接到检疫申报后" "" "及时对申报材料进行审查"
theorem rule_6db6170ec30e_13 (f : Key → Fact) :
    evaluate check_6db6170ec30e_13 f = .opposed ↔ Opposed check_6db6170ec30e_13 f :=
  opposed_iff _ _
example : probes check_6db6170ec30e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第二十五条（节选）　急救患者被送达医疗机构后，急救人员应当与接诊医生、护士交接急救患者病情、初步诊疗以及用药情况等信息。
阶段义务
-/
def check_02613bc8e383_25 : Clause := .duty "急救患者被送达医疗机构后" "急救人员" "与接诊医生、护士交接急救患者病情、初步诊疗以及用药情况等信息"
theorem rule_02613bc8e383_25 (f : Key → Fact) :
    evaluate check_02613bc8e383_25 f = .opposed ↔ Opposed check_02613bc8e383_25 f :=
  opposed_iff _ _
example : probes check_02613bc8e383_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第二十条（节选）　保护名录经市人民政府批准、公布后，市规划和自然资源主管部门应当将保护对象和建设控制要求纳入相应层级的国土空间规划。
阶段义务
-/
def check_0484d56bea63_20 : Clause := .duty "保护名录经市人民政府批准、公布后" "市规划和自然资源主管部门" "将保护对象和建设控制要求纳入相应层级的国土空间规划"
theorem rule_0484d56bea63_20 (f : Key → Fact) :
    evaluate check_0484d56bea63_20 f = .opposed ↔ Opposed check_0484d56bea63_20 f :=
  opposed_iff _ _
example : probes check_0484d56bea63_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第十三条（节选）　城市热网管道确需穿越单位、厂区或者宅院时，相关单位和个人应当予以配合。
阶段义务
-/
def check_0d7fe684ef23_13 : Clause := .duty "城市热网管道确需穿越单位、厂区或者宅院时" "相关单位和个人" "予以配合"
theorem rule_0d7fe684ef23_13 (f : Key → Fact) :
    evaluate check_0d7fe684ef23_13 f = .opposed ↔ Opposed check_0d7fe684ef23_13 f :=
  opposed_iff _ _
example : probes check_0d7fe684ef23_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第十四条（节选）　地下管网工程竣工后，建设单位应当持建设工程竣工核实技术报告等资料向市规划主管部门申请规划核实。
阶段义务
-/
def check_95e8e9156565_14 : Clause := .duty "地下管网工程竣工后" "建设单位" "持建设工程竣工核实技术报告等资料向市规划主管部门申请规划核实"
theorem rule_95e8e9156565_14 (f : Key → Fact) :
    evaluate check_95e8e9156565_14 f = .opposed ↔ Opposed check_95e8e9156565_14 f :=
  opposed_iff _ _
example : probes check_95e8e9156565_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第二十二条（节选）　地下管线工程施工过程中，施工单位应当对毗邻地下管线采取保护措施。
阶段义务
-/
def check_95e8e9156565_22 : Clause := .duty "地下管线工程施工过程中" "施工单位" "对毗邻地下管线采取保护措施"
theorem rule_95e8e9156565_22 (f : Key → Fact) :
    evaluate check_95e8e9156565_22 f = .opposed ↔ Opposed check_95e8e9156565_22 f :=
  opposed_iff _ _
example : probes check_95e8e9156565_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第二十五条（节选）　地下管线建设单位收到建设工程竣工报告后，应当组织设计、施工、监理等单位进行竣工验收。
阶段义务
-/
def check_95e8e9156565_25 : Clause := .duty "地下管线建设单位收到建设工程竣工报告后" "" "组织设计、施工、监理等单位进行竣工验收"
theorem rule_95e8e9156565_25 (f : Key → Fact) :
    evaluate check_95e8e9156565_25 f = .opposed ↔ Opposed check_95e8e9156565_25 f :=
  opposed_iff _ _
example : probes check_95e8e9156565_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第五十一条（节选）　地下管网工程开工前，建设单位应当到市城乡建设档案管理机构办理工程建档手续。
阶段义务
-/
def check_95e8e9156565_51 : Clause := .duty "地下管网工程开工前" "建设单位" "到市城乡建设档案管理机构办理工程建档手续"
theorem rule_95e8e9156565_51 (f : Key → Fact) :
    evaluate check_95e8e9156565_51 f = .opposed ↔ Opposed check_95e8e9156565_51 f :=
  opposed_iff _ _
example : probes check_95e8e9156565_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第五十二条（节选）　市建设主管部门在办理工程竣工验收备案手续时，应当查验建设单位的工程档案认可文件。
阶段义务
-/
def check_95e8e9156565_52 : Clause := .duty "市建设主管部门在办理工程竣工验收备案手续时" "" "查验建设单位的工程档案认可文件"
theorem rule_95e8e9156565_52 (f : Key → Fact) :
    evaluate check_95e8e9156565_52 f = .opposed ↔ Opposed check_95e8e9156565_52 f :=
  opposed_iff _ _
example : probes check_95e8e9156565_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第十五条（节选）　房地产开发企业在申请商品房预售许可前，应当在项目所在地商业银行设立商品房预售款专用账户。
阶段义务
-/
def check_e25811167d23_15 : Clause := .duty "房地产开发企业在申请商品房预售许可前" "" "在项目所在地商业银行设立商品房预售款专用账户"
theorem rule_e25811167d23_15 (f : Key → Fact) :
    evaluate check_e25811167d23_15 f = .opposed ↔ Opposed check_e25811167d23_15 f :=
  opposed_iff _ _
example : probes check_e25811167d23_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第二十四条（节选）　在汛期、传染病流行等突发事件发生时，应当满足城市污水集中处理设施运行的需要。
阶段义务
-/
def check_67c417e9b154_24 : Clause := .duty "在汛期、传染病流行等突发事件发生时" "" "满足城市污水集中处理设施运行的需要"
theorem rule_67c417e9b154_24 (f : Key → Fact) :
    evaluate check_67c417e9b154_24 f = .opposed ↔ Opposed check_67c417e9b154_24 f :=
  opposed_iff _ _
example : probes check_67c417e9b154_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第三十二条（节选）　未经市城市排水主管部门同意，任何单位或者个人不得从城市排水设施中截留城市污水以及其中蕴含的物质。
批准或同意等前提
-/
def check_67c417e9b154_32 : Clause := .ban "未经市城市排水主管部门同意" "任何单位或者个人" "从城市排水设施中截留城市污水以及其中蕴含的物质"
theorem rule_67c417e9b154_32 (f : Key → Fact) :
    evaluate check_67c417e9b154_32 f = .opposed ↔ Opposed check_67c417e9b154_32 f :=
  opposed_iff _ _
example : probes check_67c417e9b154_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第三十八条（节选）　为保证管线的安全使用需要修剪树木时，应当按照兼顾管线安全使用和树木正常生长的原则进行修剪。
阶段义务
-/
def check_c2ddfae5d921_38 : Clause := .duty "为保证管线的安全使用需要修剪树木时" "" "按照兼顾管线安全使用和树木正常生长的原则进行修剪"
theorem rule_c2ddfae5d921_38 (f : Key → Fact) :
    evaluate check_c2ddfae5d921_38 f = .opposed ↔ Opposed check_c2ddfae5d921_38 f :=
  opposed_iff _ _
example : probes check_c2ddfae5d921_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第四十条（节选）　新建、改建、扩建城市基础设施时，应当避让树木。
阶段义务
-/
def check_c2ddfae5d921_40 : Clause := .duty "新建、改建、扩建城市基础设施时" "" "避让树木"
theorem rule_c2ddfae5d921_40 (f : Key → Fact) :
    evaluate check_c2ddfae5d921_40 f = .opposed ↔ Opposed check_c2ddfae5d921_40 f :=
  opposed_iff _ _
example : probes check_c2ddfae5d921_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第八条（节选）　建设项目竣工后，城市节约用水主管部门应当对节约用水设施进行验收。
阶段义务
-/
def check_eb9b05a7743c_8 : Clause := .duty "建设项目竣工后" "城市节约用水主管部门" "对节约用水设施进行验收"
theorem rule_eb9b05a7743c_8 (f : Key → Fact) :
    evaluate check_eb9b05a7743c_8 f = .opposed ↔ Opposed check_eb9b05a7743c_8 f :=
  opposed_iff _ _
example : probes check_eb9b05a7743c_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第七条（节选）　市、县（市）、镇人民政府在向上级人民政府报请审批城市总体规划前，应当经同级人民代表大会或者其常务委员会审查同意。
阶段义务
-/
def check_177735afc76c_7 : Clause := .duty "市、县（市）、镇人民政府在向上级人民政府报请审批城市总体规划前" "" "经同级人民代表大会或者其常务委员会审查同意"
theorem rule_177735afc76c_7 (f : Key → Fact) :
    evaluate check_177735afc76c_7 f = .opposed ↔ Opposed check_177735afc76c_7 f :=
  opposed_iff _ _
example : probes check_177735afc76c_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第十四条（节选）　旧区改建、新建的工程完成后，建设单位应当按照规划拆除遗留的建筑物、构筑物。
阶段义务
-/
def check_177735afc76c_14 : Clause := .duty "旧区改建、新建的工程完成后" "建设单位" "按照规划拆除遗留的建筑物、构筑物"
theorem rule_177735afc76c_14 (f : Key → Fact) :
    evaluate check_177735afc76c_14 f = .opposed ↔ Opposed check_177735afc76c_14 f :=
  opposed_iff _ _
example : probes check_177735afc76c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第二十五条（节选）　国有土地使用权出让的受让人在签订国有土地使用权出让合同后，应当持国有土地使用权出让合同向规划主管部门申请建设项目选址意见书和建设用地规划许可证。
阶段义务
-/
def check_177735afc76c_25 : Clause := .duty "国有土地使用权出让的受让人在签订国有土地使用权出让合同后" "" "持国有土地使用权出让合同向规划主管部门申请建设项目选址意见书和建设用地规划许可证"
theorem rule_177735afc76c_25 (f : Key → Fact) :
    evaluate check_177735afc76c_25 f = .opposed ↔ Opposed check_177735afc76c_25 f :=
  opposed_iff _ _
example : probes check_177735afc76c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第十六条（节选）　每年十一月一日至次年四月三十日期间，不得挖掘城市道路。
阶段禁止
-/
def check_4875b17260ec_16 : Clause := .ban "每年十一月一日至次年四月三十日期间" "" "挖掘城市道路"
theorem rule_4875b17260ec_16 (f : Key → Fact) :
    evaluate check_4875b17260ec_16 f = .opposed ↔ Opposed check_4875b17260ec_16 f :=
  opposed_iff _ _
example : probes check_4875b17260ec_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第八条（节选）　数据开放前，应当依法进行脱密、脱敏处理。
阶段义务
-/
def check_6f42d9794473_8 : Clause := .duty "数据开放前" "" "依法进行脱密、脱敏处理"
theorem rule_6f42d9794473_8 (f : Key → Fact) :
    evaluate check_6f42d9794473_8 f = .opposed ↔ Opposed check_6f42d9794473_8 f :=
  opposed_iff _ _
example : probes check_6f42d9794473_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第三十四条（节选）　市、县（市、区）人民政府启动重污染天气应急预案后，大气污染物排放企业应当及时启动重污染天气应急响应操作方案。
阶段义务
-/
def check_a835eea91058_34 : Clause := .duty "市、县（市、区）人民政府启动重污染天气应急预案后" "大气污染物排放企业" "及时启动重污染天气应急响应操作方案"
theorem rule_a835eea91058_34 (f : Key → Fact) :
    evaluate check_a835eea91058_34 f = .opposed ↔ Opposed check_a835eea91058_34 f :=
  opposed_iff _ _
example : probes check_a835eea91058_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第四十六条（节选）　学校收到市、县（市、区）人民政府及其有关部门发布的自然灾害、事故灾难、公共卫生事件和社会安全事件风险等预警信息后，应当及时采取停课、暂避、疏散、管控等防范措施。
阶段义务
-/
def check_be0e44880a10_46 : Clause := .duty "学校收到市、县（市、区）人民政府及其有关部门发布的自然灾害、事故灾难、公共卫生事件和社会安全事件风险等预警信息后" "" "及时采取停课、暂避、疏散、管控等防范措施"
theorem rule_be0e44880a10_46 (f : Key → Fact) :
    evaluate check_be0e44880a10_46 f = .opposed ↔ Opposed check_be0e44880a10_46 f :=
  opposed_iff _ _
example : probes check_be0e44880a10_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第十八条（节选）　未经原批准机关同意，任何单位或者个人不得启用已封闭的矿井和取水工程。
批准或同意等前提
-/
def check_5289593fbb88_18 : Clause := .ban "未经原批准机关同意" "任何单位或者个人" "启用已封闭的矿井和取水工程"
theorem rule_5289593fbb88_18 (f : Key → Fact) :
    evaluate check_5289593fbb88_18 f = .opposed ↔ Opposed check_5289593fbb88_18 f :=
  opposed_iff _ _
example : probes check_5289593fbb88_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第十一条（节选）　销售单位在销售机动车和非道路移动机械时，应当附有生产厂家提供的环保信息。
阶段义务
-/
def check_6ba9e0822b7a_11 : Clause := .duty "销售单位在销售机动车和非道路移动机械时" "" "附有生产厂家提供的环保信息"
theorem rule_6ba9e0822b7a_11 (f : Key → Fact) :
    evaluate check_6ba9e0822b7a_11 f = .opposed ↔ Opposed check_6ba9e0822b7a_11 f :=
  opposed_iff _ _
example : probes check_6ba9e0822b7a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第三十三条（节选）　有关部门接到举报后，应当依法及时处理。
阶段义务
-/
def check_6ba9e0822b7a_33 : Clause := .duty "有关部门接到举报后" "" "依法及时处理"
theorem rule_6ba9e0822b7a_33 (f : Key → Fact) :
    evaluate check_6ba9e0822b7a_33 f = .opposed ↔ Opposed check_6ba9e0822b7a_33 f :=
  opposed_iff _ _
example : probes check_6ba9e0822b7a_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第二十三条（节选）　发生森林火灾后，县（市、区）人民政府森林防火指挥机构应当立即启动森林火灾应急预案。
阶段义务
-/
def check_79e935a19015_23 : Clause := .duty "发生森林火灾后" "县（市、区）人民政府森林防火指挥机构" "立即启动森林火灾应急预案"
theorem rule_79e935a19015_23 (f : Key → Fact) :
    evaluate check_79e935a19015_23 f = .opposed ↔ Opposed check_79e935a19015_23 f :=
  opposed_iff _ _
example : probes check_79e935a19015_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第三十四条（节选）　护林员在履行职责时，应当佩戴统一的标志。
阶段义务
-/
def check_79e935a19015_34 : Clause := .duty "护林员在履行职责时" "" "佩戴统一的标志"
theorem rule_79e935a19015_34 (f : Key → Fact) :
    evaluate check_79e935a19015_34 f = .opposed ↔ Opposed check_79e935a19015_34 f :=
  opposed_iff _ _
example : probes check_79e935a19015_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第十六条（节选）　火葬区允许土葬的少数民族公民死亡后，应当到当地民政和民族宗教主管部门指定的地点埋葬。
阶段义务
-/
def check_da2ff37411b1_16 : Clause := .duty "火葬区允许土葬的少数民族公民死亡后" "" "到当地民政和民族宗教主管部门指定的地点埋葬"
theorem rule_da2ff37411b1_16 (f : Key → Fact) :
    evaluate check_da2ff37411b1_16 f = .opposed ↔ Opposed check_da2ff37411b1_16 f :=
  opposed_iff _ _
example : probes check_da2ff37411b1_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第二十条（节选）　法律援助机构收到法律援助申请后，应当进行审查。
阶段义务
-/
def check_7b021c09fea8_20 : Clause := .duty "法律援助机构收到法律援助申请后" "" "进行审查"
theorem rule_7b021c09fea8_20 (f : Key → Fact) :
    evaluate check_7b021c09fea8_20 f = .opposed ↔ Opposed check_7b021c09fea8_20 f :=
  opposed_iff _ _
example : probes check_7b021c09fea8_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第三十五条（节选）　有关部门、专业经营单位在接到物业服务企业的报告后，应当对违法行为予以制止或者依法处理。
阶段义务
-/
def check_a9475638fdb3_35 : Clause := .duty "有关部门、专业经营单位在接到物业服务企业的报告后" "" "对违法行为予以制止或者依法处理"
theorem rule_a9475638fdb3_35 (f : Key → Fact) :
    evaluate check_a9475638fdb3_35 f = .opposed ↔ Opposed check_a9475638fdb3_35 f :=
  opposed_iff _ _
example : probes check_a9475638fdb3_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第二十八条（节选）　血液库存紧张时，医疗机构应当鼓励择期手术患者的家庭成员、亲友、所在单位职工以及社会力量开展互助献血。
阶段义务
-/
def check_0d1e46b165a9_28 : Clause := .duty "血液库存紧张时" "医疗机构" "鼓励择期手术患者的家庭成员、亲友、所在单位职工以及社会力量开展互助献血"
theorem rule_0d1e46b165a9_28 (f : Key → Fact) :
    evaluate check_0d1e46b165a9_28 f = .opposed ↔ Opposed check_0d1e46b165a9_28 f :=
  opposed_iff _ _
example : probes check_0d1e46b165a9_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第四十二条（节选）　公民献血后，其所在单位应当准予当日或者次日带薪休假一日。
阶段义务
-/
def check_0d1e46b165a9_42 : Clause := .duty "公民献血后" "其所在单位" "准予当日或者次日带薪休假一日"
theorem rule_0d1e46b165a9_42 (f : Key → Fact) :
    evaluate check_0d1e46b165a9_42 f = .opposed ↔ Opposed check_0d1e46b165a9_42 f :=
  opposed_iff _ _
example : probes check_0d1e46b165a9_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第三十四条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_ed9f88aacf0d_34 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_ed9f88aacf0d_34 (f : Key → Fact) :
    evaluate check_ed9f88aacf0d_34 f = .opposed ↔ Opposed check_ed9f88aacf0d_34 f :=
  opposed_iff _ _
example : probes check_ed9f88aacf0d_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第四十二条（节选）　委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_ed9f88aacf0d_42 : Clause := .duty "委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_ed9f88aacf0d_42 (f : Key → Fact) :
    evaluate check_ed9f88aacf0d_42 f = .opposed ↔ Opposed check_ed9f88aacf0d_42 f :=
  opposed_iff _ _
example : probes check_ed9f88aacf0d_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第五十八条（节选）　市人民政府规章起草工作完成后，起草单位应当将草案及其说明、各方面对草案主要问题的不同意见和其他有关资料送市人民政府法制机构进行审查。
阶段义务
-/
def check_ed9f88aacf0d_58 : Clause := .duty "市人民政府规章起草工作完成后" "起草单位" "将草案及其说明、各方面对草案主要问题的不同意见和其他有关资料送市人民政府法制机构进行审查"
theorem rule_ed9f88aacf0d_58 (f : Key → Fact) :
    evaluate check_ed9f88aacf0d_58 f = .opposed ↔ Opposed check_ed9f88aacf0d_58 f :=
  opposed_iff _ _
example : probes check_ed9f88aacf0d_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第十二条（节选）　房屋、土地等管理部门在办理老年人自有的或者承租的住房转移、过户、交换等手续时，应当查验老年人签名的书面材料。
阶段义务
-/
def check_8a3ff8ccc4bd_12 : Clause := .duty "房屋、土地等管理部门在办理老年人自有的或者承租的住房转移、过户、交换等手续时" "" "查验老年人签名的书面材料"
theorem rule_8a3ff8ccc4bd_12 (f : Key → Fact) :
    evaluate check_8a3ff8ccc4bd_12 f = .opposed ↔ Opposed check_8a3ff8ccc4bd_12 f :=
  opposed_iff _ _
example : probes check_8a3ff8ccc4bd_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第三十四条（节选）　未经市卫生计生行政部门同意，任何单位和个人不得查阅艾滋病、性病统计资料。
批准或同意等前提
-/
def check_dad72953b103_34 : Clause := .ban "未经市卫生计生行政部门同意" "任何单位和个人" "查阅艾滋病、性病统计资料"
theorem rule_dad72953b103_34 (f : Key → Fact) :
    evaluate check_dad72953b103_34 f = .opposed ↔ Opposed check_dad72953b103_34 f :=
  opposed_iff _ _
example : probes check_dad72953b103_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第二十一条（节选）　交通技术监控设备记录的违法行为录入道路交通违法信息管理系统后，公安机关交通管理部门应当提供查询服务。
阶段义务
-/
def check_58a46af76686_21 : Clause := .duty "交通技术监控设备记录的违法行为录入道路交通违法信息管理系统后" "公安机关交通管理部门" "提供查询服务"
theorem rule_58a46af76686_21 (f : Key → Fact) :
    evaluate check_58a46af76686_21 f = .opposed ↔ Opposed check_58a46af76686_21 f :=
  opposed_iff _ _
example : probes check_58a46af76686_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第四十九条（节选）　发生道路交通事故后，当事人应当主动接受公安机关交通管理部门的调查。
阶段义务
-/
def check_58a46af76686_49 : Clause := .duty "发生道路交通事故后" "当事人" "主动接受公安机关交通管理部门的调查"
theorem rule_58a46af76686_49 (f : Key → Fact) :
    evaluate check_58a46af76686_49 f = .opposed ↔ Opposed check_58a46af76686_49 f :=
  opposed_iff _ _
example : probes check_58a46af76686_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
