import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第十一条（节选）　医疗卫生机构应当做好
条文主体的义务与禁止类型
-/
inductive LocalMode_d6e6436cdffa_11 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_d6e6436cdffa_11 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_d6e6436cdffa_11 :=
  if scope && decide (role "医疗卫生机构" "做好" = some true) then some .obligation else none
theorem rule_d6e6436cdffa_11 (s : Bool) (role : String → String → Option Bool) :
    classify_d6e6436cdffa_11 s role = some .obligation ↔ s = true ∧ role "医疗卫生机构" "做好" = some true := by
  simp [classify_d6e6436cdffa_11]
example : classify_d6e6436cdffa_11 true (fun r act => some (r == "医疗卫生机构" && act == "做好")) = some .obligation := by decide
example : classify_d6e6436cdffa_11 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_d6e6436cdffa_11 false (fun _ _ => some true) = none := by decide
example : classify_d6e6436cdffa_11 true (fun _ _ => none) = none := by decide

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第十八条（节选）　有关部门应当共同
条文主体的义务与禁止类型
-/
inductive LocalMode_655ed2704514_18 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_655ed2704514_18 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_655ed2704514_18 :=
  if scope && decide (role "有关部门" "共同" = some true) then some .obligation else none
theorem rule_655ed2704514_18 (s : Bool) (role : String → String → Option Bool) :
    classify_655ed2704514_18 s role = some .obligation ↔ s = true ∧ role "有关部门" "共同" = some true := by
  simp [classify_655ed2704514_18]
example : classify_655ed2704514_18 true (fun r act => some (r == "有关部门" && act == "共同")) = some .obligation := by decide
example : classify_655ed2704514_18 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_655ed2704514_18 false (fun _ _ => some true) = none := by decide
example : classify_655ed2704514_18 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
