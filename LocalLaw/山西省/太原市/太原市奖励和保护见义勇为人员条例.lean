import Std

/- 《太原市奖励和保护见义勇为人员条例》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612871ea872ff8
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
-/

namespace LocalLaw.«山西省».«太原市».«太原市奖励和保护见义勇为人员条例»

/- 原文
第七条　市、县（市、区）人民政府应当根据见义勇为人员的表现和贡献,批准给予下列单项或多项奖励:
（一）授予荣誉称号;
（二）记功;
（三）嘉奖;
（四）发给奖金;
（五）其他奖励。
本条（一）项所列荣誉称号由市人民政府批准授予的,享受市劳动模范待遇;由县（市、区）人民政府批准授予的,享受县（市、区）劳动模范待遇。
-/

/- 荣誉称号对应的劳动模范待遇。经市级政府批准授予荣誉称号对应市劳动模范待遇，县级政府批准对应县级劳动模范待遇 -/
inductive GovernmentLevel where
  | municipal
  | county
  deriving DecidableEq

def modelWorkerBenefit (approvedBy : GovernmentLevel) (honorAwarded : Bool) :
    Option GovernmentLevel :=
  if honorAwarded then some approvedBy else none

theorem withoutHonorNoBenefit (approvedBy : GovernmentLevel) :
    modelWorkerBenefit approvedBy false = none := rfl

example : modelWorkerBenefit .municipal true = some .municipal := by decide
example : modelWorkerBenefit .county true = some .county := by decide
example : modelWorkerBenefit .municipal false ≠ some .municipal := by decide

/- 原文
第二十二条　见义勇为人员的合法权益依照本条例规定没有得到保护的,本人及其亲属或者所在单位、村（居）民委员会可以向市、县（市、区）人民政府或有关部门申诉。对拒不执行本条例规定的责任人,由有关部门给予行政处分;情节严重构成犯罪的,由司法机关依法追究刑事责任。
-/

/- 权益未获保护时的申诉人。权益未依条例获得保护时，本人、亲属、所在单位或村（居）民委员会可以申诉 -/
inductive Appellant where
  | person
  | relative
  | employer
  | villageCommittee
  | residentsCommittee
  | other

def mayAppeal (rightsUnprotected : Bool) (appellant : Appellant) : Bool :=
  rightsUnprotected && (match appellant with
    | .person | .relative | .employer | .villageCommittee | .residentsCommittee => true
    | .other => false)

theorem unlistedCannotAppeal (rightsUnprotected : Bool) :
    mayAppeal rightsUnprotected .other = false := by
  cases rightsUnprotected <;> decide

example : mayAppeal true .residentsCommittee = true := by decide
example : mayAppeal false .relative = false := by decide

end LocalLaw.«山西省».«太原市».«太原市奖励和保护见义勇为人员条例»
