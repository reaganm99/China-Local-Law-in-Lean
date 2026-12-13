import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第二十二条（节选）　建设单位应当根据
条文主体的义务与禁止类型
-/
inductive LocalMode_172e9ad8f38b_22 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_172e9ad8f38b_22 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_172e9ad8f38b_22 :=
  if scope && decide (role "建设单位" "根据" = some true) then some .obligation else none
theorem rule_172e9ad8f38b_22 (s : Bool) (role : String → String → Option Bool) :
    classify_172e9ad8f38b_22 s role = some .obligation ↔ s = true ∧ role "建设单位" "根据" = some true := by
  simp [classify_172e9ad8f38b_22]
example : classify_172e9ad8f38b_22 true (fun r act => some (r == "建设单位" && act == "根据")) = some .obligation := by decide
example : classify_172e9ad8f38b_22 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_172e9ad8f38b_22 false (fun _ _ => some true) = none := by decide
example : classify_172e9ad8f38b_22 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
