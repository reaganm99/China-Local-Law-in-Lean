import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第四十四条（节选）　设计单位不得进行
条文主体的义务与禁止类型
-/
inductive LocalMode_c9ea1e6622f2_44 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_c9ea1e6622f2_44 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_c9ea1e6622f2_44 :=
  if scope && decide (role "设计单位" "进行" = some true) then some .prohibition else none
theorem rule_c9ea1e6622f2_44 (s : Bool) (role : String → String → Option Bool) :
    classify_c9ea1e6622f2_44 s role = some .prohibition ↔ s = true ∧ role "设计单位" "进行" = some true := by
  simp [classify_c9ea1e6622f2_44]
example : classify_c9ea1e6622f2_44 true (fun r act => some (r == "设计单位" && act == "进行")) = some .prohibition := by decide
example : classify_c9ea1e6622f2_44 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_c9ea1e6622f2_44 false (fun _ _ => some true) = none := by decide
example : classify_c9ea1e6622f2_44 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
