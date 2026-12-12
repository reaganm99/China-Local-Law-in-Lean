import Std

/- 《苏州市专业技术人员继续教育条例》
苏州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127c4c1ca0597
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市专业技术人员继续教育条例»

/- 原文
第九条　继续教育实行登记制度。专业技术人员所在单位应当在江苏省人事行政主管部门统一印制的《专业技术人员继续教育证书》中，连续记载专业技术人员接受继续教育的基本情况，作为专业技术人员考核、评聘、晋升、流动的依据之一。
-/

/- 接受继续教育基本情况登记。以人员所在单位、统一印制的证书、连续记载和基本情况四项检验证书登记。 -/
def registration (employer unifiedCertificate continuous basicDetails : Bool) : Bool :=
  employer && unifiedCertificate && continuous && basicDetails

theorem unifiedCertificateRequired :
    registration true false true true = false := by decide

example : registration true true true true = true := by decide
example : registration true true false true = false := by decide

/- 原文
第十条　继续教育管理工作所需经费和对本地区紧缺人才的继续教育经费，由人事行政主管部门提出专项申请，经批准后专款专用。
企业、事业单位和其他组织的继续教育经费从职工教育经费中列支。
专业技术人员经单位批准脱产学习的，脱产期间的工资和福利待遇不受影响，其学习费用根据单位条件可以由单位全部负担，也可以由单位和专业技术人员合理分担。
-/

/- 经单位批准脱产学习期间的工资福利与学费分担。在单位批准且确为脱产学习的情形，检查工资福利不受影响，且根据单位条件由单位全额负担或由单位与专业技术人员合理分担。 -/
inductive CostAllocation where
  | employerPays | sharedReasonably | workerPaysAlone
  deriving DecidableEq

def fullTimeStudyTerms (approved fullTime wagesUnaffected benefitsUnaffected : Bool)
    (costs : CostAllocation) : Bool :=
  approved && fullTime && wagesUnaffected && benefitsUnaffected &&
    (decide (costs = .employerPays) || decide (costs = .sharedReasonably))

theorem wagesUnaffectedRequired :
    fullTimeStudyTerms true true false true .employerPays = false := by decide

example : fullTimeStudyTerms true true true true .sharedReasonably = true := by decide
example : fullTimeStudyTerms true true true true .workerPaysAlone = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市专业技术人员继续教育条例»
