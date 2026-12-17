import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《吉林省个体工商户条例》 · 原文第 53 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d45e57cc0
凡在吉林省行政区域内从事个体生产、经营、服务以及与之相关活动的单位和个人均应遵守本条例。

适用范围。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161283d45e57cc0

def checkRule
    («在吉林省行政区域内» : Bool)
    («从事个体生产经营服务或相关活动的单位或个人» : Bool) : Bool :=
  «在吉林省行政区域内» && «从事个体生产经营服务或相关活动的单位或个人»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161283d45e57cc0

/- 《吉林省义务教育条例》 · 原文第 47 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c92240b59
在本省行政区域内实施义务教育适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161284c92240b59

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_实施义务教育» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_实施义务教育»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161284c92240b59

/- 《吉林省产品质量监督条例》 · 原文第 108 行起
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fdf0c7059fd
产品质量检验机构必须具备相应的检测条件和能力。

行为要求。主体为产品质量检验机构。仅核对“必须”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80818186024df301860fdf0c7059fd

def checkRule
    («主体为产品质量检验机构» : Bool)
    («已确认适用» : Bool)
    («行为_具备相应的检测条件和能力» : Option Bool) : Option Bool :=
  if «主体为产品质量检验机构» && «已确认适用» then
    «行为_具备相应的检测条件和能力»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80818186024df301860fdf0c7059fd

/- 《吉林省人民代表大会常务委员会关于批准《吉林省第二个十年绿化美化吉林大地规划》的决定》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb004d2a8b
各有关部门要结合行业特点，扎实开展造林绿化活动。

工作要求。主体为各有关部门。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127eb004d2a8b

def checkRule
    («主体为各有关部门» : Bool)
    («已确认适用» : Bool)
    («行为_结合行业特点，扎实开展造林绿化活动» : Option Bool) : Option Bool :=
  if «主体为各有关部门» && «已确认适用» then
    «行为_结合行业特点，扎实开展造林绿化活动»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127eb004d2a8b

/- 《吉林省人民代表大会常务委员会关于政府制定规章设定罚款的限额的规定》 · 原文第 24 行起
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade7400d0763
一、省人民政府、设区的市人民政府制定规章对违反行政管理秩序的行为设定罚款的限额为五万元。但对涉及公共安全、人身财产安全、生态环境保护、有限自然资源开发利用方面违反行政管理秩序的行为，可以设定不超过十万元的罚款。

设定罚款的两档上限。仅判断普通情形及原文四类特别情形的金额上限。
-/
namespace LocalLaw.Excerpts.Vff808181927f12760192ade7400d0763

def checkRule
    («是否所列特别情形» : Bool)
    («拟设罚款元» : Nat) : Bool :=
  decide («拟设罚款元» ≤ (if «是否所列特别情形» then 100000 else 50000))

theorem checks :
    checkRule false 50000 = true ∧
    checkRule false 50001 = false ∧
    checkRule true 100000 = true ∧
    checkRule true 100001 = false := by decide

end LocalLaw.Excerpts.Vff808181927f12760192ade7400d0763

/- 《吉林省人民代表大会常务委员会关于禁止猎捕陆生野生动物的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017085adcffb1319
各级人民政府必须加强领导，纳入重要工作日程，精心组织，采取有效措施，确保禁猎取得实效。

行为要求。主体为各级人民政府。仅核对“必须”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816fbc57c1017085adcffb1319

def checkRule
    («主体为各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_加强领导，纳入重要工作日程，精心组织，采取有效措施，确保禁猎取得实效» : Option Bool) : Option Bool :=
  if «主体为各级人民政府» && «已确认适用» then
    «行为_加强领导，纳入重要工作日程，精心组织，采取有效措施，确保禁猎取得实效»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816fbc57c1017085adcffb1319

/- 《吉林省人民政府关于国家行政机关工作人员奖惩暂行办法》 · 原文第 49 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9eea018d6
凡国家行政机关工作人员有下列表现之一的，应该予以奖励：

奖励条件。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d9eea018d6

def checkRule
    («国家行政机关工作人员» : Bool)
    («有所列表现之一» : Bool) : Bool :=
  «国家行政机关工作人员» && «有所列表现之一»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d9eea018d6

/- 《吉林省企业事业单位民主管理条例》 · 原文第 42 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfaede0f86
本条例适用于本省行政区域内的企业、事业单位。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127cfaede0f86

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_企业、事业单位» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_企业、事业单位»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127cfaede0f86

/- 《吉林省体育经营活动管理条例》 · 原文第 136 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128396e5678e6
本条例自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128396e5678e6

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128396e5678e6

/- 《吉林省供销合作社条例》 · 原文第 87 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc11170c5c
在本省行政区域内的供销合作社及有关单位和个人，均须遵守本条例。

适用范围。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127cc11170c5c

def checkRule
    («本省行政区域内» : Bool)
    («供销合作社或有关单位或个人» : Bool) : Bool :=
  «本省行政区域内» && «供销合作社或有关单位或个人»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127cc11170c5c

/- 《吉林省农作物种子管理条例》 · 原文第 101 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128523dc411f2
任何单位和个人不得到他人种子生产基地收购种子。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128523dc411f2

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_到他人种子生产基地收购种子» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_到他人种子生产基地收购种子».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128523dc411f2

/- 《吉林省城乡集贸市场管理条例》 · 原文第 54 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128395caa78d6
第二条本条例所称城乡集贸市场（以下称集贸市场）是指以个体经营为主、多种经济成分参与的各类专业性、综合性市场

集贸市场定义的第一类。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128395caa78d6

def checkRule
    («以个体经营为主» : Bool)
    («多种经济成分参与» : Bool)
    («专业性或综合性市场» : Bool) : Bool :=
  «以个体经营为主» && «多种经济成分参与» && «专业性或综合性市场»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128395caa78d6

/- 《吉林省外商投资企业、私营企业工会条例》 · 原文第 54 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7054207db
本条例适用于本省行政区域内的外商投资企业、私营企业及其工会组织。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127c7054207db

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_外商投资企业、私营企业及其工会组织» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_外商投资企业、私营企业及其工会组织»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127c7054207db

/- 《吉林省安全生产条例》 · 原文第 66 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128909084472c
生产经营单位应当每年对安全生产责任制落实情况进行监督考核。

行为要求。主体为生产经营单位。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128909084472c

def checkRule
    («主体为生产经营单位» : Bool)
    («已确认适用» : Bool)
    («行为_每年对安全生产责任制落实情况进行监督考核» : Option Bool) : Option Bool :=
  if «主体为生产经营单位» && «已确认适用» then
    «行为_每年对安全生产责任制落实情况进行监督考核»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128909084472c

/- 《吉林省实验动物管理条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815574d5611
本条例适用于本省行政区域内实验动物的生产、使用以及监督管理等活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612815574d5611

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_实验动物的生产、使用以及监督管理等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_实验动物的生产、使用以及监督管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612815574d5611

/- 《吉林省市政公用设施管理条例》 · 原文第 49 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128579c0c16ee
本条例适用于本省行政区域内的市、县、建制镇、独立工矿区和开发区规划区内的市政公用设施建设和管理。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128579c0c16ee

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_市、县、建制镇、独立工矿区和开发区规划区内的市政公用设施建设和管理» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_市、县、建制镇、独立工矿区和开发区规划区内的市政公用设施建设和管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128579c0c16ee

/- 《吉林省文化市场管理条例》 · 原文第 79 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284406af037d
各级人民政府应当加强对文化市场管理工作的领导。

行为要求。主体为各级人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161284406af037d

def checkRule
    («主体为各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_加强对文化市场管理工作的领导» : Option Bool) : Option Bool :=
  if «主体为各级人民政府» && «已确认适用» then
    «行为_加强对文化市场管理工作的领导»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161284406af037d

/- 《吉林省残疾人保障条例》 · 原文第 50 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd52100d71
本条例适用于本省行政区域内与残疾人保障事业有关的机关、团体、企事业单位及其他组织和公民。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127cd52100d71

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_与残疾人保障事业有关的机关、团体、企事业单位及其他组织和公民» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_与残疾人保障事业有关的机关、团体、企事业单位及其他组织和公民»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127cd52100d71

/- 《吉林省爱国卫生工作条例》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dff04e1ed7
本条例适用于本省行政区域内的一切组织和个人。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127dff04e1ed7

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_一切组织和个人» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_一切组织和个人»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127dff04e1ed7

/- 《吉林省社会信用条例》 · 原文第 40 行起
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dd5871bb0139b
本省行政区域内社会信用信息的采集、归集、共享、公开、查询和使用，守信激励和失信惩戒，信用主体权益保障，信用服务行业规范与管理，以及社会信用环境建设等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817dc68bb1017dd5871bb0139b

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_社会信用信息的采集、归集、共享、公开、查询和使用，守信激励和失信惩戒，信用主体权益保障，信用服务行业规范与管理，以及社会信用环境建设等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_社会信用信息的采集、归集、共享、公开、查询和使用，守信激励和失信惩戒，信用主体权益保障，信用服务行业规范与管理，以及社会信用环境建设等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817dc68bb1017dd5871bb0139b

/- 《吉林省社会治安综合治理条例》 · 原文第 230 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91c2009f4
本条例自2009年1月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127c91c2009f4

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20090101)

theorem checks :
    checkRule 20081231 = false ∧
    checkRule 20090101 = true ∧
    checkRule 20090102 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127c91c2009f4

/- 《吉林省行政执法条例》 · 原文第 318 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d58f23148b
行政机关及行政执法工作人员应当如实反映情况，接受监督检查。

行为要求。主体为行政机关及行政执法工作人员。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d58f23148b

def checkRule
    («主体为行政机关及行政执法工作人员» : Bool)
    («已确认适用» : Bool)
    («行为_如实反映情况，接受监督检查» : Option Bool) : Option Bool :=
  if «主体为行政机关及行政执法工作人员» && «已确认适用» then
    «行为_如实反映情况，接受监督检查»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d58f23148b
