import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第四十六条（节选）　执法部门应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_3fa898fd068d_46 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_3fa898fd068d_46 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_3fa898fd068d_46 :=
  if scope && decide (role "执法部门" "按照" = some true) then some .obligation else none
theorem rule_3fa898fd068d_46 (s : Bool) (role : String → String → Option Bool) :
    classify_3fa898fd068d_46 s role = some .obligation ↔ s = true ∧ role "执法部门" "按照" = some true := by
  simp [classify_3fa898fd068d_46]
example : classify_3fa898fd068d_46 true (fun r act => some (r == "执法部门" && act == "按照")) = some .obligation := by decide
example : classify_3fa898fd068d_46 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_3fa898fd068d_46 false (fun _ _ => some true) = none := by decide
example : classify_3fa898fd068d_46 true (fun _ _ => none) = none := by decide

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第二十一条（节选）　行业主管部门应当协助
条文主体的义务与禁止类型
-/
inductive LocalMode_cf896130120c_21 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_cf896130120c_21 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_cf896130120c_21 :=
  if scope && decide (role "行业主管部门" "协助" = some true) then some .obligation else none
theorem rule_cf896130120c_21 (s : Bool) (role : String → String → Option Bool) :
    classify_cf896130120c_21 s role = some .obligation ↔ s = true ∧ role "行业主管部门" "协助" = some true := by
  simp [classify_cf896130120c_21]
example : classify_cf896130120c_21 true (fun r act => some (r == "行业主管部门" && act == "协助")) = some .obligation := by decide
example : classify_cf896130120c_21 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_cf896130120c_21 false (fun _ _ => some true) = none := by decide
example : classify_cf896130120c_21 true (fun _ _ => none) = none := by decide

/- 《河北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a
原文节选
第十五条（节选）　有关部门应当结合
条文主体的义务与禁止类型
-/
inductive LocalMode_a614a187900b_15 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_a614a187900b_15 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_a614a187900b_15 :=
  if scope && decide (role "有关部门" "结合" = some true) then some .obligation else none
theorem rule_a614a187900b_15 (s : Bool) (role : String → String → Option Bool) :
    classify_a614a187900b_15 s role = some .obligation ↔ s = true ∧ role "有关部门" "结合" = some true := by
  simp [classify_a614a187900b_15]
example : classify_a614a187900b_15 true (fun r act => some (r == "有关部门" && act == "结合")) = some .obligation := by decide
example : classify_a614a187900b_15 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_a614a187900b_15 false (fun _ _ => some true) = none := by decide
example : classify_a614a187900b_15 true (fun _ _ => none) = none := by decide

/- 《河北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a
原文节选
第十九条（节选）　学校应当结合
条文主体的义务与禁止类型
-/
inductive LocalMode_a614a187900b_19 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_a614a187900b_19 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_a614a187900b_19 :=
  if scope && decide (role "学校" "结合" = some true) then some .obligation else none
theorem rule_a614a187900b_19 (s : Bool) (role : String → String → Option Bool) :
    classify_a614a187900b_19 s role = some .obligation ↔ s = true ∧ role "学校" "结合" = some true := by
  simp [classify_a614a187900b_19]
example : classify_a614a187900b_19 true (fun r act => some (r == "学校" && act == "结合")) = some .obligation := by decide
example : classify_a614a187900b_19 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_a614a187900b_19 false (fun _ _ => some true) = none := by decide
example : classify_a614a187900b_19 true (fun _ _ => none) = none := by decide

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第四十条（节选）　学校应当健全
条文主体的义务与禁止类型
-/
inductive LocalMode_e731cc5329d4_40 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e731cc5329d4_40 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e731cc5329d4_40 :=
  if scope && decide (role "学校" "健全" = some true) then some .obligation else none
theorem rule_e731cc5329d4_40 (s : Bool) (role : String → String → Option Bool) :
    classify_e731cc5329d4_40 s role = some .obligation ↔ s = true ∧ role "学校" "健全" = some true := by
  simp [classify_e731cc5329d4_40]
example : classify_e731cc5329d4_40 true (fun r act => some (r == "学校" && act == "健全")) = some .obligation := by decide
example : classify_e731cc5329d4_40 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e731cc5329d4_40 false (fun _ _ => some true) = none := by decide
example : classify_e731cc5329d4_40 true (fun _ _ => none) = none := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第五十二条（节选）　公安机关应当支持
条文主体的义务与禁止类型
-/
inductive LocalMode_b321c6bf1871_52 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_b321c6bf1871_52 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_b321c6bf1871_52 :=
  if scope && decide (role "公安机关" "支持" = some true) then some .obligation else none
theorem rule_b321c6bf1871_52 (s : Bool) (role : String → String → Option Bool) :
    classify_b321c6bf1871_52 s role = some .obligation ↔ s = true ∧ role "公安机关" "支持" = some true := by
  simp [classify_b321c6bf1871_52]
example : classify_b321c6bf1871_52 true (fun r act => some (r == "公安机关" && act == "支持")) = some .obligation := by decide
example : classify_b321c6bf1871_52 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_b321c6bf1871_52 false (fun _ _ => some true) = none := by decide
example : classify_b321c6bf1871_52 true (fun _ _ => none) = none := by decide

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第四十一条（节选）　人民政府应当及时
条文主体的义务与禁止类型
-/
inductive LocalMode_1479882e7e1d_41 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_1479882e7e1d_41 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_1479882e7e1d_41 :=
  if scope && decide (role "人民政府" "及时" = some true) then some .obligation else none
theorem rule_1479882e7e1d_41 (s : Bool) (role : String → String → Option Bool) :
    classify_1479882e7e1d_41 s role = some .obligation ↔ s = true ∧ role "人民政府" "及时" = some true := by
  simp [classify_1479882e7e1d_41]
example : classify_1479882e7e1d_41 true (fun r act => some (r == "人民政府" && act == "及时")) = some .obligation := by decide
example : classify_1479882e7e1d_41 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_1479882e7e1d_41 false (fun _ _ => some true) = none := by decide
example : classify_1479882e7e1d_41 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
