import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第四十七条（节选）　经营者违反本条例第二十九条（三）项规定，销售、转移、隐匿、销毁与不正当竞争行为有关的财物的，监督检查部门可根据情节处以被销售、转移、隐匿、销毁财物的价款的一倍至三倍的罚款。
不正当竞争有关财物的可处罚款
-/
-- 不正当竞争有关财物的可处罚款。违反所引条款并实施四种处置之一，按对应财物价款同单位计算，是否罚款另定。
def assetsPenalty_3d6bc906a97c_47 (priorViolation disposedOfRelatedProperty : Bool) (price fine : Nat) : Bool :=
  priorViolation && disposedOfRelatedProperty && decide (price ≤ fine) && decide (fine ≤ 3 * price)
theorem rule_3d6bc906a97c_47 : assetsPenalty_3d6bc906a97c_47 true true 10 10 = true ∧ assetsPenalty_3d6bc906a97c_47 true true 10 9 = false := by decide
example : assetsPenalty_3d6bc906a97c_47 true true 10 10 = true := by decide
example : assetsPenalty_3d6bc906a97c_47 true true 10 30 = true := by decide
example : assetsPenalty_3d6bc906a97c_47 true true 10 9 = false := by decide
example : assetsPenalty_3d6bc906a97c_47 true true 10 31 = false := by decide
example : assetsPenalty_3d6bc906a97c_47 false true 10 10 = false := by decide

end LocalLaw.Supplement
