import Std

/- 《克拉玛依市石油工业遗产保护条例》
克拉玛依市人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
-/

namespace LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市石油工业遗产保护条例»

/- 原文
第六条　市人民政府成立石油工业遗产保护专家委员会，为石油工业遗产普查、认定、调整、撤销、保护和利用等工作提供咨询。
-/

/- 专家委员会的咨询事项。专家委员会就普查、认定、调整、撤销、保护和利用提供咨询 -/
inductive IndustrialHeritageMatter where
  | survey | designation | adjustment | revocation | protection | use | taxCollection
  deriving DecidableEq
def expertCommitteeConsultationCovers : IndustrialHeritageMatter → Bool
  | .survey | .designation | .adjustment | .revocation | .protection | .use => true
  | .taxCollection => false
theorem heritageDesignationCoveredByConsultation : expertCommitteeConsultationCovers .designation = true := rfl
example : expertCommitteeConsultationCovers .survey = true := by decide
example : expertCommitteeConsultationCovers .taxCollection ≠ true := by decide

/- 原文
第七条　石油工业遗产的所有权人为石油工业遗产保护责任人； 石油工业遗产的所有权人通过书面形式将保护责任转移给管理人的，管理人为保护责任人。
-/

/- 所有权人与管理人的责任归属。所有权人承担保护责任，书面转移给管理人后由管理人承担 -/
inductive HeritageResponsibleParty where
  | owner | manager
  deriving DecidableEq
def heritageResponsibleParty (transferredToManagerInWriting : Bool) : HeritageResponsibleParty :=
  if transferredToManagerInWriting then .manager else .owner
theorem writtenTransferAssignsManagerResponsibility :
    heritageResponsibleParty true = .manager := rfl
example : heritageResponsibleParty true = .manager := by decide
example : heritageResponsibleParty false ≠ .manager := by decide

/- 原文
第十三条　申报石油工业遗产时，石油工业遗产的所有权人应当根据实际情况提供以下材料：
（一）遗产产权证明或者其他权属证明；
（二）图片、图纸、档案、影像资料；
（三）其他可以证明遗产价值的材料。
-/

/- 第一项权属材料。产权证明与其他权属证明均属于第一项所列材料 -/
def includesOwnershipEvidence (titleCertificate otherTitleEvidence : Bool) : Bool :=
  titleCertificate || otherTitleEvidence
theorem otherTitleProofMeetsOwnershipEvidenceCategory (titleCertificate : Bool) :
    includesOwnershipEvidence titleCertificate true = true := by
  simp [includesOwnershipEvidence]
example : includesOwnershipEvidence true false = true := by decide
example : includesOwnershipEvidence false false = false := by decide

/- 原文
第十五条　下列石油工业遗存，可以认定为石油工业遗产：
（一）与克拉玛依石油工业发展有关的油井、炼油装置、厂房、仓库、办公楼、住房、文化活动场所等不可移动的石油工业遗存；
（二）与克拉玛依石油工业发展有关的生产设备、生产和运输工具、办公和生活用具、企业档案及石油工业产品样品等可移动的石油工业遗存；
（三）在克拉玛依石油工业发展中产生重大影响的历史人物或者作出突出贡献的杰出人物的旧居、相关实物及事迹资料等石油工业遗存；
（四）生产技术、工艺知识、商标、商号、管理制度、企业文化等非物质形态的石油工业信息，以及与之相关的实物和场所等石油工业遗存；
（五）其他与克拉玛依石油工业发展密切相关的石油工业遗存。
-/

/- 第一项不可移动遗存。与克拉玛依石油工业发展有关的不可移动遗存可以认定为石油工业遗产 -/
def eligibleImmovablePetroleumHeritage (immovablePetroleumRemains relatedToKaramayPetroleumDevelopment : Bool) : Bool :=
  immovablePetroleumRemains && relatedToKaramayPetroleumDevelopment
theorem relatedImmovableRemainsEligible (immovablePetroleumRemains relatedToKaramayPetroleumDevelopment : Bool) (h1 : immovablePetroleumRemains = true) (h2 : relatedToKaramayPetroleumDevelopment = true) :
    eligibleImmovablePetroleumHeritage immovablePetroleumRemains relatedToKaramayPetroleumDevelopment := by
  simp [eligibleImmovablePetroleumHeritage, *]
example : eligibleImmovablePetroleumHeritage true true = true := by decide
example : eligibleImmovablePetroleumHeritage true false = false := by decide

/- 原文
第二十三条　在不可移动的石油工业遗产保护范围内，实施与石油工业遗产保护相关的工程建设、爆破、钻探、挖掘等作业，或者开展旅游、展览等经营活动，应当符合相关专项规划，不得危害石油工业遗产安全、破坏其历史风貌。
前款规定的保护范围内，禁止进行与石油工业遗产保护工作无关的工程建设或者爆破、钻探、挖掘等作业。
-/

/- 保护范围内旅游和展览经营活动的规划要求。不可移动石油工业遗产保护范围内开展旅游、展览等经营活动应符合相关专项规划 -/
def commercialHeritageUseRequiresPlanCompliance (insideImmovableHeritageProtectionArea coveredCommercialActivity : Bool) : Bool :=
  insideImmovableHeritageProtectionArea && coveredCommercialActivity
theorem coveredBusinessInProtectionAreaRequiresPlanCompliance (insideImmovableHeritageProtectionArea coveredCommercialActivity : Bool) (h1 : insideImmovableHeritageProtectionArea = true) (h2 : coveredCommercialActivity = true) :
    commercialHeritageUseRequiresPlanCompliance insideImmovableHeritageProtectionArea coveredCommercialActivity := by
  simp [commercialHeritageUseRequiresPlanCompliance, *]
example : commercialHeritageUseRequiresPlanCompliance true true = true := by decide
example : commercialHeritageUseRequiresPlanCompliance false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市石油工业遗产保护条例»
