import Std

/- 《太原市中小学校教学用地保护办法》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281d65ea5eac
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
-/

namespace LocalLaw.«山西省».«太原市».«太原市中小学校教学用地保护办法»

/- 原文
第七条　城市旧区改造时，改造区内现有的中小学校教学用地面积低于国家规定标准的，由市、县（市）人民政府根据实际情况给予补足。
-/

/- 城市旧区改造范围内的现有中小学校。教学用地面积低于国家标准时，由市、县（市）政府按实际情况补足。 -/
def requiresLandSupplement (urbanRenewal existingSchoolInArea : Bool)
    (teachingArea nationalMinimum : Nat) : Bool :=
  urbanRenewal && existingSchoolInArea && decide (teachingArea < nationalMinimum)

theorem noSupplementAtStandard (area minimum : Nat) (h : minimum ≤ area) :
    requiresLandSupplement true true area minimum = false := by
  simp [requiresLandSupplement, Nat.not_lt.mpr h]

example : requiresLandSupplement true true 99 100 = true := by decide
example : requiresLandSupplement true false 99 100 = false := by decide
example : requiresLandSupplement true true 100 100 = false := by decide

/- 原文
第九条　中小学校校园内不得建设与教学无关的建筑物、构筑物和其他设施，不得新建、扩建教师、职工住宅。
中小学校教师、职工的住宅建设用地由市、县（市）人民政府解决。
-/

/- 中小学校校园内建设。在校园内建设非教学设施，或新建、扩建教职工住宅，分别触发禁止条件。 -/
def campusConstructionProhibited (inCampus unrelatedToTeaching newStaffHousing
    expandedStaffHousing : Bool) : Bool :=
  inCampus && (unrelatedToTeaching || newStaffHousing || expandedStaffHousing)

theorem campusStaffHousingExpansionProhibited (unrelated newHousing : Bool) :
    campusConstructionProhibited true unrelated newHousing true = true := by
  simp [campusConstructionProhibited]

example : campusConstructionProhibited true false false true = true := by decide
example : campusConstructionProhibited true true false false = true := by decide
example : campusConstructionProhibited false true false true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市中小学校教学用地保护办法»
