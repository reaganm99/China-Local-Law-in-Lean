import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文节选
第十五条（节选）　执法部门可以依法
条文主体的权限与职责类型
-/
inductive LocalMode_c5e39e511937_15 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_c5e39e511937_15 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_c5e39e511937_15 :=
  if scope && decide (role "执法部门" "依法" = some true) then some .permission else none
theorem rule_c5e39e511937_15 (s : Bool) (role : String → String → Option Bool) :
    classify_c5e39e511937_15 s role = some .permission ↔ s = true ∧ role "执法部门" "依法" = some true := by
  simp [classify_c5e39e511937_15]
example : classify_c5e39e511937_15 true (fun r act => some (r == "执法部门" && act == "依法")) = some .permission := by decide
example : classify_c5e39e511937_15 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_c5e39e511937_15 false (fun _ _ => some true) = none := by decide
example : classify_c5e39e511937_15 true (fun _ _ => none) = none := by decide

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第八条（节选）　机关负责协调
条文主体的权限与职责类型
-/
inductive LocalMode_f85d4123949c_8 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_f85d4123949c_8 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_f85d4123949c_8 :=
  if scope && decide (role "机关" "协调" = some true) then some .assignedDuty else none
theorem rule_f85d4123949c_8 (s : Bool) (role : String → String → Option Bool) :
    classify_f85d4123949c_8 s role = some .assignedDuty ↔ s = true ∧ role "机关" "协调" = some true := by
  simp [classify_f85d4123949c_8]
example : classify_f85d4123949c_8 true (fun r act => some (r == "机关" && act == "协调")) = some .assignedDuty := by decide
example : classify_f85d4123949c_8 true (fun _ _ => some true) ≠ some .prohibition := by decide
example : classify_f85d4123949c_8 false (fun _ _ => some true) = none := by decide
example : classify_f85d4123949c_8 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
