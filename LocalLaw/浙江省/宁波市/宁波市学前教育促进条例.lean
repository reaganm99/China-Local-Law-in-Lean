import Std

/- 《宁波市学前教育促进条例》
宁波市人民代表大会常务委员会 · 索引公布日 2012-04-09
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市学前教育促进条例»

/- 原文
第九条　学前教育布点不足的已建成住宅小区，当地人民政府应当将中小学布局调整后的富余教育资源和其他资源进行统筹安排，置换、改造为学前教育设施。
-/

/- 已建成住宅小区的学前教育设施补足。已建成且布点不足时，当地政府应统筹相关资源，并采取置换或改造措施 -/
def preschoolFacilityDutyMet
    (builtCommunity insufficientCoverage resourcesCoordinated replaced converted : Bool) : Bool :=
  !(builtCommunity && insufficientCoverage) ||
    (resourcesCoordinated && (replaced || converted))

theorem planningAloneInsufficient :
    preschoolFacilityDutyMet true true true false false = false := by
  decide

example : preschoolFacilityDutyMet true true true true false = true := by decide
example : preschoolFacilityDutyMet true true false true false = false := by decide
example : preschoolFacilityDutyMet false true false false false = true := by decide

/- 原文
第十一条　举办学前教育机构应当符合本地学前教育发展规划和布局专项规划，并具备下列条件：
（一）有组织机构、章程和规范的名称；
（二）有符合规定的场所、配套设施和从业人员；
（三）有必备的办学资金和稳定的经费来源；
（四）法律、法规规定的其他条件。
-/

/- 举办学前教育机构的必要条件。两个规划与四类办学条件须同时满足，四类条件分别按其所列要求合并判定 -/
def preschoolEstablishmentRequirements
    (developmentPlan layoutPlan organizationCharterName premisesFacilitiesStaff
     fundsAndStableFunding otherStatutoryConditions : Bool) : Bool :=
  developmentPlan && layoutPlan && organizationCharterName && premisesFacilitiesStaff &&
    fundsAndStableFunding && otherStatutoryConditions

theorem missingLayoutOrFundingPrecludesEstablishment
    (developmentPlan organizationCharterName premisesFacilitiesStaff
     fundsAndStableFunding otherStatutoryConditions layoutPlan : Bool) :
    preschoolEstablishmentRequirements developmentPlan false organizationCharterName
      premisesFacilitiesStaff fundsAndStableFunding otherStatutoryConditions = false ∧
    preschoolEstablishmentRequirements developmentPlan layoutPlan organizationCharterName
      premisesFacilitiesStaff false otherStatutoryConditions = false := by
  simp [preschoolEstablishmentRequirements, Bool.and_false]

example : preschoolEstablishmentRequirements true true true true true true = true := by decide
example : preschoolEstablishmentRequirements true false true true true true = false := by decide
example : preschoolEstablishmentRequirements true true true true true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市学前教育促进条例»
