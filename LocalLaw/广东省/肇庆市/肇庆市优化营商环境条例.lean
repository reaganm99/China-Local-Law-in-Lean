import Std

/- 《肇庆市优化营商环境条例》
肇庆市人民代表大会常务委员会 · 索引公布日 2025-03-31，施行日 2025-03-31
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
-/

namespace LocalLaw.«广东省».«肇庆市».«肇庆市优化营商环境条例»

/- 原文
第七条　本市应该加强与粤港澳大湾区城市优化营商环境的交流合作，推进在制度建设、工作机制和改革举措等方面对接，推动市场规则衔接和政务服务协作，实现政务服务标准统一、资质互认、区域通办。
-/

/- 区域政务服务协作。区域协作目标涵盖标准统一、资质互认和区域通办。 -/
def regionalServiceGoals (standardized recognized regionWide : Bool) : Bool :=
  standardized && recognized && regionWide

theorem noRecognitionMeansGoalsIncomplete (standardized regionWide : Bool) :
    regionalServiceGoals standardized false regionWide = false := by
  cases standardized <;> rfl

example : regionalServiceGoals true true true = true := rfl
example : regionalServiceGoals true false true = false := rfl

/- 原文
第十三条　市场主体可以通过广东省企业注销网上服务专区平台申请注销，由市场监督管理、税务、人力资源和社会保障等部门分类处置、并联办理相关事项。
市场主体（上市股份有限公司除外）未发生债权债务或者已将债权债务清偿完结，未发生或者已结清清偿费用、职工工资、社会保险费用、法定补偿金、应缴纳税款（滞纳金、罚款），并由全体投资人书面承诺对上述情况的真实性承担法律责任的，可以按照简易程序办理注销登记。
市场主体注销依法须经批准的，或者市场主体被吊销营业执照、责令关闭、撤销，或者被列入经营异常名录的，不适用简易注销程序。
-/

/- 简易注销登记。简易注销要求主体符合类型限制，结清相关债权债务和各项费用，全体投资人书面承诺，且不存在列明排除情形。 -/
def simplifiedDeregistration
    (listed debtsSettled expensesSettled wageSettled insuranceSettled compensationSettled
      taxesSettled allInvestorsPledged approvalRequired licenseRevoked orderedClosed
      rescinded abnormalListing : Bool) : Bool :=
  !approvalRequired && !listed && debtsSettled && expensesSettled && wageSettled &&
    insuranceSettled && compensationSettled && taxesSettled && allInvestorsPledged &&
    !licenseRevoked && !orderedClosed && !rescinded && !abnormalListing

theorem approvalRequirementBarsSimplifiedDeregistration
    (listed debts expenses wages insurance compensation taxes pledge revoked closed rescinded
      abnormal : Bool) :
    simplifiedDeregistration listed debts expenses wages insurance compensation taxes pledge
      true revoked closed rescinded abnormal = false := rfl

example :
    simplifiedDeregistration false true true true true true true true false false false false
      false = true := rfl
example :
    simplifiedDeregistration false true true true true true true true false false false false
      true = false := rfl

/- 原文
第十四条　本市依托粤商通设立“全肇办”涉企移动网上政务服务专区，实行产业项目审批代办服务、涉企法律法规政策查询、产业用地查询、金融服务、中介服务、信用查询、电子证照和投诉建议等一站式服务。
-/

/- 全肇办一站式服务。依托粤商通设立全肇办，覆盖条例列举的一站式服务项目。 -/
def listedMobileServicesCovered
    (agency policySearch landSearch finance intermediaries credit certificates feedback : Bool) :
    Bool :=
  certificates && agency && policySearch && landSearch && finance && intermediaries && credit &&
    feedback

theorem missingElectronicCertificatesMeansCoverageIncomplete
    (agency policySearch landSearch finance intermediaries credit feedback : Bool) :
    listedMobileServicesCovered agency policySearch landSearch finance intermediaries credit
      false feedback = false := rfl

example : listedMobileServicesCovered true true true true true true true true = true := rfl
example : listedMobileServicesCovered true true true true true true false true = false := rfl

/- 原文
第十九条　本市鼓励和支持各地区、各部门结合实际情况，在法治框架内积极探索工程建设项目审批制度改革，落实“放管服”改革要求，实现便利、高效审批。
相关行政主管部门应加强对工程建设项目的事前服务、事中监督、事后执法。
-/

/- 工程建设项目监管。相关行政主管部门应加强工程建设项目的事前服务、事中监督和事后执法。 -/
def projectOversightCovered (priorService ongoingSupervision laterEnforcement : Bool) : Bool :=
  ongoingSupervision && priorService && laterEnforcement

theorem noOngoingSupervisionMeansOversightIncomplete (priorService laterEnforcement : Bool) :
    projectOversightCovered priorService false laterEnforcement = false := rfl

example : projectOversightCovered true true true = true := rfl
example : projectOversightCovered true false true = false := rfl

end LocalLaw.«广东省».«肇庆市».«肇庆市优化营商环境条例»
