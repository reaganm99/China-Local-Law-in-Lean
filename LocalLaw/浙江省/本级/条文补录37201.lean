import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第九条（节选）　家庭承包的承包方是本集体经济组织的农户。
家庭承包的农户身份
-/
-- 只核对家庭承包中农户的成员组织与发包集体一致。
def contractHousehold_368ae3638870_9 (familyContract farmHousehold : Bool) (membership grantingCollective : Nat) : Bool :=
  familyContract && farmHousehold && membership == grantingCollective
theorem rule_368ae3638870_9 : contractHousehold_368ae3638870_9 true true 1 1 = true ∧ contractHousehold_368ae3638870_9 true true 1 2 = false := by decide
example : contractHousehold_368ae3638870_9 true true 1 1 = true := by decide
example : contractHousehold_368ae3638870_9 true true 1 2 = false := by decide
example : contractHousehold_368ae3638870_9 true false 1 1 = false := by decide

end LocalLaw.Supplement
