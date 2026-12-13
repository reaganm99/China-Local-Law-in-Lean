import Std

/- 《呼和浩特市全民义务植树条例》
呼和浩特市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161288c9a01430a
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市全民义务植树条例»

/- 原文
第十条　义务植树的林木权属，按土地所有权和使用权确定。在城市规划绿地和国有土地上使用义务劳动栽植的树木，林权归经营管理这些土地的单位所有；在农村集体所有土地上使用义务劳动栽植的树木，林权归集体单位所有。另有协议或者合同的，按协议或者合同确定。
林权确定后，由旗县级以上人民政府发给权属证书。
-/

/- 义务植树林木权属。另有协议或合同的优先依约确定，否则按规定的土地类别确定权属。 -/
inductive PlantingLand where
  | urbanGreenOrState
  | ruralCollective
  deriving DecidableEq

def plantingOwner (land : PlantingLand) (manager collective : Nat)
    (agreement : Option Nat) : Nat :=
  match agreement with
  | some owner => owner
  | none => match land with
    | .urbanGreenOrState => manager
    | .ruralCollective => collective

theorem agreementDeterminesOwner (land : PlantingLand) (manager collective owner : Nat) :
    plantingOwner land manager collective (some owner) = owner := rfl

example : plantingOwner .urbanGreenOrState 1 2 (some 3) = 3 := rfl
example : plantingOwner .ruralCollective 1 2 none ≠ 1 := by decide

/- 原文
第十一条　义务植树的苗木由绿化委员会提供，绿化委员会提供的苗木必须是适应当地生长的二级以上优质苗木。
义务栽植的树木，实行管护责任制。未成活前由栽种者或者确定的其他人员管护。成活后由绿化委员会办公室移交林权所有者或者指定的单位或者个人管护。
单位或者个人应当确保其栽植的树木的成活率，移交验收时必须达到国家和自治区规定的标准。成活率未达到要求的，由未完成任务的单位和个人或者管护单位进行补植，补植所需费用，由补植单位或者个人自理。
-/

/- 移交验收与补植。移交验收时成活率须同时达到国家和自治区规定的标准，否则须补植。 -/
def replantRequired (survival national regional : Nat) : Prop :=
  ¬ (national ≤ survival ∧ regional ≤ survival)

theorem replantBelowEitherStandard (survival national regional : Nat)
    (below : survival < national ∨ survival < regional) :
    replantRequired survival national regional := by
  intro met
  cases below with
  | inl h => exact (Nat.not_lt_of_ge met.1) h
  | inr h => exact (Nat.not_lt_of_ge met.2) h

example : replantRequired 85 80 90 := by unfold replantRequired; decide
example : ¬ replantRequired 90 80 90 := by unfold replantRequired; decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市全民义务植树条例»


/- 《呼和浩特市全民义务植树条例》
呼和浩特市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161288c9a01430a
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市全民义务植树条例».Extra19

/- 原文
第十九条　对义务植树工作组织不力，没有完成任务的单位，由旗、县、区人民政府及开发区绿化委员会责令限期完成，逾期未完成的，给予通报批评。
-/

/- 植树整改和通报。组织不力且任务未完成的单位须被责令限期完成，逾期仍不完成的通报。 -/
def plantingCompletionOrderRequired (poorOrganization unfinished : Bool) : Bool :=
  poorOrganization && unfinished
def plantingPublicCriticismRequired (completionOrder deadlinePassed stillUnfinished : Bool) : Bool :=
  completionOrder && deadlinePassed && stillUnfinished
theorem latePlantingFailurePublicCriticism (deadlinePassed stillUnfinished : Bool) :
    plantingPublicCriticismRequired true deadlinePassed stillUnfinished = true ↔
    deadlinePassed = true ∧ stillUnfinished = true := by
  simp [plantingPublicCriticismRequired, Bool.and_eq_true]
example : plantingPublicCriticismRequired true true true = true := by decide
example : plantingPublicCriticismRequired true false true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市全民义务植树条例».Extra19
