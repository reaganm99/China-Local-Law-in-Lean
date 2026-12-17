import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《龙岩市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff8081818364da1401840e102f4544e2
统一规划、统一标准、统一监测、统一防治措施

闽江流域协同保护的四项措施。只核对下列要素是否同时具备。
-/
namespace LocalLaw.Excerpts.Vff8081818364da1401840e102f4544e2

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

end LocalLaw.Excerpts.Vff8081818364da1401840e102f4544e2

/- 《龙岩市公筷公勺使用规定》 · 原文第 21 行起
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b425db31203b9
餐饮服务单位应当为合餐者每人或者每菜每汤配备公筷公勺。

行为要求。主体为餐饮服务单位。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081818b288414018b425db31203b9

def checkRule
    («主体为餐饮服务单位» : Bool)
    («已确认适用» : Bool)
    («行为_为合餐者每人或者每菜每汤配备公筷公勺» : Option Bool) : Option Bool :=
  if «主体为餐饮服务单位» && «已确认适用» then
    «行为_为合餐者每人或者每菜每汤配备公筷公勺»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081818b288414018b425db31203b9
