import Std

/- 《锦州市锦凌水库饮用水水源保护条例》
锦州市人民代表大会常务委员会 · 索引公布日 2020-12-09，施行日 2020-12-09
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e
-/

namespace LocalLaw.«辽宁省».«锦州市».«锦州市锦凌水库饮用水水源保护条例»

/- 原文
第二条　本条例适用于锦凌水库饮用水水源（以下简称水源）的保护及其相关管理活动。
-/

/- 锦凌水库饮用水水源保护和相关管理。保护或相关管理活动适用本条例，且须涉及锦凌水库饮用水水源。 -/
def inScope (atJinling protection relatedManagement : Bool) : Prop :=
  atJinling = true ∧ (protection = true ∨ relatedManagement = true)

theorem scope_iff (atJinling protection relatedManagement : Bool) :
    inScope atJinling protection relatedManagement ↔
      (atJinling = true ∧ protection = true) ∨
      (atJinling = true ∧ relatedManagement = true) := by
  unfold inScope
  constructor
  · rintro ⟨h, hp | hm⟩
    · exact Or.inl ⟨h, hp⟩
    · exact Or.inr ⟨h, hm⟩
  · rintro (⟨h, hp⟩ | ⟨h, hm⟩)
    · exact ⟨h, Or.inl hp⟩
    · exact ⟨h, Or.inr hm⟩

example : inScope true false true := by unfold inScope; decide
example : ¬ inScope false true true := by unfold inScope; decide

/- 原文
第九条　在水源保护区和准保护区内从事活动，除应当遵守法律、法规的相关禁止性规定外，还应当遵守下列规定：
（一）在二级保护区内，禁止下列行为：
1.处置生活垃圾；
2.堆放、贮存化工原料、危险化学品、矿物油类及有毒有害物质，倾倒、堆放工业固体废物和其他有毒有害废弃物；
3.设立装卸垃圾、油类及其他有毒有害物品的码头；
4.建设畜禽粪便晾晒场；
5.开发房地产；
6.施用高毒、高残留农药。
（二）在一级保护区内，禁止下列行为：
1.新建、改建、扩建油库；
2.放养畜禽；
3.非因供水或者水源保护需要，新建、改建、扩建码头以及通行船只、排筏或者其他自制工具；
4.农业种植；
5.使用化肥、农药;
6.排放垃圾、粪便和其他可能污染水源的废弃物;
7.建立墓地和掩埋动物尸体;
8.在水体中洗刷衣物或者其他生活物品；
9.网箱养殖，组织进行水上训练、露营、餐饮。
在二级保护区内禁止的行为，在一级保护区内同时禁止。
-/

/- 一级、二级及准保护区的部分活动管制。建房地产、处置生活垃圾在一、二级均列为禁止。非因供水或水源保护需要建设码头或通行船只，以及在水体内洗刷生活物品，列入一级禁项。沿用其他法律法规中的禁止性规定。 -/
inductive Zone where
  | primary | secondary | buffer

inductive SelectedActivity where
  | developRealEstate | disposeDomesticWaste | buildDock
  | navigate | washHouseholdGoods

def secondaryBan : SelectedActivity → Bool
  | .developRealEstate | .disposeDomesticWaste => true
  | _ => false

def additionalPrimaryBan (necessary : Bool) : SelectedActivity → Bool
  | .buildDock | .navigate => !necessary
  | .washHouseholdGoods => true
  | _ => false

def selectedBan (otherwiseProhibited necessary : Bool)
    (activity : SelectedActivity) : Zone → Bool
  | .primary => otherwiseProhibited || secondaryBan activity ||
      additionalPrimaryBan necessary activity
  | .secondary => otherwiseProhibited || secondaryBan activity
  | .buffer => otherwiseProhibited

theorem primary_inherits_secondary (other need : Bool) (activity : SelectedActivity)
    (h : selectedBan other need activity .secondary = true) :
    selectedBan other need activity .primary = true := by
  unfold selectedBan at *
  simp [h]

example : selectedBan false false .developRealEstate .primary = true := by decide
example : selectedBan false true .buildDock .primary = false := by decide
example : selectedBan false false .navigate .secondary = false := by decide

/- 原文
第十六条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，予以相应处罚：
（一）在一级保护区内新建、改建、扩建油库的;
（二）在一级保护区内非因供水或者水源保护需要，新建、改建、扩建码头以及通行船只、排筏或者其他自制工具的；
（三）在一级保护区内使用化肥、农药的;
（四）在二级保护区内施用高毒、高残留农药的。
有前款第一项行为、第二项在一级保护区内非因供水或者水源保护需要新建、改建、扩建码头行为之一的，处十万元罚款，并依法报经有批准权的人民政府批准，责令拆除或者关闭。有前款第二项在一级保护区内非因供水或者水源保护需要通行船只、排筏或者其他自制工具的行为、第三项行为、第四项行为之一的，对个人处五百元罚款，对单位处十万元罚款。
-/

/- 一级保护区内码头建设及通行行为的处置。一级保护区内无供水或水源保护需要的码头新建、改建、扩建，责令停止、罚款十万元并经有批准权的人民政府批准后责令拆除或者关闭。相同条件下通行的，责令停止，个人罚款五百元、单位十万元。 -/
inductive DockConduct where
  | construction | passage

inductive DockActor where
  | individual | entity

structure DockPenalty where
  stop : Bool
  fineYuan : Nat
  removalOrClosureAfterApproval : Bool
  deriving DecidableEq

def dockPenalty (primary necessary : Bool) (conduct : DockConduct)
    (actor : DockActor) : Option DockPenalty :=
  if primary && !necessary then
    match conduct, actor with
    | .construction, _ => some ⟨true, 100000, true⟩
    | .passage, .individual => some ⟨true, 500, false⟩
    | .passage, .entity => some ⟨true, 100000, false⟩
  else none

theorem dock_construction_same_fine (actor : DockActor) :
    dockPenalty true false .construction actor = some ⟨true, 100000, true⟩ := by
  cases actor <;> rfl

example : dockPenalty true false .passage .individual = some ⟨true, 500, false⟩ :=
  by decide
example : dockPenalty true false .passage .entity = some ⟨true, 100000, false⟩ :=
  by decide
example : dockPenalty true true .construction .entity = none := by decide

/- 原文
第二十条　违反本条例规定，造成损失的，依法承担赔偿责任；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定处理；涉嫌犯罪的，依法追究刑事责任。
-/

/- 违反条例后的赔偿、治安处理与刑事责任。给付赔偿以违反条例并造成损失为条件，构成违反治安管理行为或涉嫌犯罪分别进入相应法定处理。 -/
structure LiabilityRoutes where
  compensation : Bool
  publicSecurityHandling : Bool
  criminalHandling : Bool
  deriving DecidableEq

def liabilityRoutes (breach loss publicSecurityViolation suspectedCrime : Bool) :
    LiabilityRoutes :=
  ⟨breach && loss, breach && publicSecurityViolation, breach && suspectedCrime⟩

theorem loss_triggers_compensation (loss publicSecurityViolation suspectedCrime : Bool) :
    (liabilityRoutes true loss publicSecurityViolation suspectedCrime).compensation =
      loss := rfl

example : liabilityRoutes true true true false = ⟨true, true, false⟩ := by decide
example : liabilityRoutes true false false true = ⟨false, false, true⟩ := by decide
example : liabilityRoutes false true false false = ⟨false, false, false⟩ := by decide

end LocalLaw.«辽宁省».«锦州市».«锦州市锦凌水库饮用水水源保护条例»
