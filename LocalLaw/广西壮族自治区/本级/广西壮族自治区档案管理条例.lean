import Std

/- 《广西壮族自治区档案管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-07-23，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区档案管理条例»

/- 原文
第十三条　机关、团体、企业事业单位和其他组织应当按照国家有关规定定期向有关档案馆移交档案，档案馆不得拒绝接收。对不符合移交标准的档案，档案馆应当一次性提出补充完善要求，有关单位应当予以配合。
机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时，应当向有关单位或者档案馆移交档案。国有企业资产与产权发生变动时，应当按照国家和自治区有关规定，编制档案处置方案，妥善做好档案的处置工作，确保档案的完整与安全。
-/

/- 第一款不符合移交标准的档案。档案馆不得拒绝接收，且应一次性提出补充完善要求，有关单位应予配合。 -/
def NonstandardTransferCompliant (refused requestedOnce unitCooperated : Bool) : Prop :=
  refused = false ∧ requestedOnce = true ∧ unitCooperated = true

theorem refusal_fails_nonstandard_transfer (requestedOnce unitCooperated : Bool) :
    ¬ NonstandardTransferCompliant true requestedOnce unitCooperated := by
  intro h
  cases h.1

example : NonstandardTransferCompliant false true true := by
  unfold NonstandardTransferCompliant
  decide

example : ¬ NonstandardTransferCompliant false true false := by
  unfold NonstandardTransferCompliant
  decide

/- 原文
第十七条　档案馆和机关、团体、企业事业单位以及其他组织委托档案整理、寄存、开发利用和数字化等服务的，应当与符合条件的档案服务企业签订委托协议，约定服务的范围、质量、技术标准和保密要求等内容，对受托方的服务进行全程监督和指导，确保档案安全和服务质量。
-/

/- 档案服务委托协议及委托方监督指导。委托服务时应与符合条件的档案服务企业签订协议，约定服务范围、质量、技术标准和保密要求，并全程监督和指导。 -/
def ArchiveServiceRequirements
    (eligible signed scope quality technicalStandards confidentiality supervised guided : Bool) :
    Prop :=
  eligible = true ∧ signed = true ∧ scope = true ∧ quality = true ∧
    technicalStandards = true ∧ confidentiality = true ∧ supervised = true ∧ guided = true

theorem missing_supervision_fails_entrustment (guided : Bool) :
    ¬ ArchiveServiceRequirements true true true true true true false guided := by
  intro h
  cases h.2.2.2.2.2.2.1

example : ArchiveServiceRequirements true true true true true true true true := by
  unfold ArchiveServiceRequirements
  decide

example : ¬ ArchiveServiceRequirements true true true true true false true true := by
  unfold ArchiveServiceRequirements
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区档案管理条例»
