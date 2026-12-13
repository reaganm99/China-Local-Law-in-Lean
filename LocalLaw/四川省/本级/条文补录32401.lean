import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第二十条（节选）　公安机关应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_2734ba00ba2a_20 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_2734ba00ba2a_20 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_2734ba00ba2a_20 :=
  if scope && decide (role "公安机关" "按照" = some true) then some .obligation else none
theorem rule_2734ba00ba2a_20 (s : Bool) (role : String → String → Option Bool) :
    classify_2734ba00ba2a_20 s role = some .obligation ↔ s = true ∧ role "公安机关" "按照" = some true := by
  simp [classify_2734ba00ba2a_20]
example : classify_2734ba00ba2a_20 true (fun r act => some (r == "公安机关" && act == "按照")) = some .obligation := by decide
example : classify_2734ba00ba2a_20 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_2734ba00ba2a_20 false (fun _ _ => some true) = none := by decide
example : classify_2734ba00ba2a_20 true (fun _ _ => none) = none := by decide

/- 《四川省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c019699b7dc8
原文节选
第二十三条（节选）　管理单位应当予以
条文主体的义务与禁止类型
-/
inductive LocalMode_3aff882d0371_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_3aff882d0371_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_3aff882d0371_23 :=
  if scope && decide (role "管理单位" "予以" = some true) then some .obligation else none
theorem rule_3aff882d0371_23 (s : Bool) (role : String → String → Option Bool) :
    classify_3aff882d0371_23 s role = some .obligation ↔ s = true ∧ role "管理单位" "予以" = some true := by
  simp [classify_3aff882d0371_23]
example : classify_3aff882d0371_23 true (fun r act => some (r == "管理单位" && act == "予以")) = some .obligation := by decide
example : classify_3aff882d0371_23 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_3aff882d0371_23 false (fun _ _ => some true) = none := by decide
example : classify_3aff882d0371_23 true (fun _ _ => none) = none := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第十八条（节选）　行业主管部门应当履行
条文主体的义务与禁止类型
-/
inductive LocalMode_32913db28e93_18 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_32913db28e93_18 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_32913db28e93_18 :=
  if scope && decide (role "行业主管部门" "履行" = some true) then some .obligation else none
theorem rule_32913db28e93_18 (s : Bool) (role : String → String → Option Bool) :
    classify_32913db28e93_18 s role = some .obligation ↔ s = true ∧ role "行业主管部门" "履行" = some true := by
  simp [classify_32913db28e93_18]
example : classify_32913db28e93_18 true (fun r act => some (r == "行业主管部门" && act == "履行")) = some .obligation := by decide
example : classify_32913db28e93_18 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_32913db28e93_18 false (fun _ _ => some true) = none := by decide
example : classify_32913db28e93_18 true (fun _ _ => none) = none := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第二十七条（节选）　学校应当开展
条文主体的义务与禁止类型
-/
inductive LocalMode_32913db28e93_27 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_32913db28e93_27 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_32913db28e93_27 :=
  if scope && decide (role "学校" "开展" = some true) then some .obligation else none
theorem rule_32913db28e93_27 (s : Bool) (role : String → String → Option Bool) :
    classify_32913db28e93_27 s role = some .obligation ↔ s = true ∧ role "学校" "开展" = some true := by
  simp [classify_32913db28e93_27]
example : classify_32913db28e93_27 true (fun r act => some (r == "学校" && act == "开展")) = some .obligation := by decide
example : classify_32913db28e93_27 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_32913db28e93_27 false (fun _ _ => some true) = none := by decide
example : classify_32913db28e93_27 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
