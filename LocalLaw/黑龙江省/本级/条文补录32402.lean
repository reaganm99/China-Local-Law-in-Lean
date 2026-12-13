import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第三十九条（节选）　机关可以提出
条文主体的权限与职责类型
-/
inductive LocalMode_1f71c0aa5ab6_39 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_1f71c0aa5ab6_39 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_1f71c0aa5ab6_39 :=
  if scope && decide (role "机关" "提出" = some true) then some .permission else none
theorem rule_1f71c0aa5ab6_39 (s : Bool) (role : String → String → Option Bool) :
    classify_1f71c0aa5ab6_39 s role = some .permission ↔ s = true ∧ role "机关" "提出" = some true := by
  simp [classify_1f71c0aa5ab6_39]
example : classify_1f71c0aa5ab6_39 true (fun r act => some (r == "机关" && act == "提出")) = some .permission := by decide
example : classify_1f71c0aa5ab6_39 true (fun _ _ => some true) ≠ some .obligation := by decide
example : classify_1f71c0aa5ab6_39 false (fun _ _ => some true) = none := by decide
example : classify_1f71c0aa5ab6_39 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
