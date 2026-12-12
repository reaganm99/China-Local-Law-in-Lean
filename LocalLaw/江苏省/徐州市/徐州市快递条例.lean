import Std

/- 《徐州市快递条例》
徐州市人民代表大会常务委员会 · 索引公布日 2023-08-09，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市快递条例»

/- 原文
第三十三条　交寄、收寄快件，应当遵守实名收寄制度。
寄件人交寄快件时，拒绝提供身份信息或者提供身份信息不实的，经营快递业务的企业不得收寄。
-/

/- 第二款实名收寄。拒绝提供身份信息或者提供的信息不实，均禁止收寄。 -/
inductive SenderIdentity where
  | refused
  | inaccurate
  | accurate

def identityBarsAcceptance : SenderIdentity → Bool
  | .refused | .inaccurate => true
  | .accurate => false

theorem rejectedForRefusalOrFalseIdentity (identity : SenderIdentity)
    (h : identity = .refused ∨ identity = .inaccurate) :
    identityBarsAcceptance identity = true := by
  rcases h with h | h <;> subst identity <;> rfl

example : identityBarsAcceptance .inaccurate = true := rfl
example : identityBarsAcceptance .accurate = false := rfl

/- 原文
第三十八条　经营快递业务的企业应当按照国家和省有关规定建立快递运单制作、使用、保管、销毁管理制度，采取加密、去标识化等安全技术措施保护用户信息安全。
除征得用户书面同意或者法律、行政法规另有规定外，经营快递业务的企业及其从业人员不得将用户身份信息和使用快递服务的信息提供给任何单位或者个人。
发生或者可能发生用户信息泄露、丢失等情况时，经营快递业务的企业应当立即采取补救措施，并向邮政管理部门报告，配合相关部门进行调查处理。
-/

/- 第二款用户信息对外提供。对外提供用户身份或快递服务使用信息的禁令设有用户书面同意和法律、行政法规另有规定两项例外。 -/
inductive ExpressUserInformation where
  | identity
  | serviceUse

def userDataDisclosureBar (_ : ExpressUserInformation)
    (writtenConsent lawOrAdministrativeRegulationProvidesOtherwise : Bool) : Bool :=
  !(writtenConsent || lawOrAdministrativeRegulationProvidesOtherwise)

theorem userDataDisclosureBarWithoutExceptions (information : ExpressUserInformation)
    (writtenConsent legalException : Bool)
    (hc : writtenConsent = false) (he : legalException = false) :
    userDataDisclosureBar information writtenConsent legalException = true := by
  simp [userDataDisclosureBar, hc, he]

example : userDataDisclosureBar .identity false false = true := rfl
example : userDataDisclosureBar .identity true false = false := rfl
example : userDataDisclosureBar .serviceUse false true = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市快递条例»
