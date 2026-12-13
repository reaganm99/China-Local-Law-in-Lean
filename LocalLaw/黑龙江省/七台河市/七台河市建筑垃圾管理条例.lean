import Std

/- 《七台河市建筑垃圾管理条例》
七台河市人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
-/

namespace LocalLaw.«黑龙江省».«七台河市».«七台河市建筑垃圾管理条例»

/- 原文
第三条　本条例所称建筑垃圾，是指建设单位、施工单位、个人等新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及装饰装修房屋过程中产生的弃土、弃料和其他固体废物。
-/

/- 第三条所列产生过程与废物种类。工程或房屋装饰装修过程中产生的弃土、弃料和其他固体废物属于建筑垃圾 -/
inductive WasteOrigin where
  | newConstruction | alteration | expansion | demolition | homeDecoration | unrelated
  deriving DecidableEq

inductive WasteKind where
  | spoil | discardedMaterial | otherSolid | nonSolid
  deriving DecidableEq

def isConstructionWaste (origin : WasteOrigin) (kind : WasteKind) : Prop :=
  origin ≠ .unrelated ∧ kind ≠ .nonSolid

theorem listedProcessIncludesThreeSolidWasteKinds (origin : WasteOrigin)
    (listed : origin ≠ .unrelated) :
    isConstructionWaste origin .spoil ∧ isConstructionWaste origin .discardedMaterial ∧
    isConstructionWaste origin .otherSolid := by
  simp [isConstructionWaste, listed]

example : isConstructionWaste .homeDecoration .discardedMaterial := by
  unfold isConstructionWaste
  decide

example : ¬ isConstructionWaste .unrelated .spoil := by
  unfold isConstructionWaste
  decide

/- 原文
第二十一条　建筑垃圾运输、处置费用由产生建筑垃圾的单位和个人承担，具体由产生建筑垃圾的单位和个人与建筑垃圾运输单位、处置单位协商确定。
-/

/- 第二十一条的运输和处置费用。产生建筑垃圾的单位和个人承担运输、处置费用，具体费用由产生者与运输单位、处置单位协商确定 -/
def owesTransportAndDisposalFees (generatesWaste : Bool) (transport disposal : Nat) :
    Option (Nat × Nat) :=
  if generatesWaste then some (transport, disposal) else none

def feeNegotiationPartiesPresent (generator transporter disposer : Bool) : Prop :=
  generator = true ∧ transporter = true ∧ disposer = true

theorem generatorOwesBothAndNegotiationRequiresOperators (transport disposal : Nat)
    (transporter disposer : Bool) :
    owesTransportAndDisposalFees true transport disposal = some (transport, disposal) ∧
      (feeNegotiationPartiesPresent true transporter disposer ↔
        transporter = true ∧ disposer = true) := by
  simp [owesTransportAndDisposalFees, feeNegotiationPartiesPresent]

example : feeNegotiationPartiesPresent true true true := by
  unfold feeNegotiationPartiesPresent
  decide

example : ¬ feeNegotiationPartiesPresent true true false := by
  unfold feeNegotiationPartiesPresent
  decide

end LocalLaw.«黑龙江省».«七台河市».«七台河市建筑垃圾管理条例»
