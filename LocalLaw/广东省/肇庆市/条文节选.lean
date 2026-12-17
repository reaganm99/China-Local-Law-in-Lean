import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《肇庆古城墙保护条例》 · 原文第 40 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830c6547454
端州区人民政府应当配合做好肇庆古城墙保护相关工作。

行为要求。主体为端州区人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612830c6547454

def checkRule
    («主体为端州区人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_配合做好肇庆古城墙保护相关工作» : Option Bool) : Option Bool :=
  if «主体为端州区人民政府» && «已确认适用» then
    «行为_配合做好肇庆古城墙保护相关工作»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612830c6547454
