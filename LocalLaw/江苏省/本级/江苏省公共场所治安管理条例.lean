import Std

/- 《江苏省公共场所治安管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
-/

namespace LocalLaw.«江苏省».«本级».«江苏省公共场所治安管理条例»

/- 原文
第六条　在公共场所活动的人员，应当遵守国家法律、法规，协助公安机关和有关部门维护公共场所治安秩序。
制止、举报公共场所中违法犯罪活动的行为，受法律保护。
-/

/- 公共场所行为的法律保护。在公共场所制止或者举报违法犯罪活动的行为受法律保护。 -/
def publicPlaceConductProtected (isPublicPlace stops reports : Bool) : Bool :=
  isPublicPlace && (stops || reports)

theorem publicPlaceReportProtected (stops : Bool) :
    publicPlaceConductProtected true stops true = true := by
  cases stops <;> decide

example : publicPlaceConductProtected true true false = true := by decide
example : publicPlaceConductProtected true false false = false := by decide

/- 原文
第二十二条　有关部门应当相互配合、互通信息，发现公共场所有违法行为，依法属于其他职能部门查处范围的，应当及时通报相关职能部门。
-/

/- 部门之间的一般行政通报义务。有关部门发现公共场所有违法行为且依法属于其他职能部门查处范围时，须及时通报相关职能部门。 -/
def departmentReferralRequired (foundPublicPlaceViolation otherDepartmentHasJurisdiction : Bool) : Bool :=
  foundPublicPlaceViolation && otherDepartmentHasJurisdiction

theorem referralRequiredWhenBothConditionsHold :
    departmentReferralRequired true true = true := by decide

example : departmentReferralRequired true true = true := by decide
example : departmentReferralRequired true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省公共场所治安管理条例»
