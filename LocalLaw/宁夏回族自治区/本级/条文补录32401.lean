import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第十七条（节选）　有关单位负责维护
条文主体的权限与职责类型
-/
inductive LocalMode_9d7d8f4f1e0e_17 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_9d7d8f4f1e0e_17 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_9d7d8f4f1e0e_17 :=
  if scope && decide (role "有关单位" "维护" = some true) then some .assignedDuty else none
theorem rule_9d7d8f4f1e0e_17 (s : Bool) (role : String → String → Option Bool) :
    classify_9d7d8f4f1e0e_17 s role = some .assignedDuty ↔ s = true ∧ role "有关单位" "维护" = some true := by
  simp [classify_9d7d8f4f1e0e_17]
example : classify_9d7d8f4f1e0e_17 true (fun r act => some (r == "有关单位" && act == "维护")) = some .assignedDuty := by decide
example : classify_9d7d8f4f1e0e_17 true (fun _ _ => some true) ≠ some .prohibition := by decide
example : classify_9d7d8f4f1e0e_17 false (fun _ _ => some true) = none := by decide
example : classify_9d7d8f4f1e0e_17 true (fun _ _ => none) = none := by decide

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第八条（节选）　村民委员会可以根据
条文主体的权限与职责类型
-/
inductive LocalMode_9726ff218fbc_8 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_9726ff218fbc_8 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_9726ff218fbc_8 :=
  if scope && decide (role "村民委员会" "根据" = some true) then some .permission else none
theorem rule_9726ff218fbc_8 (s : Bool) (role : String → String → Option Bool) :
    classify_9726ff218fbc_8 s role = some .permission ↔ s = true ∧ role "村民委员会" "根据" = some true := by
  simp [classify_9726ff218fbc_8]
example : classify_9726ff218fbc_8 true (fun r act => some (r == "村民委员会" && act == "根据")) = some .permission := by decide
example : classify_9726ff218fbc_8 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_9726ff218fbc_8 false (fun _ _ => some true) = none := by decide
example : classify_9726ff218fbc_8 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
