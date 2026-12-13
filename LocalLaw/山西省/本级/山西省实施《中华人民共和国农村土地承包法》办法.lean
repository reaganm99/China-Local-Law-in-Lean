import Std

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国农村土地承包法》办法»

/- 原文
第十六条　承包土地被征收、发包方依法调整承包土地或者承包方消亡的，发包方应当变更或者终止承包合同。
除前款规定的情形外，承包合同变更、终止的，承包方应当向发包方提出申请，并提交以下材料：
（一）变更、终止承包合同的书面申请；
（二）原承包合同；
（三）承包方分立或者合并的协议，交回承包土地的书面通知或者协议，土地承包经营权互换、转让协议等相关证明材料；
（四）具有土地承包经营权的全部家庭成员同意变更、终止承包合同的书面材料；
（五）法律、法规规定的其他材料。
承包合同变更、终止的，应当依法申请办理权属登记或者注销。
-/

/- 承包合同变更或终止的申请程序及提交材料。在第一款所列情形以外，承包方应向发包方申请，并提交本条所列材料。 -/
structure ContractChangeDocuments where
  writtenApplication : Prop
  originalContract : Prop
  relevantEvidence : Prop
  writtenConsentOfAllEntitledFamilyMembers : Prop
  otherDocumentsRequiredByLaw : Prop

def contractChangeApplicationComplies (firstParagraphApplies : Prop)
    (appliedToIssuer : Prop) (documents : ContractChangeDocuments) : Prop :=
  ¬ firstParagraphApplies →
    appliedToIssuer ∧ documents.writtenApplication ∧ documents.originalContract ∧
      documents.relevantEvidence ∧ documents.writtenConsentOfAllEntitledFamilyMembers ∧
      documents.otherDocumentsRequiredByLaw

theorem applicationRequiresWrittenConsentOfAllEntitledFamilyMembers
    {firstParagraphApplies appliedToIssuer : Prop} {documents : ContractChangeDocuments}
    (outsideFirstParagraph : ¬ firstParagraphApplies)
    (complies : contractChangeApplicationComplies firstParagraphApplies appliedToIssuer documents) :
    documents.writtenConsentOfAllEntitledFamilyMembers :=
  (complies outsideFirstParagraph).2.2.2.2.1

example : contractChangeApplicationComplies False True ⟨True, True, True, True, True⟩ :=
  fun _ => ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩

example : ¬ contractChangeApplicationComplies False True ⟨True, True, True, False, True⟩ := by
  intro complies
  exact applicationRequiresWrittenConsentOfAllEntitledFamilyMembers id complies

/- 原文
第二十三条　以其他方式承包农村土地的，在同等条件下，本集体经济组织成员有权优先承包。
-/

/- 以其他方式承包农村土地的优先权。承包采用其他方式且双方条件同等时，本集体经济组织成员享有优先承包权。 -/
def otherMethodContractingPriority (otherMethod equalTerms collectiveMember : Bool) : Bool :=
  otherMethod && equalTerms && collectiveMember

theorem equalTermsGiveCollectiveMembersContractingPriority
    (otherMethod equalTerms collectiveMember : Bool)
    (method : otherMethod = true) (terms : equalTerms = true)
    (member : collectiveMember = true) :
    otherMethodContractingPriority otherMethod equalTerms collectiveMember = true := by
  simp [otherMethodContractingPriority, method, terms, member]

example : otherMethodContractingPriority true true true = true := by decide
example : otherMethodContractingPriority true false true = false := by decide
example : otherMethodContractingPriority true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国农村土地承包法》办法»
