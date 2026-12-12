import Std

/- 《长春市档案征集条例》
长春市人民代表大会常务委员会 · 索引公布日 2000-12-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
-/

namespace LocalLaw.«吉林省».«长春市».«长春市档案征集条例»

/- 原文
第六条　档案馆按照本馆保管档案范围的规定开展档案征集工作。对流散在行政区域以外的反映本行政区域内社会历史或者与本馆专业对口的档案，档案馆可以跨区域征集，也可以到境外征集。
-/

/- 辖区外档案的跨区域及境外征集。辖区外流散档案符合本馆保管范围，且反映本辖区社会历史或与本馆专业对口时，进入该条的跨区域及境外征集分支。 -/
def externalCollectionEligible (withinHoldingsScope scatteredOutsideRegion reflectsLocalHistory
    matchesSpecialty : Bool) : Bool :=
  withinHoldingsScope && scatteredOutsideRegion && (reflectsLocalHistory || matchesSpecialty)

theorem professionalMatchSupportsExternalCollection :
    externalCollectionEligible true true false true = true := rfl

example : externalCollectionEligible true true true false = true := rfl
example : externalCollectionEligible true true false false = false := rfl
example : externalCollectionEligible false true true true = false := rfl

/- 原文
第七条　档案馆应当建立档案征集工作信息网络。
档案馆征集档案时，必须有两名以上具备专业知识人员参加，与被征集者办理交接手续。
-/

/- 档案馆实际征集时的交接要求。实际征集时，至少两名具备专业知识的人员参加，并与被征集者办理交接手续。 -/
def collectionHandoverComplies (qualifiedParticipants : Nat) (formalitiesCompleted : Bool) :
    Prop :=
  2 ≤ qualifiedParticipants ∧ formalitiesCompleted = true

theorem collectionHandoverRequiresStaffAndFormalities {count : Nat} {completed : Bool}
    (h : collectionHandoverComplies count completed) : 2 ≤ count ∧ completed = true := h

example : collectionHandoverComplies 2 true := by
  unfold collectionHandoverComplies
  decide

example : ¬ collectionHandoverComplies 1 true := by
  unfold collectionHandoverComplies
  decide

example : ¬ collectionHandoverComplies 2 false := by
  unfold collectionHandoverComplies
  decide

/- 原文
第十一条　本市行政区域内的国家机构、政党、社会团体、国有企业事业单位，如果有属于本条例第五条规定的档案，必须向有关档案馆移交。
-/

/- 有关单位向档案馆移交的义务。市内国家机构、政党、社会团体、国有企业事业单位持有第五条范围内档案时负有移交义务。第五条归类由外部确认。 -/
inductive HolderKind where
  | stateInstitution | politicalParty | socialOrganization | stateOwnedEntity | other

def archiveTransferRequired (holder : HolderKind) (inCity withinArticleFive : Bool) : Bool :=
  match holder with
  | .stateInstitution | .politicalParty | .socialOrganization | .stateOwnedEntity =>
      inCity && withinArticleFive
  | .other => false

theorem localStateOwnedEntityMustTransfer :
    archiveTransferRequired .stateOwnedEntity true true = true := rfl

example : archiveTransferRequired .politicalParty true true = true := rfl
example : archiveTransferRequired .stateOwnedEntity true false = false := rfl
example : archiveTransferRequired .socialOrganization false true = false := rfl

/- 原文
第十二条　属于集体所有、个人所有以及其他不属于国家所有的档案，档案所有者可以向档案馆寄存、捐赠、出卖；向档案馆以外的任何单位或者个人出卖、转让、赠送的，必须报经县级以上档案行政管理部门批准。
-/

/- 非国有档案向档案馆以外主体处分的批准。非国有档案向档案馆以外主体出卖、转让或赠送时，须经县级以上档案行政管理部门批准。 -/
inductive ArchiveDisposition where
  | sale | transfer | gift | deposit

def archiveDispositionApprovalRequired (nonStateOwned recipientIsArchive : Bool)
    (disposition : ArchiveDisposition) : Bool :=
  match disposition with
  | .sale | .transfer | .gift => nonStateOwned && !recipientIsArchive
  | .deposit => false

theorem externalGiftRequiresApproval :
    archiveDispositionApprovalRequired true false .gift = true := rfl

example : archiveDispositionApprovalRequired true false .sale = true := rfl
example : archiveDispositionApprovalRequired true true .gift = false := rfl
example : archiveDispositionApprovalRequired false false .transfer = false := rfl

/- 原文
第十四条　属于集体所有、个人所有以及其他不属于国家所有的档案，档案所有者不愿意捐赠或者出卖，而自己保存和管理又有困难的，可以向档案馆寄存，档案馆应当代为保管。
向档案馆寄存档案的，档案馆应当与寄存者签定协议书，并发给寄存证。档案馆不得公布和利用未经寄存者同意的寄存档案。
-/

/- 保存管理困难的非国有档案寄存。非国有档案所有者既不愿捐赠也不愿出卖，且自行保存管理有困难时，可以向档案馆寄存。 -/
def ownerMayDepositUnderArticleFourteen
    (nonStateOwned willingToDonate willingToSell difficultToMaintain : Bool) : Bool :=
  nonStateOwned && !willingToDonate && !willingToSell && difficultToMaintain

theorem willingSalePrecludesDepositBranch (difficultToMaintain : Bool) :
    ownerMayDepositUnderArticleFourteen true false true difficultToMaintain = false := rfl

example : ownerMayDepositUnderArticleFourteen true false false true = true := rfl
example : ownerMayDepositUnderArticleFourteen true false false false = false := rfl
example : ownerMayDepositUnderArticleFourteen true true false true = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市档案征集条例»
