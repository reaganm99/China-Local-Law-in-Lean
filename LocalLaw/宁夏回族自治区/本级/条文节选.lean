import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《关于促进民族团结进步创建活动的决定》 · 原文第 23 行起
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a53c069c06c2
各级人民政府应当把民族团结进步创建活动与提高各民族群众生活水平紧密结合，加大扶贫攻坚力度，不断提高群众自我发展能力，促进经济社会发展，奠定民族团结进步的物质基础，实现各民族群众共同富裕。

行为要求。主体为各级人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5b965c6ae130166a53c069c06c2

def checkRule
    («主体为各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_把民族团结进步创建活动与提高各民族群众生活水平紧密结合，加大扶贫攻坚力度，不断提高群众自我发展能力，促进经济社会发展，奠定民族团结进步的物质基础，实现各民族群众共同富裕» : Option Bool) : Option Bool :=
  if «主体为各级人民政府» && «已确认适用» then
    «行为_把民族团结进步创建活动与提高各民族群众生活水平紧密结合，加大扶贫攻坚力度，不断提高群众自我发展能力，促进经济社会发展，奠定民族团结进步的物质基础，实现各民族群众共同富裕»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5b965c6ae130166a53c069c06c2

/- 《宁夏回族自治区中小企业促进条例》 · 原文第 203 行起
https://flk.npc.gov.cn/detail?id=ff808181806420f301806531c28065ac
任何单位和个人不得侵犯中小企业及其出资人的合法收益。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808181806420f301806531c28065ac

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_侵犯中小企业及其出资人的合法收益» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_侵犯中小企业及其出资人的合法收益».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808181806420f301806531c28065ac

/- 《宁夏回族自治区人民代表大会常务委员会关于全面加强生态环境保护依法推动打好污染防治攻坚战建设美丽新宁夏的决议》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a823ec180a07
各级审判机关要依法审理涉环境民事、行政、刑事和公益诉讼案件，切实维护环境公共利益。

工作要求。主体为各级审判机关。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5bb688822730168a823ec180a07

def checkRule
    («主体为各级审判机关» : Bool)
    («已确认适用» : Bool)
    («行为_依法审理涉环境民事、行政、刑事和公益诉讼案件，切实维护环境公共利益» : Option Bool) : Option Bool :=
  if «主体为各级审判机关» && «已确认适用» then
    «行为_依法审理涉环境民事、行政、刑事和公益诉讼案件，切实维护环境公共利益»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5bb688822730168a823ec180a07

/- 《宁夏回族自治区人民代表大会常务委员会关于宁夏回族自治区耕地占用税适用税额的决定》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1aa0d28c592a
本决定自2019年9月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016d1aa0d28c592a

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20190901)

theorem checks :
    checkRule 20190831 = false ∧
    checkRule 20190901 = true ∧
    checkRule 20190902 = true := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016d1aa0d28c592a

/- 《宁夏回族自治区人民代表大会常务委员会关于实施《中华人民共和国行政处罚法》行政罚款限额的规定》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53fe1da786f
非经营活动中的违法行为设定罚款不得超过1000元

非经营活动罚款设定上限。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.Vff80808177e75f880178c53fe1da786f

def checkRule
    («拟设罚款元» : Nat) : Bool :=
  decide («拟设罚款元» ≤ 1000)

theorem checks :
    checkRule 999 = true ∧
    checkRule 1000 = true ∧
    checkRule 1001 = false := by decide

end LocalLaw.Excerpts.Vff80808177e75f880178c53fe1da786f

/- 《宁夏回族自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区的地方性法规规定的行政机关职责调整问题的决定》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679744eb0b1db8
一、现行地方性法规规定的行政机关职责和工作，《宁夏回族自治区机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规规定尚未修改之前，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5bb65c68cfd01679744eb0b1db8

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

end LocalLaw.Excerpts.V2c90e5bb65c68cfd01679744eb0b1db8

/- 《宁夏回族自治区农村集体经济审计条例》 · 原文第 145 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016391134de43d25
农村审计机构应当及时检查审计意见书和审计决定的执行情况。

行为要求。主体为农村审计机构。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5b96214c501016391134de43d25

def checkRule
    («主体为农村审计机构» : Bool)
    («已确认适用» : Bool)
    («行为_及时检查审计意见书和审计决定的执行情况» : Option Bool) : Option Bool :=
  if «主体为农村审计机构» && «已确认适用» then
    «行为_及时检查审计意见书和审计决定的执行情况»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5b96214c501016391134de43d25

/- 《宁夏回族自治区农村集体资产管理条例》 · 原文第 46 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016391449125564d
本条例适用于自治区行政区域内的农村集体资产的经营、管理和监督。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5bb6200722a016391449125564d

def checkRule
    («属于自治区行政区域内所指地域» : Bool)
    («属于所列对象或事项_农村集体资产的经营、管理和监督» : Bool) : Bool :=
  «属于自治区行政区域内所指地域» && «属于所列对象或事项_农村集体资产的经营、管理和监督»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5bb6200722a016391449125564d

/- 《宁夏回族自治区劳动保障监察条例》 · 原文第 50 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ef770522
任何组织和个人不得打击报复举报人、投诉人。

禁止。主体为任何组织和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612845ef770522

def checkRule
    («主体为任何组织和个人» : Bool)
    («已确认适用» : Bool)
    («行为_打击报复举报人、投诉人» : Option Bool) : Option Bool :=
  if «主体为任何组织和个人» && «已确认适用» then
    «行为_打击报复举报人、投诉人».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612845ef770522

/- 《宁夏回族自治区商品交易市场管理条例》 · 原文第 46 行起
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac3571442527
在自治区行政区域内开办经营商品交易市场，从事市场内商品交易，对市场进行监督管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8080816ea719d7016eac3571442527

def checkRule
    («属于自治区行政区域内所指地域» : Bool)
    («属于所列对象或事项_开办经营商品交易市场，从事市场内商品交易，对市场进行监督管理» : Bool) : Bool :=
  «属于自治区行政区域内所指地域» && «属于所列对象或事项_开办经营商品交易市场，从事市场内商品交易，对市场进行监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080816ea719d7016eac3571442527

/- 《宁夏回族自治区实施《中华人民共和国渔业法》办法》 · 原文第 119 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ebccf7e37
任何单位和个人不得生产、销售和使用国家禁用的渔药和含有毒有害的饵料、饲料及饲料添加剂。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161283ebccf7e37

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_生产、销售和使用国家禁用的渔药和含有毒有害的饵料、饲料及饲料添加剂» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_生产、销售和使用国家禁用的渔药和含有毒有害的饵料、饲料及饲料添加剂».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161283ebccf7e37

/- 《宁夏回族自治区技术市场促进条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffb3d07e28c0
自治区行政区域内从事技术交易、技术交易服务以及其他与技术市场相关的活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd40175ffb3d07e28c0

def checkRule
    («属于自治区行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事技术交易、技术交易服务以及其他与技术市场相关的活动» : Bool) : Bool :=
  «属于自治区行政区域内所指地域» && «属于所列对象或事项_从事技术交易、技术交易服务以及其他与技术市场相关的活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808175265dd40175ffb3d07e28c0

/- 《宁夏回族自治区草原管理条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eef24f2891182
自治区行政区域内从事草原规划、保护、建设、利用和管理活动的，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8080816eea6bee016eef24f2891182

def checkRule
    («属于自治区行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事草原规划、保护、建设、利用和管理活动» : Bool) : Bool :=
  «属于自治区行政区域内所指地域» && «属于所列对象或事项_从事草原规划、保护、建设、利用和管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080816eea6bee016eef24f2891182
