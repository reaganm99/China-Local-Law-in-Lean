import Std

/- 《晋中市集中式饮用水水源地保护条例》
晋中市人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市集中式饮用水水源地保护条例»

/- 原文
第十二条　集中式饮用水水源保护区因公共利益、自然环境、水质水量发生变化等情况需要调整的，由原提出划定方案的人民政府或者相关部门提出调整方案，按照原批准程序重新报请批准后公布。
-/

/- 保护区调整程序。需要调整时，由原提案主体提出方案，按原程序重新获批后公布 -/
def followsAdjustmentProcedure
    (needsAdjustment originalProposer approvedAgainByOriginalProcedure publishedAfterApproval : Bool) :
    Bool :=
  !needsAdjustment ||
    (originalProposer && approvedAgainByOriginalProcedure && publishedAfterApproval)

theorem adjustmentRequiresOriginalProcedure (proposer approval publication : Bool) :
    followsAdjustmentProcedure true proposer approval publication = true ↔
      proposer = true ∧ approval = true ∧ publication = true := by
  cases proposer <;> cases approval <;> cases publication <;> decide

example : followsAdjustmentProcedure true true true true = true := by decide
example : followsAdjustmentProcedure true true false true = false := by decide

/- 原文
第十七条　市、县（市、区）人民政府农业农村、生态环境等有关主管部门应当按照各自职责指导、监督农业生产者科学合理使用化肥、农药、地膜等化学投入品以及合理处置畜禽水产养殖废弃物、农作物秸秆等，加强集中式饮用水水源地农业面源污染防治。
-/

/- 农业面源污染防治中的指导监督。有关主管部门按职责就投入品使用和废弃物处置两方面指导、监督农业生产者 -/
def coversAgriculturalOversight
    (withinResponsibility guidesInputUse supervisesInputUse
      guidesWasteHandling supervisesWasteHandling : Bool) : Bool :=
  !withinResponsibility ||
    (guidesInputUse && supervisesInputUse && guidesWasteHandling && supervisesWasteHandling)

theorem agriculturalOversightCoversBothSubjects
    (inputGuidance inputSupervision wasteGuidance wasteSupervision : Bool) :
    coversAgriculturalOversight true inputGuidance inputSupervision
        wasteGuidance wasteSupervision = true ↔
      inputGuidance = true ∧ inputSupervision = true ∧
      wasteGuidance = true ∧ wasteSupervision = true := by
  cases inputGuidance <;> cases inputSupervision <;>
    cases wasteGuidance <;> cases wasteSupervision <;> decide

example : coversAgriculturalOversight true true true true true = true := by decide
example : coversAgriculturalOversight true true true true false = false := by decide

end LocalLaw.«山西省».«晋中市».«晋中市集中式饮用水水源地保护条例»
