import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第二十三条（节选）　街道办事处应当配合
条文主体的义务与禁止类型
-/
inductive LocalMode_84d00649208b_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_84d00649208b_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_84d00649208b_23 :=
  if scope && decide (role "街道办事处" "配合" = some true) then some .obligation else none
theorem rule_84d00649208b_23 (s : Bool) (role : String → String → Option Bool) :
    classify_84d00649208b_23 s role = some .obligation ↔ s = true ∧ role "街道办事处" "配合" = some true := by
  simp [classify_84d00649208b_23]
example : classify_84d00649208b_23 true (fun r act => some (r == "街道办事处" && act == "配合")) = some .obligation := by decide
example : classify_84d00649208b_23 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_84d00649208b_23 false (fun _ _ => some true) = none := by decide
example : classify_84d00649208b_23 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
