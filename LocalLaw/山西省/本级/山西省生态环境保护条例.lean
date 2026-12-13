import Std

/- 《山西省生态环境保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
-/

namespace LocalLaw.«山西省».«本级».«山西省生态环境保护条例»

/- 原文
第十条　省、设区的市人民政府生态环境主管部门会同有关部门，根据国家生态环境保护规划的要求，编制本行政区域的生态环境保护规划，报同级人民政府批准并公布实施。
生态环境保护规划的内容包括污染防治、生态保护和应对气候变化的目标、任务、保障措施等，并与国土空间规划等相衔接。
-/

/- 生态环境保护规划编制和实施流程。会同有关部门按国家规划要求编制本行政区域规划，报同级人民政府批准并公布实施 -/
def planningProcessComplete (jointDraft followsNationalPlan sameLevelApproval publishedForImplementation : Bool) :
    Bool :=
  jointDraft && followsNationalPlan && sameLevelApproval && publishedForImplementation

theorem publicationWithoutApprovalInsufficient (jointDraft followsNationalPlan : Bool) :
    planningProcessComplete jointDraft followsNationalPlan false true = false := by
  simp [planningProcessComplete]

example : planningProcessComplete true true true true = true := rfl
example : planningProcessComplete true false true true = false := rfl

/- 原文
第二十六条　重点排污单位、其他法定应当披露生态环境信息的企业事业单位和其他生产经营者应当依法、及时、真实、准确、完整地披露污染物排放信息、温室气体排放信息等生态环境信息。
-/

/- 信息披露义务主体及质量要求。重点排污单位和其他法定披露主体须依法、及时、真实、准确、完整地披露生态环境信息 -/
def disclosureSatisfied
    (keyPolluter otherwiseRequired lawful timely truthful accurate complete : Bool) : Bool :=
  !(keyPolluter || otherwiseRequired) || (lawful && timely && truthful && accurate && complete)

theorem requiredDisclosureCannotBeIncomplete
    (keyPolluter otherwiseRequired lawful timely truthful accurate : Bool)
    (required : (keyPolluter || otherwiseRequired) = true) :
    disclosureSatisfied keyPolluter otherwiseRequired lawful timely truthful accurate false = false := by
  simp [disclosureSatisfied, required]

example : disclosureSatisfied false true true true true true true = true := rfl
example : disclosureSatisfied true false true false true true true = false := rfl

end LocalLaw.«山西省».«本级».«山西省生态环境保护条例»
