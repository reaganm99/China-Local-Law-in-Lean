import Std

/- 《安徽省规章设定罚款限额规定》
安徽省人民代表大会常务委员会 · 索引公布日 2022-03-25，施行日 2022-03-25
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074668dfa10d4
-/

namespace LocalLaw.«安徽省».«本级».«安徽省规章设定罚款限额规定»

/- 原文
第二条　尚未制定法律、法规，因行政管理迫切需要依法先以政府规章设定罚款的，设定的罚款数额最高不得超过十万元，且不得超过法律、法规对相似违法行为的罚款数额，涉及公民生命健康安全、金融安全且有危害后果的，设定的罚款数额最高不得超过二十万元；超过上述限额的，应当报省人民代表大会常务委员会批准。
-/

/- 先行设定罚款的限额。尚无法律法规且行政管理迫切需要依法先行设定罚款的，一般限额为十万元，并受相似行为罚款数额约束；涉及规定的安全事项且造成危害后果时，固定金额限额提高至二十万元 -/
def fixedCeiling (lifeHealth financialSafety harmfulConsequence : Bool) : Nat :=
  if (lifeHealth || financialSafety) && harmfulConsequence then 200000 else 100000

def exceedsOrdinaryLimits (amount : Nat) (similarFine : Option Nat) : Bool :=
  decide (amount > fixedCeiling false false false) ||
    (similarFine.map (fun cap => decide (amount > cap))).getD false

theorem financialHarmReachesFixedCeiling :
    fixedCeiling false true true = 200000 := by decide

example : fixedCeiling false true false = 100000 := by decide
example : exceedsOrdinaryLimits 90000 (some 80000) = true := by decide
example : exceedsOrdinaryLimits 100000 (some 100000) = false := by decide
example : exceedsOrdinaryLimits 100001 none = true := by decide

/- 原文
第三条　法律、法规已经设定了罚款，规章需要在其范围内作具体规定的，不适用本规定。
-/

/- 既有罚款的范围内细化。法律法规已设定罚款，规章在该罚款范围内作具体规定时，排除本规定的适用 -/
def existingFineException (fineAlreadySet detailsWithinScope : Bool) : Bool :=
  fineAlreadySet && detailsWithinScope

theorem existingFineExceptionRequiresBoth (fineAlreadySet detailsWithinScope : Bool) :
    existingFineException fineAlreadySet detailsWithinScope = true ↔
      fineAlreadySet = true ∧ detailsWithinScope = true := by
  cases fineAlreadySet <;> cases detailsWithinScope <;> decide

example : existingFineException true true = true := by decide
example : existingFineException true false = false := by decide
example : existingFineException false true = false := by decide

end LocalLaw.«安徽省».«本级».«安徽省规章设定罚款限额规定»
