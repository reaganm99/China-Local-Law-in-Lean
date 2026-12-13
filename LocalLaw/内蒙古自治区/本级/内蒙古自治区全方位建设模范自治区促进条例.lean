import Std

/- 《内蒙古自治区全方位建设模范自治区促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区全方位建设模范自治区促进条例»

/- 原文
第十四条　旗县级以上人民政府应当优化农牧业区域布局和生产结构，实施种业振兴，大力发展节水农业、生态农牧业，加强耕地保护和高标准农田建设，做好农畜产品精深加工和绿色有机品牌打造，促进一二三产业融合发展，加快建成供给保障能力强、产业链韧性强、科技装备支撑强、新型经营体系强、绿色发展水平强的农牧业强区。
-/

/- 耕地保护和高标准农田建设。对旗县级以上人民政府提取并列的耕地保护和高标准农田建设两项要求 -/
def farmlandDutiesMet (atLeastBannerCounty protecting building : Bool) : Prop :=
  atLeastBannerCounty = true → protecting = true ∧ building = true

theorem farmlandDutiesRequireBothMeasures (protecting building : Bool)
    (h : farmlandDutiesMet true protecting building) :
    protecting = true ∧ building = true :=
  h rfl

example : farmlandDutiesMet true true true := by
  intro _
  exact ⟨rfl, rfl⟩
example : ¬ farmlandDutiesMet true true false := by
  intro h
  cases (h rfl).2

/- 原文
第四十七条　自治区推行河流湖泊湿地休养生息，严格控制河湖取水量，建立河湖生态补水长效机制，实行湿地面积总量管控制度和河流跨行政区域断面交接制度，统筹水资源、水环境、水生态治理，持续推进呼伦湖、乌梁素海、岱海等河湖湿地综合治理，改善流域生态环境。
-/

/- 河湖取水与生态补水。从自治区水治理工作中提取严格控制河湖取水量和建立河湖生态补水长效机制两项措施 -/
def riverLakeMeasuresMet (withdrawalControlled replenishmentMechanism : Bool) : Bool :=
  withdrawalControlled && replenishmentMechanism

theorem replenishmentMechanismNeeded (withdrawalControlled : Bool) :
    riverLakeMeasuresMet withdrawalControlled false = false := by
  simp [riverLakeMeasuresMet]

example : riverLakeMeasuresMet true true = true := by decide
example : riverLakeMeasuresMet false true = false := by decide
example : riverLakeMeasuresMet true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区全方位建设模范自治区促进条例»
