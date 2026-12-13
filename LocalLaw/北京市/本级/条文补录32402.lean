import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第八十二条（节选）　监管部门可以依照
条文主体的权限与职责类型
-/
inductive LocalMode_e9ae54ac125c_82 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e9ae54ac125c_82 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e9ae54ac125c_82 :=
  if scope && decide (role "监管部门" "依照" = some true) then some .permission else none
theorem rule_e9ae54ac125c_82 (s : Bool) (role : String → String → Option Bool) :
    classify_e9ae54ac125c_82 s role = some .permission ↔ s = true ∧ role "监管部门" "依照" = some true := by
  simp [classify_e9ae54ac125c_82]
example : classify_e9ae54ac125c_82 true (fun r act => some (r == "监管部门" && act == "依照")) = some .permission := by decide
example : classify_e9ae54ac125c_82 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_e9ae54ac125c_82 false (fun _ _ => some true) = none := by decide
example : classify_e9ae54ac125c_82 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
