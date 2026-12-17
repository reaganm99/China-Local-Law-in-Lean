import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《河南省专业技术人员继续教育条例》 · 原文第 30 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b048c7a75
本条例适用于本省行政区域内事业、企业单位的在职专业技术人员。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161283b048c7a75

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_事业、企业单位的在职专业技术人员» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_事业、企业单位的在职专业技术人员»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161283b048c7a75

/- 《河南省人大常委会关于努力夺取传染性非典型肺炎防治工作和经济建设双胜利的决议》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1aa8f1145
全省各级人民政府要在认真总结前段工作的基础上，继续按照党中央、国务院的指示和省委的部署，进一步加强领导，密切关注疫情动态，把各项应对措施落到实处。

工作要求。主体为全省各级人民政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d1aa8f1145

def checkRule
    («主体为全省各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_在认真总结前段工作的基础上，继续按照党中央、国务院的指示和省委的部署，进一步加强领导，密切关注疫情动态，把各项应对措施落到实处» : Option Bool) : Option Bool :=
  if «主体为全省各级人民政府» && «已确认适用» then
    «行为_在认真总结前段工作的基础上，继续按照党中央、国务院的指示和省委的部署，进一步加强领导，密切关注疫情动态，把各项应对措施落到实处»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d1aa8f1145

/- 《河南省人大常委会关于进一步加强城乡规划监督工作的决定》 · 原文第 40 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec0bfc2bbe
对省域城镇体系规划审议的重点是：城镇空间布局和规模控制是否适度；

省域规划中的适度性审议。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127ec0bfc2bbe

def checkRule
    («审议城镇空间布局是否适度» : Bool)
    («审议规模控制是否适度» : Bool) : Bool :=
  «审议城镇空间布局是否适度» && «审议规模控制是否适度»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127ec0bfc2bbe

/- 《河南省人民代表大会常务委员会关于《河南省建设文化强省规划纲要》的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d75da01655
各级政府要增强建设文化强省的时代紧迫感和历史责任感，解放思想、振奋精神，抓住当前有利时机，开拓创新，加快建设文化强省的步伐。

工作要求。主体为各级政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d75da01655

def checkRule
    («主体为各级政府» : Bool)
    («已确认适用» : Bool)
    («行为_增强建设文化强省的时代紧迫感和历史责任感，解放思想、振奋精神，抓住当前有利时机，开拓创新，加快建设文化强省的步伐» : Option Bool) : Option Bool :=
  if «主体为各级政府» && «已确认适用» then
    «行为_增强建设文化强省的时代紧迫感和历史责任感，解放思想、振奋精神，抓住当前有利时机，开拓创新，加快建设文化强省的步伐»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d75da01655

/- 《河南省人民代表大会常务委员会关于促进中原经济区建设的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddbd901c84
各级国家机关、各人民团体和广大人民要深刻认识建设中原经济区的重大意义，科学谋划，开拓进取，不断开创中原经济区建设新局面。

中原经济区建设的两项要求。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127ddbd901c84

def checkRule
    («科学谋划» : Bool)
    («开拓进取» : Bool) : Bool :=
  «科学谋划» && «开拓进取»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127ddbd901c84

/- 《河南省人民代表大会常务委员会关于促进全民阅读的决定》 · 原文第 66 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a61f3610f05cf
全民阅读主管部门应当定期组织相关专家评选推荐面向不同读者群体的优秀出版物，并优先纳入各类全民阅读采购计划。

行为要求。主体为全民阅读主管部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5b96a292396016a61f3610f05cf

def checkRule
    («主体为全民阅读主管部门» : Bool)
    («已确认适用» : Bool)
    («行为_定期组织相关专家评选推荐面向不同读者群体的优秀出版物，并优先纳入各类全民阅读采购计划» : Option Bool) : Option Bool :=
  if «主体为全民阅读主管部门» && «已确认适用» then
    «行为_定期组织相关专家评选推荐面向不同读者群体的优秀出版物，并优先纳入各类全民阅读采购计划»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5b96a292396016a61f3610f05cf

/- 《河南省人民代表大会常务委员会关于促进河南省全面建成小康社会加快现代化建设的决议》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d1f323d8
全省各级人民政府及其部门要坚定不移实施《战略纲要》，用《战略纲要》统领工作全局。

工作要求。主体为全省各级人民政府及其部门。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127e4d1f323d8

def checkRule
    («主体为全省各级人民政府及其部门» : Bool)
    («已确认适用» : Bool)
    («行为_坚定不移实施《战略纲要》，用《战略纲要》统领工作全局» : Option Bool) : Option Bool :=
  if «主体为全省各级人民政府及其部门» && «已确认适用» then
    «行为_坚定不移实施《战略纲要》，用《战略纲要》统领工作全局»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127e4d1f323d8

/- 《河南省人民代表大会常务委员会关于全面加强生态环境保护  依法推动打好污染防治攻坚战  让中原更加出彩的决议》 · 原文第 49 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92ac856695b
各级各部门要严格执行生态环境保护法律制度,加大环境执法监管力度，开展环境保护督察督政。

工作要求。主体为各级各部门。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5bb65c68cfd0167f92ac856695b

def checkRule
    («主体为各级各部门» : Bool)
    («已确认适用» : Bool)
    («行为_严格执行生态环境保护法律制度,加大环境执法监管力度，开展环境保护督察督政» : Option Bool) : Option Bool :=
  if «主体为各级各部门» && «已确认适用» then
    «行为_严格执行生态环境保护法律制度,加大环境执法监管力度，开展环境保护督察督政»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5bb65c68cfd0167f92ac856695b

/- 《河南省人民代表大会常务委员会关于加强基层文化设施建设有关问题的决议》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d365c91297
各级政府要鼓励企业事业单位、社会团体和个人等社会力量对社会公益性文化活动、项目和文化设施建设等进行捐赠。

工作要求。主体为各级政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d365c91297

def checkRule
    («主体为各级政府» : Bool)
    («已确认适用» : Bool)
    («行为_鼓励企业事业单位、社会团体和个人等社会力量对社会公益性文化活动、项目和文化设施建设等进行捐赠» : Option Bool) : Option Bool :=
  if «主体为各级政府» && «已确认适用» then
    «行为_鼓励企业事业单位、社会团体和个人等社会力量对社会公益性文化活动、项目和文化设施建设等进行捐赠»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d365c91297

/- 《河南省人民代表大会常务委员会关于加强对司法工作监督的决议》 · 原文第 47 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128438f97030c
各级人大常委会信访工作机构要依照《河南省信访条例》履行好自己的职责。

工作要求。主体为各级人大常委会信访工作机构。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128438f97030c

def checkRule
    («主体为各级人大常委会信访工作机构» : Bool)
    («已确认适用» : Bool)
    («行为_依照《河南省信访条例》履行好自己的职责» : Option Bool) : Option Bool :=
  if «主体为各级人大常委会信访工作机构» && «已确认适用» then
    «行为_依照《河南省信访条例》履行好自己的职责»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128438f97030c

/- 《河南省人民代表大会常务委员会关于加强新形势下就业工作的决定》 · 原文第 39 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d35d1e128f
各级人大代表要充分发挥模范带头作用，想方设法为发展经济、促进就业贡献力量。

工作要求。主体为各级人大代表。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d35d1e128f

def checkRule
    («主体为各级人大代表» : Bool)
    («已确认适用» : Bool)
    («行为_充分发挥模范带头作用，想方设法为发展经济、促进就业贡献力量» : Option Bool) : Option Bool :=
  if «主体为各级人大代表» && «已确认适用» then
    «行为_充分发挥模范带头作用，想方设法为发展经济、促进就业贡献力量»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d35d1e128f

/- 《河南省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=ff8080816e5f2a0a016e5f45f188014f
司法行政部门应当加快生态环境损害等领域司法鉴定机构的建设和培育，依法规范司法鉴定行为；

行为要求。主体为司法行政部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816e5f2a0a016e5f45f188014f

def checkRule
    («主体为司法行政部门» : Bool)
    («已确认适用» : Bool)
    («行为_加快生态环境损害等领域司法鉴定机构的建设和培育，依法规范司法鉴定行为» : Option Bool) : Option Bool :=
  if «主体为司法行政部门» && «已确认适用» then
    «行为_加快生态环境损害等领域司法鉴定机构的建设和培育，依法规范司法鉴定行为»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816e5f2a0a016e5f45f188014f

/- 《河南省人民代表大会常务委员会关于加强结核病防治工作的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7f5fc272e
财政部门要合理安排本级结核病防治经费，并会同有关部门做好经费使用监督和评估。

工作要求。主体为财政部门。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127e7f5fc272e

def checkRule
    («主体为财政部门» : Bool)
    («已确认适用» : Bool)
    («行为_合理安排本级结核病防治经费，并会同有关部门做好经费使用监督和评估» : Option Bool) : Option Bool :=
  if «主体为财政部门» && «已确认适用» then
    «行为_合理安排本级结核病防治经费，并会同有关部门做好经费使用监督和评估»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127e7f5fc272e

/- 《河南省人民代表大会常务委员会关于加快发展循环经济的决定》 · 原文第 49 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da36ca191c
各级人大常委会应结合实际，制定促进本行政区域循环经济发展的规范性文件；定期听取本级人民政府关于本行政区域内循环经济发展情况的报告

循环经济工作的两项要求。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127da36ca191c

def checkRule
    («制定促进循环经济发展的规范性文件» : Bool)
    («定期听取同级政府有关报告» : Bool) : Bool :=
  «制定促进循环经济发展的规范性文件» && «定期听取同级政府有关报告»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127da36ca191c

/- 《河南省人民代表大会常务委员会关于河南省耕地占用税适用税额的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1ae08d5c24ec
郑州、洛阳市市辖区每平方米38元

郑州洛阳市辖区耕地占用税额。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V2c90e5b96c128b4c016d1ae08d5c24ec

def checkRule
    («每平方米税额分» : Nat) : Bool :=
  decide («每平方米税额分» = 3800)

theorem checks :
    checkRule 3799 = false ∧
    checkRule 3800 = true ∧
    checkRule 3801 = false := by decide

end LocalLaw.Excerpts.V2c90e5b96c128b4c016d1ae08d5c24ec

/- 《河南省人民代表大会常务委员会关于深入开展青年志愿服务活动的决定》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4bfac23c6
任何单位和个人不得侵占、私分或者挪用协会的资产。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127e4bfac23c6

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_侵占、私分或者挪用协会的资产» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_侵占、私分或者挪用协会的资产».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127e4bfac23c6

/- 《河南省人民代表大会常务委员会关于环境保护税我省适用税额和应税污染物项目数的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe78a736c
本决定自2018年1月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282fe78a736c

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20180101)

theorem checks :
    checkRule 20171231 = false ∧
    checkRule 20180101 = true ∧
    checkRule 20180102 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282fe78a736c

/- 《河南省人民代表大会常务委员会关于省人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168703cbbfd15bd
一、现行地方性法规规定的行政机关职责和工作，《河南省机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规规定尚未修改之前，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5b9681cdbbd0168703cbbfd15bd

def checkRule
    («属于方案调整的职责» : Bool)
    («相关法规尚未修改» : Bool)
    («职责尚未调整到位» : Bool) : Bool :=
  «属于方案调整的职责» && «相关法规尚未修改» && «职责尚未调整到位»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.V2c90e5b9681cdbbd0168703cbbfd15bd

/- 《河南省人民代表大会常务委员会关于确定南阳、焦作、平顶山、开封、安阳、鹤壁、驻马店、漯河市人民代表大会及其常务委员会开始制定地方性法规的时间的决定》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddc88b1c90
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127ddc88b1c90

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127ddc88b1c90

/- 《河南省人民代表大会常务委员会关于确定新乡、濮阳、许昌、三门峡、商丘、周口、信阳市人民代表大会及其常务委员会开始制定地方性法规的时间的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec08ba2bba
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127ec08ba2bba

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127ec08ba2bba

/- 《河南省人民代表大会常务委员会关于进一步加强检察机关法律监督的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d05199101d
各级检察机关要进一步加大法律监督力度，着重解决司法不公、诉讼违法等突出问题。

工作要求。主体为各级检察机关。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d05199101d

def checkRule
    («主体为各级检察机关» : Bool)
    («已确认适用» : Bool)
    («行为_进一步加大法律监督力度，着重解决司法不公、诉讼违法等突出问题» : Option Bool) : Option Bool :=
  if «主体为各级检察机关» && «已确认适用» then
    «行为_进一步加大法律监督力度，着重解决司法不公、诉讼违法等突出问题»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d05199101d

/- 《河南省人民代表大会常务委员会关于进一步加强省地方税务工作的决议》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7beee26ef
各级人民政府要加强领导，关心和支持地方税务工作，促进地税执法工作顺利开展。

工作要求。主体为各级人民政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127e7beee26ef

def checkRule
    («主体为各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_加强领导，关心和支持地方税务工作，促进地税执法工作顺利开展» : Option Bool) : Option Bool :=
  if «主体为各级人民政府» && «已确认适用» then
    «行为_加强领导，关心和支持地方税务工作，促进地税执法工作顺利开展»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127e7beee26ef

/- 《河南省人民代表大会常务委员会关于进一步加快我省旅游业发展的决议》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de43221d07
各级政府要高度重视并切实做好旅游安全工作。

工作要求。主体为各级政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127de43221d07

def checkRule
    («主体为各级政府» : Bool)
    («已确认适用» : Bool)
    («行为_高度重视并切实做好旅游安全工作» : Option Bool) : Option Bool :=
  if «主体为各级政府» && «已确认适用» then
    «行为_高度重视并切实做好旅游安全工作»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127de43221d07

/- 《河南省人民代表大会常务委员会关于进一步学习和贯彻实施宪法的决定》 · 原文第 39 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb6f5c2b0e
各级司法机关要严格履行宪法和法律赋予的职责，执法为民，公正司法。

工作要求。主体为各级司法机关。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127eb6f5c2b0e

def checkRule
    («主体为各级司法机关» : Bool)
    («已确认适用» : Bool)
    («行为_严格履行宪法和法律赋予的职责，执法为民，公正司法» : Option Bool) : Option Bool :=
  if «主体为各级司法机关» && «已确认适用» then
    «行为_严格履行宪法和法律赋予的职责，执法为民，公正司法»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127eb6f5c2b0e

/- 《河南省人民代表大会常务委员会关于郑州铁路运输中级人民法院，郑州、洛阳铁路运输法院和铁路运输检察院有关法官检察官职务任免问题的决定》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f40fc0341b
一、郑州铁路运输中级人民法院，郑州、洛阳铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员，由河南省高级人民法院院长提请河南省人民代表大会常务委员会任免

所列法院职务任免程序。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f40fc0341b

def checkRule
    («省高级人民法院院长提请» : Bool)
    («省人大常委会任免» : Bool) : Bool :=
  «省高级人民法院院长提请» && «省人大常委会任免»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f40fc0341b

/- 《河南省第六届人民代表大会关于进一步开展全民义务植树运动的决议》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284769a3067f
凡是条件具备的地方，男性十八至六十周岁，女性十八至五十五周岁，除丧失劳动能力者外，每人每年必须义务植树三至五棵。

年度义务植树。只判断进入所列义务范围且年度棵数符合区间，范围外也返回 false。性别按原文两档输入。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161284769a3067f

def checkRule
    («是否当地条件具备» : Bool)
    («是否有劳动能力» : Bool)
    («是否男性» : Bool)
    («周岁» : Nat)
    («年植树棵数» : Nat) : Bool :=
  decide («是否当地条件具备» = true ∧ «是否有劳动能力» = true ∧ 18 ≤ «周岁» ∧ «周岁» ≤ (if «是否男性» then 60 else 55) ∧ 3 ≤ «年植树棵数» ∧ «年植树棵数» ≤ 5)

theorem checks :
    checkRule true true true 60 3 = true ∧
    checkRule true true false 55 5 = true ∧
    checkRule true true false 56 4 = false ∧
    checkRule true true true 61 4 = false ∧
    checkRule true true false 17 3 = false ∧
    checkRule true false true 40 3 = false ∧
    checkRule true true false 18 2 = false ∧
    checkRule true true true 18 6 = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161284769a3067f
