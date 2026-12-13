import Std

/- 《上海市高等教育促进条例》
上海市人民代表大会常务委员会 · 索引公布日 2017-12-28，施行日 2018-03-15
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
-/

namespace LocalLaw.«上海市».«上海市高等教育促进条例»

/- 原文
第二十三条　地方公办高校自主制定本校教师和相关专业技术人员职称评审办法和操作方案，报教育、人力资源社会保障部门备案后，在核定的岗位结构比例内，自主开展评聘工作。
市教育、人力资源社会保障等部门应当根据学校建设和发展情况，确定并动态调整地方公办高校的专业技术职务岗位结构比例。
-/

/- 第一款，地方公办高校自主开展职称评聘。报教育、人力资源社会保障两部门备案后，在核定的岗位结构比例内开展自主评聘。 -/
def titleReviewConditionsMet
    (educationFiled humanResourcesFiled withinApprovedRatio : Bool) : Bool :=
  educationFiled && humanResourcesFiled && withinApprovedRatio

theorem overQuotaFailsDespiteDualFiling :
    titleReviewConditionsMet true true false = false := by
  rfl

example : titleReviewConditionsMet true true true = true := by decide
example : titleReviewConditionsMet true false true = false := by decide
example : titleReviewConditionsMet false true true = false := by decide

end LocalLaw.«上海市».«上海市高等教育促进条例»


/- 《上海市高等教育促进条例》
上海市人民代表大会常务委员会 · 索引公布日 2017-12-28，施行日 2018-03-15
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
-/

namespace LocalLaw.«上海市».«本级».«上海市高等教育促进条例».Extra51

/- 原文
第五十一条　本条例有关高等学校的规定适用于其他高等教育机构和经批准承担研究生教育任务的科学研究机构，但是对高等学校专门适用的规定除外。
-/

/- 全文。高校一般规定适用其他高等机构及获批承担研究生教育的科研机构，专门规定除外。 -/
def higherEducationExtension51 (otherHigherEducationInstitution authorizedGraduateResearchInstitution universitySpecificRule : Bool) : Bool := (otherHigherEducationInstitution || authorizedGraduateResearchInstitution) && !universitySpecificRule
theorem higherEducationExtension51Positive : higherEducationExtension51 false true false = true := rfl
example : higherEducationExtension51 false true false = true := rfl
example : higherEducationExtension51 false true true = false := rfl

end LocalLaw.«上海市».«本级».«上海市高等教育促进条例».Extra51
