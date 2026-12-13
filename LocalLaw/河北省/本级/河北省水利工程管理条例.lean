import Std

/- 《河北省水利工程管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-05-28，施行日 2024-05-28
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
-/

namespace LocalLaw.«河北省».«本级».«河北省水利工程管理条例»

/- 原文
第二十四条　国家所有的水利工程管理范围内的水域和依照本条例已经办理手续的土地的管理权和使用权，属于水利工程管理单位，任何单位和个人不得侵占。
-/

/- 国有水利工程管理范围内的水域和土地。水域与依本条例已办理手续的土地适用管理权、使用权归属及不得侵占规则 -/
inductive ManagementProperty where
  | water
  | land (proceduresCompleted : Bool)

def article24Applies (withinStateOwnedProjectManagementArea : Bool)
    (property : ManagementProperty) : Bool :=
  withinStateOwnedProjectManagementArea && (match property with
    | .water => true
    | .land proceduresCompleted => proceduresCompleted)

theorem coveredManagementProperty (withinArea : Bool) (property : ManagementProperty) :
    article24Applies withinArea property = true ↔
      withinArea = true ∧ (property = .water ∨ property = .land true) := by
  cases withinArea <;> cases property <;> simp [article24Applies]

example : article24Applies true .water = true := by decide
example : article24Applies true (.land false) = false := by decide

/- 原文
第三十一条　由供水工程管理单位供水的用水单位，应当按照国家和本省的有关规定以及双方约定的方式、期限等支付水费。
-/

/- 由供水工程管理单位供水的用水单位。支付水费时应遵守国家、本省规定以及双方约定的方式、期限等 -/
def meetsListedPaymentRequirements (nationalRules provincialRules agreedMethod
    agreedDeadline otherAgreedTerms : Bool) : Bool :=
  nationalRules && provincialRules && agreedMethod && agreedDeadline && otherAgreedTerms

theorem paymentRequirements (nationalRules provincialRules agreedMethod
    agreedDeadline otherAgreedTerms : Bool) :
    meetsListedPaymentRequirements nationalRules provincialRules agreedMethod
      agreedDeadline otherAgreedTerms = true ↔
      nationalRules = true ∧ provincialRules = true ∧ agreedMethod = true ∧
        agreedDeadline = true ∧ otherAgreedTerms = true := by
  simp [meetsListedPaymentRequirements, Bool.and_eq_true, and_assoc]

example : meetsListedPaymentRequirements true true true true true = true := by decide
example : meetsListedPaymentRequirements true true true false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省水利工程管理条例»
