import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第五十一条（节选）　应当按照国家和自治区有关规定
明示义务与依据的逐项核对
-/
def bases_5ece0de69ede_51 : List String := ["国家", "自治区"]
def ready_5ece0de69ede_51 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_5ece0de69ede_51.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_5ece0de69ede_51 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_5ece0de69ede_51 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_5ece0de69ede_51, r level "有关规定" "应当按照" = some true := by
  simp [ready_5ece0de69ede_51, List.all_eq_true, and_assoc]
example : ready_5ece0de69ede_51 true true false (fun _ _ _ => some true) = true := by decide
example : ready_5ece0de69ede_51 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_5ece0de69ede_51 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_5ece0de69ede_51 true true true (fun _ _ _ => some true) = false := by decide
example : ready_5ece0de69ede_51 false true false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第三十三条（节选）　按照国家和自治区的有关规定
地方条文所列复数依据的逐项核对
-/
def bases_0900a18a86fb_33 : List String := ["国家", "自治区"]
def ready_0900a18a86fb_33 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_0900a18a86fb_33.all fun level => evidence level "的有关规定" "按照" == some true)
theorem rule_0900a18a86fb_33 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_0900a18a86fb_33 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_0900a18a86fb_33, r level "的有关规定" "按照" = some true := by
  simp [ready_0900a18a86fb_33, List.all_eq_true, and_assoc]
example : ready_0900a18a86fb_33 true true false (fun _ _ _ => some true) = true := by decide
example : ready_0900a18a86fb_33 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_0900a18a86fb_33 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_0900a18a86fb_33 true true true (fun _ _ _ => some true) = false := by decide
example : ready_0900a18a86fb_33 false true false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第三十四条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_4fe28eddcb00_34 : List String := ["国家"]
def ready_4fe28eddcb00_34 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_4fe28eddcb00_34.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_4fe28eddcb00_34 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_4fe28eddcb00_34 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_4fe28eddcb00_34, r level "规定" "应当按照" = some true := by
  simp [ready_4fe28eddcb00_34, List.all_eq_true, and_assoc]
example : ready_4fe28eddcb00_34 true true false (fun _ _ _ => some true) = true := by decide
example : ready_4fe28eddcb00_34 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_4fe28eddcb00_34 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_4fe28eddcb00_34 true true true (fun _ _ _ => some true) = false := by decide
example : ready_4fe28eddcb00_34 false true false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第二十二条（节选）　应当符合国家有关规定
明示义务与依据的逐项核对
-/
def bases_4cac192cc90b_22 : List String := ["国家"]
def ready_4cac192cc90b_22 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_4cac192cc90b_22.all fun level => evidence level "有关规定" "应当符合" == some true)
theorem rule_4cac192cc90b_22 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_4cac192cc90b_22 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_4cac192cc90b_22, r level "有关规定" "应当符合" = some true := by
  simp [ready_4cac192cc90b_22, List.all_eq_true, and_assoc]
example : ready_4cac192cc90b_22 true true false (fun _ _ _ => some true) = true := by decide
example : ready_4cac192cc90b_22 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_4cac192cc90b_22 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_4cac192cc90b_22 true true true (fun _ _ _ => some true) = false := by decide
example : ready_4cac192cc90b_22 false true false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第三十一条（节选）　应当按照国家和自治区有关规定
明示义务与依据的逐项核对
-/
def bases_ebdd3694c9a4_31 : List String := ["国家", "自治区"]
def ready_ebdd3694c9a4_31 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_ebdd3694c9a4_31.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_ebdd3694c9a4_31 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_ebdd3694c9a4_31 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_ebdd3694c9a4_31, r level "有关规定" "应当按照" = some true := by
  simp [ready_ebdd3694c9a4_31, List.all_eq_true, and_assoc]
example : ready_ebdd3694c9a4_31 true true false (fun _ _ _ => some true) = true := by decide
example : ready_ebdd3694c9a4_31 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_ebdd3694c9a4_31 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_ebdd3694c9a4_31 true true true (fun _ _ _ => some true) = false := by decide
example : ready_ebdd3694c9a4_31 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
