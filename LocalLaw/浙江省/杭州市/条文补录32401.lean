import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第三十九条（节选）　经营者应当按照规定
条文主体的义务与禁止类型
-/
inductive LocalMode_817154cf3755_39 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_817154cf3755_39 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_817154cf3755_39 :=
  if scope && decide (role "经营者" "按照规定" = some true) then some .obligation else none
theorem rule_817154cf3755_39 (s : Bool) (role : String → String → Option Bool) :
    classify_817154cf3755_39 s role = some .obligation ↔ s = true ∧ role "经营者" "按照规定" = some true := by
  simp [classify_817154cf3755_39]
example : classify_817154cf3755_39 true (fun r act => some (r == "经营者" && act == "按照规定")) = some .obligation := by decide
example : classify_817154cf3755_39 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_817154cf3755_39 false (fun _ _ => some true) = none := by decide
example : classify_817154cf3755_39 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
