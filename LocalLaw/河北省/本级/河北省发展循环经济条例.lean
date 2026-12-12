import Std

/- 《河北省发展循环经济条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-09-23
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
-/

namespace LocalLaw.«河北省».«本级».«河北省发展循环经济条例»

/- 原文
第十二条　本省实行能源消费、碳排放、重点污染物排放、建设用地、用水的总量控制指标（以下简称总量控制指标）管理制度。设区的市、县（市、区）的总量控制指标由上一级人民政府分解下达，资源利用、碳排放和污染物排放的重点管理单位（以下简称重点管理单位）的总量控制指标由设区的市或者县（市、区）人民政府分解下达。
-/

/- 总量控制指标的分解下达机关。地方指标由上一级人民政府分解下达，重点管理单位指标由设区的市或县级人民政府分解下达 -/
inductive TargetKind where
  | locality
  | keyUnit

def allocationAuthorityMatches (target : TargetKind)
    (isNextHigherGovernment isDistrictedCityGovernment isCountyLevelGovernment : Bool) : Bool :=
  match target with
  | .locality => isNextHigherGovernment
  | .keyUnit => isDistrictedCityGovernment || isCountyLevelGovernment

theorem keyUnitAssignmentAuthorities (higher city county : Bool) :
    allocationAuthorityMatches .keyUnit higher city county = true ↔
      city = true ∨ county = true := by
  cases city <;> cases county <;> simp [allocationAuthorityMatches]

example : allocationAuthorityMatches .keyUnit false true false = true := by decide
example : allocationAuthorityMatches .keyUnit false false true = true := by decide
example : allocationAuthorityMatches .keyUnit true false false = false := by decide
example : allocationAuthorityMatches .locality true false false = true := by decide
example : allocationAuthorityMatches .locality false true false = false := by decide

/- 原文
第十五条　县级以上人民政府统计主管部门应当会同有关部门，按照国家制定的发展循环经济统计制度，加强资源消耗、综合利用和废物产生、碳排放的统计管理，统计结果应当定期向社会公布。
-/

/- 县级以上人民政府统计主管部门的统计管理和结果公开。统计管理须会同有关部门并遵循国家循环经济统计制度，统计结果须定期向社会公布 -/
def statisticsDutiesMet
    (coordinated followedNationalSystem periodicallyPublishedToPublic : Bool) : Bool :=
  coordinated && followedNationalSystem && periodicallyPublishedToPublic

theorem managementAndPublicationRequirePeriodicDisclosure (published : Bool) :
    statisticsDutiesMet true true published = published := by
  cases published <;> decide

example : statisticsDutiesMet true true true = true := by decide
example : statisticsDutiesMet true true false = false := by decide
example : statisticsDutiesMet false true true = false := by decide
example : statisticsDutiesMet true false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省发展循环经济条例»
