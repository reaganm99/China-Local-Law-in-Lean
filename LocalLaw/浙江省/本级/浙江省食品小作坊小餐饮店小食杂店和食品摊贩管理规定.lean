import Std

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
浙江省人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
-/

namespace LocalLaw.«浙江省».«本级».«浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定»

/- 原文
第八条　食品安全监督管理部门对食品小作坊、小餐饮店、小食杂店和食品摊贩进行登记，对食品小作坊、小餐饮店、小食杂店发放登记证，对食品摊贩发放登记卡。实施登记，发放登记证、登记卡，不得收取费用。
-/

/- 分类登记和登记收费。主管部门对小作坊、小餐饮店和小食杂店发登记证，对食品摊贩发登记卡，登记和发放均不收费 -/
inductive FoodOperator where
  | workshop | restaurant | grocery | vendor
  deriving DecidableEq

inductive RegistrationDocument where
  | certificate | card
  deriving DecidableEq

def registrationFor (operator : FoodOperator) : RegistrationDocument × Nat :=
  match operator with
  | .workshop | .restaurant | .grocery => (.certificate, 0)
  | .vendor => (.card, 0)

theorem vendorRegistrationIsFree :
    registrationFor .vendor = (.card, 0) := rfl

example : registrationFor .workshop = (.certificate, 0) := rfl
example : registrationFor .vendor ≠ (.certificate, 0) := by decide
example : registrationFor .restaurant ≠ (.certificate, 1) := by decide

/- 原文
第二十六条　对就餐人数在五十人以下的单位食堂的食品安全管理，适用有关小餐饮店的规定，依法需要取得食品经营许可证的学校、托幼机构、养老机构的食堂除外。
-/

/- 单位食堂适用小餐饮店规定。就餐人数在五十人以下的单位食堂适用小餐饮店规定，但依法需要取得食品经营许可证的学校、托幼机构、养老机构食堂除外 -/
inductive CanteenInstitution where
  | school | childcare | eldercare | other
  deriving DecidableEq

def appliesSmallRestaurantRules (diners : Nat) (institution : CanteenInstitution)
    (licenseRequired : Bool) : Bool :=
  decide (diners ≤ 50) &&
    !(licenseRequired && decide (institution ≠ .other))

theorem licensedCanteenAtThreshold (institution : CanteenInstitution) :
    appliesSmallRestaurantRules 50 institution true = true ↔ institution = .other := by
  cases institution <;> decide

example : appliesSmallRestaurantRules 50 .school false = true := rfl
example : appliesSmallRestaurantRules 50 .childcare true = false := rfl
example : appliesSmallRestaurantRules 51 .other false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定»
