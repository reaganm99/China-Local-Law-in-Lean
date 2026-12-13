import Std

/- 《天津市标准化条例》
天津市人民代表大会常务委员会 · 索引公布日 2022-09-27，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
-/

namespace LocalLaw.«天津市».«本级».«天津市标准化条例»

/- 原文
第八条　本市积极参与国家标准化工作，支持企业、社会团体和教育、科研机构等主导或者参与国家标准、行业标准的制定，在高端装备制造、智能科技、碳达峰碳中和、生物医药、汽车及新能源汽车等关键技术领域加强标准化研究，将科技成果、先进技术和管理经验转化为先进标准。
-/

/- 参与制定国家及行业标准的支持。支持企业社会团体教育科研机构主导或参加国家行业标准制定 -/
def nationalStandardsParticipationSupported (enterprise socialOrganization educationResearchInstitution nationalStandard sectorStandard standardsDevelopment : Bool) : Bool :=
  (enterprise || socialOrganization || educationResearchInstitution) && (nationalStandard || sectorStandard) && standardsDevelopment

theorem nationalStandardsParticipationSupportedBoundary :
    nationalStandardsParticipationSupported true true true true true true = true ∧ nationalStandardsParticipationSupported true true true true true false = false := by decide

example : nationalStandardsParticipationSupported true true true true true true = true := by decide
example : nationalStandardsParticipationSupported true true true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市标准化条例»
