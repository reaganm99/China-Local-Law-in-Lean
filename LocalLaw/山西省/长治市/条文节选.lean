import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《长治市不可移动文物保护条例》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017475f23ce50821
本市行政区域内不可移动文物的保护工作适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808174686e4f017475f23ce50821

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_不可移动文物的保护工作» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_不可移动文物的保护工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808174686e4f017475f23ce50821

/- 《长治市城市绿化条例》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53c40e846f02
本条例适用于本市城市规划区内城市绿化的规划、建设、保护和管理。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817f3b2e8d017f53c40e846f02

def checkRule
    («属于本市城市规划区内所指地域» : Bool)
    («属于所列对象或事项_城市绿化的规划、建设、保护和管理» : Bool) : Bool :=
  «属于本市城市规划区内所指地域» && «属于所列对象或事项_城市绿化的规划、建设、保护和管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817f3b2e8d017f53c40e846f02

/- 《长治市沁河流域生态修复与保护条例》 · 原文第 109 行起
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd204e1264f2d
任何单位和个人不得擅自改变、破坏饮用水水源保护区地理界标、警示标志和隔离设施。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081819dba0be4019dd204e1264f2d

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_擅自改变、破坏饮用水水源保护区地理界标、警示标志和隔离设施» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_擅自改变、破坏饮用水水源保护区地理界标、警示标志和隔离设施».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081819dba0be4019dd204e1264f2d

/- 《长治市红色文化遗址保护利用条例》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b119acd138d
本市行政区域内红色文化遗址的调查、认定、保护、管理和利用，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808174681d4a01747b119acd138d

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_红色文化遗址的调查、认定、保护、管理和利用» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_红色文化遗址的调查、认定、保护、管理和利用»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808174681d4a01747b119acd138d
