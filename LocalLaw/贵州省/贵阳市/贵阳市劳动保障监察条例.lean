import Std

/- 《贵阳市劳动保障监察条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市劳动保障监察条例»

/- 原文
第十九条　劳动保障监察采取日常检查、专项检查、举报案件查处和书面审查等方式进行。
-/

/- 全文。劳动保障监察含日常、专项、举报查处和书面审查。 -/
def laborInspectionMethods19 (laborSecurityInspection routineCheck specialCheck complaintCase writtenReview : Bool) : Bool := laborSecurityInspection && (routineCheck || specialCheck || complaintCase || writtenReview)
theorem laborInspectionMethods19Positive : laborInspectionMethods19 true false false false true = true := rfl
example : laborInspectionMethods19 true false false false true = true := rfl
example : laborInspectionMethods19 false false false false true = false := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳市劳动保障监察条例»
