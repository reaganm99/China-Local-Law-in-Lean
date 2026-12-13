import Std

/- 《西安市科技创新促进条例》
西安市人民代表大会常务委员会 · 索引公布日 2025-08-18，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
-/

namespace LocalLaw.«陕西省».«西安市».«西安市科技创新促进条例»

/- 原文
第十四条　支持在本市建设国家实验室、全国重点实验室、省级实验室，根据产业创新发展需求，统筹建设市级实验室体系，建立和完善高效、协同、开放的实验室体系。
-/

/- 实验室体系的建设支持。支持各级列举实验室，依产业创新需求统筹建设市级实验室体系 -/
def xianResearchInstitutionSupport (withinXian nationalLaboratory keyNationalLaboratory provincialLaboratory municipalNetwork industryNeedsConsidered : Bool) : Bool :=
  withinXian && (nationalLaboratory || keyNationalLaboratory || provincialLaboratory || (municipalNetwork && industryNeedsConsidered))

theorem xianResearchInstitutionSupportBoundary :
    xianResearchInstitutionSupport true true true true true true = true ∧ xianResearchInstitutionSupport false true true true true true = false := by decide

example : xianResearchInstitutionSupport true true true true true true = true := by decide
example : xianResearchInstitutionSupport false true true true true true = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市科技创新促进条例»
