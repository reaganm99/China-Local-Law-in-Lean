import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第十七条（节选）　学校应当结合
条文主体的义务与禁止类型
-/
inductive LocalMode_0c077ca88687_17 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_0c077ca88687_17 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_0c077ca88687_17 :=
  if scope && decide (role "学校" "结合" = some true) then some .obligation else none
theorem rule_0c077ca88687_17 (s : Bool) (role : String → String → Option Bool) :
    classify_0c077ca88687_17 s role = some .obligation ↔ s = true ∧ role "学校" "结合" = some true := by
  simp [classify_0c077ca88687_17]
example : classify_0c077ca88687_17 true (fun r act => some (r == "学校" && act == "结合")) = some .obligation := by decide
example : classify_0c077ca88687_17 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_0c077ca88687_17 false (fun _ _ => some true) = none := by decide
example : classify_0c077ca88687_17 true (fun _ _ => none) = none := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第五条（节选）　县级以上人民政府应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_4bcab60e3e1d_5 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_4bcab60e3e1d_5 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_4bcab60e3e1d_5 :=
  if scope && decide (role "县级以上人民政府" "加强" = some true) then some .obligation else none
theorem rule_4bcab60e3e1d_5 (s : Bool) (role : String → String → Option Bool) :
    classify_4bcab60e3e1d_5 s role = some .obligation ↔ s = true ∧ role "县级以上人民政府" "加强" = some true := by
  simp [classify_4bcab60e3e1d_5]
example : classify_4bcab60e3e1d_5 true (fun r act => some (r == "县级以上人民政府" && act == "加强")) = some .obligation := by decide
example : classify_4bcab60e3e1d_5 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_4bcab60e3e1d_5 false (fun _ _ => some true) = none := by decide
example : classify_4bcab60e3e1d_5 true (fun _ _ => none) = none := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第八条（节选）　各级人民政府应当加强
条文主体的义务与禁止类型
-/
inductive LocalMode_4bcab60e3e1d_8 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_4bcab60e3e1d_8 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_4bcab60e3e1d_8 :=
  if scope && decide (role "各级人民政府" "加强" = some true) then some .obligation else none
theorem rule_4bcab60e3e1d_8 (s : Bool) (role : String → String → Option Bool) :
    classify_4bcab60e3e1d_8 s role = some .obligation ↔ s = true ∧ role "各级人民政府" "加强" = some true := by
  simp [classify_4bcab60e3e1d_8]
example : classify_4bcab60e3e1d_8 true (fun r act => some (r == "各级人民政府" && act == "加强")) = some .obligation := by decide
example : classify_4bcab60e3e1d_8 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_4bcab60e3e1d_8 false (fun _ _ => some true) = none := by decide
example : classify_4bcab60e3e1d_8 true (fun _ _ => none) = none := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第二十一条（节选）　主管部门应当建立健全
条文主体的义务与禁止类型
-/
inductive LocalMode_4bcab60e3e1d_21 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_4bcab60e3e1d_21 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_4bcab60e3e1d_21 :=
  if scope && decide (role "主管部门" "建立健全" = some true) then some .obligation else none
theorem rule_4bcab60e3e1d_21 (s : Bool) (role : String → String → Option Bool) :
    classify_4bcab60e3e1d_21 s role = some .obligation ↔ s = true ∧ role "主管部门" "建立健全" = some true := by
  simp [classify_4bcab60e3e1d_21]
example : classify_4bcab60e3e1d_21 true (fun r act => some (r == "主管部门" && act == "建立健全")) = some .obligation := by decide
example : classify_4bcab60e3e1d_21 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_4bcab60e3e1d_21 false (fun _ _ => some true) = none := by decide
example : classify_4bcab60e3e1d_21 true (fun _ _ => none) = none := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第五条（节选）　人民政府应当安排
条文主体的义务与禁止类型
-/
inductive LocalMode_76852e1327f0_5 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_76852e1327f0_5 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_76852e1327f0_5 :=
  if scope && decide (role "人民政府" "安排" = some true) then some .obligation else none
theorem rule_76852e1327f0_5 (s : Bool) (role : String → String → Option Bool) :
    classify_76852e1327f0_5 s role = some .obligation ↔ s = true ∧ role "人民政府" "安排" = some true := by
  simp [classify_76852e1327f0_5]
example : classify_76852e1327f0_5 true (fun r act => some (r == "人民政府" && act == "安排")) = some .obligation := by decide
example : classify_76852e1327f0_5 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_76852e1327f0_5 false (fun _ _ => some true) = none := by decide
example : classify_76852e1327f0_5 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
