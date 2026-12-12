import Std

/- 《江苏省中小企业促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
-/

namespace LocalLaw.«江苏省».«本级».«江苏省中小企业促进条例»

/- 原文
第二十五条　县级以上地方人民政府对符合国土空间规划和产业政策的中小企业项目用地，应当按照项目建设时序，及时安排年度建设用地计划指标。用地需求面积较大或者分期建设的中小企业工业用地，可以按照一次规划、分期供地的要求，预留发展用地。中小企业用地可以实行弹性年限出让，支持新增工业用地以租赁方式配置。
农村集体经济组织可以使用农村集体经营性建设用地兴办中小企业，或者与其他单位、个人以土地使用权入股、联营等形式共同创办中小企业。
-/

/- 中小企业项目用地的年度建设用地计划指标。县级以上地方政府对同时符合国土空间规划与产业政策的中小企业项目用地，应按项目建设时序及时安排年度建设用地计划指标。 -/
def AnnualLandQuotaRequired
    (smeProject conformsSpatialPlan conformsIndustrialPolicy : Bool) : Prop :=
  smeProject = true ∧ conformsSpatialPlan = true ∧ conformsIndustrialPolicy = true

theorem land_quota_requires_industrial_policy (smeProject conformsSpatialPlan : Bool) :
    ¬ AnnualLandQuotaRequired smeProject conformsSpatialPlan false := by
  intro wrong
  cases wrong.2.2

example : AnnualLandQuotaRequired true true true := by
  unfold AnnualLandQuotaRequired
  decide

example : ¬ AnnualLandQuotaRequired true false true := by
  unfold AnnualLandQuotaRequired
  decide

/- 原文
第二十八条　高等学校毕业生、退役军人和失业人员、残疾人员等创办小型微型企业，按照国家规定享受税收优惠和收费减免。
符合条件的创业者和小型微型企业，可以按照规定申请一定额度的创业担保贷款。
高等学校毕业生和就业困难人员首次在本省创办小型微型企业，可以按照规定向所在地人力资源社会保障部门申请一次性创业补贴。
-/

/- 一次性创业补贴的申请。高校毕业生或就业困难人员首次在本省创办小型微型企业，可以按照规定申请一次性创业补贴。 -/
def StartupSubsidyApplicationEligible
    (graduate employmentDifficulty firstStartup inProvince smallOrMicro : Bool) : Prop :=
  (graduate = true ∨ employmentDifficulty = true) ∧
    firstStartup = true ∧ inProvince = true ∧ smallOrMicro = true

theorem repeat_founding_excludes_startup_subsidy
    (graduate employmentDifficulty inProvince smallOrMicro : Bool) :
    ¬ StartupSubsidyApplicationEligible graduate employmentDifficulty false inProvince smallOrMicro := by
  intro eligible
  cases eligible.2.1

example : StartupSubsidyApplicationEligible false true true true true := by
  unfold StartupSubsidyApplicationEligible
  decide

example : ¬ StartupSubsidyApplicationEligible true false true false true := by
  unfold StartupSubsidyApplicationEligible
  decide

end LocalLaw.«江苏省».«本级».«江苏省中小企业促进条例»
