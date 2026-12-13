import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第二十八条（节选）　应按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_7cfaf9c5b680_28 : List String := ["国家"]
def ready_7cfaf9c5b680_28 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_7cfaf9c5b680_28.all fun level => evidence level "有关规定" "应按照" == some true)
theorem rule_7cfaf9c5b680_28 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_7cfaf9c5b680_28 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_7cfaf9c5b680_28, r level "有关规定" "应按照" = some true := by
  simp [ready_7cfaf9c5b680_28, List.all_eq_true, and_assoc]
example : ready_7cfaf9c5b680_28 true true false (fun _ _ _ => some true) = true := by decide
example : ready_7cfaf9c5b680_28 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_7cfaf9c5b680_28 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_7cfaf9c5b680_28 true true true (fun _ _ _ => some true) = false := by decide
example : ready_7cfaf9c5b680_28 false true false (fun _ _ _ => some true) = false := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第三十条（节选）　依照国家和本省的有关规定
地方条文所列复数依据的逐项核对
-/
def bases_1dfc8830a085_30 : List String := ["国家", "本省"]
def ready_1dfc8830a085_30 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_1dfc8830a085_30.all fun level => evidence level "的有关规定" "依照" == some true)
theorem rule_1dfc8830a085_30 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_1dfc8830a085_30 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_1dfc8830a085_30, r level "的有关规定" "依照" = some true := by
  simp [ready_1dfc8830a085_30, List.all_eq_true, and_assoc]
example : ready_1dfc8830a085_30 true true false (fun _ _ _ => some true) = true := by decide
example : ready_1dfc8830a085_30 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_1dfc8830a085_30 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_1dfc8830a085_30 true true true (fun _ _ _ => some true) = false := by decide
example : ready_1dfc8830a085_30 false true false (fun _ _ _ => some true) = false := by decide

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第十七条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_e2026acef7d8_17 : List String := ["国家"]
def ready_e2026acef7d8_17 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_e2026acef7d8_17.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_e2026acef7d8_17 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_e2026acef7d8_17 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_e2026acef7d8_17, r level "有关规定" "应当按照" = some true := by
  simp [ready_e2026acef7d8_17, List.all_eq_true, and_assoc]
example : ready_e2026acef7d8_17 true true false (fun _ _ _ => some true) = true := by decide
example : ready_e2026acef7d8_17 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_e2026acef7d8_17 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_e2026acef7d8_17 true true true (fun _ _ _ => some true) = false := by decide
example : ready_e2026acef7d8_17 false true false (fun _ _ _ => some true) = false := by decide

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第二十四条（节选）　应当严格执行国家规定
明示义务与依据的逐项核对
-/
def bases_0b11df94ac09_24 : List String := ["国家"]
def ready_0b11df94ac09_24 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_0b11df94ac09_24.all fun level => evidence level "规定" "应当严格执行" == some true)
theorem rule_0b11df94ac09_24 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_0b11df94ac09_24 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_0b11df94ac09_24, r level "规定" "应当严格执行" = some true := by
  simp [ready_0b11df94ac09_24, List.all_eq_true, and_assoc]
example : ready_0b11df94ac09_24 true true false (fun _ _ _ => some true) = true := by decide
example : ready_0b11df94ac09_24 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_0b11df94ac09_24 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_0b11df94ac09_24 true true true (fun _ _ _ => some true) = false := by decide
example : ready_0b11df94ac09_24 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
