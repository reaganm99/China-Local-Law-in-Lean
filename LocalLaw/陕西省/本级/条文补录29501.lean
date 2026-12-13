import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第三十七条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_5cbe3c1717c0_37 : List String := ["国家"]
def ready_5cbe3c1717c0_37 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_5cbe3c1717c0_37.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_5cbe3c1717c0_37 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_5cbe3c1717c0_37 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_5cbe3c1717c0_37, r level "有关规定" "应当按照" = some true := by
  simp [ready_5cbe3c1717c0_37, List.all_eq_true, and_assoc]
example : ready_5cbe3c1717c0_37 true true false (fun _ _ _ => some true) = true := by decide
example : ready_5cbe3c1717c0_37 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_5cbe3c1717c0_37 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_5cbe3c1717c0_37 true true true (fun _ _ _ => some true) = false := by decide
example : ready_5cbe3c1717c0_37 false true false (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第六条（节选）　依照国家和本省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_ea4629deffd2_6 : List String := ["国家", "本省"]
def ready_ea4629deffd2_6 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_ea4629deffd2_6.all fun level => evidence level "有关规定" "依照" == some true)
theorem rule_ea4629deffd2_6 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_ea4629deffd2_6 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_ea4629deffd2_6, r level "有关规定" "依照" = some true := by
  simp [ready_ea4629deffd2_6, List.all_eq_true, and_assoc]
example : ready_ea4629deffd2_6 true true false (fun _ _ _ => some true) = true := by decide
example : ready_ea4629deffd2_6 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_ea4629deffd2_6 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_ea4629deffd2_6 true true true (fun _ _ _ => some true) = false := by decide
example : ready_ea4629deffd2_6 false true false (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第四十九条（节选）　按照国家和本省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_ea4629deffd2_49 : List String := ["国家", "本省"]
def ready_ea4629deffd2_49 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_ea4629deffd2_49.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_ea4629deffd2_49 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_ea4629deffd2_49 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_ea4629deffd2_49, r level "有关规定" "按照" = some true := by
  simp [ready_ea4629deffd2_49, List.all_eq_true, and_assoc]
example : ready_ea4629deffd2_49 true true false (fun _ _ _ => some true) = true := by decide
example : ready_ea4629deffd2_49 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_ea4629deffd2_49 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_ea4629deffd2_49 true true true (fun _ _ _ => some true) = false := by decide
example : ready_ea4629deffd2_49 false true false (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第五十二条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_ea4629deffd2_52 : List String := ["国家"]
def ready_ea4629deffd2_52 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_ea4629deffd2_52.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_ea4629deffd2_52 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_ea4629deffd2_52 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_ea4629deffd2_52, r level "规定" "应当按照" = some true := by
  simp [ready_ea4629deffd2_52, List.all_eq_true, and_assoc]
example : ready_ea4629deffd2_52 true true false (fun _ _ _ => some true) = true := by decide
example : ready_ea4629deffd2_52 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_ea4629deffd2_52 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_ea4629deffd2_52 true true true (fun _ _ _ => some true) = false := by decide
example : ready_ea4629deffd2_52 false true false (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第二十八条（节选）　应当依照国家有关规定
明示义务与依据的逐项核对
-/
def bases_ab29e1352fde_28 : List String := ["国家"]
def ready_ab29e1352fde_28 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_ab29e1352fde_28.all fun level => evidence level "有关规定" "应当依照" == some true)
theorem rule_ab29e1352fde_28 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_ab29e1352fde_28 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_ab29e1352fde_28, r level "有关规定" "应当依照" = some true := by
  simp [ready_ab29e1352fde_28, List.all_eq_true, and_assoc]
example : ready_ab29e1352fde_28 true true false (fun _ _ _ => some true) = true := by decide
example : ready_ab29e1352fde_28 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_ab29e1352fde_28 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_ab29e1352fde_28 true true true (fun _ _ _ => some true) = false := by decide
example : ready_ab29e1352fde_28 false true false (fun _ _ _ => some true) = false := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第十三条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_66410aa3f088_13 : List String := ["国家"]
def ready_66410aa3f088_13 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_66410aa3f088_13.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_66410aa3f088_13 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_66410aa3f088_13 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_66410aa3f088_13, r level "规定" "应当按照" = some true := by
  simp [ready_66410aa3f088_13, List.all_eq_true, and_assoc]
example : ready_66410aa3f088_13 true true false (fun _ _ _ => some true) = true := by decide
example : ready_66410aa3f088_13 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_66410aa3f088_13 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_66410aa3f088_13 true true true (fun _ _ _ => some true) = false := by decide
example : ready_66410aa3f088_13 false true false (fun _ _ _ => some true) = false := by decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第二十一条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_68a00af2e0b4_21 : List String := ["国家"]
def ready_68a00af2e0b4_21 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_68a00af2e0b4_21.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_68a00af2e0b4_21 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_68a00af2e0b4_21 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_68a00af2e0b4_21, r level "有关规定" "应当按照" = some true := by
  simp [ready_68a00af2e0b4_21, List.all_eq_true, and_assoc]
example : ready_68a00af2e0b4_21 true true false (fun _ _ _ => some true) = true := by decide
example : ready_68a00af2e0b4_21 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_68a00af2e0b4_21 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_68a00af2e0b4_21 true true true (fun _ _ _ => some true) = false := by decide
example : ready_68a00af2e0b4_21 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
