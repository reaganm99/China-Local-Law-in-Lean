import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文节选
第十九条（节选）　主管部门应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_a51a2802384c_19 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_a51a2802384c_19 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_a51a2802384c_19 :=
  if scope && decide (role "主管部门" "加强" = some true) then some .obligation else none
theorem rule_a51a2802384c_19 (s : Bool) (role : String → String → Option Bool) :
    classify_a51a2802384c_19 s role = some .obligation ↔ s = true ∧ role "主管部门" "加强" = some true := by
  simp [classify_a51a2802384c_19]
example : classify_a51a2802384c_19 true (fun r act => some (r == "主管部门" && act == "加强")) = some .obligation := by decide
example : classify_a51a2802384c_19 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_a51a2802384c_19 false (fun _ _ => some true) = none := by decide
example : classify_a51a2802384c_19 true (fun _ _ => none) = none := by decide

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第十六条（节选）　经营者应当负责
条文主体的义务与禁止类型
-/
inductive LocalMode_f748abf5ed92_16 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_f748abf5ed92_16 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_f748abf5ed92_16 :=
  if scope && decide (role "经营者" "负责" = some true) then some .obligation else none
theorem rule_f748abf5ed92_16 (s : Bool) (role : String → String → Option Bool) :
    classify_f748abf5ed92_16 s role = some .obligation ↔ s = true ∧ role "经营者" "负责" = some true := by
  simp [classify_f748abf5ed92_16]
example : classify_f748abf5ed92_16 true (fun r act => some (r == "经营者" && act == "负责")) = some .obligation := by decide
example : classify_f748abf5ed92_16 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_f748abf5ed92_16 false (fun _ _ => some true) = none := by decide
example : classify_f748abf5ed92_16 true (fun _ _ => none) = none := by decide

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第二十条（节选）　教育机构应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_467d15cffff0_20 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_467d15cffff0_20 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_467d15cffff0_20 :=
  if scope && decide (role "教育机构" "加强" = some true) then some .obligation else none
theorem rule_467d15cffff0_20 (s : Bool) (role : String → String → Option Bool) :
    classify_467d15cffff0_20 s role = some .obligation ↔ s = true ∧ role "教育机构" "加强" = some true := by
  simp [classify_467d15cffff0_20]
example : classify_467d15cffff0_20 true (fun r act => some (r == "教育机构" && act == "加强")) = some .obligation := by decide
example : classify_467d15cffff0_20 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_467d15cffff0_20 false (fun _ _ => some true) = none := by decide
example : classify_467d15cffff0_20 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
