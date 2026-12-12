import Std

/- 《常州市焦溪古镇保护条例》
常州市人民代表大会常务委员会 · 索引公布日 2021-02-02，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
-/

namespace LocalLaw.«江苏省».«常州市».«常州市焦溪古镇保护条例»

/- 原文
第十二条　焦溪古镇遗产缓冲区应当按照下列要求进行保护：
（一）延续古镇的传统空间布局和历史风貌特征；
（二）新建、改建、扩建的建（构）筑物，其高度、体量、色彩、形制、空间尺度等应当与古镇历史风貌相协调；
（三）古镇保护规划明确的其他要求。
-/

/- 遗产缓冲区保护要求。缓冲区须延续传统空间布局和历史风貌并符合保护规划的其他要求，新改扩建的建构筑物还须与古镇历史风貌相协调。 -/
def BufferProtection (construction preservesLayoutAndCharacter harmonizes compliesWithPlan : Bool) : Prop :=
  preservesLayoutAndCharacter = true ∧ compliesWithPlan = true ∧
    (construction = true → harmonizes = true)

theorem bufferConstructionRequiresAllThree (preservesLayoutAndCharacter harmonizes compliesWithPlan : Bool) :
    BufferProtection true preservesLayoutAndCharacter harmonizes compliesWithPlan ↔
      preservesLayoutAndCharacter = true ∧ compliesWithPlan = true ∧ harmonizes = true := by
  simp [BufferProtection]

example : BufferProtection false true false true := by
  simp [BufferProtection]

example : ¬ BufferProtection true true false true := by
  simp [BufferProtection]

/- 原文
第二十三条　非国有的不可移动文物、历史建筑和传统风貌建筑的保护责任人，按照规定进行维护修缮的，应当给予维护修缮补助。
-/

/- 非国有保护对象的维护修缮补助。非国有的不可移动文物、历史建筑或传统风貌建筑，由保护责任人依规维护修缮时，应给予维护修缮补助。 -/
inductive RepairAsset where
  | immovableRelic | historicBuilding | traditionalStyleBuilding | other
  deriving DecidableEq

def RepairSubsidyRequired (asset : RepairAsset) (stateOwned responsibleParty compliantRepair : Bool) : Prop :=
  (asset = .immovableRelic ∨ asset = .historicBuilding ∨ asset = .traditionalStyleBuilding) ∧
    stateOwned = false ∧ responsibleParty = true ∧ compliantRepair = true

theorem compliantHistoricBuildingRepairQualifies :
    RepairSubsidyRequired .historicBuilding false true true := by
  unfold RepairSubsidyRequired
  decide

example : RepairSubsidyRequired .traditionalStyleBuilding false true true := by
  unfold RepairSubsidyRequired
  decide

example : ¬ RepairSubsidyRequired .immovableRelic true true true := by
  unfold RepairSubsidyRequired
  decide

end LocalLaw.«江苏省».«常州市».«常州市焦溪古镇保护条例»
