import Std

/- 《江苏省专利促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-01-14，施行日 2025-01-14
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
-/

namespace LocalLaw.«江苏省».«本级».«江苏省专利促进条例»

/- 原文
第十条　县级以上地方人民政府设立专利专项资金，用于下列事项：
（一）促进专利实施；
（二）开展专利宣传和人才培养；
（三）援助专利维权；
（四）扶持专利中介服务机构的发展；
（五）其他专利促进事项。
专利专项资金应当专款专用。具体使用管理办法，由县级以上专利行政管理部门会同同级财政部门制定。
-/

/- 专利专项资金用途。专项资金用于促进专利实施、专利宣传和人才培养、专利维权援助、扶持专利中介服务机构或其他专利促进事项，并应专款专用。 -/
def patentFundPurpose
    (implementation outreachOrTraining rightsAssistance intermediarySupport otherPromotion : Bool) : Bool :=
  implementation || outreachOrTraining || rightsAssistance || intermediarySupport || otherPromotion

theorem unlistedPatentExpenseFails :
    patentFundPurpose false false false false false = false := rfl

example : patentFundPurpose false true false false false = true := rfl
example : patentFundPurpose false false false false false ≠ true := by
  unfold patentFundPurpose
  decide

/- 原文
第三十二条　专利行政管理部门处理专利纠纷时，根据需要或者当事人的请求，可以组织专家进行咨询论证或者委托有关单位进行技术鉴定。
进行技术鉴定的，技术鉴定费用由责任方承担。当事人对技术鉴定费用有约定的，从其约定。
-/

/- 已进行技术鉴定时的费用承担。技术鉴定费用由责任方承担。当事人有约定时，依约定分配费用。以可选的分配结果表示约定。 -/
def appraisalCostAllocation {Allocation : Type}
    (responsiblePartyAllocation : Allocation) (agreement : Option Allocation) : Allocation :=
  agreement.getD responsiblePartyAllocation

theorem appraisalAgreementControls {Allocation : Type}
    (responsiblePartyAllocation agreedAllocation : Allocation) :
    appraisalCostAllocation responsiblePartyAllocation (some agreedAllocation) = agreedAllocation := rfl

example : appraisalCostAllocation "责任方承担" none = "责任方承担" := rfl
example : appraisalCostAllocation "责任方承担" (some "双方各半") ≠ "责任方承担" := by
  unfold appraisalCostAllocation
  decide

end LocalLaw.«江苏省».«本级».«江苏省专利促进条例»
