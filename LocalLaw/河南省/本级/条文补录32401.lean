import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第二十九条（节选）　人民政府应当采取
条文主体的义务与禁止类型
-/
inductive LocalMode_8de74ae6bae2_29 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_8de74ae6bae2_29 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_8de74ae6bae2_29 :=
  if scope && decide (role "人民政府" "采取" = some true) then some .obligation else none
theorem rule_8de74ae6bae2_29 (s : Bool) (role : String → String → Option Bool) :
    classify_8de74ae6bae2_29 s role = some .obligation ↔ s = true ∧ role "人民政府" "采取" = some true := by
  simp [classify_8de74ae6bae2_29]
example : classify_8de74ae6bae2_29 true (fun r act => some (r == "人民政府" && act == "采取")) = some .obligation := by decide
example : classify_8de74ae6bae2_29 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_8de74ae6bae2_29 false (fun _ _ => some true) = none := by decide
example : classify_8de74ae6bae2_29 true (fun _ _ => none) = none := by decide

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第十二条（节选）　生产者应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_479d8f8e07ee_12 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_479d8f8e07ee_12 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_479d8f8e07ee_12 :=
  if scope && decide (role "生产者" "按照" = some true) then some .obligation else none
theorem rule_479d8f8e07ee_12 (s : Bool) (role : String → String → Option Bool) :
    classify_479d8f8e07ee_12 s role = some .obligation ↔ s = true ∧ role "生产者" "按照" = some true := by
  simp [classify_479d8f8e07ee_12]
example : classify_479d8f8e07ee_12 true (fun r act => some (r == "生产者" && act == "按照")) = some .obligation := by decide
example : classify_479d8f8e07ee_12 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_479d8f8e07ee_12 false (fun _ _ => some true) = none := by decide
example : classify_479d8f8e07ee_12 true (fun _ _ => none) = none := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第二十七条（节选）　有关主管部门应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_0534e4eb8b9b_27 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0534e4eb8b9b_27 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0534e4eb8b9b_27 :=
  if scope && decide (role "有关主管部门" "根据" = some true) then some .obligation else none
theorem rule_0534e4eb8b9b_27 (s : Bool) (role : String → String → Option Bool) :
    classify_0534e4eb8b9b_27 s role = some .obligation ↔ s = true ∧ role "有关主管部门" "根据" = some true := by
  simp [classify_0534e4eb8b9b_27]
example : classify_0534e4eb8b9b_27 true (fun r act => some (r == "有关主管部门" && act == "根据")) = some .obligation := by decide
example : classify_0534e4eb8b9b_27 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0534e4eb8b9b_27 false (fun _ _ => some true) = none := by decide
example : classify_0534e4eb8b9b_27 true (fun _ _ => none) = none := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第二十九条（节选）　有关部门应当采取
条文主体的义务与禁止类型
-/
inductive LocalMode_0534e4eb8b9b_29 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0534e4eb8b9b_29 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0534e4eb8b9b_29 :=
  if scope && decide (role "有关部门" "采取" = some true) then some .obligation else none
theorem rule_0534e4eb8b9b_29 (s : Bool) (role : String → String → Option Bool) :
    classify_0534e4eb8b9b_29 s role = some .obligation ↔ s = true ∧ role "有关部门" "采取" = some true := by
  simp [classify_0534e4eb8b9b_29]
example : classify_0534e4eb8b9b_29 true (fun r act => some (r == "有关部门" && act == "采取")) = some .obligation := by decide
example : classify_0534e4eb8b9b_29 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0534e4eb8b9b_29 false (fun _ _ => some true) = none := by decide
example : classify_0534e4eb8b9b_29 true (fun _ _ => none) = none := by decide

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第二十五条（节选）　主管部门应当给予
条文主体的义务与禁止类型
-/
inductive LocalMode_e509b97f3bfb_25 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e509b97f3bfb_25 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e509b97f3bfb_25 :=
  if scope && decide (role "主管部门" "给予" = some true) then some .obligation else none
theorem rule_e509b97f3bfb_25 (s : Bool) (role : String → String → Option Bool) :
    classify_e509b97f3bfb_25 s role = some .obligation ↔ s = true ∧ role "主管部门" "给予" = some true := by
  simp [classify_e509b97f3bfb_25]
example : classify_e509b97f3bfb_25 true (fun r act => some (r == "主管部门" && act == "给予")) = some .obligation := by decide
example : classify_e509b97f3bfb_25 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e509b97f3bfb_25 false (fun _ _ => some true) = none := by decide
example : classify_e509b97f3bfb_25 true (fun _ _ => none) = none := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第十八条（节选）　市人民政府应当推进
条文主体的义务与禁止类型
-/
inductive LocalMode_01a0511e2fc0_18 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_01a0511e2fc0_18 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_01a0511e2fc0_18 :=
  if scope && decide (role "市人民政府" "推进" = some true) then some .obligation else none
theorem rule_01a0511e2fc0_18 (s : Bool) (role : String → String → Option Bool) :
    classify_01a0511e2fc0_18 s role = some .obligation ↔ s = true ∧ role "市人民政府" "推进" = some true := by
  simp [classify_01a0511e2fc0_18]
example : classify_01a0511e2fc0_18 true (fun r act => some (r == "市人民政府" && act == "推进")) = some .obligation := by decide
example : classify_01a0511e2fc0_18 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_01a0511e2fc0_18 false (fun _ _ => some true) = none := by decide
example : classify_01a0511e2fc0_18 true (fun _ _ => none) = none := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第十九条（节选）　有关部门应当指导
条文主体的义务与禁止类型
-/
inductive LocalMode_01a0511e2fc0_19 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_01a0511e2fc0_19 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_01a0511e2fc0_19 :=
  if scope && decide (role "有关部门" "指导" = some true) then some .obligation else none
theorem rule_01a0511e2fc0_19 (s : Bool) (role : String → String → Option Bool) :
    classify_01a0511e2fc0_19 s role = some .obligation ↔ s = true ∧ role "有关部门" "指导" = some true := by
  simp [classify_01a0511e2fc0_19]
example : classify_01a0511e2fc0_19 true (fun r act => some (r == "有关部门" && act == "指导")) = some .obligation := by decide
example : classify_01a0511e2fc0_19 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_01a0511e2fc0_19 false (fun _ _ => some true) = none := by decide
example : classify_01a0511e2fc0_19 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
