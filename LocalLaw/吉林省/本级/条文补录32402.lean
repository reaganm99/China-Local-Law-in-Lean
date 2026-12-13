import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第十四条（节选）　主管部门负责维护
条文主体的权限与职责类型
-/
inductive LocalMode_1ad0fbf75278_14 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_1ad0fbf75278_14 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_1ad0fbf75278_14 :=
  if scope && decide (role "主管部门" "维护" = some true) then some .assignedDuty else none
theorem rule_1ad0fbf75278_14 (s : Bool) (role : String → String → Option Bool) :
    classify_1ad0fbf75278_14 s role = some .assignedDuty ↔ s = true ∧ role "主管部门" "维护" = some true := by
  simp [classify_1ad0fbf75278_14]
example : classify_1ad0fbf75278_14 true (fun r act => some (r == "主管部门" && act == "维护")) = some .assignedDuty := by decide
example : classify_1ad0fbf75278_14 true (fun _ _ => some true) ≠ some .prohibition := by decide
example : classify_1ad0fbf75278_14 false (fun _ _ => some true) = none := by decide
example : classify_1ad0fbf75278_14 true (fun _ _ => none) = none := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第二十三条（节选）　其所在单位负责维护
条文主体的权限与职责类型
-/
inductive LocalMode_1ad0fbf75278_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_1ad0fbf75278_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_1ad0fbf75278_23 :=
  if scope && decide (role "其所在单位" "维护" = some true) then some .assignedDuty else none
theorem rule_1ad0fbf75278_23 (s : Bool) (role : String → String → Option Bool) :
    classify_1ad0fbf75278_23 s role = some .assignedDuty ↔ s = true ∧ role "其所在单位" "维护" = some true := by
  simp [classify_1ad0fbf75278_23]
example : classify_1ad0fbf75278_23 true (fun r act => some (r == "其所在单位" && act == "维护")) = some .assignedDuty := by decide
example : classify_1ad0fbf75278_23 true (fun _ _ => some true) ≠ some .prohibition := by decide
example : classify_1ad0fbf75278_23 false (fun _ _ => some true) = none := by decide
example : classify_1ad0fbf75278_23 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
