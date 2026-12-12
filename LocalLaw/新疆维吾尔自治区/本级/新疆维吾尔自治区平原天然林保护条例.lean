import Std

/- 《新疆维吾尔自治区平原天然林保护条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2020-09-19，施行日 2020-09-19
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区平原天然林保护条例»

/- 原文
第七条　平原天然林管护单位应当对平原天然林加强管护，落实管护责任。管护单位将平原天然林交由集体、个人管护的，应当与其签订管护协议，并经县级以上人民政府林业和草原行政主管部门批准。
-/

/- 管护协议与行政批准。管护单位交由集体或个人管护时须签订协议并获县级以上林业和草原行政主管部门批准。 -/
def delegationProcedureSatisfied (entrusted signed approved : Bool) : Bool :=
  !entrusted || (signed && approved)

theorem delegationRequiresAgreementAndApproval (signed approved : Bool) :
    delegationProcedureSatisfied true signed approved = true ↔
      signed = true ∧ approved = true := by
  cases signed <;> cases approved <;> decide

example : delegationProcedureSatisfied true true true = true := by decide
example : delegationProcedureSatisfied true true false = false := by decide

/- 原文
第十一条　编制平原天然林保护规划时，应当将编制的依据和理由、具体内容、目标及其实施方法等进行公示，征求社会公众和利益相关者的意见；必要时，应当举行听证。
-/

/- 保护规划公示和意见征求。编制规划应公示依据理由、内容、目标及实施方法等，征求公众及利益相关者意见，必要时举行听证。 -/
def planningConsultationSatisfied
    (disclosed publicConsulted stakeholdersConsulted hearingNeeded hearingHeld : Bool) : Bool :=
  disclosed && publicConsulted && stakeholdersConsulted && (!hearingNeeded || hearingHeld)

theorem requiredHearingCompletesConsultation (hearingHeld : Bool) :
    planningConsultationSatisfied true true true true hearingHeld = true ↔
      hearingHeld = true := by
  cases hearingHeld <;> decide

example : planningConsultationSatisfied true true true false false = true := by decide
example : planningConsultationSatisfied true true false false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区平原天然林保护条例»
