import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第十六条（节选）　依照国家和自治区有关规定
地方条文所列复数依据的逐项核对
-/
def bases_9b4a4ddc488d_16 : List String := ["国家", "自治区"]
def ready_9b4a4ddc488d_16 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_9b4a4ddc488d_16.all fun level => evidence level "有关规定" "依照" == some true)
theorem rule_9b4a4ddc488d_16 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_9b4a4ddc488d_16 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_9b4a4ddc488d_16, r level "有关规定" "依照" = some true := by
  simp [ready_9b4a4ddc488d_16, List.all_eq_true, and_assoc]
example : ready_9b4a4ddc488d_16 true true false (fun _ _ _ => some true) = true := by decide
example : ready_9b4a4ddc488d_16 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_9b4a4ddc488d_16 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_9b4a4ddc488d_16 true true true (fun _ _ _ => some true) = false := by decide
example : ready_9b4a4ddc488d_16 false true false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第二十七条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_cd4ddf46377b_27 : List String := ["国家"]
def ready_cd4ddf46377b_27 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_cd4ddf46377b_27.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_cd4ddf46377b_27 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_cd4ddf46377b_27 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_cd4ddf46377b_27, r level "有关规定" "应当按照" = some true := by
  simp [ready_cd4ddf46377b_27, List.all_eq_true, and_assoc]
example : ready_cd4ddf46377b_27 true true false (fun _ _ _ => some true) = true := by decide
example : ready_cd4ddf46377b_27 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_cd4ddf46377b_27 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_cd4ddf46377b_27 true true true (fun _ _ _ => some true) = false := by decide
example : ready_cd4ddf46377b_27 false true false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第四十四条（节选）　应当执行国家和自治区的相关规定
明示义务与依据的逐项核对
-/
def bases_501be4bbe817_44 : List String := ["国家", "自治区"]
def ready_501be4bbe817_44 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_501be4bbe817_44.all fun level => evidence level "的相关规定" "应当执行" == some true)
theorem rule_501be4bbe817_44 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_501be4bbe817_44 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_501be4bbe817_44, r level "的相关规定" "应当执行" = some true := by
  simp [ready_501be4bbe817_44, List.all_eq_true, and_assoc]
example : ready_501be4bbe817_44 true true false (fun _ _ _ => some true) = true := by decide
example : ready_501be4bbe817_44 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_501be4bbe817_44 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_501be4bbe817_44 true true true (fun _ _ _ => some true) = false := by decide
example : ready_501be4bbe817_44 false true false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第十二条（节选）　符合国家、自治区规定
地方条文所列复数依据的逐项核对
-/
def bases_63e1be03f22c_12 : List String := ["国家", "自治区"]
def ready_63e1be03f22c_12 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_63e1be03f22c_12.all fun level => evidence level "规定" "符合" == some true)
theorem rule_63e1be03f22c_12 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_63e1be03f22c_12 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_63e1be03f22c_12, r level "规定" "符合" = some true := by
  simp [ready_63e1be03f22c_12, List.all_eq_true, and_assoc]
example : ready_63e1be03f22c_12 true true false (fun _ _ _ => some true) = true := by decide
example : ready_63e1be03f22c_12 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_63e1be03f22c_12 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_63e1be03f22c_12 true true true (fun _ _ _ => some true) = false := by decide
example : ready_63e1be03f22c_12 false true false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第二十三条（节选）　应当按照国家和自治区有关规定
明示义务与依据的逐项核对
-/
def bases_63e1be03f22c_23 : List String := ["国家", "自治区"]
def ready_63e1be03f22c_23 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_63e1be03f22c_23.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_63e1be03f22c_23 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_63e1be03f22c_23 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_63e1be03f22c_23, r level "有关规定" "应当按照" = some true := by
  simp [ready_63e1be03f22c_23, List.all_eq_true, and_assoc]
example : ready_63e1be03f22c_23 true true false (fun _ _ _ => some true) = true := by decide
example : ready_63e1be03f22c_23 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_63e1be03f22c_23 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_63e1be03f22c_23 true true true (fun _ _ _ => some true) = false := by decide
example : ready_63e1be03f22c_23 false true false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25
原文节选
第五条（节选）　应按照自治区规定
明示义务与依据的逐项核对
-/
def bases_eca7fd3c7a87_5 : List String := ["自治区"]
def ready_eca7fd3c7a87_5 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_eca7fd3c7a87_5.all fun level => evidence level "规定" "应按照" == some true)
theorem rule_eca7fd3c7a87_5 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_eca7fd3c7a87_5 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_eca7fd3c7a87_5, r level "规定" "应按照" = some true := by
  simp [ready_eca7fd3c7a87_5, List.all_eq_true, and_assoc]
example : ready_eca7fd3c7a87_5 true true false (fun _ _ _ => some true) = true := by decide
example : ready_eca7fd3c7a87_5 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_eca7fd3c7a87_5 true true false (fun l _ _ => some (l != "自治区")) = false := by decide
example : ready_eca7fd3c7a87_5 true true true (fun _ _ _ => some true) = false := by decide
example : ready_eca7fd3c7a87_5 false true false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第四十五条（节选）　按照国家和自治区有关规定
地方条文所列复数依据的逐项核对
-/
def bases_3daff42bd4b6_45 : List String := ["国家", "自治区"]
def ready_3daff42bd4b6_45 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_3daff42bd4b6_45.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_3daff42bd4b6_45 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_3daff42bd4b6_45 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_3daff42bd4b6_45, r level "有关规定" "按照" = some true := by
  simp [ready_3daff42bd4b6_45, List.all_eq_true, and_assoc]
example : ready_3daff42bd4b6_45 true true false (fun _ _ _ => some true) = true := by decide
example : ready_3daff42bd4b6_45 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_3daff42bd4b6_45 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_3daff42bd4b6_45 true true true (fun _ _ _ => some true) = false := by decide
example : ready_3daff42bd4b6_45 false true false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第三十四条（节选）　应当符合国家相关规定
明示义务与依据的逐项核对
-/
def bases_a50b22545b23_34 : List String := ["国家"]
def ready_a50b22545b23_34 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_a50b22545b23_34.all fun level => evidence level "相关规定" "应当符合" == some true)
theorem rule_a50b22545b23_34 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_a50b22545b23_34 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_a50b22545b23_34, r level "相关规定" "应当符合" = some true := by
  simp [ready_a50b22545b23_34, List.all_eq_true, and_assoc]
example : ready_a50b22545b23_34 true true false (fun _ _ _ => some true) = true := by decide
example : ready_a50b22545b23_34 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_a50b22545b23_34 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_a50b22545b23_34 true true true (fun _ _ _ => some true) = false := by decide
example : ready_a50b22545b23_34 false true false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第四十六条（节选）　按照国家和自治区有关规定
地方条文所列复数依据的逐项核对
-/
def bases_2931ddd6b3a4_46 : List String := ["国家", "自治区"]
def ready_2931ddd6b3a4_46 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_2931ddd6b3a4_46.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_2931ddd6b3a4_46 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_2931ddd6b3a4_46 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_2931ddd6b3a4_46, r level "有关规定" "按照" = some true := by
  simp [ready_2931ddd6b3a4_46, List.all_eq_true, and_assoc]
example : ready_2931ddd6b3a4_46 true true false (fun _ _ _ => some true) = true := by decide
example : ready_2931ddd6b3a4_46 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_2931ddd6b3a4_46 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_2931ddd6b3a4_46 true true true (fun _ _ _ => some true) = false := by decide
example : ready_2931ddd6b3a4_46 false true false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第三条（节选）　符合国家和自治区相关规定
地方条文所列复数依据的逐项核对
-/
def bases_66cf3fe83bc4_3 : List String := ["国家", "自治区"]
def ready_66cf3fe83bc4_3 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_66cf3fe83bc4_3.all fun level => evidence level "相关规定" "符合" == some true)
theorem rule_66cf3fe83bc4_3 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_66cf3fe83bc4_3 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_66cf3fe83bc4_3, r level "相关规定" "符合" = some true := by
  simp [ready_66cf3fe83bc4_3, List.all_eq_true, and_assoc]
example : ready_66cf3fe83bc4_3 true true false (fun _ _ _ => some true) = true := by decide
example : ready_66cf3fe83bc4_3 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_66cf3fe83bc4_3 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_66cf3fe83bc4_3 true true true (fun _ _ _ => some true) = false := by decide
example : ready_66cf3fe83bc4_3 false true false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第二十二条（节选）　应当符合国家规定
明示义务与依据的逐项核对
-/
def bases_ff72401dd178_22 : List String := ["国家"]
def ready_ff72401dd178_22 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_ff72401dd178_22.all fun level => evidence level "规定" "应当符合" == some true)
theorem rule_ff72401dd178_22 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_ff72401dd178_22 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_ff72401dd178_22, r level "规定" "应当符合" = some true := by
  simp [ready_ff72401dd178_22, List.all_eq_true, and_assoc]
example : ready_ff72401dd178_22 true true false (fun _ _ _ => some true) = true := by decide
example : ready_ff72401dd178_22 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_ff72401dd178_22 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_ff72401dd178_22 true true true (fun _ _ _ => some true) = false := by decide
example : ready_ff72401dd178_22 false true false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第三十四条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_cf90d061170f_34 : List String := ["国家"]
def ready_cf90d061170f_34 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_cf90d061170f_34.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_cf90d061170f_34 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_cf90d061170f_34 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_cf90d061170f_34, r level "规定" "应当按照" = some true := by
  simp [ready_cf90d061170f_34, List.all_eq_true, and_assoc]
example : ready_cf90d061170f_34 true true false (fun _ _ _ => some true) = true := by decide
example : ready_cf90d061170f_34 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_cf90d061170f_34 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_cf90d061170f_34 true true true (fun _ _ _ => some true) = false := by decide
example : ready_cf90d061170f_34 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
