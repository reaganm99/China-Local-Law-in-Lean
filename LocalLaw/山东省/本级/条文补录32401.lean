import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第七条（节选）　职工可以按照
条文主体的权限与职责类型
-/
inductive LocalMode_fab5dfd5c1aa_7 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fab5dfd5c1aa_7 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fab5dfd5c1aa_7 :=
  if scope && decide (role "职工" "按照" = some true) then some .permission else none
theorem rule_fab5dfd5c1aa_7 (s : Bool) (role : String → String → Option Bool) :
    classify_fab5dfd5c1aa_7 s role = some .permission ↔ s = true ∧ role "职工" "按照" = some true := by
  simp [classify_fab5dfd5c1aa_7]
example : classify_fab5dfd5c1aa_7 true (fun r act => some (r == "职工" && act == "按照")) = some .permission := by decide
example : classify_fab5dfd5c1aa_7 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_fab5dfd5c1aa_7 false (fun _ _ => some true) = none := by decide
example : classify_fab5dfd5c1aa_7 true (fun _ _ => none) = none := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第十四条（节选）　有关部门负责组织
条文主体的权限与职责类型
-/
inductive LocalMode_ff7f1656ee46_14 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_ff7f1656ee46_14 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_ff7f1656ee46_14 :=
  if scope && decide (role "有关部门" "组织" = some true) then some .assignedDuty else none
theorem rule_ff7f1656ee46_14 (s : Bool) (role : String → String → Option Bool) :
    classify_ff7f1656ee46_14 s role = some .assignedDuty ↔ s = true ∧ role "有关部门" "组织" = some true := by
  simp [classify_ff7f1656ee46_14]
example : classify_ff7f1656ee46_14 true (fun r act => some (r == "有关部门" && act == "组织")) = some .assignedDuty := by decide
example : classify_ff7f1656ee46_14 true (fun _ _ => some true) ≠ some .prohibition := by decide
example : classify_ff7f1656ee46_14 false (fun _ _ => some true) = none := by decide
example : classify_ff7f1656ee46_14 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
