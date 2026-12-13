import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第六条（节选）　有关部门应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_1f71c0aa5ab6_6 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_1f71c0aa5ab6_6 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_1f71c0aa5ab6_6 :=
  if scope && decide (role "有关部门" "按照" = some true) then some .obligation else none
theorem rule_1f71c0aa5ab6_6 (s : Bool) (role : String → String → Option Bool) :
    classify_1f71c0aa5ab6_6 s role = some .obligation ↔ s = true ∧ role "有关部门" "按照" = some true := by
  simp [classify_1f71c0aa5ab6_6]
example : classify_1f71c0aa5ab6_6 true (fun r act => some (r == "有关部门" && act == "按照")) = some .obligation := by decide
example : classify_1f71c0aa5ab6_6 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_1f71c0aa5ab6_6 false (fun _ _ => some true) = none := by decide
example : classify_1f71c0aa5ab6_6 true (fun _ _ => none) = none := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第十条（节选）　工作人员应当采取
条文主体的义务与禁止类型
-/
inductive LocalMode_ba49bb382bdf_10 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_ba49bb382bdf_10 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_ba49bb382bdf_10 :=
  if scope && decide (role "工作人员" "采取" = some true) then some .obligation else none
theorem rule_ba49bb382bdf_10 (s : Bool) (role : String → String → Option Bool) :
    classify_ba49bb382bdf_10 s role = some .obligation ↔ s = true ∧ role "工作人员" "采取" = some true := by
  simp [classify_ba49bb382bdf_10]
example : classify_ba49bb382bdf_10 true (fun r act => some (r == "工作人员" && act == "采取")) = some .obligation := by decide
example : classify_ba49bb382bdf_10 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_ba49bb382bdf_10 false (fun _ _ => some true) = none := by decide
example : classify_ba49bb382bdf_10 true (fun _ _ => none) = none := by decide

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第十七条（节选）　个人应当事先
条文主体的义务与禁止类型
-/
inductive LocalMode_05babb19b552_17 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_05babb19b552_17 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_05babb19b552_17 :=
  if scope && decide (role "个人" "事先" = some true) then some .obligation else none
theorem rule_05babb19b552_17 (s : Bool) (role : String → String → Option Bool) :
    classify_05babb19b552_17 s role = some .obligation ↔ s = true ∧ role "个人" "事先" = some true := by
  simp [classify_05babb19b552_17]
example : classify_05babb19b552_17 true (fun r act => some (r == "个人" && act == "事先")) = some .obligation := by decide
example : classify_05babb19b552_17 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_05babb19b552_17 false (fun _ _ => some true) = none := by decide
example : classify_05babb19b552_17 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
