import Std

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
辽宁省人民代表大会常务委员会 · 索引公布日 1994-05-26，施行日 1994-05-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国科学技术进步法》办法»

/- 原文
第十一条　县、乡（镇）除办好农村各级职业学校外，应当逐步建立各种形式的农
民文化技术培训场所，对农民加强农业技术培训。
对接受培训的农民，经技术考试和考核，成绩合格的，由县人民政府发给技术资格证书。对获得技术资格证书的农民，在技术承包、技术职务聘任等方面予以优先。
-/

/- 第二款发证条件。受训农民经技术考试和考核且成绩合格，由县人民政府发给技术资格证书 -/
def a11CountyIssues (trainedFarmer exam assessment passed : Bool) : Bool :=
  trainedFarmer && exam && assessment && passed

theorem a11_missing_assessment (passed : Bool) :
    a11CountyIssues true true false passed = false := rfl

example : a11CountyIssues true true true true = true := rfl
example : a11CountyIssues true true true false = false := rfl

/- 原文
第四十一条　对有突出贡献的中青年科学技术工作者，按有关规定破格评定专业技术职称时，不受指标限制。
其他科学技术人员的聘任受岗位限制的，允许单位实行技术职称内部聘任制。
-/

/- 第一款职称指标。有突出贡献的中青年科学技术工作者按有关规定破格评定专业技术职称时不受指标限制 -/
def a41QuotaException (youngOrMiddleAgedTechWorker outstandingContribution
    exceptionalAssessmentUnderRules : Bool) : Bool :=
  youngOrMiddleAgedTechWorker && outstandingContribution && exceptionalAssessmentUnderRules

def a41QuotaAllows (youngOrMiddleAgedTechWorker outstandingContribution
    exceptionalAssessmentUnderRules hasQuota : Bool) : Bool :=
  a41QuotaException youngOrMiddleAgedTechWorker outstandingContribution
    exceptionalAssessmentUnderRules || hasQuota

theorem a41_quota_independent (hasQuota : Bool) :
    a41QuotaAllows true true true hasQuota = true := rfl

example : a41QuotaAllows true true true false = true := rfl
example : a41QuotaAllows true false true false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国科学技术进步法》办法»
