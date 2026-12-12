import Std

/- 《河北省商品条码管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
-/

namespace LocalLaw.«河北省».«本级».«河北省商品条码管理条例»

/- 原文
第八条　使用商品条码必须向省人民政府技术监督部门申请注册，填写《中国商品条码系统成员注册登记表》，并提供营业执照或者相关合法经营资质证明。
-/

/- 商品条码注册申请材料。向省人民政府技术监督部门申请时填写登记表，并提供营业执照或相关合法经营资质证明 -/
def BarcodeRegistrationRequirements
    (appliesToProvincialDepartment filledForm businessLicense lawfulQualification : Bool) : Prop :=
  appliesToProvincialDepartment = true ∧ filledForm = true ∧
    (businessLicense = true ∨ lawfulQualification = true)

theorem qualificationAlternative :
    BarcodeRegistrationRequirements true true false true :=
  ⟨rfl, rfl, Or.inr rfl⟩

example : BarcodeRegistrationRequirements true true true false := by
  unfold BarcodeRegistrationRequirements
  decide
example : ¬ BarcodeRegistrationRequirements true false true true := by
  unfold BarcodeRegistrationRequirements
  decide

/- 原文
第十二条　注册的商品条码使用有效期限为二年，自核准注册之日起计算。期满需要继续使用的，应当在期满前九十日内，向省人民政府技术监督部门申请续展，逾期未提出续展申请的，其商品条码视为自动注销。
-/

/- 继续使用已注册商品条码的续展申请。需要继续使用的，在期满前九十日内向省人民政府技术监督部门申请续展 -/
def MeetsBarcodeRenewalRule
    (needsContinuedUse appliedToProvincialDepartment : Bool) (daysBeforeExpiry : Nat) : Prop :=
  needsContinuedUse = true ∧ appliedToProvincialDepartment = true ∧
    0 < daysBeforeExpiry ∧ daysBeforeExpiry ≤ 90

theorem renewalAtNinetyDays : MeetsBarcodeRenewalRule true true 90 := by
  unfold MeetsBarcodeRenewalRule
  decide

example : MeetsBarcodeRenewalRule true true 1 := by
  unfold MeetsBarcodeRenewalRule
  decide
example : ¬ MeetsBarcodeRenewalRule true true 91 := by
  unfold MeetsBarcodeRenewalRule
  decide
example : ¬ MeetsBarcodeRenewalRule true true 0 := by
  unfold MeetsBarcodeRenewalRule
  decide

end LocalLaw.«河北省».«本级».«河北省商品条码管理条例»
