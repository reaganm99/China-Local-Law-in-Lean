import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《晋中市云竹湖保护条例》 · 原文第 107 行起
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860ad5e9f23653
云竹水库管理机构应当加强水库安全运行管理，发现湖水水质异常时，及时报告有关行政主管部门并配合治理。

行为要求。主体为云竹水库管理机构。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80818186024faf01860ad5e9f23653

def checkRule
    («主体为云竹水库管理机构» : Bool)
    («已确认适用» : Bool)
    («行为_加强水库安全运行管理，发现湖水水质异常时，及时报告有关行政主管部门并配合治理» : Option Bool) : Option Bool :=
  if «主体为云竹水库管理机构» && «已确认适用» then
    «行为_加强水库安全运行管理，发现湖水水质异常时，及时报告有关行政主管部门并配合治理»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80818186024faf01860ad5e9f23653

/- 《晋中市城市居民二次供水管理条例》 · 原文第 36 行起
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d075bf1687808
本条例适用于本市行政区域内城市居民二次供水规划、设计、设施建设运行及其相关监督管理活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817cea645d017d075bf1687808

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_城市居民二次供水规划、设计、设施建设运行及其相关监督管理活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_城市居民二次供水规划、设计、设施建设运行及其相关监督管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817cea645d017d075bf1687808

/- 《晋中市城市建筑垃圾管理条例》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018046144e4b267f
本市城市规划区内建筑垃圾的产生、收集、贮存、运输、利用、处置及相关监督管理活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817fd98341018046144e4b267f

def checkRule
    («属于本市城市规划区内所指地域» : Bool)
    («属于所列对象或事项_建筑垃圾的产生、收集、贮存、运输、利用、处置及相关监督管理活动» : Bool) : Bool :=
  «属于本市城市规划区内所指地域» && «属于所列对象或事项_建筑垃圾的产生、收集、贮存、运输、利用、处置及相关监督管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817fd98341018046144e4b267f

/- 《晋中市太谷传统医药国家级非物质文化遗产保护条例》 · 原文第 86 行起
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fc2742e114c7
公共文化机构应当有计划地展示太谷传统医药国家级非物质文化遗产代表性项目，按照有关规定向社会开放。

行为要求。主体为公共文化机构。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80808177e757ac0177fc2742e114c7

def checkRule
    («主体为公共文化机构» : Bool)
    («已确认适用» : Bool)
    («行为_有计划地展示太谷传统医药国家级非物质文化遗产代表性项目，按照有关规定向社会开放» : Option Bool) : Option Bool :=
  if «主体为公共文化机构» && «已确认适用» then
    «行为_有计划地展示太谷传统医药国家级非物质文化遗产代表性项目，按照有关规定向社会开放»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80808177e757ac0177fc2742e114c7

/- 《晋中市漳河流域生态保护与修复条例》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185295316b67e79
本市行政区域内漳河流域生态保护与修复，以及各类生产生活、开发建设等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181844230ec0185295316b67e79

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_漳河流域生态保护与修复，以及各类生产生活、开发建设等活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_漳河流域生态保护与修复，以及各类生产生活、开发建设等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181844230ec0185295316b67e79

/- 《晋中市静升古镇保护条例》 · 原文第 134 行起
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fc1f87a7147e
任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80808177e757ac0177fc1f87a7147e

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_擅自设置、移动、涂改或者损毁标志牌» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_擅自设置、移动、涂改或者损毁标志牌».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80808177e757ac0177fc1f87a7147e
