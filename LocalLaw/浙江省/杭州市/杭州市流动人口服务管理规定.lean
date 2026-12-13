import Std

/- 《杭州市流动人口服务管理规定》
杭州市人民代表大会常务委员会 · 索引公布日 2018-04-16，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市流动人口服务管理规定»

/- 原文
第二十三条　居住证持有人除享受《浙江省流动人口居住登记条例》规定的权利、基本公共服务和便利外，还可以按照本市有关规定享受下列公共服务：
（一）接受学前教育；
（二）享受就业创业扶持政策；
（三）接受特殊困难救助；
（四）其他公共服务。
-/

/- 持证人依本市规定享受的补充公共服务。持有居住证并满足本市相应规定的，可享受条文所列补充公共服务。 -/
inductive AdditionalService where
  | preschool | employmentSupport | hardshipAid | otherPublicService

def MayReceiveAdditionalService (service : AdditionalService)
    (holdsPermit : Bool) (meetsCityRules : AdditionalService → Bool) : Prop :=
  holdsPermit = true ∧ meetsCityRules service = true

theorem additional_service_requires_permit {service : AdditionalService}
    {holdsPermit : Bool} {cityRules : AdditionalService → Bool}
    (h : MayReceiveAdditionalService service holdsPermit cityRules) :
    holdsPermit = true :=
  h.1

example : MayReceiveAdditionalService .preschool true (fun _ => true) := by
  unfold MayReceiveAdditionalService
  decide
example : ¬ MayReceiveAdditionalService .hardshipAid true (fun _ => false) := by
  unfold MayReceiveAdditionalService
  decide

/- 原文
第二十八条　本规定生效前申领的《浙江省居住证》《浙江省临时居住证》在有效期内继续有效。持有人可以按照本规定换领居住证，并按本规定享受相应的公共服务和便利。
-/

/- 规定生效前申领的两类浙江省居住证。规定生效前申领的浙江省居住证和浙江省临时居住证在各自有效期内继续有效。 -/
inductive PermitKind where
  | zhejiang | zhejiangTemporary | other
  deriving DecidableEq

def PreservedValidity (kind : PermitKind) (appliedBeforeEffect unexpired : Bool) : Prop :=
  (kind = .zhejiang ∨ kind = .zhejiangTemporary) ∧
    appliedBeforeEffect = true ∧ unexpired = true

theorem expired_permit_not_preserved (kind : PermitKind) (appliedBeforeEffect : Bool) :
    ¬ PreservedValidity kind appliedBeforeEffect false := by
  intro h
  cases h.2.2

example : PreservedValidity .zhejiangTemporary true true := by
  unfold PreservedValidity
  decide
example : ¬ PreservedValidity .other true true := by
  unfold PreservedValidity
  decide

end LocalLaw.«浙江省».«杭州市».«杭州市流动人口服务管理规定»


/- 《杭州市流动人口服务管理规定》
杭州市人民代表大会常务委员会 · 索引公布日 2018-04-16，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市流动人口服务管理规定».Extra20

/- 原文
第二十条　居住证持有人逾期未办理签注手续的，居住证使用功能中止。
补办签注手续的，居住证使用功能恢复；居住证功能中止期间不计入居住时间，居住时间自补办签注手续之日起连续计算。
-/

/- 逾期中止与补办恢复。持证人逾期未签注中止使用，补办后恢复，期间不计入居住时间 -/
def residencePermitFunctionResumption (permitHolder endorsementOverdue correctiveEndorsement : Bool) : Bool :=
  permitHolder && endorsementOverdue && correctiveEndorsement

theorem residencePermitFunctionResumptionBoundary :
    residencePermitFunctionResumption true true true = true ∧ residencePermitFunctionResumption true true false = false := by decide

example : residencePermitFunctionResumption true true true = true := by decide
example : residencePermitFunctionResumption true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市流动人口服务管理规定».Extra20
