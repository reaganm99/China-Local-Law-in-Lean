import Std

/- 《河北省企业职工职业技能竞赛促进条例》
河北省人民代表大会常务委员会 · 索引公布日 2025-07-29，施行日 2025-07-29
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
-/

namespace LocalLaw.«河北省».«本级».«河北省企业职工职业技能竞赛促进条例»

/- 原文
第七条　县级以上竞赛由县级以上总工会会同有关部门组织开展。
县级以上竞赛应当突出重点、各有侧重、统筹兼顾、分类实施，坚持企业自愿、服务发展、公平公正、开放办赛，应当发挥引领作用，带动企业广泛组织内部竞赛，激励职工积极参加各类竞赛。
县级竞赛由县级总工会牵头，组织本行政区域内省重点特色产业集群中规模以上企业，依托行业龙头企业，在实际生产场景中，围绕操作规范、技术达标、生产安全，以生产一线职工为重点，主要开展技术操作竞赛活动。
市级竞赛由市总工会牵头，组织本行政区域内专精特新“小巨人”企业，围绕专业化、精细化、特色化、新颖化，以生产技术骨干为重点，主要开展技术创新竞赛活动。
省级竞赛由省总工会牵头，组织本行政区域内制造业百强企业，围绕省重大战略、重大工程、重大项目，以劳模工匠、高技能人才、生产技术研发人员为重点，主要开展技术创造竞赛活动。
县级以上总工会除组织本条第三款、第四款、第五款规定的竞赛类型外，可以组织其他类型竞赛。支持和鼓励各行各业立足行业特点，围绕产业发展，组织各级各类竞赛。
组织县级以上竞赛不得影响企业、职工正常生产、生活秩序。
县级以上总工会应当对接做好上级总工会组织开展的企业职工职业技能竞赛工作。
-/

/- 第四款与第五款的重点竞赛配置。区分市级、省级重点竞赛的牵头工会、参赛企业范围和活动方向 -/
inductive CompetitionLead where
  | municipalFederation | provincialFederation
  deriving DecidableEq

inductive CompetitionFocus where
  | innovation | creation
  deriving DecidableEq

def municipalInnovationConfiguration (lead : CompetitionLead) (localEnterprises specializedGiants : Bool)
    (focus : CompetitionFocus) : Prop :=
  lead = .municipalFederation ∧ localEnterprises = true ∧ specializedGiants = true ∧ focus = .innovation

def provincialCreationConfiguration (lead : CompetitionLead) (localEnterprises topManufacturers : Bool)
    (focus : CompetitionFocus) : Prop :=
  lead = .provincialFederation ∧ localEnterprises = true ∧ topManufacturers = true ∧ focus = .creation

theorem municipalAndProvincialConfigurationsRequireDifferentLeads {lead : CompetitionLead}
    {municipalLocal provincialLocal specializedGiants topManufacturers : Bool}
    {municipalFocus provincialFocus : CompetitionFocus}
    (municipal : municipalInnovationConfiguration lead municipalLocal specializedGiants municipalFocus) :
    ¬ provincialCreationConfiguration lead provincialLocal topManufacturers provincialFocus := by
  intro provincial
  cases municipal.1.symm.trans provincial.1

example : municipalInnovationConfiguration .municipalFederation true true .innovation := by
  unfold municipalInnovationConfiguration
  decide
example : ¬ municipalInnovationConfiguration .municipalFederation false true .innovation := by
  unfold municipalInnovationConfiguration
  decide
example : provincialCreationConfiguration .provincialFederation true true .creation := by
  unfold provincialCreationConfiguration
  decide
example : ¬ provincialCreationConfiguration .provincialFederation true true .innovation := by
  unfold provincialCreationConfiguration
  decide

/- 原文
第十九条　参赛选手违反竞赛规则，或者有冒名顶替、作弊、扰乱竞赛秩序等情形的，终止其比赛资格，取消比赛成绩，取消已经获得的相关荣誉、称号并追回物质奖励。
-/

/- 列举的违规情形与处理事项。违规、冒名顶替、作弊或扰乱秩序任一情形触发终止资格、取消成绩以及对已获荣誉称号和物质奖励的处理 -/
structure CompetitionConduct where
  brokeRules : Bool
  impersonated : Bool
  cheated : Bool
  disruptedOrder : Bool

def competitionSanctionsApply (conduct : CompetitionConduct) : Bool :=
  conduct.brokeRules || conduct.impersonated || conduct.cheated || conduct.disruptedOrder

structure CompetitionSanctions where
  terminateEligibility : Bool
  annulResult : Bool
  revokeHonorsAndTitles : Bool
  recoverMaterialAwards : Bool
  deriving DecidableEq

def competitionSanctions (conduct : CompetitionConduct) (hasHonorsOrTitles hasMaterialAwards : Bool) :
    CompetitionSanctions :=
  let applies := competitionSanctionsApply conduct
  ⟨applies, applies, applies && hasHonorsOrTitles, applies && hasMaterialAwards⟩

theorem cheatingRequiresDisqualificationAndAnnulment (conduct : CompetitionConduct)
    (honors awards : Bool) (cheated : conduct.cheated = true) :
    (competitionSanctions conduct honors awards).terminateEligibility = true ∧
      (competitionSanctions conduct honors awards).annulResult = true := by
  simp [competitionSanctions, competitionSanctionsApply, cheated]

example : competitionSanctions ⟨false, false, true, false⟩ false true = ⟨true, true, false, true⟩ := by
  decide
example : competitionSanctions ⟨false, false, false, false⟩ true true = ⟨false, false, false, false⟩ := by
  decide

end LocalLaw.«河北省».«本级».«河北省企业职工职业技能竞赛促进条例»
