import Std

/- 《杭州市公安机关警务辅助人员管理规定》
杭州市人民代表大会常务委员会 · 索引公布日 2020-12-09，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市公安机关警务辅助人员管理规定»

/- 原文
第十九条　警务辅助人员在履行职责过程中，存在可能影响其公正履职的情形的，应当回避。当事人及其法定代理人有权提出回避申请。
前款规定的回避，由警务辅助人员所在的公安机关决定。
-/

/- 第一款及第二款。当事人或其法定代理人可申请回避；履职中可能影响公正时应当回避，由辅警所在公安机关决定 -/
inductive RecusalApplicant where
  | party | legalRepresentative | other

def mayRequestRecusal : RecusalApplicant → Bool
  | .party | .legalRepresentative => true
  | .other => false

def recusalRequired (performingDuties possibleBias : Bool) : Bool :=
  performingDuties && possibleBias

theorem recusal_preserves_application_rights (active bias : Bool)
    (_ : recusalRequired active bias = true) :
    mayRequestRecusal .party = true ∧ mayRequestRecusal .legalRepresentative = true :=
  ⟨rfl, rfl⟩

example : recusalRequired true true = true := rfl
example : recusalRequired true false = false := rfl
example : mayRequestRecusal .other = false := rfl

/- 原文
第二十四条　警务辅助人员协助人民警察依法履行职责的行为受法律保护，其履行职责行为的法律后果由所在公安机关承担。
警务辅助人员履行职责时，对公民、法人或者其他组织合法权益造成损害的，由公安机关依法承担赔偿责任。
妨碍警务辅助人员依法履行职责或者对警务辅助人员实施不法侵害的，依法追究行为人的法律责任。
-/

/- 第二款。辅警履职时损害公民、法人或其他组织合法权益的，由公安机关依法承担赔偿责任 -/
inductive AffectedParty where
  | citizen | legalPerson | otherOrganization

def policeCompensationRequired (_ : AffectedParty)
    (performingDuties harmToLawfulInterests : Bool) : Bool :=
  performingDuties && harmToLawfulInterests

theorem compensation_for_each_protected_party (party : AffectedParty) :
    policeCompensationRequired party true true = true := rfl

example : policeCompensationRequired .otherOrganization true true = true := rfl
example : policeCompensationRequired .legalPerson true false = false := rfl
example : policeCompensationRequired .citizen false true = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市公安机关警务辅助人员管理规定»
