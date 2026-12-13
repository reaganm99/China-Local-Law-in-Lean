import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第五条（节选）　应当按照国家和省有关规定
明示义务与依据的逐项核对
-/
def bases_bf0e4d708f81_5 : List String := ["国家", "省"]
def ready_bf0e4d708f81_5 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_bf0e4d708f81_5.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_bf0e4d708f81_5 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_bf0e4d708f81_5 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_bf0e4d708f81_5, r level "有关规定" "应当按照" = some true := by
  simp [ready_bf0e4d708f81_5, List.all_eq_true, and_assoc]
example : ready_bf0e4d708f81_5 true true false (fun _ _ _ => some true) = true := by decide
example : ready_bf0e4d708f81_5 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_bf0e4d708f81_5 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_bf0e4d708f81_5 true true true (fun _ _ _ => some true) = false := by decide
example : ready_bf0e4d708f81_5 false true false (fun _ _ _ => some true) = false := by decide

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第二十六条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_b5167ffa0dff_26 : List String := ["国家"]
def ready_b5167ffa0dff_26 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_b5167ffa0dff_26.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_b5167ffa0dff_26 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_b5167ffa0dff_26 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_b5167ffa0dff_26, r level "有关规定" "应当按照" = some true := by
  simp [ready_b5167ffa0dff_26, List.all_eq_true, and_assoc]
example : ready_b5167ffa0dff_26 true true false (fun _ _ _ => some true) = true := by decide
example : ready_b5167ffa0dff_26 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_b5167ffa0dff_26 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_b5167ffa0dff_26 true true true (fun _ _ _ => some true) = false := by decide
example : ready_b5167ffa0dff_26 false true false (fun _ _ _ => some true) = false := by decide

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第二十三条（节选）　按照国家和省的有关规定
地方条文所列复数依据的逐项核对
-/
def bases_01e6c2befb13_23 : List String := ["国家", "省"]
def ready_01e6c2befb13_23 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_01e6c2befb13_23.all fun level => evidence level "的有关规定" "按照" == some true)
theorem rule_01e6c2befb13_23 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_01e6c2befb13_23 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_01e6c2befb13_23, r level "的有关规定" "按照" = some true := by
  simp [ready_01e6c2befb13_23, List.all_eq_true, and_assoc]
example : ready_01e6c2befb13_23 true true false (fun _ _ _ => some true) = true := by decide
example : ready_01e6c2befb13_23 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_01e6c2befb13_23 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_01e6c2befb13_23 true true true (fun _ _ _ => some true) = false := by decide
example : ready_01e6c2befb13_23 false true false (fun _ _ _ => some true) = false := by decide

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第二十九条（节选）　应当符合国家和省规定
明示义务与依据的逐项核对
-/
def bases_798d0aa54709_29 : List String := ["国家", "省"]
def ready_798d0aa54709_29 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_798d0aa54709_29.all fun level => evidence level "规定" "应当符合" == some true)
theorem rule_798d0aa54709_29 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_798d0aa54709_29 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_798d0aa54709_29, r level "规定" "应当符合" = some true := by
  simp [ready_798d0aa54709_29, List.all_eq_true, and_assoc]
example : ready_798d0aa54709_29 true true false (fun _ _ _ => some true) = true := by decide
example : ready_798d0aa54709_29 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_798d0aa54709_29 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_798d0aa54709_29 true true true (fun _ _ _ => some true) = false := by decide
example : ready_798d0aa54709_29 false true false (fun _ _ _ => some true) = false := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第三十三条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_45cded9256a2_33 : List String := ["国家", "省"]
def ready_45cded9256a2_33 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_45cded9256a2_33.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_45cded9256a2_33 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_45cded9256a2_33 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_45cded9256a2_33, r level "有关规定" "按照" = some true := by
  simp [ready_45cded9256a2_33, List.all_eq_true, and_assoc]
example : ready_45cded9256a2_33 true true false (fun _ _ _ => some true) = true := by decide
example : ready_45cded9256a2_33 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_45cded9256a2_33 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_45cded9256a2_33 true true true (fun _ _ _ => some true) = false := by decide
example : ready_45cded9256a2_33 false true false (fun _ _ _ => some true) = false := by decide

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第二十八条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_eb63b04da706_28 : List String := ["国家", "省"]
def ready_eb63b04da706_28 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_eb63b04da706_28.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_eb63b04da706_28 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_eb63b04da706_28 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_eb63b04da706_28, r level "有关规定" "按照" = some true := by
  simp [ready_eb63b04da706_28, List.all_eq_true, and_assoc]
example : ready_eb63b04da706_28 true true false (fun _ _ _ => some true) = true := by decide
example : ready_eb63b04da706_28 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_eb63b04da706_28 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_eb63b04da706_28 true true true (fun _ _ _ => some true) = false := by decide
example : ready_eb63b04da706_28 false true false (fun _ _ _ => some true) = false := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第二十三条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_c27d52a2c860_23 : List String := ["国家", "省"]
def ready_c27d52a2c860_23 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_c27d52a2c860_23.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_c27d52a2c860_23 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_c27d52a2c860_23 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_c27d52a2c860_23, r level "有关规定" "按照" = some true := by
  simp [ready_c27d52a2c860_23, List.all_eq_true, and_assoc]
example : ready_c27d52a2c860_23 true true false (fun _ _ _ => some true) = true := by decide
example : ready_c27d52a2c860_23 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_c27d52a2c860_23 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_c27d52a2c860_23 true true true (fun _ _ _ => some true) = false := by decide
example : ready_c27d52a2c860_23 false true false (fun _ _ _ => some true) = false := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第三十条（节选）　应当按照国家和省有关规定
明示义务与依据的逐项核对
-/
def bases_c27d52a2c860_30 : List String := ["国家", "省"]
def ready_c27d52a2c860_30 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_c27d52a2c860_30.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_c27d52a2c860_30 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_c27d52a2c860_30 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_c27d52a2c860_30, r level "有关规定" "应当按照" = some true := by
  simp [ready_c27d52a2c860_30, List.all_eq_true, and_assoc]
example : ready_c27d52a2c860_30 true true false (fun _ _ _ => some true) = true := by decide
example : ready_c27d52a2c860_30 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_c27d52a2c860_30 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_c27d52a2c860_30 true true true (fun _ _ _ => some true) = false := by decide
example : ready_c27d52a2c860_30 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
