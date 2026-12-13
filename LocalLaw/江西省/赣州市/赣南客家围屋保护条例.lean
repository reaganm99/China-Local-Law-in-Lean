import Std

/- 《赣南客家围屋保护条例》
赣州市人民代表大会常务委员会 · 索引公布日 2020-04-20，施行日 2020-04-20
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
-/

namespace LocalLaw.«江西省».«赣州市».«赣南客家围屋保护条例»

/- 原文
第二十三条　纳入保护名录的国有赣南客家围屋由使用人负责维护和修缮；非国有赣南客家围屋由所有人负责维护和修缮，所有人、使用人、管理人另有约定的，从其约定；所有权不明的，由县级人民政府负责。
纳入保护名录的赣南客家围屋有损毁危险，所有人不具备修缮能力的，县级人民政府应当给予帮助。所有人具备修缮能力而拒不依法履行修缮义务的，市、县级人民政府可以给予抢救修缮，所需费用由所有人负担。
-/

/- 第一款国有围屋及非国有围屋权属明确的默认责任。保护名录内国有围屋由使用人负责，权属明确且无另约的非国有围屋由所有人负责 -/
inductive RepairParty where
  | user | owner
  deriving DecidableEq

def defaultRepairParty (listed stateOwned knownOwner agreement : Bool) : Option RepairParty :=
  if !listed then none
  else if stateOwned then some .user
  else if knownOwner && !agreement then some .owner else none

theorem knownPrivateHouseOwner (listed stateOwned knownOwner agreement : Bool)
    (hl : listed = true) (hs : stateOwned = false)
    (hk : knownOwner = true) (ha : agreement = false) :
    defaultRepairParty listed stateOwned knownOwner agreement = some .owner := by
  simp [defaultRepairParty, hl, hs, hk, ha]

example : defaultRepairParty true false true false = some .owner := by decide
example : defaultRepairParty true false true true = none := by decide

/- 原文
第二十五条　对第一类赣南客家围屋进行修缮，应当根据文物保护单位的级别报相应的文物主管部门批准；对第二类、第三类赣南客家围屋进行修缮，应当报所在地的县级人民政府文物主管部门批准，批准前应当征求赣南客家围屋所有人、使用人、管理人的意见。
-/

/- 第二类、第三类围屋的修缮审批。修缮须报所在地县级人民政府文物主管部门批准，批准前征求所有人、使用人及管理人意见 -/
def localRepairMeetsArticle25 (category : Nat) (countyApproval priorOwner priorUser priorManager : Bool) : Bool :=
  (category == 2 || category == 3) && countyApproval && priorOwner && priorUser && priorManager

theorem localRepairRequiresConsultation (category : Nat) (approval owner user manager : Bool)
    (h : localRepairMeetsArticle25 category approval owner user manager = true) :
    owner = true ∧ user = true ∧ manager = true := by
  simp [localRepairMeetsArticle25, Bool.and_eq_true] at h
  exact ⟨h.1.1.2, h.1.2, h.2⟩

example : localRepairMeetsArticle25 3 true true true true = true := by decide
example : localRepairMeetsArticle25 2 true true true false = false := by decide

end LocalLaw.«江西省».«赣州市».«赣南客家围屋保护条例»
