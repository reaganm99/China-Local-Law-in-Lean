import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《深圳市文化产业促进条例》 · 原文第 87 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e387c8228e
市政府有关部门应当在各自职责范围内促进文化产业发展。

行为要求。主体为市政府有关部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127e387c8228e

def checkRule
    («主体为市政府有关部门» : Bool)
    («已确认适用» : Bool)
    («行为_在各自职责范围内促进文化产业发展» : Option Bool) : Option Bool :=
  if «主体为市政府有关部门» && «已确认适用» then
    «行为_在各自职责范围内促进文化产业发展»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127e387c8228e
