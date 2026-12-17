import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《四川省《中华人民共和国人民防空法》实施办法》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288224113b3d
县级以上人民政府必须将人民防空建设纳入国民经济和社会发展计划。

行为要求。主体为县级以上人民政府。仅核对“必须”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161288224113b3d

def checkRule
    («主体为县级以上人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_将人民防空建设纳入国民经济和社会发展计划» : Option Bool) : Option Bool :=
  if «主体为县级以上人民政府» && «已确认适用» then
    «行为_将人民防空建设纳入国民经济和社会发展计划»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161288224113b3d

/- 《四川省人民代表大会常务委员会关于促进全民阅读的决定》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b7ae5850
地方各级人民政府应当大力推进公共阅读服务均衡发展，完善公共阅读服务体系，建立健全阅读资源共建共享机制，公共阅读资源配置重点向贫困地区、民族地区、革命老区倾斜。

行为要求。主体为地方各级人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612817b7ae5850

def checkRule
    («主体为地方各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_大力推进公共阅读服务均衡发展，完善公共阅读服务体系，建立健全阅读资源共建共享机制，公共阅读资源配置重点向贫困地区、民族地区、革命老区倾斜» : Option Bool) : Option Bool :=
  if «主体为地方各级人民政府» && «已确认适用» then
    «行为_大力推进公共阅读服务均衡发展，完善公共阅读服务体系，建立健全阅读资源共建共享机制，公共阅读资源配置重点向贫困地区、民族地区、革命老区倾斜»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612817b7ae5850

/- 《四川省人民代表大会常务委员会关于制止和查处违法建设的决定》 · 原文第 23 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821541a630f
地方各级人民政府领导本行政区域内违法建设的制止和查处工作，组织和督促有关部门进一步建立健全防控和治理工作责任制

地方政府对违法建设的管理任务。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612821541a630f

def checkRule
    («领导制止和查处工作» : Bool)
    («组织督促有关部门建立健全责任制» : Bool) : Bool :=
  «领导制止和查处工作» && «组织督促有关部门建立健全责任制»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612821541a630f

/- 《四川省人民代表大会常务委员会关于加快实施创新驱动发展战略的决定》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128143ab454d9
全省各级人民政府及其部门应当推动各类创新主体打破壁垒开展深度合作，引导和支持企业、科研机构、高等院校、社会组织、创客等创新主体开展协同创新，充分释放人才、技术、资金、项目等创新要索的市场活力。

行为要求。主体为全省各级人民政府及其部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128143ab454d9

def checkRule
    («主体为全省各级人民政府及其部门» : Bool)
    («已确认适用» : Bool)
    («行为_推动各类创新主体打破壁垒开展深度合作，引导和支持企业、科研机构、高等院校、社会组织、创客等创新主体开展协同创新，充分释放人才、技术、资金、项目等创新要索的市场活力» : Option Bool) : Option Bool :=
  if «主体为全省各级人民政府及其部门» && «已确认适用» then
    «行为_推动各类创新主体打破壁垒开展深度合作，引导和支持企业、科研机构、高等院校、社会组织、创客等创新主体开展协同创新，充分释放人才、技术、资金、项目等创新要索的市场活力»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128143ab454d9

/- 《四川省人民代表大会常务委员会关于四川省监察委员会副主任、委员任免及主任、副主任、委员宪法宣誓有关事项的决定》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e29b37183
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282e29b37183

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282e29b37183

/- 《四川省人民代表大会常务委员会关于省人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f657709d12ef
一、现行地方性法规规定的行政机关职责和工作，《四川省机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，有关地方性法规规定尚未修改的，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位的，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5bb65c68cfd0166f657709d12ef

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

end LocalLaw.Excerpts.V2c90e5bb65c68cfd0166f657709d12ef

/- 《四川省农村能源条例》 · 原文第 200 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fc7fe4668
使用农村能源设施的个人应当遵守相关安全使用制度。

行为要求。主体为使用农村能源设施的个人。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161288fc7fe4668

def checkRule
    («主体为使用农村能源设施的个人» : Bool)
    («已确认适用» : Bool)
    («行为_遵守相关安全使用制度» : Option Bool) : Option Bool :=
  if «主体为使用农村能源设施的个人» && «已确认适用» then
    «行为_遵守相关安全使用制度»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161288fc7fe4668

/- 《四川省消毒管理条例》 · 原文第 30 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128853a363d23
本条例适用于四川省行政区域内需要消毒的物品、场所和从事消毒服务、消毒产品生产经营及监督监测管理的机构或个人。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128853a363d23

def checkRule
    («属于四川省行政区域内所指地域» : Bool)
    («属于所列对象或事项_需要消毒的物品、场所和从事消毒服务、消毒产品生产经营及监督监测管理的机构或个人» : Bool) : Bool :=
  «属于四川省行政区域内所指地域» && «属于所列对象或事项_需要消毒的物品、场所和从事消毒服务、消毒产品生产经营及监督监测管理的机构或个人»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128853a363d23

/- 《四川省粮食安全保障条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7e963c4f06
在本省行政区域内从事粮食生产、储备、流通、质量监管、应急等粮食安全保障活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808177e75f880178fd7e963c4f06

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事粮食生产、储备、流通、质量监管、应急等粮食安全保障活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_从事粮食生产、储备、流通、质量监管、应急等粮食安全保障活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808177e75f880178fd7e963c4f06
