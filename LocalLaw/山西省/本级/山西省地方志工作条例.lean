import Std

/- 《山西省地方志工作条例》
山西省人民代表大会常务委员会 · 索引公布日 2011-05-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
-/

namespace LocalLaw.«山西省».«本级».«山西省地方志工作条例»

/- 原文
第七条　省编纂的地方志书应当报省人民政府批准出版;设区的市编纂的地方志书应当报省地方志办公室审查验收后，由本级人民政府批准出版;县（市、区）编纂的地方志书应当报设区的市人民政府负责地方志工作的机构审查验收，并经省地方志办公室审核后，由本级人民政府批准出版。
从事乡（镇）志、村志编纂活动的，应当接受县级以上人民政府负责地方志工作的机构的指导;从事部门志、行业志、专门志编纂活动的，应当接受本级人民政府负责地方志工作的机构的指导。
-/

/- 县（市、区）编纂的地方志书出版。设区的市人民政府负责地方志工作的机构须审查验收，省地方志办公室须审核，并由县级人民政府批准出版 -/
def countyGazettePublicationRequirementsMet
    (cityGazetteAgencyAccepted provincialGazetteOfficeReviewed countyGovernmentApproved : Bool) : Bool :=
  cityGazetteAgencyAccepted && provincialGazetteOfficeReviewed && countyGovernmentApproved

theorem countyGazetteRequiresProvincialReview (reviewed : Bool) :
    countyGazettePublicationRequirementsMet true reviewed true = true ↔ reviewed = true := by
  cases reviewed <;> decide

example : countyGazettePublicationRequirementsMet true true true = true := by decide
example : countyGazettePublicationRequirementsMet true false true = false := by decide
example : countyGazettePublicationRequirementsMet false true true = false := by decide

/- 原文
第十条　本省行政区域内的公共图书馆、国家档案馆、国有博物馆为地方志编纂工作提供资料，不得收取费用，但法律法规另有规定的除外。
地方志出版后应当向提供资料的国家档案馆、公共图书馆、国有博物馆无偿提供馆藏书。
-/

/- 三类场馆提供地方志编纂资料时的收费限制。省内公共图书馆、国家档案馆、国有博物馆为地方志编纂提供资料时应免收费，但法律法规另有规定的除外 -/
inductive GazetteMaterialProvider where
  | publicLibrary | stateArchive | stateOwnedMuseum | other

def gazetteMaterialsFeeProhibited (provider : GazetteMaterialProvider)
    (inProvince suppliesCompilationMaterials otherLegalProvision : Bool) : Bool :=
  match provider with
  | .publicLibrary | .stateArchive | .stateOwnedMuseum =>
    inProvince && suppliesCompilationMaterials && !otherLegalProvision
  | .other => false

theorem gazetteMaterialsFeeBanSubjectToLegalException
    (provider : GazetteMaterialProvider) (inProvince suppliesCompilationMaterials : Bool) :
    gazetteMaterialsFeeProhibited provider inProvince suppliesCompilationMaterials true = false := by
  cases provider <;> simp [gazetteMaterialsFeeProhibited]

example : gazetteMaterialsFeeProhibited .stateOwnedMuseum true true false = true := by decide
example : gazetteMaterialsFeeProhibited .publicLibrary true true true = false := by decide
example : gazetteMaterialsFeeProhibited .stateArchive false true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省地方志工作条例»
