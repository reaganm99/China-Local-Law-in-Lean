import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《南宁市人民代表大会常务委员会关于暂停实施《南宁市出租汽车客运管理条例》第八条第二款的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e703462627
市人民政府要及时总结出租汽车客运经营权到期重新投放的实践经验，并向市人民代表大会常务委员会作出报告。

工作要求。主体为市人民政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127e703462627

def checkRule
    («主体为市人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_及时总结出租汽车客运经营权到期重新投放的实践经验，并向市人民代表大会常务委员会作出报告» : Option Bool) : Option Bool :=
  if «主体为市人民政府» && «已确认适用» then
    «行为_及时总结出租汽车客运经营权到期重新投放的实践经验，并向市人民代表大会常务委员会作出报告»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127e703462627
