import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第二十一条（节选）　机关负责组织实施
条文主体的权限与职责类型
-/
inductive LocalMode_c3ed34ecc74f_21 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_c3ed34ecc74f_21 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_c3ed34ecc74f_21 :=
  if scope && decide (role "机关" "组织实施" = some true) then some .assignedDuty else none
theorem rule_c3ed34ecc74f_21 (s : Bool) (role : String → String → Option Bool) :
    classify_c3ed34ecc74f_21 s role = some .assignedDuty ↔ s = true ∧ role "机关" "组织实施" = some true := by
  simp [classify_c3ed34ecc74f_21]
example : classify_c3ed34ecc74f_21 true (fun r act => some (r == "机关" && act == "组织实施")) = some .assignedDuty := by decide
example : classify_c3ed34ecc74f_21 true (fun _ _ => some true) ≠ some .prohibition := by decide
example : classify_c3ed34ecc74f_21 false (fun _ _ => some true) = none := by decide
example : classify_c3ed34ecc74f_21 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
