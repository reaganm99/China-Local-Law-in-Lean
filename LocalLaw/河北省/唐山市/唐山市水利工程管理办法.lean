import Std

/- 《唐山市水利工程管理办法》
唐山市人民代表大会常务委员会 · 索引公布日 2012-04-05，施行日 2012-04-05
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市水利工程管理办法»

/- 原文
第二十一条　国家或者集体所有的小型水利工程，按照所有权和使用权相分离的原则，可以依法有偿转让或租赁、承包。
-/

/- 小型水利工程的使用权安排。在所有权和使用权分离原则下，国家或集体所有的小型水利工程可以依法有偿转让、租赁或承包。 -/
inductive WaterArrangement where
  | compensatedTransfer
  | lease
  | contract
  deriving DecidableEq

def waterArrangementAllowed (small stateOwned collectivelyOwned lawful separatesRights : Bool)
    (_arrangement : WaterArrangement) : Prop :=
  small = true ∧ (stateOwned = true ∨ collectivelyOwned = true) ∧
    lawful = true ∧ separatesRights = true

theorem water_arrangement_requires_eligible_owner_and_scale
    (small stateOwned collectivelyOwned lawful separatesRights : Bool) (arrangement : WaterArrangement)
    (h : waterArrangementAllowed small stateOwned collectivelyOwned lawful separatesRights arrangement) :
    small = true ∧ (stateOwned = true ∨ collectivelyOwned = true) :=
  ⟨h.1, h.2.1⟩

example : waterArrangementAllowed true false true true true .lease := by
  unfold waterArrangementAllowed
  decide
example : ¬ waterArrangementAllowed true false false true true .contract := by
  unfold waterArrangementAllowed
  decide

/- 原文
第三十条　当事人对行政处罚决定不服的，可依法申请复议，或者提起诉讼。逾期不申请复议或者不向人民法院起诉、又不履行处罚决定的，由作出处罚决定的机关申请人民法院执行。
-/

/- 行政救济和执行。对行政处罚不服可依法申请复议或提起诉讼。逾期未寻求救济且未履行时，由作出处罚决定的机关申请法院执行。 -/
def waterEnforcementApplies (deadlinePassed reviewFiled suitFiled complied : Bool) : Bool :=
  deadlinePassed && !reviewFiled && !suitFiled && !complied

theorem compliance_blocks_water_enforcement (deadlinePassed reviewFiled suitFiled : Bool) :
    waterEnforcementApplies deadlinePassed reviewFiled suitFiled true = false := by
  simp [waterEnforcementApplies]

example : waterEnforcementApplies true false false false = true := by decide
example : waterEnforcementApplies false false false false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市水利工程管理办法»
