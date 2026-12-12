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

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_e41234da860d_8 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_e41234da860d_8 (f : Key → Fact) :
    evaluate check_e41234da860d_8 f = .opposed ↔ Opposed check_e41234da860d_8 f :=
  opposed_iff _ _
example : probes check_e41234da860d_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第十七条（节选）　对有关专门委员会或者工作委员会的重要的审查意见没有采纳的，应当向有关专门委员会或者工作委员会反馈。
条件义务
-/
def check_e41234da860d_17 : Clause := .duty "对有关专门委员会或者工作委员会的重要的审查意见没有采纳的" "" "向有关专门委员会或者工作委员会反馈"
theorem rule_e41234da860d_17 (f : Key → Fact) :
    evaluate check_e41234da860d_17 f = .opposed ↔ Opposed check_e41234da860d_17 f :=
  opposed_iff _ _
example : probes check_e41234da860d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第八条（节选）　需要进行现场踏勘、现场核查、技术审查、听证论证的，应当及时安排、限时办结。
条件义务
-/
def check_3c6a2eefc720_8 : Clause := .duty "需要进行现场踏勘、现场核查、技术审查、听证论证的" "" "及时安排、限时办结"
theorem rule_3c6a2eefc720_8 (f : Key → Fact) :
    evaluate check_3c6a2eefc720_8 f = .opposed ↔ Opposed check_3c6a2eefc720_8 f :=
  opposed_iff _ _
example : probes check_3c6a2eefc720_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第九条（节选）　具备业主大会成立条件的，街道办事处、乡镇人民政府应当按照规定及时指导召开首次业主大会会议。
条件义务
-/
def check_abd2098a1b60_9 : Clause := .duty "具备业主大会成立条件的" "街道办事处、乡镇人民政府" "按照规定及时指导召开首次业主大会会议"
theorem rule_abd2098a1b60_9 (f : Key → Fact) :
    evaluate check_abd2098a1b60_9 f = .opposed ↔ Opposed check_abd2098a1b60_9 f :=
  opposed_iff _ _
example : probes check_abd2098a1b60_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第十二条（节选）　采用电子投票方式表决的，应当在市人民政府物业管理主管部门无偿提供的物业管理服务信息系统中进行。
条件义务
-/
def check_abd2098a1b60_12 : Clause := .duty "采用电子投票方式表决的" "" "在市人民政府物业管理主管部门无偿提供的物业管理服务信息系统中进行"
theorem rule_abd2098a1b60_12 (f : Key → Fact) :
    evaluate check_abd2098a1b60_12 f = .opposed ↔ Opposed check_abd2098a1b60_12 f :=
  opposed_iff _ _
example : probes check_abd2098a1b60_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第二十七条（节选）　业主委员会、业主对公开内容提出异议的，物业服务企业应当及时书面说明。
条件义务
-/
def check_abd2098a1b60_27 : Clause := .duty "业主委员会、业主对公开内容提出异议的" "物业服务企业" "及时书面说明"
theorem rule_abd2098a1b60_27 (f : Key → Fact) :
    evaluate check_abd2098a1b60_27 f = .opposed ↔ Opposed check_abd2098a1b60_27 f :=
  opposed_iff _ _
example : probes check_abd2098a1b60_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第十九条（节选）　携带犬只乘坐出租车、网约车的，应当征得驾驶员和同乘人员的同意。
条件义务
-/
def check_4f3fb5581378_19 : Clause := .duty "携带犬只乘坐出租车、网约车的" "" "征得驾驶员和同乘人员的同意"
theorem rule_4f3fb5581378_19 (f : Key → Fact) :
    evaluate check_4f3fb5581378_19 f = .opposed ↔ Opposed check_4f3fb5581378_19 f :=
  opposed_iff _ _
example : probes check_4f3fb5581378_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第二十条（节选）　携带外出的，应当为犬只佩戴嘴套并束犬绳或者装入犬笼。
条件义务
-/
def check_4f3fb5581378_20 : Clause := .duty "携带外出的" "" "为犬只佩戴嘴套并束犬绳或者装入犬笼"
theorem rule_4f3fb5581378_20 (f : Key → Fact) :
    evaluate check_4f3fb5581378_20 f = .opposed ↔ Opposed check_4f3fb5581378_20 f :=
  opposed_iff _ _
example : probes check_4f3fb5581378_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第二十八条（节选）　取用地下水的单位和个人应当按照有关标准安装取用水计量设施，并保证其正常运行。
并列义务
-/
def check_399ec06182be_28 : Clause := .both "取用地下水的单位和个人" "按照有关标准安装取用水计量设施" "保证其正常运行"
theorem rule_399ec06182be_28 (f : Key → Fact) :
    evaluate check_399ec06182be_28 f = .opposed ↔ Opposed check_399ec06182be_28 f :=
  opposed_iff _ _
example : probes check_399ec06182be_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第十条（节选）　新建、改建、扩建项目需要配套建设排水设施的，应当与建设项目主体工程同时设计、同时施工、同时投入使用。
条件义务
-/
def check_7cad9ed62e72_10 : Clause := .duty "新建、改建、扩建项目需要配套建设排水设施的" "" "与建设项目主体工程同时设计、同时施工、同时投入使用"
theorem rule_7cad9ed62e72_10 (f : Key → Fact) :
    evaluate check_7cad9ed62e72_10 f = .opposed ↔ Opposed check_7cad9ed62e72_10 f :=
  opposed_iff _ _
example : probes check_7cad9ed62e72_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第十三条（节选）　新建、改建、扩建居民小区、商场等建筑及其配套设施的，建设单位应当在住宅阳台（露台）、地下车库等用水部位设置污水管道。
条件义务
-/
def check_7cad9ed62e72_13 : Clause := .duty "新建、改建、扩建居民小区、商场等建筑及其配套设施的" "建设单位" "在住宅阳台（露台）、地下车库等用水部位设置污水管道"
theorem rule_7cad9ed62e72_13 (f : Key → Fact) :
    evaluate check_7cad9ed62e72_13 f = .opposed ↔ Opposed check_7cad9ed62e72_13 f :=
  opposed_iff _ _
example : probes check_7cad9ed62e72_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第十八条（节选）　从事工业、建筑、餐饮、医疗、洗浴、洗车等活动的企业事业单位、个体工商户（以下称排水户）向城市排水设施排放污水的，应当按照国家和省规定的条件、程序向排水主管部门申请领取污水排入排水管网许可证。
条件义务
-/
def check_7cad9ed62e72_18 : Clause := .duty "从事工业、建筑、餐饮、医疗、洗浴、洗车等活动的企业事业单位、个体工商户（以下称排水户）向城市排水设施排放污水的" "" "按照国家和省规定的条件、程序向排水主管部门申请领取污水排入排水管网许可证"
theorem rule_7cad9ed62e72_18 (f : Key → Fact) :
    evaluate check_7cad9ed62e72_18 f = .opposed ↔ Opposed check_7cad9ed62e72_18 f :=
  opposed_iff _ _
example : probes check_7cad9ed62e72_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第九条（节选）　市、县（市）人民政府应当组织城乡规划行政主管部门和城市绿化行政主管部门共同编制城市绿地系统规划，并纳入城市总体规划。
并列义务
-/
def check_a46551985046_9 : Clause := .both "市、县（市）人民政府" "组织城乡规划行政主管部门和城市绿化行政主管部门共同编制城市绿地系统规划" "纳入城市总体规划"
theorem rule_a46551985046_9 (f : Key → Fact) :
    evaluate check_a46551985046_9 f = .opposed ↔ Opposed check_a46551985046_9 f :=
  opposed_iff _ _
example : probes check_a46551985046_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第十八条（节选）　城市高架道路、轨道交通等市政公用设施具备垂直绿化条件的，应当实施垂直绿化。
条件义务
-/
def check_a46551985046_18 : Clause := .duty "城市高架道路、轨道交通等市政公用设施具备垂直绿化条件的" "" "实施垂直绿化"
theorem rule_a46551985046_18 (f : Key → Fact) :
    evaluate check_a46551985046_18 f = .opposed ↔ Opposed check_a46551985046_18 f :=
  opposed_iff _ _
example : probes check_a46551985046_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第二十九条（节选）　因抢险救灾和处理突发事件确需修剪、砍伐树木的，有关部门应当及时报告城市绿化行政主管部门和绿地管理责任单位。
条件义务
-/
def check_a46551985046_29 : Clause := .duty "因抢险救灾和处理突发事件确需修剪、砍伐树木的" "有关部门" "及时报告城市绿化行政主管部门和绿地管理责任单位"
theorem rule_a46551985046_29 (f : Key → Fact) :
    evaluate check_a46551985046_29 f = .opposed ↔ Opposed check_a46551985046_29 f :=
  opposed_iff _ _
example : probes check_a46551985046_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第十五条（节选）　燃气经营企业、瓶装燃气供应站、车用加气站从事气瓶充装活动的，应当依法取得气瓶充装许可证。
条件义务
-/
def check_20b1da958355_15 : Clause := .duty "燃气经营企业、瓶装燃气供应站、车用加气站从事气瓶充装活动的" "" "依法取得气瓶充装许可证"
theorem rule_20b1da958355_15 (f : Key → Fact) :
    evaluate check_20b1da958355_15 f = .opposed ↔ Opposed check_20b1da958355_15 f :=
  opposed_iff _ _
example : probes check_20b1da958355_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第十七条（节选）　未依法取得特许经营权的，不得从事管道燃气经营活动。
条件禁止
-/
def check_20b1da958355_17 : Clause := .ban "未依法取得特许经营权的" "" "从事管道燃气经营活动"
theorem rule_20b1da958355_17 (f : Key → Fact) :
    evaluate check_20b1da958355_17 f = .opposed ↔ Opposed check_20b1da958355_17 f :=
  opposed_iff _ _
example : probes check_20b1da958355_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第三十三条（节选）　市、县（市、区）人民政府燃气管理部门应当会同自然资源和规划等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。
并列义务
-/
def check_20b1da958355_33 : Clause := .both "市、县（市、区）人民政府燃气管理部门" "会同自然资源和规划等有关部门按照国家有关标准和规定划定燃气设施保护范围" "向社会公布"
theorem rule_20b1da958355_33 (f : Key → Fact) :
    evaluate check_20b1da958355_33 f = .opposed ↔ Opposed check_20b1da958355_33 f :=
  opposed_iff _ _
example : probes check_20b1da958355_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第五条（节选）　公共消防设施、消防装备不足或者不适应实际需要的，应当及时增建、改建、配置或者进行技术改造。
条件义务
-/
def check_d5d737dec897_5 : Clause := .duty "公共消防设施、消防装备不足或者不适应实际需要的" "" "及时增建、改建、配置或者进行技术改造"
theorem rule_d5d737dec897_5 (f : Key → Fact) :
    evaluate check_d5d737dec897_5 f = .opposed ↔ Opposed check_d5d737dec897_5 f :=
  opposed_iff _ _
example : probes check_d5d737dec897_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第八条（节选）　建筑物、构筑物设有火灾自动报警系统等自动消防设施的，应当按照规定接入消防设施联网监测系统。
条件义务
-/
def check_d5d737dec897_8 : Clause := .duty "建筑物、构筑物设有火灾自动报警系统等自动消防设施的" "" "按照规定接入消防设施联网监测系统"
theorem rule_d5d737dec897_8 (f : Key → Fact) :
    evaluate check_d5d737dec897_8 f = .opposed ↔ Opposed check_d5d737dec897_8 f :=
  opposed_iff _ _
example : probes check_d5d737dec897_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第十三条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_3e9bab3be2d2_13 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_3e9bab3be2d2_13 (f : Key → Fact) :
    evaluate check_3e9bab3be2d2_13 f = .opposed ↔ Opposed check_3e9bab3be2d2_13 f :=
  opposed_iff _ _
example : probes check_3e9bab3be2d2_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第二十五条（节选）　未取得许可证的，不得从事城市生活垃圾经营性活动。
条件禁止
-/
def check_3e9bab3be2d2_25 : Clause := .ban "未取得许可证的" "" "从事城市生活垃圾经营性活动"
theorem rule_3e9bab3be2d2_25 (f : Key → Fact) :
    evaluate check_3e9bab3be2d2_25 f = .opposed ↔ Opposed check_3e9bab3be2d2_25 f :=
  opposed_iff _ _
example : probes check_3e9bab3be2d2_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第八条（节选）　未取得非物质文化遗产代表性项目保护单位、代表性传承人资格的，不得以项目保护单位、代表性传承人的名义开展传承、传播活动。
条件禁止
-/
def check_32ac79206290_8 : Clause := .ban "未取得非物质文化遗产代表性项目保护单位、代表性传承人资格的" "" "以项目保护单位、代表性传承人的名义开展传承、传播活动"
theorem rule_32ac79206290_8 (f : Key → Fact) :
    evaluate check_32ac79206290_8 f = .opposed ↔ Opposed check_32ac79206290_8 f :=
  opposed_iff _ _
example : probes check_32ac79206290_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
