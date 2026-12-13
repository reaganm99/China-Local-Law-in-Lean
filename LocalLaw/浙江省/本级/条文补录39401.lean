import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第四十四条（节选）　在本省管辖海域内持续使用特定海域不足三个月，可能对国防安全、海上交通安全和其他用海活动造成重大影响的排他性用海活动，参照本条例有关规定办理临时海域使用证。
临时海域使用证适用范围
-/
-- 临时海域使用证适用范围。仅核对管辖地域内持续使用的整月时长及排他性，可能产生原条所列重大影响作为外部事实。
def temporaryUse_9f30a973ea2c_44 (provincialWaters exclusiveActivity majorImpactPossible : Bool) (months : Nat) : Bool :=
  provincialWaters && exclusiveActivity && majorImpactPossible && decide (months < 3)
theorem rule_9f30a973ea2c_44 : temporaryUse_9f30a973ea2c_44 true true true 2 = true ∧ temporaryUse_9f30a973ea2c_44 true true true 3 = false := by decide
example : temporaryUse_9f30a973ea2c_44 true true true 2 = true := by decide
example : temporaryUse_9f30a973ea2c_44 true true true 3 = false := by decide
example : temporaryUse_9f30a973ea2c_44 false true true 2 = false := by decide
example : temporaryUse_9f30a973ea2c_44 true false true 1 = false := by decide
example : temporaryUse_9f30a973ea2c_44 true true false 2 = false := by decide

end LocalLaw.Supplement
