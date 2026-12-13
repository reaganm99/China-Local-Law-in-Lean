import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第十一条（节选）　管理单位应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_09fa367ed826_11 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_09fa367ed826_11 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_09fa367ed826_11 :=
  if scope && decide (role "管理单位" "按照" = some true) then some .obligation else none
theorem rule_09fa367ed826_11 (s : Bool) (role : String → String → Option Bool) :
    classify_09fa367ed826_11 s role = some .obligation ↔ s = true ∧ role "管理单位" "按照" = some true := by
  simp [classify_09fa367ed826_11]
example : classify_09fa367ed826_11 true (fun r act => some (r == "管理单位" && act == "按照")) = some .obligation := by decide
example : classify_09fa367ed826_11 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_09fa367ed826_11 false (fun _ _ => some true) = none := by decide
example : classify_09fa367ed826_11 true (fun _ _ => none) = none := by decide

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第三十九条（节选）　有关部门应当提供
条文主体的义务与禁止类型
-/
inductive LocalMode_902dd3cdc014_39 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_902dd3cdc014_39 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_902dd3cdc014_39 :=
  if scope && decide (role "有关部门" "提供" = some true) then some .obligation else none
theorem rule_902dd3cdc014_39 (s : Bool) (role : String → String → Option Bool) :
    classify_902dd3cdc014_39 s role = some .obligation ↔ s = true ∧ role "有关部门" "提供" = some true := by
  simp [classify_902dd3cdc014_39]
example : classify_902dd3cdc014_39 true (fun r act => some (r == "有关部门" && act == "提供")) = some .obligation := by decide
example : classify_902dd3cdc014_39 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_902dd3cdc014_39 false (fun _ _ => some true) = none := by decide
example : classify_902dd3cdc014_39 true (fun _ _ => none) = none := by decide

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第四十一条（节选）　运营单位应当建立
条文主体的义务与禁止类型
-/
inductive LocalMode_25adf47f94ad_41 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_25adf47f94ad_41 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_25adf47f94ad_41 :=
  if scope && decide (role "运营单位" "建立" = some true) then some .obligation else none
theorem rule_25adf47f94ad_41 (s : Bool) (role : String → String → Option Bool) :
    classify_25adf47f94ad_41 s role = some .obligation ↔ s = true ∧ role "运营单位" "建立" = some true := by
  simp [classify_25adf47f94ad_41]
example : classify_25adf47f94ad_41 true (fun r act => some (r == "运营单位" && act == "建立")) = some .obligation := by decide
example : classify_25adf47f94ad_41 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_25adf47f94ad_41 false (fun _ _ => some true) = none := by decide
example : classify_25adf47f94ad_41 true (fun _ _ => none) = none := by decide

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第三十六条（节选）　学校应当建立健全
条文主体的义务与禁止类型
-/
inductive LocalMode_a9a199b748f7_36 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_a9a199b748f7_36 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_a9a199b748f7_36 :=
  if scope && decide (role "学校" "建立健全" = some true) then some .obligation else none
theorem rule_a9a199b748f7_36 (s : Bool) (role : String → String → Option Bool) :
    classify_a9a199b748f7_36 s role = some .obligation ↔ s = true ∧ role "学校" "建立健全" = some true := by
  simp [classify_a9a199b748f7_36]
example : classify_a9a199b748f7_36 true (fun r act => some (r == "学校" && act == "建立健全")) = some .obligation := by decide
example : classify_a9a199b748f7_36 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_a9a199b748f7_36 false (fun _ _ => some true) = none := by decide
example : classify_a9a199b748f7_36 true (fun _ _ => none) = none := by decide

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第五十三条（节选）　疾病预防控制机构应当给予
条文主体的义务与禁止类型
-/
inductive LocalMode_643007594580_53 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_643007594580_53 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_643007594580_53 :=
  if scope && decide (role "疾病预防控制机构" "给予" = some true) then some .obligation else none
theorem rule_643007594580_53 (s : Bool) (role : String → String → Option Bool) :
    classify_643007594580_53 s role = some .obligation ↔ s = true ∧ role "疾病预防控制机构" "给予" = some true := by
  simp [classify_643007594580_53]
example : classify_643007594580_53 true (fun r act => some (r == "疾病预防控制机构" && act == "给予")) = some .obligation := by decide
example : classify_643007594580_53 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_643007594580_53 false (fun _ _ => some true) = none := by decide
example : classify_643007594580_53 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
