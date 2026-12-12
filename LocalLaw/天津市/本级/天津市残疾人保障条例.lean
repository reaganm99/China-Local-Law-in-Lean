import Std

/- 《天津市残疾人保障条例》
天津市人民代表大会常务委员会 · 索引公布日 2012-02-22，施行日 2012-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
-/

namespace LocalLaw.«天津市».«天津市残疾人保障条例»

/- 原文
第二十七条　本市行政区域内的机关、团体、企业事业单位和民办非企业单位应当按不低于本单位在职职工总数百分之一点五的比例安排残疾人就业。
安排残疾人就业达不到规定比例的，应当说明情况、做出安置计划，并依法缴纳残疾人就业保障金。
残疾人就业保障金的征收、管理、使用和监督，按照国家和本市有关规定执行。
-/

/- 第二十七条前两款就业比例与未达标义务。对条文所列本市单位，以整数交叉相乘检验百分之一点五的最低比例。未达标须说明情况、作出安置计划并依法缴纳保障金。 -/
def meetsEmploymentShare (total employedWithDisabilities : Nat) : Prop :=
  3 * total ≤ 200 * employedWithDisabilities

def owesShortfallActions (total employedWithDisabilities : Nat) : Prop :=
  ¬ meetsEmploymentShare total employedWithDisabilities

theorem two_hundred_staff_requires_three (employedWithDisabilities : Nat) :
    owesShortfallActions 200 employedWithDisabilities ↔ employedWithDisabilities < 3 := by
  unfold owesShortfallActions meetsEmploymentShare
  omega

example : meetsEmploymentShare 200 3 := by unfold meetsEmploymentShare; decide
example : owesShortfallActions 200 2 := by unfold owesShortfallActions meetsEmploymentShare; decide

/- 原文
第三十二条　公园、展览馆、博物馆、文化馆、纪念馆、图书馆、体育馆等公共文化体育设施和旅游景点，应当对残疾人免费开放。
城乡公共体育健身场所应当配置适合残疾人身心特点的健身康复器材。
残疾人持有效证件免费乘坐市内公共汽车、地铁等公共交通工具。
-/

/- 第三十二条第三款市内公共交通。残疾人持有效证件免费乘坐市内公共交通工具。 -/
def qualifiesForFreeCityTransit (hasDisability hasValidDocument isCityPublicTransit : Bool) : Bool :=
  hasDisability && hasValidDocument && isCityPublicTransit

theorem free_ride_requires_valid_document (hasDisability hasValidDocument : Bool)
    (h : qualifiesForFreeCityTransit hasDisability hasValidDocument true = true) :
    hasValidDocument = true := by
  simp [qualifiesForFreeCityTransit] at h
  exact h.2

example : qualifiesForFreeCityTransit true true true = true := by decide
example : qualifiesForFreeCityTransit true false true = false := by decide

end LocalLaw.«天津市».«天津市残疾人保障条例»
