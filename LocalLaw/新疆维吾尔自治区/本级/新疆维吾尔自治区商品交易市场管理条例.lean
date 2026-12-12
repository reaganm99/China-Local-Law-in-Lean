import Std

/- 《新疆维吾尔自治区商品交易市场管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5ba6a291d8f016d70d5617161c0
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区商品交易市场管理条例»

/- 原文
第十二条　申请办理市场名称核准登记，必须提交下列文件和材料：
（一）符合本条例第九条规定的批准开办市场的文件；
（二）规划部门的批准文件（完全利用已有设施开办市场的除外）和市场布局设计图；
（三）房地产权属或者场地使用证明文件；
（四）联合开办市场的联办协议书；
（五）法律、法规规定的有关公司（企业）登记注册必须提交的其他文件。
-/

/- 市场名称核准登记的文件和材料。完全利用已有设施时免交规划部门批准文件，仍须提交市场布局设计图；联合开办时须有联办协议。 -/
def nameDocumentsComplete
    (openingApproval existingFacilities planningApproval layoutDiagram siteProof
      jointOpening jointAgreement otherRequiredDocs : Bool) : Bool :=
  openingApproval && (existingFacilities || planningApproval) && layoutDiagram &&
    siteProof && (!jointOpening || jointAgreement) && otherRequiredDocs

theorem existingFacilitiesStillRequireLayoutAndJointAgreement
    {openingApproval planningApproval layoutDiagram siteProof jointAgreement otherDocs : Bool}
    (complete : nameDocumentsComplete openingApproval true planningApproval layoutDiagram
      siteProof true jointAgreement otherDocs = true) :
    layoutDiagram = true ∧ jointAgreement = true := by
  cases layoutDiagram <;> cases jointAgreement <;>
    simp_all [nameDocumentsComplete, Bool.and_eq_true]

example : nameDocumentsComplete true true false true true true true true = true := by decide
example : nameDocumentsComplete true true false false true true true true = false := by decide
example : nameDocumentsComplete true true false true true true false true = false := by decide

/- 原文
第十五条　市场合并、迁移、关闭、撤销或者其他重要事项变更的，开办者在作出决定后三十日内到原登记注册机关办理变更登记或者注销登记。
-/

/- 市场重要事项变更后的登记时限。决定合并、迁移、关闭、撤销或者变更其他重要事项后，在三十日内到原登记注册机关办理变更登记或者注销登记。 -/
def marketChangeRegistrationComplies
    (coveredDecision originalAuthority requiredRegistrationCompleted : Bool)
    (elapsedDays : Nat) : Prop :=
  coveredDecision = true →
    originalAuthority = true ∧ requiredRegistrationCompleted = true ∧ elapsedDays ≤ 30

theorem marketChangeRegistrationWithinThirtyDays
    {originalAuthority requiredRegistrationCompleted : Bool} {elapsedDays : Nat}
    (complies : marketChangeRegistrationComplies true originalAuthority
      requiredRegistrationCompleted elapsedDays) :
    originalAuthority = true ∧ elapsedDays ≤ 30 := by
  have registered := complies rfl
  exact ⟨registered.1, registered.2.2⟩

example : marketChangeRegistrationComplies true true true 30 := by
  unfold marketChangeRegistrationComplies
  decide

example : ¬ marketChangeRegistrationComplies true true true 31 := by
  unfold marketChangeRegistrationComplies
  decide

example : ¬ marketChangeRegistrationComplies true false true 10 := by
  unfold marketChangeRegistrationComplies
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区商品交易市场管理条例»
