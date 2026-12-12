import Std

/- 《浙江省开发区条例》
浙江省人民代表大会常务委员会 · 索引公布日 2026-05-28，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
-/

namespace LocalLaw.«浙江省».«本级».«浙江省开发区条例»

/- 原文
第十三条　县级以上人民政府可以根据开发区管理机构的管理需要和承接能力，授权开发区管理机构以自己名义行使相应经济管理权限，但是对省级开发区的管理机构一般不授权行使省级经济管理权限。
县级以上人民政府及其有关部门可以根据开发区管理机构的管理需要和承接能力，将其经济管理权限委托开发区管理机构行使。
法律、行政法规规定不得授权或者委托行使的，从其规定。授权开发区管理机构相对集中行使行政许可、行政处罚权限的，依照《中华人民共和国行政许可法》《中华人民共和国行政处罚法》的规定执行。
-/

/- 第一、二款及第三款首句的经济管理权限。区分本名授权与受托行使，按管理需要与承接能力作为审查输入；法定禁止优先，省级开发区管理机构行使省级权限的一般限制只用于授权分支 -/
def economicAuthorization (countyLevelGovernment correspondingPower need capacity
    legallyBarred provincialPair ordinaryException : Bool) : Bool :=
  countyLevelGovernment && correspondingPower && need && capacity &&
    !legallyBarred && (!provincialPair || ordinaryException)

def economicEntrustment (eligibleGovernmentOrDepartment ownsPower need capacity
    legallyBarred : Bool) : Bool :=
  eligibleGovernmentOrDepartment && ownsPower && need && capacity && !legallyBarred

theorem prohibitionBarsEconomicAuthorization (actor power need capacity provincialPair
    exception : Bool) :
    economicAuthorization actor power need capacity true provincialPair exception = false := by
  simp [economicAuthorization]

example : economicAuthorization true true true true false false false = true := by decide
example : economicAuthorization true true true true false true false = false := by decide
example : economicEntrustment true true true true false = true := by decide
example : economicEntrustment true false true true false = false := by decide

/- 原文
第二十条　开发区应当加快发展先进制造业、高新技术产业，改造提升传统产业、培育壮大新兴产业、前瞻布局未来产业，统筹发展生产性服务业和服务型制造，引导生产性服务业、制造业企业向专业化和价值链高端延伸。
开发区应当确定主导产业，因地制宜发展特色产业，加强产业链龙头企业培育和共性技术平台建设，推动创新链、产业链、资金链、人才链深度融合。
-/

/- 第二款扶持任务的履行条件。将主导产业确定、因地制宜发展特色产业、龙头企业培育、共性技术平台建设及四链融合分别记录 -/
def industryTasks (leadIndustry localSpecialties leadingFirms commonPlatform
    fourChainIntegration : Bool) : Bool :=
  leadIndustry && localSpecialties && leadingFirms && commonPlatform && fourChainIntegration

theorem missingPlatformDefeatsIndustryPlan (leadIndustry localSpecialties leadingFirms
    integration : Bool) :
    industryTasks leadIndustry localSpecialties leadingFirms false integration = false := by
  simp [industryTasks]

example : industryTasks true true true true true = true := by decide
example : industryTasks true true true false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省开发区条例»
