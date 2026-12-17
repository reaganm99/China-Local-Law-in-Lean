import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《武汉市执法责任制工作条例》 · 原文第 79 行起
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862e9bb0e0c19
任何组织和个人不得干预、阻挠执法机关和执法人员依法履行职责。

禁止。主体为任何组织和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff80808177e75f88017862e9bb0e0c19

def checkRule
    («主体为任何组织和个人» : Bool)
    («已确认适用» : Bool)
    («行为_干预、阻挠执法机关和执法人员依法履行职责» : Option Bool) : Option Bool :=
  if «主体为任何组织和个人» && «已确认适用» then
    «行为_干预、阻挠执法机关和执法人员依法履行职责».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff80808177e75f88017862e9bb0e0c19
