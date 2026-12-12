import Std

/- 《广西壮族自治区反家庭暴力条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2026-09-24，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区反家庭暴力条例»

/- 原文
第十三条　县级以上人民政府民政部门应当对婚姻登记、离婚冷静期内的当事人开展家庭美德和反家庭暴力宣传教育，引导家庭成员树立正确家庭观念，预防和化解家庭矛盾。
-/

/- 民政部门宣传教育的对象。对办理婚姻登记或处在离婚冷静期的当事人开展宣传教育。 -/
def educationTarget (registeringMarriage inDivorceCoolingOff : Bool) : Prop :=
  registeringMarriage = true ∨ inDivorceCoolingOff = true

theorem educationTarget_of_registration_or_coolingOff {registeringMarriage inDivorceCoolingOff : Bool}
    (h : registeringMarriage = true ∨ inDivorceCoolingOff = true) :
    educationTarget registeringMarriage inDivorceCoolingOff := h

example : educationTarget false true := by
  unfold educationTarget
  decide

example : ¬ educationTarget false false := by
  unfold educationTarget
  decide

/- 原文
第二十九条　家庭暴力受害人凭法律援助机构提供的有效文件申请办理公证、司法鉴定的，公证机构、司法鉴定机构受理后应当减收或者免收公证费用、司法鉴定费用。
鼓励和支持法律服务机构对家庭暴力受害人减收或者免收法律服务费用。
-/

/- 公证和司法鉴定费用。家庭暴力受害人持有效法律援助文件办理公证或司法鉴定，机构受理后应当减收或者免收相关费用。 -/
inductive FeeService where
  | notarization
  | judicialAppraisal
  | other
  deriving DecidableEq

def feeReliefRequired (victim validAidDocument accepted : Bool) (service : FeeService) : Prop :=
  victim = true ∧ validAidDocument = true ∧ accepted = true ∧
    (service = .notarization ∨ service = .judicialAppraisal)

theorem feeRelief_of_accepted_application {service : FeeService}
    (h : service = .notarization ∨ service = .judicialAppraisal) :
    feeReliefRequired true true true service :=
  ⟨rfl, rfl, rfl, h⟩

example : feeReliefRequired true true true .notarization := by
  unfold feeReliefRequired
  decide

example : ¬ feeReliefRequired true true false .judicialAppraisal := by
  unfold feeReliefRequired
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区反家庭暴力条例»
