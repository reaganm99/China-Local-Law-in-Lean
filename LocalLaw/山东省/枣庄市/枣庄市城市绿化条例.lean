import Std

/- 《枣庄市城市绿化条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2020-07-30，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市城市绿化条例»

/- 原文
第二十三条　建设绿化项目时，禁止大面积单一种植草坪，乔灌木覆盖率应当占绿地总面积的百分之七十以上，乔木覆盖率不得低于乔灌木总量的百分之六十。
-/

/- 绿化项目种植和覆盖标准。不得大面积单一种植草坪，乔灌木覆盖率至少百分之七十，乔木覆盖率至少为乔灌木总量的百分之六十 -/
def plantingCompliant (largeLawnOnly : Bool) (greenArea treeShrubCoverage treeCoverage : Nat) :
    Bool :=
  !largeLawnOnly && decide (70 * greenArea ≤ 100 * treeShrubCoverage) &&
    decide (60 * treeShrubCoverage ≤ 100 * treeCoverage)

theorem plantingAtThreshold (largeLawnOnly : Bool) :
    plantingCompliant largeLawnOnly 100 70 42 = !largeLawnOnly := by
  cases largeLawnOnly <;> decide

example : plantingCompliant false 100 70 42 = true := by decide
example : plantingCompliant false 100 70 41 = false := by decide
example : plantingCompliant false 100 69 42 = false := by decide

/- 原文
第二十四条　规划和建设管线时，应当按照有关规范与树木以及其他绿化设施保持适当距离，不得影响树形完整及其生长，必要时应当对树木采取保护措施。
-/

/- 规划建设管线时的绿化保护。管线应按规范保持适当距离且不影响树形完整和树木生长，必要时应采取保护措施 -/
def pipelineGreeneryCompliance (distanceConforming treeFormIntact growthUnaffected
    protectionNeeded protectedTrees : Bool) : Bool :=
  distanceConforming && treeFormIntact && growthUnaffected && (!protectionNeeded || protectedTrees)

theorem pipelineRequiresNecessaryProtection (distanceConforming treeFormIntact growthUnaffected :
    Bool) :
    pipelineGreeneryCompliance distanceConforming treeFormIntact growthUnaffected true false =
      false := by
  simp [pipelineGreeneryCompliance]

example : pipelineGreeneryCompliance true true true false false = true := by decide
example : pipelineGreeneryCompliance true true true true false = false := by decide

/- 原文
第三十三条　除抢险救灾外，砍伐、移植或者大修剪树木以及临时占用城市绿地的，应当在现场显著位置设置标志，注明施工单位、施工负责人以及监督电话等内容。
砍伐树木和临时占用城市绿地的，还应当注明批准机关、批准项目、批准期限等内容。
-/

/- 树木作业与绿地临时占用的现场标志。抢险救灾除外，四类作业均须设现场标志，砍伐或临时占用还须注明批准事项 -/
def greenerySignDuties (emergency felling transplanting majorPruning temporaryUse : Bool) :
    Bool × Bool :=
  (!emergency && (felling || transplanting || majorPruning || temporaryUse),
   !emergency && (felling || temporaryUse))

theorem rescueExemptsGreenerySigns (felling transplanting majorPruning temporaryUse : Bool) :
    greenerySignDuties true felling transplanting majorPruning temporaryUse = (false, false) :=
  rfl

example : greenerySignDuties false false true false false = (true, false) := by decide
example : greenerySignDuties false false false false true = (true, true) := by decide
example : greenerySignDuties false false false false false = (false, false) := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市城市绿化条例»
