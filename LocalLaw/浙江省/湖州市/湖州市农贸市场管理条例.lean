import Std

/- 《湖州市农贸市场管理条例》
湖州市人民代表大会常务委员会 · 索引公布日 2025-04-08，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市农贸市场管理条例»

/- 原文
第十八条　生鲜门店、社区团购等食用农产品经营者，应当具备法律、法规规定的经营条件，落实安全生产、食用农产品质量安全、市容和环境卫生等管理要求，严格执行垃圾分类和禁塑、限塑规定，规范经营行为，诚信经营。
社区团购的平台自营经营者、自建网站经营者、平台内经营者应当遵守电子商务的有关法律、法规，依法提供真实、准确的食用农产品信息，不得进行虚假宣传，严格执行食用农产品质量安全、进货查验和销货等规定。
-/

/- 社区团购经营主体。识别平台自营、自建网站及平台内经营三类主体，判定是否触发第二款的信息真实性要求。 -/
def accurateInformationRequired (groupBuying selfOperated ownWebsite platformMerchant : Bool) : Bool :=
  groupBuying && (selfOperated || ownWebsite || platformMerchant)

theorem platformMerchantMustProvideAccurateInformation (selfOperated ownWebsite : Bool) :
    accurateInformationRequired true selfOperated ownWebsite true = true := by
  cases selfOperated <;> cases ownWebsite <;> decide

example : accurateInformationRequired true false true false = true := by decide
example : accurateInformationRequired false true true true = false := by decide

/- 原文
第二十三条　市、区县人民政府应当制定综合扶持引导政策，对品质优良、群众满意度高的农贸市场给予适当激励，对疫情、灾害性天气等特殊时期保障市场供应、稳定市场价格的农贸市场给予适当奖励。
市、区县人民政府及其有关部门应当完善食用农产品消费促进政策，加强品牌培育，丰富服务场景，优化消费环境，激发消费活力。
市、区县人民政府应当推进农贸市场经营管理人才和创业创新团队培育，加强农贸市场从业人员培训，提升农贸市场专业化、数字化经营管理水平。
-/

/- 农贸市场品质激励。适当激励的品质、满意度条件按合取建模。 -/
def qualifiesForQualityIncentive (highQuality highSatisfaction : Bool) : Bool :=
  highQuality && highSatisfaction

theorem qualityIncentiveNeedsSatisfaction (highQuality : Bool) :
    qualifiesForQualityIncentive highQuality false = false := by
  cases highQuality <;> decide

example : qualifiesForQualityIncentive true true = true := by decide
example : qualifiesForQualityIncentive false true = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市农贸市场管理条例»
