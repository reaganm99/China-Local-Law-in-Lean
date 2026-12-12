import Std

/- 《浙江省学前教育条例》
浙江省人民代表大会常务委员会 · 索引公布日 2017-05-26，施行日 2017-09-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
-/

namespace LocalLaw.«浙江省».«本级».«浙江省学前教育条例»

/- 原文
第二十一条　批准设立的非营利性民办幼儿园应当按照国家有关规定，向所在地民政部门或者机构编制管理部门申请登记。
批准设立的营利性民办幼儿园应当按照规定，向所在地工商行政管理部门申请登记。
登记管理机关对符合登记条件的民办幼儿园，依法核发登记证或者营业执照。
-/

/- 已批准设立的民办幼儿园登记申请。申请对象随营利性质变化，非营利性民办园有两类可申请登记机关。 -/
inductive RegistrationOffice where
  | civilAffairs | staffingAdministration | industryCommerce
  deriving DecidableEq

def MayApplyAt (approved privateKindergarten forProfit localOffice : Bool)
    (office : RegistrationOffice) : Prop :=
  approved = true ∧ privateKindergarten = true ∧ localOffice = true ∧
    (if forProfit then office = .industryCommerce
     else office = .civilAffairs ∨ office = .staffingAdministration)

theorem nonprofit_registration_options :
    MayApplyAt true true false true .civilAffairs ∧
      MayApplyAt true true false true .staffingAdministration := by
  unfold MayApplyAt
  decide

example : MayApplyAt true true true true .industryCommerce := by
  unfold MayApplyAt
  decide

example : ¬ MayApplyAt true true false true .industryCommerce := by
  unfold MayApplyAt
  decide

/- 原文
第五十七条　本条例所称提供普惠性学前教育服务的民办幼儿园，是指接受县级以上人民政府财政扶持，按照规定标准收费并向一定区域的居民提供普遍学前教育服务的民办幼儿园。
-/

/- 提供普惠性学前教育服务的民办幼儿园定义。私立主体、县级以上政府财政扶持、按规定收费和区域内普遍供给同时具备。 -/
def InclusivePrivateKindergarten
    (privateKindergarten qualifyingPublicSupport standardFees regionalUniversalService : Bool) : Prop :=
  privateKindergarten = true ∧ qualifyingPublicSupport = true ∧
    standardFees = true ∧ regionalUniversalService = true

theorem no_public_support_excludes_inclusive_service (privateKindergarten standardFees regionalUniversalService : Bool) :
    ¬ InclusivePrivateKindergarten privateKindergarten false standardFees regionalUniversalService := by
  intro qualifying
  exact Bool.noConfusion qualifying.2.1

example : InclusivePrivateKindergarten true true true true := by
  unfold InclusivePrivateKindergarten
  decide

example : ¬ InclusivePrivateKindergarten true true true false := by
  unfold InclusivePrivateKindergarten
  decide

end LocalLaw.«浙江省».«本级».«浙江省学前教育条例»
