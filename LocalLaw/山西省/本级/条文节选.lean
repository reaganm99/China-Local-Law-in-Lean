import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《山西省人民代表大会常务委员会关于加强吕梁山区生态保护和修复促进高质量发展的决定》 · 原文第 115 行起
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8f2c0a0300
省人民政府应当制定禁牧、休牧、轮牧办法。

行为要求。主体为省人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080817486163e01748a8f2c0a0300

def checkRule
    («主体为省人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_制定禁牧、休牧、轮牧办法» : Option Bool) : Option Bool :=
  if «主体为省人民政府» && «已确认适用» then
    «行为_制定禁牧、休牧、轮牧办法»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080817486163e01748a8f2c0a0300

/- 《山西省人民代表大会常务委员会关于因地制宜发展新质生产力的决定》 · 原文第 56 行起
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a141fd66e3e93
本决定自公布之日起施行。

自公布之日起算。以原文指定事件的实际日期为输入，只判断是否已到起始日期。
-/
namespace LocalLaw.Excerpts.Vff80818199e72aa4019a141fd66e3e93

def checkRule
    («公布之日» : Nat)
    («查询日期» : Nat) : Bool :=
  decide («公布之日» ≤ «查询日期»)

theorem checks :
    checkRule 20200102 20200101 = false ∧
    checkRule 20200102 20200102 = true ∧
    checkRule 20200102 20200103 = true := by decide

end LocalLaw.Excerpts.Vff80818199e72aa4019a141fd66e3e93

/- 《山西省人民代表大会常务委员会关于在全省省级以上开发区推广山西转型综合改革示范区授权经验的决定》 · 原文第 49 行起
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168277c123001d0
开发区所在地人民政府应当积极主动、因地制宜地负责开发区内的社会事务管理。

行为要求。主体为开发区所在地人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5b9681cdbbd0168277c123001d0

def checkRule
    («主体为开发区所在地人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_积极主动、因地制宜地负责开发区内的社会事务管理» : Option Bool) : Option Bool :=
  if «主体为开发区所在地人民政府» && «已确认适用» then
    «行为_积极主动、因地制宜地负责开发区内的社会事务管理»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5b9681cdbbd0168277c123001d0

/- 《山西省人民代表大会常务委员会关于山西转型综合改革示范区行政管理事项的决定》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163d43f03356d6b
本决定适用于综改示范区管辖范围。综改示范区的具体四至和面积由省人民政府确定。

管辖范围确定事项。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.V2c90e5bb6200722a0163d43f03356d6b

def checkRule
    («省政府确定具体四至» : Bool)
    («省政府确定面积» : Bool) : Bool :=
  «省政府确定具体四至» && «省政府确定面积»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5bb6200722a0163d43f03356d6b

/- 《山西省人民代表大会常务委员会关于禁止野外用火的决定》 · 原文第 47 行起
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8ab9cc02de
输电线路防火责任单位应当每月至少进行一次巡查检查；

行为要求。主体为输电线路防火责任单位。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080817486163e01748a8ab9cc02de

def checkRule
    («主体为输电线路防火责任单位» : Bool)
    («已确认适用» : Bool)
    («行为_每月至少进行一次巡查检查» : Option Bool) : Option Bool :=
  if «主体为输电线路防火责任单位» && «已确认适用» then
    «行为_每月至少进行一次巡查检查»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080817486163e01748a8ab9cc02de

/- 《山西省人民代表大会常务委员会关于资源税具体适用税率等有关事项的决定》 · 原文第 26 行起
https://flk.npc.gov.cn/detail?id=ff8081818faab35d018fc1fbc1c455f0
二、地热、石灰岩、其他粘土、砂石、矿泉水实行从量计征，天然卤水实行从价计征。

从量计征的税目。所列输入至少一项成立。
-/
namespace LocalLaw.Excerpts.Vff8081818faab35d018fc1fbc1c455f0

def checkRule
    («地热» : Bool)
    («石灰岩» : Bool)
    («其他粘土» : Bool)
    («砂石» : Bool)
    («矿泉水» : Bool) : Bool :=
  «地热» || «石灰岩» || «其他粘土» || «砂石» || «矿泉水»

theorem checks :
    checkRule false false false false false = false ∧
    checkRule true false false false false = true ∧
    checkRule false true false false false = true ∧
    checkRule false false true false false = true ∧
    checkRule false false false true false = true ∧
    checkRule false false false false true = true := by decide

end LocalLaw.Excerpts.Vff8081818faab35d018fc1fbc1c455f0

/- 《山西省农业生产托管服务条例》 · 原文第 150 行起
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8dc65a1a1791
行业协会应当加强行业自律，提供技术培训、业务指导、政策宣传；

行为要求。主体为行业协会。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081817d7e729d017d8dc65a1a1791

def checkRule
    («主体为行业协会» : Bool)
    («已确认适用» : Bool)
    («行为_加强行业自律，提供技术培训、业务指导、政策宣传» : Option Bool) : Option Bool :=
  if «主体为行业协会» && «已确认适用» then
    «行为_加强行业自律，提供技术培训、业务指导、政策宣传»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081817d7e729d017d8dc65a1a1791

/- 《山西省减少污染物排放条例》 · 原文第 224 行起
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe9ad1a3c5b
产生固体废物的单位和个人应当按照规定缴纳固体废物处置费。

行为要求。主体为产生固体废物的单位和个人。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816ea719d7016eafe9ad1a3c5b

def checkRule
    («主体为产生固体废物的单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_按照规定缴纳固体废物处置费» : Option Bool) : Option Bool :=
  if «主体为产生固体废物的单位和个人» && «已确认适用» then
    «行为_按照规定缴纳固体废物处置费»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816ea719d7016eafe9ad1a3c5b

/- 《山西省固体废物污染环境防治条例》 · 原文第 42 行起
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad26f28814aa
本省行政区域内固体废物污染环境的防治及其监督管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181799def980179ad26f28814aa

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_固体废物污染环境的防治及其监督管理» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_固体废物污染环境的防治及其监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181799def980179ad26f28814aa

/- 《山西省循环经济促进条例》 · 原文第 177 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f631443681
煤炭生产企业应当优先选择矿井水用于煤炭洗选、井下生产、消防、绿化等。

行为要求。主体为煤炭生产企业。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127f631443681

def checkRule
    («主体为煤炭生产企业» : Bool)
    («已确认适用» : Bool)
    («行为_优先选择矿井水用于煤炭洗选、井下生产、消防、绿化等» : Option Bool) : Option Bool :=
  if «主体为煤炭生产企业» && «已确认适用» then
    «行为_优先选择矿井水用于煤炭洗选、井下生产、消防、绿化等»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127f631443681

/- 《山西老陈醋保护条例》 · 原文第 42 行起
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8dc2dc41174d
山西老陈醋生产企业应当按照国家规定规范使用地理标志专用标志。

行为要求。主体为山西老陈醋生产企业。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081817d7e729d017d8dc2dc41174d

def checkRule
    («主体为山西老陈醋生产企业» : Bool)
    («已确认适用» : Bool)
    («行为_按照国家规定规范使用地理标志专用标志» : Option Bool) : Option Bool :=
  if «主体为山西老陈醋生产企业» && «已确认适用» then
    «行为_按照国家规定规范使用地理标志专用标志»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081817d7e729d017d8dc2dc41174d
