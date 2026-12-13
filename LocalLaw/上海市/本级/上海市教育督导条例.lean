import Std

/- 《上海市教育督导条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-05-14，施行日 2020-05-15
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
-/

namespace LocalLaw.«上海市».«本级».«上海市教育督导条例»

/- 原文
第四条　教育督导机构对人民政府相关职能部门和下级人民政府依法履行教育职责，各级各类学校和其他教育机构（以下统称学校）规范办学实施监督、指导，并对教育发展状况和教育质量组织开展评估、监测。
-/

/- 监督、指导、评估和监测职责。教育督导机构督导政府部门和下级政府履行教育职责，以及学校规范办学，并组织教育发展和质量的评估、监测。 -/
def educationSupervisionApplies4 (educationInspectorate governmentDepartment lowerGovernment schoolOrOtherInstitution : Bool) : Bool :=
  educationInspectorate && (governmentDepartment || lowerGovernment || schoolOrOtherInstitution)

theorem educationSupervisionApplies4Positive : educationSupervisionApplies4 true false false true = true := rfl
example : educationSupervisionApplies4 true false false true = true := rfl
example : educationSupervisionApplies4 true false false false = false := rfl
def educationAssessmentApplies4 (educationInspectorate educationDevelopment educationQuality : Bool) : Bool :=
  educationInspectorate && (educationDevelopment || educationQuality)
example : educationAssessmentApplies4 true false true = true := rfl
example : educationAssessmentApplies4 false true true = false := rfl

/- 原文
第二十二条　教育督导机构作出的督导意见书，除送达被督导单位外，还应当通过政府网站等方式向社会公布。
-/

/- 全文。教育督导机构作出督导意见书后须送达被督导单位，并向社会公布。 -/
def opinionDistributionComplies22 (issuedByInspectorate servedOnSupervisedBody publiclyReleased : Bool) : Bool :=
  issuedByInspectorate && servedOnSupervisedBody && publiclyReleased

theorem opinionDistributionComplies22Positive : opinionDistributionComplies22 true true true = true := rfl
example : opinionDistributionComplies22 true true true = true := rfl
example : opinionDistributionComplies22 true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市教育督导条例»
