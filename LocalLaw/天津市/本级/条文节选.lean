import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《天津市人民代表大会关于农作物秸秆综合利用和露天禁烧的决定》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec87f72c41
在本市行政区域内全面禁止露天焚烧农作物秸秆。

落入露天焚烧禁令。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127ec87f72c41

def checkRule
    («本市行政区域内» : Bool)
    («露天焚烧» : Bool)
    («对象为农作物秸秆» : Bool) : Bool :=
  «本市行政区域内» && «露天焚烧» && «对象为农作物秸秆»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127ec87f72c41

/- 《天津市人民代表大会常务委员会关于促进和保障新时代滨海新区高质量发展的决定》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e4030af4e0247
市人民代表大会常务委员会有关工作机构应当就促进和保障新时代滨海新区高质量发展的法治保障需求，加强与滨海新区人民代表大会常务委员会有关工作机构联系和工作指导。

行为要求。主体为市人民代表大会常务委员会有关工作机构。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5b96e213d25016e4030af4e0247

def checkRule
    («主体为市人民代表大会常务委员会有关工作机构» : Bool)
    («已确认适用» : Bool)
    («行为_就促进和保障新时代滨海新区高质量发展的法治保障需求，加强与滨海新区人民代表大会常务委员会有关工作机构联系和工作指导» : Option Bool) : Option Bool :=
  if «主体为市人民代表大会常务委员会有关工作机构» && «已确认适用» then
    «行为_就促进和保障新时代滨海新区高质量发展的法治保障需求，加强与滨海新区人民代表大会常务委员会有关工作机构联系和工作指导»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5b96e213d25016e4030af4e0247

/- 《天津市人民代表大会常务委员会关于加强新时代检察机关法律监督工作的决定》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c662bda7702ae
检察机关应当加强刑事立案、侦查活动和审判活动监督。

行为要求。主体为检察机关。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081818c24da9e018c662bda7702ae

def checkRule
    («主体为检察机关» : Bool)
    («已确认适用» : Bool)
    («行为_加强刑事立案、侦查活动和审判活动监督» : Option Bool) : Option Bool :=
  if «主体为检察机关» && «已确认适用» then
    «行为_加强刑事立案、侦查活动和审判活动监督»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081818c24da9e018c662bda7702ae

/- 《天津市人民代表大会常务委员会关于天津市应税大气污染物和水污染物具体适用环境保护税税额的决定》 · 原文第 30 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827201c69d0
应税大气污染物具体适用税额为每污染当量10元。

应税大气污染物单位税额。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612827201c69d0

def checkRule
    («每污染当量税额分» : Nat) : Bool :=
  decide («每污染当量税额分» = 1000)

theorem checks :
    checkRule 999 = false ∧
    checkRule 1000 = true ∧
    checkRule 1001 = false := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612827201c69d0

/- 《天津市人民代表大会常务委员会关于天津市耕地占用税具体适用税额的决定》 · 原文第 32 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b7e951b6925ec
在本市滨海新区、东丽区、西青区、津南区、北辰区行政区域内占用耕地的，每平方米适用税额为四十元。

所列五区占用耕地单位税额。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V2c90e5bb6a291f86016b7e951b6925ec

def checkRule
    («每平方米税额分» : Nat) : Bool :=
  decide («每平方米税额分» = 4000)

theorem checks :
    checkRule 3999 = false ∧
    checkRule 4000 = true ∧
    checkRule 4001 = false := by decide

end LocalLaw.Excerpts.V2c90e5bb6a291f86016b7e951b6925ec

/- 《天津市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c6033c6d32fa
一、现行地方性法规规定的行政机关职责和工作，《天津市机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规规定尚未修改之前，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5bb65c68cfd0167c6033c6d32fa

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

end LocalLaw.Excerpts.V2c90e5bb65c68cfd0167c6033c6d32fa

/- 《天津市人民代表大会常务委员会关于鼓励促进改革创新的决定》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9a0a197d
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127da9a0a197d

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127da9a0a197d

/- 《天津市地方粮食储备管理条例》 · 原文第 47 行起
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179e933f4e26356
本条例适用于本市行政区域内地方粮食储备的计划、储存、轮换、动用和监督管理等活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818179b2ae250179e933f4e26356

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_地方粮食储备的计划、储存、轮换、动用和监督管理等活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_地方粮食储备的计划、储存、轮换、动用和监督管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818179b2ae250179e933f4e26356

/- 《天津市实施《中华人民共和国红十字会法》办法》 · 原文第 40 行起
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179e945114563ff
市和区人民政府有关部门应当按照各自职责支持红十字会开展工作。

行为要求。主体为市和区人民政府有关部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80818179b2ae250179e945114563ff

def checkRule
    («主体为市和区人民政府有关部门» : Bool)
    («已确认适用» : Bool)
    («行为_按照各自职责支持红十字会开展工作» : Option Bool) : Option Bool :=
  if «主体为市和区人民政府有关部门» && «已确认适用» then
    «行为_按照各自职责支持红十字会开展工作»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80818179b2ae250179e945114563ff

/- 《天津市电子出版物管理条例》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c64fb70720
任何组织和个人不得妨碍电子出版物的合法经营活动。

禁止。主体为任何组织和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127c64fb70720

def checkRule
    («主体为任何组织和个人» : Bool)
    («已确认适用» : Bool)
    («行为_妨碍电子出版物的合法经营活动» : Option Bool) : Option Bool :=
  if «主体为任何组织和个人» && «已确认适用» then
    «行为_妨碍电子出版物的合法经营活动».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127c64fb70720

/- 《天津市科学技术普及条例》 · 原文第 191 行起
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e60444d197f
出版单位应当加强科普类图书、音像制品、电子出版物和网络出版物的出版。

行为要求。主体为出版单位。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081817d7e735a017d8e60444d197f

def checkRule
    («主体为出版单位» : Bool)
    («已确认适用» : Bool)
    («行为_加强科普类图书、音像制品、电子出版物和网络出版物的出版» : Option Bool) : Option Bool :=
  if «主体为出版单位» && «已确认适用» then
    «行为_加强科普类图书、音像制品、电子出版物和网络出版物的出版»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081817d7e735a017d8e60444d197f

/- 《天津市网络虚假信息治理若干规定》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c5df2fc56b3
本市行政区域内网络虚假信息治理活动，适用本规定。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd401763c5df2fc56b3

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_网络虚假信息治理活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_网络虚假信息治理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808175265dd401763c5df2fc56b3

/- 《天津市街道办事处条例》 · 原文第 177 行起
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1d225402c9
区人民政府应当完善街道办事处财力保障机制，增强街道办事处统筹发展、为民服务的能力。

行为要求。主体为区人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808081752661b101752a1d225402c9

def checkRule
    («主体为区人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_完善街道办事处财力保障机制，增强街道办事处统筹发展、为民服务的能力» : Option Bool) : Option Bool :=
  if «主体为区人民政府» && «已确认适用» then
    «行为_完善街道办事处财力保障机制，增强街道办事处统筹发展、为民服务的能力»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808081752661b101752a1d225402c9

/- 《天津市防震减灾条例》 · 原文第 21 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017530a559fc08f6
在本市行政区域内从事防震减灾活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd4017530a559fc08f6

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事防震减灾活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_从事防震减灾活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808175265dd4017530a559fc08f6

/- 《天津港保税区条例》 · 原文第 70 行起
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb12a99a75b34
保税区内的行政管理部门应当将其履行职责的依据、行政许可事项和条件、办事程序和时限，以及其他相关信息予以公布。

行为要求。主体为保税区内的行政管理部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816ea719d7016eb12a99a75b34

def checkRule
    («主体为保税区内的行政管理部门» : Bool)
    («已确认适用» : Bool)
    («行为_将其履行职责的依据、行政许可事项和条件、办事程序和时限，以及其他相关信息予以公布» : Option Bool) : Option Bool :=
  if «主体为保税区内的行政管理部门» && «已确认适用» then
    «行为_将其履行职责的依据、行政许可事项和条件、办事程序和时限，以及其他相关信息予以公布»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816ea719d7016eb12a99a75b34

/- 《天津经济技术开发区条例》 · 原文第 48 行起
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb135ceba5d3e
第三条开发区应当成为设施完善、功能齐全、技术先进、环境优越、产业结构合理、生产力高度发达、经济和社会全面进步的现代化国际港口大都市的标志性区域。

开发区建设目标中的四项。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8080816ea719d7016eb135ceba5d3e

def checkRule
    («设施完善» : Bool)
    («功能齐全» : Bool)
    («技术先进» : Bool)
    («环境优越» : Bool) : Bool :=
  «设施完善» && «功能齐全» && «技术先进» && «环境优越»

theorem checks :
    checkRule true true true true = true ∧
    checkRule false true true true = false ∧
    checkRule true false true true = false ∧
    checkRule true true false true = false ∧
    checkRule true true true false = false := by decide

end LocalLaw.Excerpts.Vff8080816ea719d7016eb135ceba5d3e
