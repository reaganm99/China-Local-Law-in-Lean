import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第十三条（节选）　应当严格遵守国家有关规定
明示义务与依据的逐项核对
-/
def bases_2128ffcf33db_13 : List String := ["国家"]
def ready_2128ffcf33db_13 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_2128ffcf33db_13.all fun level => evidence level "有关规定" "应当严格遵守" == some true)
theorem rule_2128ffcf33db_13 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_2128ffcf33db_13 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_2128ffcf33db_13, r level "有关规定" "应当严格遵守" = some true := by
  simp [ready_2128ffcf33db_13, List.all_eq_true, and_assoc]
example : ready_2128ffcf33db_13 true true false (fun _ _ _ => some true) = true := by decide
example : ready_2128ffcf33db_13 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_2128ffcf33db_13 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_2128ffcf33db_13 true true true (fun _ _ _ => some true) = false := by decide
example : ready_2128ffcf33db_13 false true false (fun _ _ _ => some true) = false := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第十九条（节选）　应当遵守国家的相关规定
明示义务与依据的逐项核对
-/
def bases_2128ffcf33db_19 : List String := ["国家"]
def ready_2128ffcf33db_19 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_2128ffcf33db_19.all fun level => evidence level "的相关规定" "应当遵守" == some true)
theorem rule_2128ffcf33db_19 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_2128ffcf33db_19 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_2128ffcf33db_19, r level "的相关规定" "应当遵守" = some true := by
  simp [ready_2128ffcf33db_19, List.all_eq_true, and_assoc]
example : ready_2128ffcf33db_19 true true false (fun _ _ _ => some true) = true := by decide
example : ready_2128ffcf33db_19 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_2128ffcf33db_19 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_2128ffcf33db_19 true true true (fun _ _ _ => some true) = false := by decide
example : ready_2128ffcf33db_19 false true false (fun _ _ _ => some true) = false := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第二十三条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_2128ffcf33db_23 : List String := ["国家"]
def ready_2128ffcf33db_23 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_2128ffcf33db_23.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_2128ffcf33db_23 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_2128ffcf33db_23 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_2128ffcf33db_23, r level "规定" "应当按照" = some true := by
  simp [ready_2128ffcf33db_23, List.all_eq_true, and_assoc]
example : ready_2128ffcf33db_23 true true false (fun _ _ _ => some true) = true := by decide
example : ready_2128ffcf33db_23 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_2128ffcf33db_23 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_2128ffcf33db_23 true true true (fun _ _ _ => some true) = false := by decide
example : ready_2128ffcf33db_23 false true false (fun _ _ _ => some true) = false := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第二十八条（节选）　应当严格遵守国家有关规定
明示义务与依据的逐项核对
-/
def bases_2128ffcf33db_28 : List String := ["国家"]
def ready_2128ffcf33db_28 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_2128ffcf33db_28.all fun level => evidence level "有关规定" "应当严格遵守" == some true)
theorem rule_2128ffcf33db_28 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_2128ffcf33db_28 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_2128ffcf33db_28, r level "有关规定" "应当严格遵守" = some true := by
  simp [ready_2128ffcf33db_28, List.all_eq_true, and_assoc]
example : ready_2128ffcf33db_28 true true false (fun _ _ _ => some true) = true := by decide
example : ready_2128ffcf33db_28 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_2128ffcf33db_28 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_2128ffcf33db_28 true true true (fun _ _ _ => some true) = false := by decide
example : ready_2128ffcf33db_28 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
