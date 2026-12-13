import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第十五条（节选）　有关部门应当按照
条文主体的义务与禁止类型
-/
inductive LocalMode_310e80837642_15 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_310e80837642_15 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_310e80837642_15 :=
  if scope && decide (role "有关部门" "按照" = some true) then some .obligation else none
theorem rule_310e80837642_15 (s : Bool) (role : String → String → Option Bool) :
    classify_310e80837642_15 s role = some .obligation ↔ s = true ∧ role "有关部门" "按照" = some true := by
  simp [classify_310e80837642_15]
example : classify_310e80837642_15 true (fun r act => some (r == "有关部门" && act == "按照")) = some .obligation := by decide
example : classify_310e80837642_15 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_310e80837642_15 false (fun _ _ => some true) = none := by decide
example : classify_310e80837642_15 true (fun _ _ => none) = none := by decide

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
原文节选
第十九条（节选）　个人应当依法
条文主体的义务与禁止类型
-/
inductive LocalMode_fadcd7aa31ed_19 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_fadcd7aa31ed_19 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_fadcd7aa31ed_19 :=
  if scope && decide (role "个人" "依法" = some true) then some .obligation else none
theorem rule_fadcd7aa31ed_19 (s : Bool) (role : String → String → Option Bool) :
    classify_fadcd7aa31ed_19 s role = some .obligation ↔ s = true ∧ role "个人" "依法" = some true := by
  simp [classify_fadcd7aa31ed_19]
example : classify_fadcd7aa31ed_19 true (fun r act => some (r == "个人" && act == "依法")) = some .obligation := by decide
example : classify_fadcd7aa31ed_19 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_fadcd7aa31ed_19 false (fun _ _ => some true) = none := by decide
example : classify_fadcd7aa31ed_19 true (fun _ _ => none) = none := by decide

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第十条（节选）　有关部门应当结合
条文主体的义务与禁止类型
-/
inductive LocalMode_61ad0282761c_10 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_61ad0282761c_10 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_61ad0282761c_10 :=
  if scope && decide (role "有关部门" "结合" = some true) then some .obligation else none
theorem rule_61ad0282761c_10 (s : Bool) (role : String → String → Option Bool) :
    classify_61ad0282761c_10 s role = some .obligation ↔ s = true ∧ role "有关部门" "结合" = some true := by
  simp [classify_61ad0282761c_10]
example : classify_61ad0282761c_10 true (fun r act => some (r == "有关部门" && act == "结合")) = some .obligation := by decide
example : classify_61ad0282761c_10 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_61ad0282761c_10 false (fun _ _ => some true) = none := by decide
example : classify_61ad0282761c_10 true (fun _ _ => none) = none := by decide

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第三十五条（节选）　公安机关应当建立健全
条文主体的义务与禁止类型
-/
inductive LocalMode_e0da50bc38ba_35 where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_e0da50bc38ba_35 (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_e0da50bc38ba_35 :=
  if scope && decide (role "公安机关" "建立健全" = some true) then some .obligation else none
theorem rule_e0da50bc38ba_35 (s : Bool) (role : String → String → Option Bool) :
    classify_e0da50bc38ba_35 s role = some .obligation ↔ s = true ∧ role "公安机关" "建立健全" = some true := by
  simp [classify_e0da50bc38ba_35]
example : classify_e0da50bc38ba_35 true (fun r act => some (r == "公安机关" && act == "建立健全")) = some .obligation := by decide
example : classify_e0da50bc38ba_35 true (fun _ _ => some true) ≠ some .permission := by decide
example : classify_e0da50bc38ba_35 false (fun _ _ => some true) = none := by decide
example : classify_e0da50bc38ba_35 true (fun _ _ => none) = none := by decide

end LocalLaw.Supplement
