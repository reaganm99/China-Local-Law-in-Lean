import Std

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2023-11-24，施行日 2023-11-24
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区劳动人事争议调解仲裁条例»

/- 原文
第八条　发生劳动人事争议，劳动者可以与用人单位协商，也可以请工会或者第三方共同与用人单位协商。对劳动者一方在十人以上并有共同请求的集体劳动人事争议或者履行集体合同发生的劳动人事争议，经劳动者申请，工会应当及时指导和协助其与用人单位进行协商，并可以根据劳动者的委托派员参加调解活动，提供法律服务。
-/

/- 工会指导协助协商。劳动者申请后，十人以上且有共同请求的集体争议或履行集体合同产生的争议触发义务。 -/
def unionAssistanceRequired (requested : Bool) (workers : Nat)
    (collectiveDispute commonClaim contractPerformanceDispute : Bool) : Prop :=
  requested = true ∧
    ((collectiveDispute = true ∧ 10 ≤ workers ∧ commonClaim = true) ∨
      contractPerformanceDispute = true)

theorem contractDisputeTriggersUnionAssistance (workers : Nat)
    (collectiveDispute commonClaim : Bool) :
    unionAssistanceRequired true workers collectiveDispute commonClaim true :=
  ⟨rfl, Or.inr rfl⟩

example : unionAssistanceRequired true 10 true true false := by
  unfold unionAssistanceRequired
  decide

example : ¬ unionAssistanceRequired true 9 true true false := by
  unfold unionAssistanceRequired
  decide

/- 原文
第五十七条　因受送达人下落不明，或者以本条例第五十四条规定的方式无法送达的，可以通过设区的市级以上报刊或者仲裁委员会所在地政府及其人力资源社会保障行政部门网站、信息公众号等方式公告送达仲裁文书，自发出公告之日起经过三十日即视为送达。
仲裁调解书不得采用公告方式送达。
-/

/- 公告送达和三十日届满。下落不明或通常方式无法送达时，非仲裁调解书可公告送达；采用规定渠道且公告发出后经过三十日，视为送达。 -/
def servedByNotice (addressUnknown ordinaryServiceImpossible mediationStatement
    authorizedChannel : Bool) (daysSinceNotice : Nat) : Prop :=
  (addressUnknown = true ∨ ordinaryServiceImpossible = true) ∧
    mediationStatement = false ∧ authorizedChannel = true ∧ 30 ≤ daysSinceNotice

theorem mediationStatementExcludedFromNotice
    (addressUnknown ordinaryServiceImpossible authorizedChannel : Bool)
    (daysSinceNotice : Nat) :
    ¬ servedByNotice addressUnknown ordinaryServiceImpossible true
      authorizedChannel daysSinceNotice := by
  intro served
  cases served.2.1

example : servedByNotice false true false true 30 := by
  unfold servedByNotice
  decide

example : ¬ servedByNotice true false false true 29 := by
  unfold servedByNotice
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区劳动人事争议调解仲裁条例»
