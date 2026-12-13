import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第十二条（节选）　建设单位应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_2b54dc849111_12 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_2b54dc849111_12 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_2b54dc849111_12 :=
  if scope && decide (role "建设单位" "按照" = some true) then some .obligation else none
theorem rule_2b54dc849111_12 (s : Bool) (role : String → String → Option Bool) :
    classify_2b54dc849111_12 s role = some .obligation ↔ s = true ∧ role "建设单位" "按照" = some true := by
  simp [classify_2b54dc849111_12]
example : classify_2b54dc849111_12 true (fun r act => some (r == "建设单位" && act == "按照")) = some .obligation := by decide
example : classify_2b54dc849111_12 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_2b54dc849111_12 false (fun _ _ => some true) = none := by decide
example : classify_2b54dc849111_12 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
