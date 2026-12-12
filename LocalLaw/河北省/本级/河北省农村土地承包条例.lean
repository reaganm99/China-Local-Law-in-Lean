import Std

/- 《河北省农村土地承包条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281a90cd5b91
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
-/

namespace LocalLaw.«河北省».«本级».«河北省农村土地承包条例»

/- 原文
第八条　下列土地可以以家庭承包方式承包给本集体经济组织内有承包权的新增人口，所签土地承包合同期限为本轮土地承包的剩余期限：
（一）集体经济组织依法预留的机动地；
（二）通过依法开垦等方式增加的；
（三）承包方依法、自愿交回的；
（四）发包方依法收回的。
承包给新增人口土地的数量，依法由本集体经济组织的村民会议或者村民代表会议根据地源情况讨论决定。
-/

/- 新增人口家庭承包的土地来源与合同期限。本组织内有承包权的新增人口可承包依法预留的机动地、依法开垦等增加的土地、依法自愿交回的土地或发包方依法收回的土地，合同期限为本轮剩余期限。承包数量的会议决定不在此式范围内。 -/
inductive AllocationSource where
  | lawfulReserve
  | lawfulAddition
  | lawfulVoluntaryReturn
  | lawfulRecovery
  | other

def eligibleAllocationSource : AllocationSource → Bool
  | .other => false
  | _ => true

def newMemberContractTerm (sameCollective newMember entitled : Bool)
    (source : AllocationSource) (remaining : Nat) : Option Nat :=
  if (sameCollective && newMember && entitled && eligibleAllocationSource source) = true
    then some remaining
    else none

theorem eligibleNewMemberContractUsesRemainingTerm (source : AllocationSource) (remaining : Nat)
    (eligible : eligibleAllocationSource source = true) :
    newMemberContractTerm true true true source remaining = some remaining := by
  simp [newMemberContractTerm, eligible]

example : newMemberContractTerm true true true .lawfulVoluntaryReturn 9 = some 9 := by decide
example : newMemberContractTerm true true true .other 9 = none := by decide
example : newMemberContractTerm true true false .lawfulReserve 9 = none := by decide

/- 原文
第二十四条　同一集体经济组织的农户，无书面互换合同但双方当事人已经形成相互经营对方承包地两年以上的事实，除当事人能够提供不是互换的有效证明或者双方认可的口头协议外，按照互换处理。
-/

/- 无书面合同的事实互换。同一集体经济组织农户没有书面互换合同但相互经营对方承包地满两年，且没有非互换的有效证明或双方认可的口头协议，按互换处理。 -/
def treatAsExchange (sameCollective hasWrittenContract reciprocalCultivation
    contraryEvidence acceptedOralAgreement : Bool) (months : Nat) : Bool :=
  !contraryEvidence && !acceptedOralAgreement && sameCollective && !hasWrittenContract &&
    reciprocalCultivation && decide (24 ≤ months)

theorem contraryEvidenceDefeatsExchangeTreatment
    (same written reciprocal oral : Bool) (months : Nat) :
    treatAsExchange same written reciprocal true oral months = false := by
  rfl

example : treatAsExchange true false true false false 24 = true := by decide
example : treatAsExchange true false true false false 23 = false := by decide
example : treatAsExchange true false true false true 27 = false := by decide

end LocalLaw.«河北省».«本级».«河北省农村土地承包条例»
