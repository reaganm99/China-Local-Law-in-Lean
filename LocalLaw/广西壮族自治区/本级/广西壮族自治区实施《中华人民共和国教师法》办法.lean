import Std

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2010-07-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国教师法》办法»

/- 原文
第八条　未经县级以上人民政府教育行政部门或者主管部门以及学校同意，教师有权拒绝任何组织或者个人强制其从事非教育教学活动。
-/

/- 教师拒绝被强制从事非教育教学活动的权利。强制的非教育教学活动缺少学校同意或县级以上教育行政部门和主管部门均未同意时，教师有权拒绝。 -/
def mayRefuseForcedActivity
    (forced nonTeaching educationAuthorityConsent competentDepartmentConsent schoolConsent : Bool) :
    Bool :=
  forced && nonTeaching &&
    !((educationAuthorityConsent || competentDepartmentConsent) && schoolConsent)

theorem educationAuthorityConsentAloneInsufficient :
    mayRefuseForcedActivity true true true false false = true := by decide

example : mayRefuseForcedActivity true true false false true = true := by decide

example : mayRefuseForcedActivity true true false true true = false := by decide

/- 原文
第二十二条　学校或者其他教育机构每年度对教师的政治思想、业务水平、工作态度和工作成绩进行考核。
各级人民政府教育行政部门应当对教师考核工作进行指导、监督。
-/

/- 学校或者其他教育机构对教师进行年度考核的四项内容。按年度开展考核，并覆盖政治思想、业务水平、工作态度和工作成绩。 -/
def annualAssessmentComplete
    (annual politicalConduct professionalCompetence workAttitude workPerformance : Bool) : Bool :=
  annual && politicalConduct && professionalCompetence && workAttitude && workPerformance

theorem missingPerformanceMakesAssessmentIncomplete :
    annualAssessmentComplete true true true true false = false := by decide

example : annualAssessmentComplete true true true true true = true := by decide

example : annualAssessmentComplete false true true true true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国教师法》办法»
