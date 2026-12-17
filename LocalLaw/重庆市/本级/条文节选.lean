import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《重庆市人民代表大会常务委员会关于依法全力开展新冠肺炎疫情防控工作的决定》 · 原文第 88 行起
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170be415b5172e4
接受举报的机关应当及时调查处理。

行为要求。主体为接受举报的机关。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816fbc57c10170be415b5172e4

def checkRule
    («主体为接受举报的机关» : Bool)
    («已确认适用» : Bool)
    («行为_及时调查处理» : Option Bool) : Option Bool :=
  if «主体为接受举报的机关» && «已确认适用» then
    «行为_及时调查处理»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816fbc57c10170be415b5172e4

/- 《重庆市人民代表大会常务委员会关于保障和促进统筹城乡综合配套改革试验工作的决定》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb70e23c5a
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127fb70e23c5a

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127fb70e23c5a

/- 《重庆市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整有关问题的决定》 · 原文第 22 行起
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016705afe65b1406
一、现行地方性法规规定的行政机关职责和工作，《重庆市机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规规定修改之前，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5b965c6ae13016705afe65b1406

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

end LocalLaw.Excerpts.V2c90e5b965c6ae13016705afe65b1406

/- 《重庆市人民代表大会常务委员会关于黔江区享受有关民族优惠政策的决定》 · 原文第 21 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800734d41c7
黔江区享受本市规定的有关民族优惠政策。

民族优惠政策适用分支。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612800734d41c7

def checkRule
    («地区为黔江区» : Bool)
    («属本市规定的有关民族优惠政策» : Bool) : Bool :=
  «地区为黔江区» && «属本市规定的有关民族优惠政策»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612800734d41c7

/- 《重庆市合同格式条款监督条例》 · 原文第 134 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128798afd36bd
工商行政管理部门应当在听证会结束后十个工作日内书面答复提供方。

行为要求。主体为工商行政管理部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128798afd36bd

def checkRule
    («主体为工商行政管理部门» : Bool)
    («已确认适用» : Bool)
    («行为_在听证会结束后十个工作日内书面答复提供方» : Option Bool) : Option Bool :=
  if «主体为工商行政管理部门» && «已确认适用» then
    «行为_在听证会结束后十个工作日内书面答复提供方»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128798afd36bd

/- 《重庆市宗教事务条例》 · 原文第 197 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b72e0322022c3
管理组织成员应当按照有关规定，经民主协商推选产生，并报该场所的登记管理机关备案。

行为要求。主体为管理组织成员。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016b72e0322022c3

def checkRule
    («主体为管理组织成员» : Bool)
    («已确认适用» : Bool)
    («行为_按照有关规定，经民主协商推选产生，并报该场所的登记管理机关备案» : Option Bool) : Option Bool :=
  if «主体为管理组织成员» && «已确认适用» then
    «行为_按照有关规定，经民主协商推选产生，并报该场所的登记管理机关备案»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016b72e0322022c3

/- 《重庆市数据条例》 · 原文第 42 行起
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffcc722391725
本市行政区域内数据处理和安全管理，数据资源汇聚、共享和开放，数据要素市场培育，数据发展应用和区域协同等活动适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817fd98341017ffcc722391725

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_数据处理和安全管理，数据资源汇聚、共享和开放，数据要素市场培育，数据发展应用和区域协同等活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_数据处理和安全管理，数据资源汇聚、共享和开放，数据要素市场培育，数据发展应用和区域协同等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817fd98341017ffcc722391725

/- 《重庆市水利工程管理条例》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5686b40630
本市行政区域内水利工程的建设、管理和利用，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181842c261c01842d5686b40630

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_水利工程的建设、管理和利用» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_水利工程的建设、管理和利用»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181842c261c01842d5686b40630
