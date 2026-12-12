import Std

/- 《江苏省渔业港口和渔业船舶管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-05-27，施行日 2026-05-27
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
-/

namespace LocalLaw.«江苏省».«本级».«江苏省渔业港口和渔业船舶管理条例»

/- 原文
第五条　渔业港口规划应当根据国民经济和社会发展的需要编制，合理利用岸线资源，符合国土空间规划、流域综合规划，并与防洪规划、海上交通资源规划、生态环境保护有关规划以及法律、法规规定的其他有关规划相衔接、协调。
渔业港口规划包括渔业港口布局规划和渔业港口总体规划。
-/

/- 渔业港口规划的编制要求。编制规划时应考虑发展需要、合理利用岸线，符合国土空间规划和流域综合规划，并与相关规划衔接协调。 -/
def FisheryPortPlanningRequirements (development shoreline territorial basin coordination : Bool) : Prop :=
  development = true ∧ shoreline = true ∧ territorial = true ∧
    basin = true ∧ coordination = true

theorem fisheryPortPlanningFitsBothPlans {development shoreline territorial basin coordination : Bool}
    (h : FisheryPortPlanningRequirements development shoreline territorial basin coordination) :
    territorial = true ∧ basin = true :=
  ⟨h.2.2.1, h.2.2.2.1⟩

example : FisheryPortPlanningRequirements true true true true true := by
  unfold FisheryPortPlanningRequirements
  decide

example : ¬ FisheryPortPlanningRequirements true true true false true := by
  unfold FisheryPortPlanningRequirements
  decide

/- 原文
第三十三条　渔业船舶所有人应当持有渔业船网工具指标，取得渔业船舶检验证书、所有权登记证书、国籍证书，方可依法申领渔业捕捞许可证。
-/

/- 申领捕捞许可证的前置凭证。船舶所有人须持有船网工具指标，并取得检验、所有权登记和国籍证书。 -/
def FishingLicenceDocuments (quota inspection ownership nationality : Bool) : Prop :=
  quota = true ∧ inspection = true ∧ ownership = true ∧ nationality = true

theorem fishingLicenceRequiresOwnershipCertificate (quota inspection nationality : Bool) :
    ¬ FishingLicenceDocuments quota inspection false nationality := by
  intro h
  cases h.2.2.1

example : FishingLicenceDocuments true true true true := by
  unfold FishingLicenceDocuments
  decide

example : ¬ FishingLicenceDocuments true true true false := by
  unfold FishingLicenceDocuments
  decide

end LocalLaw.«江苏省».«本级».«江苏省渔业港口和渔业船舶管理条例»
