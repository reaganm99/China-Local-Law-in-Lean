import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《铁岭市城乡规划条例》 · 原文第 191 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806609c4813
各级人民政府有关部门应当按照各自职责，协助城乡规划主管部门和行使相对集中行政处罚权的行政机关，对建设活动进行监督检查、对违法建设行为进行查处，并及时将违法建设的案件依法移送处理。

行为要求。主体为各级人民政府有关部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612806609c4813

def checkRule
    («主体为各级人民政府有关部门» : Bool)
    («已确认适用» : Bool)
    («行为_按照各自职责，协助城乡规划主管部门和行使相对集中行政处罚权的行政机关，对建设活动进行监督检查、对违法建设行为进行查处，并及时将违法建设的案件依法移送处理» : Option Bool) : Option Bool :=
  if «主体为各级人民政府有关部门» && «已确认适用» then
    «行为_按照各自职责，协助城乡规划主管部门和行使相对集中行政处罚权的行政机关，对建设活动进行监督检查、对违法建设行为进行查处，并及时将违法建设的案件依法移送处理»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612806609c4813
