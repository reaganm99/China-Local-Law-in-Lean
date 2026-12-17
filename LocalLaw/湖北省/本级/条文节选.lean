import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《湖北省人大常委会关于政府规章设定行政处罚罚款限额的规定》 · 原文第 23 行起
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b3d96d5fc7
非经营活动中的违反行政管理秩序行为，设定罚款数额不得超过5000元

非经营活动罚款设定上限。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.Vff8081817fd98341018063b3d96d5fc7

def checkRule
    («拟设罚款元» : Nat) : Bool :=
  decide («拟设罚款元» ≤ 5000)

theorem checks :
    checkRule 4999 = true ∧
    checkRule 5000 = true ∧
    checkRule 5001 = false := by decide

end LocalLaw.Excerpts.Vff8081817fd98341018063b3d96d5fc7

/- 《湖北省人民代表大会常务委员会关于加强对司法工作监督的决定》 · 原文第 83 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d7ab070bc
常务委员会应当将每年年中听取和审议司法机关半年工作情况的报告列入年度监督工作计划。

行为要求。主体为常务委员会。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282d7ab070bc

def checkRule
    («主体为常务委员会» : Bool)
    («已确认适用» : Bool)
    («行为_将每年年中听取和审议司法机关半年工作情况的报告列入年度监督工作计划» : Option Bool) : Option Bool :=
  if «主体为常务委员会» && «已确认适用» then
    «行为_将每年年中听取和审议司法机关半年工作情况的报告列入年度监督工作计划»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282d7ab070bc

/- 《湖北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cc1b93b714567
各级人民政府及其部门要自觉接受司法监督，积极配合检察机关依法开展查阅、利用行政执法卷宗材料和收集证据等调查核实工作；

工作要求。主体为各级人民政府及其部门。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016cc1b93b714567

def checkRule
    («主体为各级人民政府及其部门» : Bool)
    («已确认适用» : Bool)
    («行为_自觉接受司法监督，积极配合检察机关依法开展查阅、利用行政执法卷宗材料和收集证据等调查核实工作» : Option Bool) : Option Bool :=
  if «主体为各级人民政府及其部门» && «已确认适用» then
    «行为_自觉接受司法监督，积极配合检察机关依法开展查阅、利用行政执法卷宗材料和收集证据等调查核实工作»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016cc1b93b714567

/- 《湖北省人民代表大会常务委员会关于应税大气污染物和水污染物环境保护税具体适用税额及项目数的决定》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ff6c6737c
本决定自2018年1月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282ff6c6737c

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20180101)

theorem checks :
    checkRule 20171231 = false ∧
    checkRule 20180101 = true ∧
    checkRule 20180102 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282ff6c6737c

/- 《湖北省人民代表大会常务委员会关于授权省和设区的市、自治州人民政府为保障第七届世界军人运动会筹备和举办工作规定临时性行政措施的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a5ddc15030567
本决定自公布之日起施行，实施期限至2019年10月31日。

公布日至规定期限。只核对所列起止日，含首尾两日。
-/
namespace LocalLaw.Excerpts.V2c90e5bb6a291f86016a5ddc15030567

def checkRule
    («公布日期» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布日期» ≤ «查询日期» ∧ «查询日期» ≤ 20191031)

theorem checks :
    checkRule 20191031 20191030 = false ∧
    checkRule 20191030 20191030 = true ∧
    checkRule 20191030 20191031 = true ∧
    checkRule 20191030 20191101 = false := by decide

end LocalLaw.Excerpts.V2c90e5bb6a291f86016a5ddc15030567

/- 《湖北省人民代表大会常务委员会关于深入开展扫黑除恶专项斗争的决定》 · 原文第 38 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b6754470961
各级民政部门要会同相关部门严格资格审查，从源头杜绝“恶人”治村（社区）现象。

工作要求。主体为各级民政部门。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba64fa820601656b6754470961

def checkRule
    («主体为各级民政部门» : Bool)
    («已确认适用» : Bool)
    («行为_会同相关部门严格资格审查，从源头杜绝“恶人”治村（社区）现象» : Option Bool) : Option Bool :=
  if «主体为各级民政部门» && «已确认适用» then
    «行为_会同相关部门严格资格审查，从源头杜绝“恶人”治村（社区）现象»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba64fa820601656b6754470961

/- 《湖北省人民代表大会常务委员会关于省人民政府机构改革涉及省本级地方性法规规定的行政机关职责调整问题的决定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167bffd00d2298e
一、省本级地方性法规规定的行政机关职责和工作，《湖北省机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规规定尚未修改之前，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5ba65c68cf70167bffd00d2298e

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

end LocalLaw.Excerpts.V2c90e5ba65c68cf70167bffd00d2298e

/- 《湖北省人民代表大会常务委员会关于确定设区的市和自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281209cf5291
黄石市、十堰市、襄阳市、宜昌市、荆州市、荆门市、鄂州市、孝感市、黄冈市、咸宁市、随州市、恩施土家族苗族自治州人民代表大会及其常务委员会自2016年1月1日起，可以开始制定地方性法规。

开始制定地方性法规。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161281209cf5291

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20160101)

theorem checks :
    checkRule 20151231 = false ∧
    checkRule 20160101 = true ∧
    checkRule 20160102 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161281209cf5291

/- 《湖北省人民代表大会常务委员会关于耕地占用税具体适用税额标准的决定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbdfb1af0114a
江岸区、江汉区、硚口区、汉阳区、武昌区、青山区、洪山区、黄石港区、西塞山区、下陆区、铁山区、茅箭区、张湾区、樊城区、鄂城区、黄州区、西陵区、伍家岗区、点军区、猇亭区，每平方米四十五元；

江岸区等所列地区耕地占用税额。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V2c90e5b96c128b4c016cbdfb1af0114a

def checkRule
    («每平方米税额分» : Nat) : Bool :=
  decide («每平方米税额分» = 4500)

theorem checks :
    checkRule 4499 = false ∧
    checkRule 4500 = true ∧
    checkRule 4501 = false := by decide

end LocalLaw.Excerpts.V2c90e5b96c128b4c016cbdfb1af0114a

/- 《湖北省人民代表大会常务委员会关于进一步加强人民法院执行工作的决定》 · 原文第 49 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f98ec83a4c
有关单位应当在法定职责范围内，不断完善公民、法人、其他组织的财产及身份信息实名登记和信用采集制度，健全信息管理体制和通报机制，并与人民法院实现相关信息的互联互通和资源共享。

行为要求。主体为有关单位。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f98ec83a4c

def checkRule
    («主体为有关单位» : Bool)
    («已确认适用» : Bool)
    («行为_在法定职责范围内，不断完善公民、法人、其他组织的财产及身份信息实名登记和信用采集制度，健全信息管理体制和通报机制，并与人民法院实现相关信息的互联互通和资源共享» : Option Bool) : Option Bool :=
  if «主体为有关单位» && «已确认适用» then
    «行为_在法定职责范围内，不断完善公民、法人、其他组织的财产及身份信息实名登记和信用采集制度，健全信息管理体制和通报机制，并与人民法院实现相关信息的互联互通和资源共享»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f98ec83a4c

/- 《湖北省人民代表大会常务委员会关于进一步推进预算绩效管理的决定》 · 原文第 57 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d7e2870c0
各预算部门应当将绩效报告、评价结果等绩效管理信息依法向社会公开；

行为要求。主体为各预算部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282d7e2870c0

def checkRule
    («主体为各预算部门» : Bool)
    («已确认适用» : Bool)
    («行为_将绩效报告、评价结果等绩效管理信息依法向社会公开» : Option Bool) : Option Bool :=
  if «主体为各预算部门» && «已确认适用» then
    «行为_将绩效报告、评价结果等绩效管理信息依法向社会公开»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282d7e2870c0

/- 《湖北省历史文化名城名镇名村保护条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a11ea784402cf3
本条例适用于本省行政区域内历史文化名城、名镇、名村（含保护范围内的历史文化街区、历史地段和历史建筑）的保护利用与管理。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081819ff54a6401a11ea784402cf3

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_历史文化名城、名镇、名村（含保护范围内的历史文化街区、历史地段和历史建筑）的保护利用与管理» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_历史文化名城、名镇、名村（含保护范围内的历史文化街区、历史地段和历史建筑）的保护利用与管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081819ff54a6401a11ea784402cf3

/- 《湖北省国家工作人员宪法宣誓组织办法》 · 原文第 48 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b76f121096f
宣誓人员应当着装整洁、得体。

行为要求。主体为宣誓人员。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba64fa820601656b76f121096f

def checkRule
    («主体为宣誓人员» : Bool)
    («已确认适用» : Bool)
    («行为_着装整洁、得体» : Option Bool) : Option Bool :=
  if «主体为宣誓人员» && «已确认适用» then
    «行为_着装整洁、得体»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba64fa820601656b76f121096f
