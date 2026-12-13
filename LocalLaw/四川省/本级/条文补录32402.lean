import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第三十二条（节选）　机关可以给予
条文主体的权限与职责类型
-/
inductive LocalMode_32913db28e93_32 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_32913db28e93_32 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_32913db28e93_32 :=
  if scope && decide (role "机关" "给予" = some true) then some .permission else none
theorem rule_32913db28e93_32 (s : Bool) (role : String → String → Option Bool) :
    classify_32913db28e93_32 s role = some .permission ↔ s = true ∧ role "机关" "给予" = some true := by
  simp [classify_32913db28e93_32]
example : classify_32913db28e93_32 true (fun r act => some (r == "机关" && act == "给予")) = some .permission := by decide
example : classify_32913db28e93_32 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_32913db28e93_32 false (fun _ _ => some true) = none := by decide
example : classify_32913db28e93_32 true (fun _ _ => none) = none := by decide

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第三十五条（节选）　运输企业有权拒绝
条文主体的权限与职责类型
-/
inductive LocalMode_48c372b2187b_35 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_48c372b2187b_35 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_48c372b2187b_35 :=
  if scope && decide (role "运输企业" "拒绝" = some true) then some .permission else none
theorem rule_48c372b2187b_35 (s : Bool) (role : String → String → Option Bool) :
    classify_48c372b2187b_35 s role = some .permission ↔ s = true ∧ role "运输企业" "拒绝" = some true := by
  simp [classify_48c372b2187b_35]
example : classify_48c372b2187b_35 true (fun r act => some (r == "运输企业" && act == "拒绝")) = some .permission := by decide
example : classify_48c372b2187b_35 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_48c372b2187b_35 false (fun _ _ => some true) = none := by decide
example : classify_48c372b2187b_35 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
