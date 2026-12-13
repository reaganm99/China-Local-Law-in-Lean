import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第十七条（节选）　学校应当组织
条文主体的义务与禁止类型
-/
inductive LocalMode_d7341324dec9_17 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_d7341324dec9_17 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_d7341324dec9_17 :=
  if scope && decide (role "学校" "组织" = some true) then some .obligation else none
theorem rule_d7341324dec9_17 (s : Bool) (role : String → String → Option Bool) :
    classify_d7341324dec9_17 s role = some .obligation ↔ s = true ∧ role "学校" "组织" = some true := by
  simp [classify_d7341324dec9_17]
example : classify_d7341324dec9_17 true (fun r act => some (r == "学校" && act == "组织")) = some .obligation := by decide
example : classify_d7341324dec9_17 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_d7341324dec9_17 false (fun _ _ => some true) = none := by decide
example : classify_d7341324dec9_17 true (fun _ _ => none) = none := by decide

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文节选
第四条（节选）　公安机关应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_78b7ebe0ec96_4 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_78b7ebe0ec96_4 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_78b7ebe0ec96_4 :=
  if scope && decide (role "公安机关" "依法" = some true) then some .obligation else none
theorem rule_78b7ebe0ec96_4 (s : Bool) (role : String → String → Option Bool) :
    classify_78b7ebe0ec96_4 s role = some .obligation ↔ s = true ∧ role "公安机关" "依法" = some true := by
  simp [classify_78b7ebe0ec96_4]
example : classify_78b7ebe0ec96_4 true (fun r act => some (r == "公安机关" && act == "依法")) = some .obligation := by decide
example : classify_78b7ebe0ec96_4 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_78b7ebe0ec96_4 false (fun _ _ => some true) = none := by decide
example : classify_78b7ebe0ec96_4 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
