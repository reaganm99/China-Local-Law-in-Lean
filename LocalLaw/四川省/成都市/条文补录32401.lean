import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第二十条（节选）　学校应当建立
条文主体的义务与禁止类型
-/
inductive LocalMode_999769ae7558_20 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_999769ae7558_20 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_999769ae7558_20 :=
  if scope && decide (role "学校" "建立" = some true) then some .obligation else none
theorem rule_999769ae7558_20 (s : Bool) (role : String → String → Option Bool) :
    classify_999769ae7558_20 s role = some .obligation ↔ s = true ∧ role "学校" "建立" = some true := by
  simp [classify_999769ae7558_20]
example : classify_999769ae7558_20 true (fun r act => some (r == "学校" && act == "建立")) = some .obligation := by decide
example : classify_999769ae7558_20 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_999769ae7558_20 false (fun _ _ => some true) = none := by decide
example : classify_999769ae7558_20 true (fun _ _ => none) = none := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第二十二条（节选）　人民法院应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_05f22fa19209_22 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_05f22fa19209_22 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_05f22fa19209_22 :=
  if scope && decide (role "人民法院" "依法" = some true) then some .obligation else none
theorem rule_05f22fa19209_22 (s : Bool) (role : String → String → Option Bool) :
    classify_05f22fa19209_22 s role = some .obligation ↔ s = true ∧ role "人民法院" "依法" = some true := by
  simp [classify_05f22fa19209_22]
example : classify_05f22fa19209_22 true (fun r act => some (r == "人民法院" && act == "依法")) = some .obligation := by decide
example : classify_05f22fa19209_22 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_05f22fa19209_22 false (fun _ _ => some true) = none := by decide
example : classify_05f22fa19209_22 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
