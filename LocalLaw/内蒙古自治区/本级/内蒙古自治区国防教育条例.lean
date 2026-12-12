import Std

/- 《内蒙古自治区国防教育条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-03-26，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22a48bca0e13
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区国防教育条例»

/- 原文
第十一条　烈士纪念设施、革命旧址和其他具有国防教育功能的博物馆、纪念馆、科技馆、文化馆、青少年宫等场所，应当为公民接受国防教育提供便利，对有组织的国防教育活动实行优惠或者免费；被命名的全民国防教育基地，应当对军队人员、退役军人和学生免费开放，在全民国防教育日向社会免费开放。
-/

/- 命名教育基地向社会及学生免费开放。命名基地对学生免费开放，并在全民国防教育日向社会免费开放，本模型限于学生及普通公众两类 -/
def freeAdmissionForStudentOrPublic (designatedBase student educationDay : Bool) : Bool :=
  designatedBase && (student || educationDay)

theorem studentsHaveFreeAdmissionOnAnyDay (educationDay : Bool) :
    freeAdmissionForStudentOrPublic true true educationDay = true := by
  cases educationDay <;> decide

example : freeAdmissionForStudentOrPublic true false true = true := by decide
example : freeAdmissionForStudentOrPublic true false false = false := by decide

/- 原文
第十三条　鼓励社会组织和个人提供或者捐赠财产，资助全民国防教育的开展。使用单位对提供使用的实物应当妥善保管，使用完毕，及时归还。
-/

/- 教育资助中交付使用实物的保管和归还。使用单位妥善保管交付使用的实物，使用完毕后及时归还 -/
def providedPropertyDuty (safelyKept useCompleted timelyReturn : Bool) : Bool :=
  safelyKept && (!useCompleted || timelyReturn)

theorem completedUseRequiresTimelyReturn :
    providedPropertyDuty true true false = false := by decide

example : providedPropertyDuty true false false = true := by decide
example : providedPropertyDuty true true true = true := by decide
example : providedPropertyDuty false true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区国防教育条例»
