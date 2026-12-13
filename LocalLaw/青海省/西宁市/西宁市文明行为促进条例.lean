import Std

/- 《西宁市文明行为促进条例》
西宁市人民代表大会常务委员会 · 索引公布日 2019-08-26，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市文明行为促进条例»

/- 原文
第十九条　鼓励支持无偿献血和自愿捐献造血干细胞、人体器官(组织)及遗体。
对无偿献血者及其配偶和直系亲属可以在临床用血方面，按照有关规定获得优先、优惠待遇。
-/

/- 第二款待遇对象和规则条件。无偿献血者及其配偶或直系亲属按有关规定可获得优先、优惠待遇 -/
inductive Article19Relationship where
  | unpaidDonor
  | spouseOfUnpaidDonor
  | directRelativeOfUnpaidDonor
  | other

def article19PreferentialEligibility (relationship : Article19Relationship) (applicableRulesMet : Bool) : Bool :=
  match relationship with
  | .unpaidDonor | .spouseOfUnpaidDonor | .directRelativeOfUnpaidDonor => applicableRulesMet
  | .other => false

theorem article19_unlisted_relationship_excluded (applicableRulesMet : Bool) :
    article19PreferentialEligibility .other applicableRulesMet = false := rfl

example : article19PreferentialEligibility .spouseOfUnpaidDonor true = true := rfl
example : article19PreferentialEligibility .directRelativeOfUnpaidDonor false = false := rfl

end LocalLaw.«青海省».«西宁市».«西宁市文明行为促进条例»
