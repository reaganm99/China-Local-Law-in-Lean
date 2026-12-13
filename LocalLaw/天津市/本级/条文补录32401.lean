import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第二十三条（节选）　学校应当立即
条文主体的义务与禁止类型
-/
inductive LocalMode_3812ede41d41_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_3812ede41d41_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_3812ede41d41_23 :=
  if scope && decide (role "学校" "立即" = some true) then some .obligation else none
theorem rule_3812ede41d41_23 (s : Bool) (role : String → String → Option Bool) :
    classify_3812ede41d41_23 s role = some .obligation ↔ s = true ∧ role "学校" "立即" = some true := by
  simp [classify_3812ede41d41_23]
example : classify_3812ede41d41_23 true (fun r act => some (r == "学校" && act == "立即")) = some .obligation := by decide
example : classify_3812ede41d41_23 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_3812ede41d41_23 false (fun _ _ => some true) = none := by decide
example : classify_3812ede41d41_23 true (fun _ _ => none) = none := by decide

/- 《天津市实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
原文节选
第二十三条（节选）　机关应当按照规定
条文主体的义务与禁止类型
-/
inductive LocalMode_3a0d0d1d67c3_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_3a0d0d1d67c3_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_3a0d0d1d67c3_23 :=
  if scope && decide (role "机关" "按照规定" = some true) then some .obligation else none
theorem rule_3a0d0d1d67c3_23 (s : Bool) (role : String → String → Option Bool) :
    classify_3a0d0d1d67c3_23 s role = some .obligation ↔ s = true ∧ role "机关" "按照规定" = some true := by
  simp [classify_3a0d0d1d67c3_23]
example : classify_3a0d0d1d67c3_23 true (fun r act => some (r == "机关" && act == "按照规定")) = some .obligation := by decide
example : classify_3a0d0d1d67c3_23 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_3a0d0d1d67c3_23 false (fun _ _ => some true) = none := by decide
example : classify_3a0d0d1d67c3_23 true (fun _ _ => none) = none := by decide

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第五十条（节选）　个人应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_b60a6dd5fd31_50 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_b60a6dd5fd31_50 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_b60a6dd5fd31_50 :=
  if scope && decide (role "个人" "按照" = some true) then some .obligation else none
theorem rule_b60a6dd5fd31_50 (s : Bool) (role : String → String → Option Bool) :
    classify_b60a6dd5fd31_50 s role = some .obligation ↔ s = true ∧ role "个人" "按照" = some true := by
  simp [classify_b60a6dd5fd31_50]
example : classify_b60a6dd5fd31_50 true (fun r act => some (r == "个人" && act == "按照")) = some .obligation := by decide
example : classify_b60a6dd5fd31_50 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_b60a6dd5fd31_50 false (fun _ _ => some true) = none := by decide
example : classify_b60a6dd5fd31_50 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
