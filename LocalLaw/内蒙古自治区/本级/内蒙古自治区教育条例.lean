import Std

/- 《内蒙古自治区教育条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区教育条例»

/- 原文
第七十七条　民办学校的举办者可以自主选择设立非营利性或者营利性民办学校。但是，不得设立实施义务教育的营利性民办学校。
非营利性民办学校的举办者不得取得办学收益，学校的办学结余全部用于办学；营利性民办学校的举办者可以取得办学收益，学校的办学结余依照公司法等有关法律、行政法规的规定处理。
-/

/- 营利性民办学校不得实施义务教育。设立营利性民办学校并实施义务教育，触发第一款的禁止条件。 -/
def privateSchoolEstablishmentBanned
    (forProfit providesCompulsoryEducation : Bool) : Bool :=
  forProfit && providesCompulsoryEducation

theorem listedPrivateSchoolEstablishmentBan (forProfit providesCompulsoryEducation : Bool) :
    privateSchoolEstablishmentBanned forProfit providesCompulsoryEducation = true ↔
      forProfit = true ∧ providesCompulsoryEducation = true := by
  simp [privateSchoolEstablishmentBanned]

example : privateSchoolEstablishmentBanned true true = true := rfl
example : privateSchoolEstablishmentBanned false true = false := rfl
example : privateSchoolEstablishmentBanned true false = false := rfl

/- 原文
第八十条　实施普通高中教育、义务教育的民办学校可以基于国家课程标准自主开设有特色的课程，实施教育教学创新，自主设置的课程应当报教育行政部门备案。
-/

/- 自主设置课程的备案条件。实施普通高中教育或义务教育的民办学校，自主设置的课程应报教育行政部门备案。 -/
def privateCourseFilingRequired
    (upperSecondary compulsory selfDesigned : Bool) : Bool :=
  (upperSecondary || compulsory) && selfDesigned

theorem listedCourseFilingConditions (upperSecondary compulsory selfDesigned : Bool) :
    privateCourseFilingRequired upperSecondary compulsory selfDesigned = true ↔
      (upperSecondary = true ∨ compulsory = true) ∧ selfDesigned = true := by
  simp [privateCourseFilingRequired]

example : privateCourseFilingRequired false true true = true := rfl
example : privateCourseFilingRequired true false false = false := rfl
example : privateCourseFilingRequired false false true = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区教育条例»
