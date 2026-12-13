import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第二十三条（节选）　机关应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_12c85ed2d521_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_12c85ed2d521_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_12c85ed2d521_23 :=
  if scope && decide (role "机关" "根据" = some true) then some .obligation else none
theorem rule_12c85ed2d521_23 (s : Bool) (role : String → String → Option Bool) :
    classify_12c85ed2d521_23 s role = some .obligation ↔ s = true ∧ role "机关" "根据" = some true := by
  simp [classify_12c85ed2d521_23]
example : classify_12c85ed2d521_23 true (fun r act => some (r == "机关" && act == "根据")) = some .obligation := by decide
example : classify_12c85ed2d521_23 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_12c85ed2d521_23 false (fun _ _ => some true) = none := by decide
example : classify_12c85ed2d521_23 true (fun _ _ => none) = none := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第十六条（节选）　运营单位应当遵守
条文主体的义务与禁止类型
-/
inductive LocalMode_ebdd3694c9a4_16 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_ebdd3694c9a4_16 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_ebdd3694c9a4_16 :=
  if scope && decide (role "运营单位" "遵守" = some true) then some .obligation else none
theorem rule_ebdd3694c9a4_16 (s : Bool) (role : String → String → Option Bool) :
    classify_ebdd3694c9a4_16 s role = some .obligation ↔ s = true ∧ role "运营单位" "遵守" = some true := by
  simp [classify_ebdd3694c9a4_16]
example : classify_ebdd3694c9a4_16 true (fun r act => some (r == "运营单位" && act == "遵守")) = some .obligation := by decide
example : classify_ebdd3694c9a4_16 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_ebdd3694c9a4_16 false (fun _ _ => some true) = none := by decide
example : classify_ebdd3694c9a4_16 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
