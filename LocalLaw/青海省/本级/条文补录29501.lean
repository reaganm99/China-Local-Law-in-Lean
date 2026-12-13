import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《青海省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0f6a3492078
原文节选
第三十三条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_00325e101a4f_33 : List String := ["国家"]
def ready_00325e101a4f_33 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_00325e101a4f_33.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_00325e101a4f_33 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_00325e101a4f_33 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_00325e101a4f_33, r level "有关规定" "应当按照" = some true := by
  simp [ready_00325e101a4f_33, List.all_eq_true, and_assoc]
example : ready_00325e101a4f_33 true true false (fun _ _ _ => some true) = true := by decide
example : ready_00325e101a4f_33 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_00325e101a4f_33 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_00325e101a4f_33 true true true (fun _ _ _ => some true) = false := by decide
example : ready_00325e101a4f_33 false true false (fun _ _ _ => some true) = false := by decide

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文节选
第二十一条（节选）　按照国家和本省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_b5aace081283_21 : List String := ["国家", "本省"]
def ready_b5aace081283_21 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_b5aace081283_21.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_b5aace081283_21 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_b5aace081283_21 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_b5aace081283_21, r level "有关规定" "按照" = some true := by
  simp [ready_b5aace081283_21, List.all_eq_true, and_assoc]
example : ready_b5aace081283_21 true true false (fun _ _ _ => some true) = true := by decide
example : ready_b5aace081283_21 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_b5aace081283_21 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_b5aace081283_21 true true true (fun _ _ _ => some true) = false := by decide
example : ready_b5aace081283_21 false true false (fun _ _ _ => some true) = false := by decide

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第四十七条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_dc3f6704bba5_47 : List String := ["国家"]
def ready_dc3f6704bba5_47 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_dc3f6704bba5_47.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_dc3f6704bba5_47 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_dc3f6704bba5_47 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_dc3f6704bba5_47, r level "有关规定" "应当按照" = some true := by
  simp [ready_dc3f6704bba5_47, List.all_eq_true, and_assoc]
example : ready_dc3f6704bba5_47 true true false (fun _ _ _ => some true) = true := by decide
example : ready_dc3f6704bba5_47 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_dc3f6704bba5_47 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_dc3f6704bba5_47 true true true (fun _ _ _ => some true) = false := by decide
example : ready_dc3f6704bba5_47 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
