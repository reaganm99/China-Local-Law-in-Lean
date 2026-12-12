import Std

/- 《浙江省大运河世界文化遗产保护条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
-/

namespace LocalLaw.«浙江省».«本级».«浙江省大运河世界文化遗产保护条例»

/- 原文
第十三条　已有的不符合大运河遗产保护规划要求的建设项目和设施，相关设区的市、县（市、区）人民政府应当依法逐步拆除、外迁或者整改；其中，属于危害大运河遗产安全或者污染大运河遗产环境的建设项目和设施，应当依法限期拆除、外迁或者整改。依法应当给予补偿的，按照有关法律、法规规定执行。
-/

/- 不符合保护规划的既有项目和设施。既有项目和设施不符合保护规划的，依法逐步拆除、外迁或整改；危及遗产安全或污染遗产环境时，依法限期采取这些措施。 -/
def requiresRemedyByDeadline
    (existing violatesPlan endangersHeritage pollutesHeritage : Bool) : Bool :=
  existing && violatesPlan && (endangersHeritage || pollutesHeritage)

theorem pollutionTriggersDeadline (endangersHeritage : Bool) :
    requiresRemedyByDeadline true true endangersHeritage true = true := by
  simp [requiresRemedyByDeadline]

example : requiresRemedyByDeadline true true true false = true := by decide
example : requiresRemedyByDeadline true true false false = false := by decide

/- 原文
第十五条　划拨、出让遗产区或者缓冲区内土地使用权的，县级以上人民政府应当在划拨、出让土地使用权前报请省文物行政部门对该土地组织考古调查、勘探，必要时由省文物行政部门组织考古发掘。
已划拨、出让的遗产区或者缓冲区内的土地，尚未进行考古调查、勘探的，建设单位应当在工程建设前报请省文物行政部门组织考古调查、勘探，必要时由省文物行政部门组织考古发掘。
-/

/- 第二款。遗产区或缓冲区的土地已经划拨或出让且尚未完成考古调查、勘探时，建设单位须在工程建设前报请省文物行政部门组织调查、勘探。 -/
def requiresRequestBeforeConstruction
    (heritageArea bufferArea allocated transferred surveyAndProspectingCompleted : Bool) : Bool :=
  (heritageArea || bufferArea) && (allocated || transferred) &&
    !surveyAndProspectingCompleted

theorem bufferLandRequiresRequestBeforeConstruction
    (allocated transferred : Bool) (granted : (allocated || transferred) = true) :
    requiresRequestBeforeConstruction false true allocated transferred false = true := by
  simp [requiresRequestBeforeConstruction, granted]

example : requiresRequestBeforeConstruction false true false true false = true := by decide
example : requiresRequestBeforeConstruction false true true false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省大运河世界文化遗产保护条例»
