import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第九条（节选）　乡（镇）人民政府负责组织
条文主体的权限与职责类型
-/
inductive LocalMode_0c077ca88687_9 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0c077ca88687_9 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0c077ca88687_9 :=
  if scope && decide (role "乡（镇）人民政府" "组织" = some true) then some .assignedDuty else none
theorem rule_0c077ca88687_9 (s : Bool) (role : String → String → Option Bool) :
    classify_0c077ca88687_9 s role = some .assignedDuty ↔ s = true ∧ role "乡（镇）人民政府" "组织" = some true := by
  simp [classify_0c077ca88687_9]
example : classify_0c077ca88687_9 true (fun r act => some (r == "乡（镇）人民政府" && act == "组织")) = some .assignedDuty := by decide
example : classify_0c077ca88687_9 true (fun _ _ => some true) ≠ some .prohibition := by decide
example : classify_0c077ca88687_9 false (fun _ _ => some true) = none := by decide
example : classify_0c077ca88687_9 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
