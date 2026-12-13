import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第二十五条（节选）　应当按照国家和自治区的有关规定
明示义务与依据的逐项核对
-/
def bases_bb61ac1fccbc_25 : List String := ["国家", "自治区"]
def ready_bb61ac1fccbc_25 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_bb61ac1fccbc_25.all fun level => evidence level "的有关规定" "应当按照" == some true)
theorem rule_bb61ac1fccbc_25 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_bb61ac1fccbc_25 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_bb61ac1fccbc_25, r level "的有关规定" "应当按照" = some true := by
  simp [ready_bb61ac1fccbc_25, List.all_eq_true, and_assoc]
example : ready_bb61ac1fccbc_25 true true false (fun _ _ _ => some true) = true := by decide
example : ready_bb61ac1fccbc_25 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_bb61ac1fccbc_25 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_bb61ac1fccbc_25 true true true (fun _ _ _ => some true) = false := by decide
example : ready_bb61ac1fccbc_25 false true false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第十一条（节选）　按照国家和自治区规定
地方条文所列复数依据的逐项核对
-/
def bases_3e6731c08208_11 : List String := ["国家", "自治区"]
def ready_3e6731c08208_11 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_3e6731c08208_11.all fun level => evidence level "规定" "按照" == some true)
theorem rule_3e6731c08208_11 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_3e6731c08208_11 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_3e6731c08208_11, r level "规定" "按照" = some true := by
  simp [ready_3e6731c08208_11, List.all_eq_true, and_assoc]
example : ready_3e6731c08208_11 true true false (fun _ _ _ => some true) = true := by decide
example : ready_3e6731c08208_11 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_3e6731c08208_11 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_3e6731c08208_11 true true true (fun _ _ _ => some true) = false := by decide
example : ready_3e6731c08208_11 false true false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第三十一条（节选）　应当按照国家和自治区有关规定
明示义务与依据的逐项核对
-/
def bases_3e6731c08208_31 : List String := ["国家", "自治区"]
def ready_3e6731c08208_31 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_3e6731c08208_31.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_3e6731c08208_31 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_3e6731c08208_31 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_3e6731c08208_31, r level "有关规定" "应当按照" = some true := by
  simp [ready_3e6731c08208_31, List.all_eq_true, and_assoc]
example : ready_3e6731c08208_31 true true false (fun _ _ _ => some true) = true := by decide
example : ready_3e6731c08208_31 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_3e6731c08208_31 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_3e6731c08208_31 true true true (fun _ _ _ => some true) = false := by decide
example : ready_3e6731c08208_31 false true false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第十三条（节选）　按照国家和自治区有关规定
地方条文所列复数依据的逐项核对
-/
def bases_5a84430c13b4_13 : List String := ["国家", "自治区"]
def ready_5a84430c13b4_13 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_5a84430c13b4_13.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_5a84430c13b4_13 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_5a84430c13b4_13 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_5a84430c13b4_13, r level "有关规定" "按照" = some true := by
  simp [ready_5a84430c13b4_13, List.all_eq_true, and_assoc]
example : ready_5a84430c13b4_13 true true false (fun _ _ _ => some true) = true := by decide
example : ready_5a84430c13b4_13 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_5a84430c13b4_13 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_5a84430c13b4_13 true true true (fun _ _ _ => some true) = false := by decide
example : ready_5a84430c13b4_13 false true false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第六条（节选）　按照国家和自治区有关规定
地方条文所列复数依据的逐项核对
-/
def bases_c72ecc48ed37_6 : List String := ["国家", "自治区"]
def ready_c72ecc48ed37_6 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_c72ecc48ed37_6.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_c72ecc48ed37_6 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_c72ecc48ed37_6 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_c72ecc48ed37_6, r level "有关规定" "按照" = some true := by
  simp [ready_c72ecc48ed37_6, List.all_eq_true, and_assoc]
example : ready_c72ecc48ed37_6 true true false (fun _ _ _ => some true) = true := by decide
example : ready_c72ecc48ed37_6 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_c72ecc48ed37_6 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_c72ecc48ed37_6 true true true (fun _ _ _ => some true) = false := by decide
example : ready_c72ecc48ed37_6 false true false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第三十二条（节选）　按照国家、自治区的有关规定
地方条文所列复数依据的逐项核对
-/
def bases_568236a136d9_32 : List String := ["国家", "自治区"]
def ready_568236a136d9_32 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_568236a136d9_32.all fun level => evidence level "的有关规定" "按照" == some true)
theorem rule_568236a136d9_32 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_568236a136d9_32 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_568236a136d9_32, r level "的有关规定" "按照" = some true := by
  simp [ready_568236a136d9_32, List.all_eq_true, and_assoc]
example : ready_568236a136d9_32 true true false (fun _ _ _ => some true) = true := by decide
example : ready_568236a136d9_32 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_568236a136d9_32 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_568236a136d9_32 true true true (fun _ _ _ => some true) = false := by decide
example : ready_568236a136d9_32 false true false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第五十一条（节选）　应当符合国家的有关规定
明示义务与依据的逐项核对
-/
def bases_ffdad61ffdf1_51 : List String := ["国家"]
def ready_ffdad61ffdf1_51 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_ffdad61ffdf1_51.all fun level => evidence level "的有关规定" "应当符合" == some true)
theorem rule_ffdad61ffdf1_51 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_ffdad61ffdf1_51 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_ffdad61ffdf1_51, r level "的有关规定" "应当符合" = some true := by
  simp [ready_ffdad61ffdf1_51, List.all_eq_true, and_assoc]
example : ready_ffdad61ffdf1_51 true true false (fun _ _ _ => some true) = true := by decide
example : ready_ffdad61ffdf1_51 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_ffdad61ffdf1_51 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_ffdad61ffdf1_51 true true true (fun _ _ _ => some true) = false := by decide
example : ready_ffdad61ffdf1_51 false true false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第十九条（节选）　按照国家和自治区规定
地方条文所列复数依据的逐项核对
-/
def bases_7bc53df7de51_19 : List String := ["国家", "自治区"]
def ready_7bc53df7de51_19 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_7bc53df7de51_19.all fun level => evidence level "规定" "按照" == some true)
theorem rule_7bc53df7de51_19 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_7bc53df7de51_19 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_7bc53df7de51_19, r level "规定" "按照" = some true := by
  simp [ready_7bc53df7de51_19, List.all_eq_true, and_assoc]
example : ready_7bc53df7de51_19 true true false (fun _ _ _ => some true) = true := by decide
example : ready_7bc53df7de51_19 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_7bc53df7de51_19 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_7bc53df7de51_19 true true true (fun _ _ _ => some true) = false := by decide
example : ready_7bc53df7de51_19 false true false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第五十九条（节选）　按照国家和自治区有关规定
地方条文所列复数依据的逐项核对
-/
def bases_fc4f32a08667_59 : List String := ["国家", "自治区"]
def ready_fc4f32a08667_59 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_fc4f32a08667_59.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_fc4f32a08667_59 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_fc4f32a08667_59 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_fc4f32a08667_59, r level "有关规定" "按照" = some true := by
  simp [ready_fc4f32a08667_59, List.all_eq_true, and_assoc]
example : ready_fc4f32a08667_59 true true false (fun _ _ _ => some true) = true := by decide
example : ready_fc4f32a08667_59 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_fc4f32a08667_59 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_fc4f32a08667_59 true true true (fun _ _ _ => some true) = false := by decide
example : ready_fc4f32a08667_59 false true false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第十七条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_f0b12360e673_17 : List String := ["国家"]
def ready_f0b12360e673_17 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_f0b12360e673_17.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_f0b12360e673_17 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_f0b12360e673_17 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_f0b12360e673_17, r level "有关规定" "应当按照" = some true := by
  simp [ready_f0b12360e673_17, List.all_eq_true, and_assoc]
example : ready_f0b12360e673_17 true true false (fun _ _ _ => some true) = true := by decide
example : ready_f0b12360e673_17 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_f0b12360e673_17 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_f0b12360e673_17 true true true (fun _ _ _ => some true) = false := by decide
example : ready_f0b12360e673_17 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
