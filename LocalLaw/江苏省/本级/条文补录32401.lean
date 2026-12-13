import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第二十条（节选）　学校应当依据
条文主体的义务与禁止类型
-/
inductive LocalMode_3954124550da_20 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_3954124550da_20 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_3954124550da_20 :=
  if scope && decide (role "学校" "依据" = some true) then some .obligation else none
theorem rule_3954124550da_20 (s : Bool) (role : String → String → Option Bool) :
    classify_3954124550da_20 s role = some .obligation ↔ s = true ∧ role "学校" "依据" = some true := by
  simp [classify_3954124550da_20]
example : classify_3954124550da_20 true (fun r act => some (r == "学校" && act == "依据")) = some .obligation := by decide
example : classify_3954124550da_20 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_3954124550da_20 false (fun _ _ => some true) = none := by decide
example : classify_3954124550da_20 true (fun _ _ => none) = none := by decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第二十七条（节选）　主管部门应当定期
条文主体的义务与禁止类型
-/
inductive LocalMode_51d89eaec1fd_27 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_51d89eaec1fd_27 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_51d89eaec1fd_27 :=
  if scope && decide (role "主管部门" "定期" = some true) then some .obligation else none
theorem rule_51d89eaec1fd_27 (s : Bool) (role : String → String → Option Bool) :
    classify_51d89eaec1fd_27 s role = some .obligation ↔ s = true ∧ role "主管部门" "定期" = some true := by
  simp [classify_51d89eaec1fd_27]
example : classify_51d89eaec1fd_27 true (fun r act => some (r == "主管部门" && act == "定期")) = some .obligation := by decide
example : classify_51d89eaec1fd_27 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_51d89eaec1fd_27 false (fun _ _ => some true) = none := by decide
example : classify_51d89eaec1fd_27 true (fun _ _ => none) = none := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第三十五条（节选）　个人应当给予
条文主体的义务与禁止类型
-/
inductive LocalMode_2393661c19f3_35 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_2393661c19f3_35 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_2393661c19f3_35 :=
  if scope && decide (role "个人" "给予" = some true) then some .obligation else none
theorem rule_2393661c19f3_35 (s : Bool) (role : String → String → Option Bool) :
    classify_2393661c19f3_35 s role = some .obligation ↔ s = true ∧ role "个人" "给予" = some true := by
  simp [classify_2393661c19f3_35]
example : classify_2393661c19f3_35 true (fun r act => some (r == "个人" && act == "给予")) = some .obligation := by decide
example : classify_2393661c19f3_35 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_2393661c19f3_35 false (fun _ _ => some true) = none := by decide
example : classify_2393661c19f3_35 true (fun _ _ => none) = none := by decide

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第二十三条（节选）　医疗机构不得接受
条文主体的义务与禁止类型
-/
inductive LocalMode_1d40a7474914_23 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_1d40a7474914_23 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_1d40a7474914_23 :=
  if scope && decide (role "医疗机构" "接受" = some true) then some .prohibition else none
theorem rule_1d40a7474914_23 (s : Bool) (role : String → String → Option Bool) :
    classify_1d40a7474914_23 s role = some .prohibition ↔ s = true ∧ role "医疗机构" "接受" = some true := by
  simp [classify_1d40a7474914_23]
example : classify_1d40a7474914_23 true (fun r act => some (r == "医疗机构" && act == "接受")) = some .prohibition := by decide
example : classify_1d40a7474914_23 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_1d40a7474914_23 false (fun _ _ => some true) = none := by decide
example : classify_1d40a7474914_23 true (fun _ _ => none) = none := by decide

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第四十三条（节选）　疾病预防控制机构应当给予
条文主体的义务与禁止类型
-/
inductive LocalMode_3dd2126df802_43 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_3dd2126df802_43 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_3dd2126df802_43 :=
  if scope && decide (role "疾病预防控制机构" "给予" = some true) then some .obligation else none
theorem rule_3dd2126df802_43 (s : Bool) (role : String → String → Option Bool) :
    classify_3dd2126df802_43 s role = some .obligation ↔ s = true ∧ role "疾病预防控制机构" "给予" = some true := by
  simp [classify_3dd2126df802_43]
example : classify_3dd2126df802_43 true (fun r act => some (r == "疾病预防控制机构" && act == "给予")) = some .obligation := by decide
example : classify_3dd2126df802_43 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_3dd2126df802_43 false (fun _ _ => some true) = none := by decide
example : classify_3dd2126df802_43 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
