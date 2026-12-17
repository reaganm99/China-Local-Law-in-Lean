import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《宁德市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff8081818364da1401840e1853c04528
统一规划、统一标准、统一监测、统一防治措施

闽江流域协同保护的四项措施。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8081818364da1401840e1853c04528

def checkRule
    («统一规划» : Bool)
    («统一标准» : Bool)
    («统一监测» : Bool)
    («统一防治措施» : Bool) : Bool :=
  «统一规划» && «统一标准» && «统一监测» && «统一防治措施»

theorem checks :
    checkRule true true true true = true ∧
    checkRule false true true true = false ∧
    checkRule true false true true = false ∧
    checkRule true true false true = false ∧
    checkRule true true true false = false := by decide

end LocalLaw.Excerpts.Vff8081818364da1401840e1853c04528

/- 《宁德市城市内河管理条例》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19bad38554f31
建设单位应当将项目区域范围内与建设项目有关的城市内河保护事项纳入项目建设内容，同时设计、同时建设、同时投入使用。

行为要求。主体为建设单位。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808181a144173201a19bad38554f31

def checkRule
    («主体为建设单位» : Bool)
    («已确认适用» : Bool)
    («行为_将项目区域范围内与建设项目有关的城市内河保护事项纳入项目建设内容，同时设计、同时建设、同时投入使用» : Option Bool) : Option Bool :=
  if «主体为建设单位» && «已确认适用» then
    «行为_将项目区域范围内与建设项目有关的城市内河保护事项纳入项目建设内容，同时设计、同时建设、同时投入使用»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808181a144173201a19bad38554f31

/- 《宁德市扬尘污染防治条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bac582c0cc7
本市行政区域内扬尘污染防治及其监督管理活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181a1440bbc01a19bac582c0cc7

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_扬尘污染防治及其监督管理活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_扬尘污染防治及其监督管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181a1440bbc01a19bac582c0cc7
