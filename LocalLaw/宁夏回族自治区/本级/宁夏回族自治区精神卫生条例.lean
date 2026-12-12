import Std

/- 《宁夏回族自治区精神卫生条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区精神卫生条例»

/- 原文
第二十三条　县级以上人民政府及其有关部门应当采取有效措施，扶持有劳动能力的精神障碍患者从事力所能及的劳动，并为已经康复的人员提供职业技能培训和就业指导。
病情稳定的精神障碍患者有就业意愿且具备就业能力的，精神障碍社区康复机构可以推荐其就业，并协助做好就业引导。
对安排精神障碍患者就业的用人单位，依法给予税收优惠，并按照规定在生产、经营、技术、资金、物资、场地等方面给予扶持。
-/

/- 第二款社区康复机构推荐就业条件。第二款规定的推荐就业以病情稳定、有就业意愿且具备就业能力为条件。 -/
def eligibleForEmploymentRecommendation (stable willing able : Bool) : Bool :=
  stable && willing && able

theorem employmentRecommendationWithCapacity (stable willing : Bool) :
    eligibleForEmploymentRecommendation stable willing true = true ↔
      stable = true ∧ willing = true := by
  cases stable <;> cases willing <;> decide

example : eligibleForEmploymentRecommendation true true true = true := rfl
example : eligibleForEmploymentRecommendation true true false = false := rfl

/- 原文
第三十条　县级人民政府应当落实严重精神障碍患者监护补贴制度，引导、督促监护人履行监护责任，并可以根据实际情况对补贴标准和范围实行动态调整。
鼓励有条件的县级以上人民政府及有关部门为严重精神障碍患者购买第三方责任保险。
-/

/- 监护补贴制度动态调整。县级人民政府可根据实际情况动态调整监护补贴标准和范围。 -/
inductive SubsidyAdjustment where
  | standard | scope | both

def withinSubsidyAdjustmentAuthorization (countyGovernment basedOnCircumstances : Bool)
    (_subject : SubsidyAdjustment) : Bool :=
  countyGovernment && basedOnCircumstances

theorem countyMayAdjustSubsidyBasedOnCircumstances (subject : SubsidyAdjustment) :
    withinSubsidyAdjustmentAuthorization true true subject = true :=
  rfl

example : withinSubsidyAdjustmentAuthorization true true .both = true := rfl
example : withinSubsidyAdjustmentAuthorization true false .scope = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区精神卫生条例»
