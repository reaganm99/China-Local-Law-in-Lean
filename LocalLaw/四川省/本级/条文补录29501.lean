import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第十四条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_971ca9ff90e5_14 : List String := ["国家"]
def ready_971ca9ff90e5_14 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_971ca9ff90e5_14.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_971ca9ff90e5_14 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_971ca9ff90e5_14 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_971ca9ff90e5_14, r level "规定" "应当按照" = some true := by
  simp [ready_971ca9ff90e5_14, List.all_eq_true, and_assoc]
example : ready_971ca9ff90e5_14 true true false (fun _ _ _ => some true) = true := by decide
example : ready_971ca9ff90e5_14 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_971ca9ff90e5_14 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_971ca9ff90e5_14 true true true (fun _ _ _ => some true) = false := by decide
example : ready_971ca9ff90e5_14 false true false (fun _ _ _ => some true) = false := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第十四条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_89eb25c392be_14 : List String := ["国家"]
def ready_89eb25c392be_14 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_89eb25c392be_14.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_89eb25c392be_14 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_89eb25c392be_14 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_89eb25c392be_14, r level "有关规定" "应当按照" = some true := by
  simp [ready_89eb25c392be_14, List.all_eq_true, and_assoc]
example : ready_89eb25c392be_14 true true false (fun _ _ _ => some true) = true := by decide
example : ready_89eb25c392be_14 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_89eb25c392be_14 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_89eb25c392be_14 true true true (fun _ _ _ => some true) = false := by decide
example : ready_89eb25c392be_14 false true false (fun _ _ _ => some true) = false := by decide

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第八条（节选）　必须按国家规定
明示义务与依据的逐项核对
-/
def bases_ca6aba71fa52_8 : List String := ["国家"]
def ready_ca6aba71fa52_8 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_ca6aba71fa52_8.all fun level => evidence level "规定" "必须按" == some true)
theorem rule_ca6aba71fa52_8 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_ca6aba71fa52_8 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_ca6aba71fa52_8, r level "规定" "必须按" = some true := by
  simp [ready_ca6aba71fa52_8, List.all_eq_true, and_assoc]
example : ready_ca6aba71fa52_8 true true false (fun _ _ _ => some true) = true := by decide
example : ready_ca6aba71fa52_8 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_ca6aba71fa52_8 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_ca6aba71fa52_8 true true true (fun _ _ _ => some true) = false := by decide
example : ready_ca6aba71fa52_8 false true false (fun _ _ _ => some true) = false := by decide

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第二十七条（节选）　应当符合国家有关规定
明示义务与依据的逐项核对
-/
def bases_8eec834cef52_27 : List String := ["国家"]
def ready_8eec834cef52_27 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_8eec834cef52_27.all fun level => evidence level "有关规定" "应当符合" == some true)
theorem rule_8eec834cef52_27 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_8eec834cef52_27 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_8eec834cef52_27, r level "有关规定" "应当符合" = some true := by
  simp [ready_8eec834cef52_27, List.all_eq_true, and_assoc]
example : ready_8eec834cef52_27 true true false (fun _ _ _ => some true) = true := by decide
example : ready_8eec834cef52_27 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_8eec834cef52_27 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_8eec834cef52_27 true true true (fun _ _ _ => some true) = false := by decide
example : ready_8eec834cef52_27 false true false (fun _ _ _ => some true) = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第三十四条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_e3255757ff90_34 : List String := ["国家", "省"]
def ready_e3255757ff90_34 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_e3255757ff90_34.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_e3255757ff90_34 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_e3255757ff90_34 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_e3255757ff90_34, r level "有关规定" "按照" = some true := by
  simp [ready_e3255757ff90_34, List.all_eq_true, and_assoc]
example : ready_e3255757ff90_34 true true false (fun _ _ _ => some true) = true := by decide
example : ready_e3255757ff90_34 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_e3255757ff90_34 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_e3255757ff90_34 true true true (fun _ _ _ => some true) = false := by decide
example : ready_e3255757ff90_34 false true false (fun _ _ _ => some true) = false := by decide

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第三十一条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_ffaa3a4b6ce0_31 : List String := ["国家", "省"]
def ready_ffaa3a4b6ce0_31 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_ffaa3a4b6ce0_31.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_ffaa3a4b6ce0_31 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_ffaa3a4b6ce0_31 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_ffaa3a4b6ce0_31, r level "有关规定" "按照" = some true := by
  simp [ready_ffaa3a4b6ce0_31, List.all_eq_true, and_assoc]
example : ready_ffaa3a4b6ce0_31 true true false (fun _ _ _ => some true) = true := by decide
example : ready_ffaa3a4b6ce0_31 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_ffaa3a4b6ce0_31 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_ffaa3a4b6ce0_31 true true true (fun _ _ _ => some true) = false := by decide
example : ready_ffaa3a4b6ce0_31 false true false (fun _ _ _ => some true) = false := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第十条（节选）　按照国家和省的有关规定
地方条文所列复数依据的逐项核对
-/
def bases_a693e8884dc3_10 : List String := ["国家", "省"]
def ready_a693e8884dc3_10 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_a693e8884dc3_10.all fun level => evidence level "的有关规定" "按照" == some true)
theorem rule_a693e8884dc3_10 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_a693e8884dc3_10 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_a693e8884dc3_10, r level "的有关规定" "按照" = some true := by
  simp [ready_a693e8884dc3_10, List.all_eq_true, and_assoc]
example : ready_a693e8884dc3_10 true true false (fun _ _ _ => some true) = true := by decide
example : ready_a693e8884dc3_10 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_a693e8884dc3_10 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_a693e8884dc3_10 true true true (fun _ _ _ => some true) = false := by decide
example : ready_a693e8884dc3_10 false true false (fun _ _ _ => some true) = false := by decide

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第二十一条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_a693e8884dc3_21 : List String := ["国家"]
def ready_a693e8884dc3_21 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_a693e8884dc3_21.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_a693e8884dc3_21 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_a693e8884dc3_21 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_a693e8884dc3_21, r level "有关规定" "应当按照" = some true := by
  simp [ready_a693e8884dc3_21, List.all_eq_true, and_assoc]
example : ready_a693e8884dc3_21 true true false (fun _ _ _ => some true) = true := by decide
example : ready_a693e8884dc3_21 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_a693e8884dc3_21 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_a693e8884dc3_21 true true true (fun _ _ _ => some true) = false := by decide
example : ready_a693e8884dc3_21 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
