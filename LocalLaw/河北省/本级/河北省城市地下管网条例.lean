import Std

/- 《河北省城市地下管网条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612804a9974648
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
-/

namespace LocalLaw.«河北省».«本级».«河北省城市地下管网条例»

/- 原文
第二十六条　城市地下管线工程施工过程中，因场地条件或者地下空间占用等原因，需要变动地下管线平面位置、标高和规格的，应当按照原审批程序办理变更手续后，方可组织施工。
-/

/- 施工中的管线变动。有变动需要时，以按原审批程序办结手续为组织施工的必要条件。 -/
def changeProcedureCondition (needsChange completedOriginalProcedure : Bool) : Bool :=
  !needsChange || completedOriginalProcedure

theorem requiredChangeBlocksConstructionUntilApproved (completedOriginalProcedure : Bool)
    (h : changeProcedureCondition true completedOriginalProcedure = true) :
    completedOriginalProcedure = true := by
  simpa [changeProcedureCondition] using h

example : changeProcedureCondition true true = true := by decide
example : changeProcedureCondition true false = false := by decide
example : changeProcedureCondition false false = true := by decide

/- 原文
第四十七条　城市地下管线建设单位和权属单位，移交的地下管线工程档案应当真实、准确、完整。
-/

/- 地下管线工程档案移交。工程档案须同时满足真实、准确和完整三项要求。 -/
def archiveMeetsHandoverRequirements (authentic accurate complete : Bool) : Bool :=
  authentic && accurate && complete

theorem completeArchiveRequiredEvenWhenAccurate (complete : Bool)
    (h : archiveMeetsHandoverRequirements true true complete = true) :
    complete = true := by
  simpa [archiveMeetsHandoverRequirements] using h

example : archiveMeetsHandoverRequirements true true true = true := by decide
example : archiveMeetsHandoverRequirements true true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省城市地下管网条例»
