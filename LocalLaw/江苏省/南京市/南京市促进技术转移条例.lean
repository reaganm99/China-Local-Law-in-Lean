import Std

/- 《南京市促进技术转移条例》
南京市人民代表大会常务委员会 · 索引公布日 2017-07-27，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
-/

namespace LocalLaw.«江苏省».«南京市».«南京市促进技术转移条例»

/- 原文
第三十六条　高等院校、科研机构以技术转移方式将职务技术成果转移给企业实施，可以从技术转让所得的净收入中按照不低于百分之五十的比例，一次性奖励技术成果完成人以及对技术成果转移有突出贡献的人员；采用股份制形式实施转化的，可以将技术成果形成的股权，按照不低于百分之五十的比例，奖励给技术成果完成人以及对技术成果转移有突出贡献的人员。单位对职务技术成果转移的收益分配依法另有约定的从其约定。
-/

/- 法定默认奖励方案。高校或科研机构向企业转移职务技术成果实施且无依法另约时，择用一次性净收入奖励或股份制股权奖励，奖励比例不低于百分之五十。以自然数份额计，限定所选基数为正且受奖对象符合条文。 -/
def eligibleDefaultReward (institution transferToEnterprise separateAgreement equityMode
    oneTimeCash jointStock recipientsQualified : Bool) (reward base : Nat) : Prop :=
  institution = true ∧ transferToEnterprise = true ∧ separateAgreement = false ∧
    recipientsQualified = true ∧
    (if equityMode then jointStock = true else oneTimeCash = true) ∧
    0 < base ∧ reward ≤ base ∧ base ≤ 2 * reward

theorem defaultRewardAtLeastHalf {institution transfer agreement equity cash stock qualified : Bool}
    {reward base : Nat} (h : eligibleDefaultReward institution transfer agreement equity cash stock qualified reward base) :
    base ≤ 2 * reward := h.2.2.2.2.2.2.2

example : eligibleDefaultReward true true false true false true true 50 100 := by unfold eligibleDefaultReward; decide
example : ¬ eligibleDefaultReward true true false false true false true 49 100 := by unfold eligibleDefaultReward; decide
example : ¬ eligibleDefaultReward true true true false true false true 50 100 := by unfold eligibleDefaultReward; decide

/- 原文
第四十四条　鼓励高等院校、科研机构、企业公开其科研项目和技术成果的基本信息。
高等院校、科研机构、企业承担的财政性资金资助的科研项目及其形成的技术成果，除依法不得公开的以外，应当通过科技公共服务平台公开技术成果的基本信息。
高等院校、科研机构、企业和科技人员在科技公共服务平台发布技术转移信息的，科技行政部门应当支持、配合，做好服务工作。
-/

/- 财政资助项目形成的技术成果基本信息。高校、科研机构、企业承担财政资助科研项目并形成技术成果时，除依法不得公开外，应通过科技公共服务平台公开基本信息。 -/
def mustPublishResultBasics (coveredInstitution publicFunding resultProduced disclosureBarred : Bool) : Bool :=
  coveredInstitution && publicFunding && resultProduced && !disclosureBarred

theorem confidentialResultsExcluded (institution funding result : Bool) :
    mustPublishResultBasics institution funding result true = false := by
  simp [mustPublishResultBasics]

example : mustPublishResultBasics true true true false = true := by decide
example : mustPublishResultBasics true false true false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市促进技术转移条例»


/- 《南京市促进技术转移条例》
南京市人民代表大会常务委员会 · 索引公布日 2017-07-27，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
-/

namespace LocalLaw.«江苏省».«南京市».«南京市促进技术转移条例».Extra8

/- 原文
第八条　技术转移主体是指技术的供给方和需求方，包括企业、高等院校、科研机构及产学研合作组织。
-/

/- 全文。技术供需双方可包括企业、高校、科研机构和产学研合作组织。 -/
def technologyTransferActor8 (supplier demander business university researchInstitution collaborationOrganization : Bool) : Bool := (supplier || demander) && (business || university || researchInstitution || collaborationOrganization)
theorem technologyTransferActor8Positive : technologyTransferActor8 false true false true false false = true := rfl
example : technologyTransferActor8 false true false true false false = true := rfl
example : technologyTransferActor8 false false false true false false = false := rfl

/- 原文
第十三条　支持军工企业和科研机构开展民用技术开发和产业化，促进军用技术向民用领域转移。
支持地方企业和科研机构为军品生产提供配套，推进军民两用技术交流和发展。
-/

/- 第一款民用扶持。支持所列企业和科研机构开展民用技术开发与产业化。 -/
def civilianTechnologySupport13 (industrialEnterprise researchInstitution civilianUse development industrialization : Bool) : Bool := (industrialEnterprise || researchInstitution) && civilianUse && (development || industrialization)
theorem civilianTechnologySupport13Positive : civilianTechnologySupport13 false true true false true = true := rfl
example : civilianTechnologySupport13 false true true false true = true := rfl
example : civilianTechnologySupport13 false true false false true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市促进技术转移条例».Extra8
