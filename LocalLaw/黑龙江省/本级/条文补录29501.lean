import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第十六条（节选）　应当符合法律、法规、规章的规定
明示义务与依据的逐项核对
-/
def bases_4291c2ce2b84_16 : List String := ["法律", "法规", "规章"]
def ready_4291c2ce2b84_16 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_4291c2ce2b84_16.all fun level => evidence level "的规定" "应当符合" == some true)
theorem rule_4291c2ce2b84_16 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_4291c2ce2b84_16 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_4291c2ce2b84_16, r level "的规定" "应当符合" = some true := by
  simp [ready_4291c2ce2b84_16, List.all_eq_true, and_assoc]
example : ready_4291c2ce2b84_16 true true false (fun _ _ _ => some true) = true := by decide
example : ready_4291c2ce2b84_16 true true false (fun l _ _ => if l == "规章" then none else some true) = false := by decide
example : ready_4291c2ce2b84_16 true true false (fun l _ _ => some (l != "法律")) = false := by decide
example : ready_4291c2ce2b84_16 true true true (fun _ _ _ => some true) = false := by decide
example : ready_4291c2ce2b84_16 false true false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第十七条（节选）　按照国家和省规定
地方条文所列复数依据的逐项核对
-/
def bases_a82d1d841bfd_17 : List String := ["国家", "省"]
def ready_a82d1d841bfd_17 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_a82d1d841bfd_17.all fun level => evidence level "规定" "按照" == some true)
theorem rule_a82d1d841bfd_17 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_a82d1d841bfd_17 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_a82d1d841bfd_17, r level "规定" "按照" = some true := by
  simp [ready_a82d1d841bfd_17, List.all_eq_true, and_assoc]
example : ready_a82d1d841bfd_17 true true false (fun _ _ _ => some true) = true := by decide
example : ready_a82d1d841bfd_17 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_a82d1d841bfd_17 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_a82d1d841bfd_17 true true true (fun _ _ _ => some true) = false := by decide
example : ready_a82d1d841bfd_17 false true false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第二十六条（节选）　应当符合国家规定
明示义务与依据的逐项核对
-/
def bases_0bad8bc0616e_26 : List String := ["国家"]
def ready_0bad8bc0616e_26 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_0bad8bc0616e_26.all fun level => evidence level "规定" "应当符合" == some true)
theorem rule_0bad8bc0616e_26 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_0bad8bc0616e_26 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_0bad8bc0616e_26, r level "规定" "应当符合" = some true := by
  simp [ready_0bad8bc0616e_26, List.all_eq_true, and_assoc]
example : ready_0bad8bc0616e_26 true true false (fun _ _ _ => some true) = true := by decide
example : ready_0bad8bc0616e_26 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_0bad8bc0616e_26 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_0bad8bc0616e_26 true true true (fun _ _ _ => some true) = false := by decide
example : ready_0bad8bc0616e_26 false true false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第三十九条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_8120980145dc_39 : List String := ["国家"]
def ready_8120980145dc_39 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_8120980145dc_39.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_8120980145dc_39 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_8120980145dc_39 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_8120980145dc_39, r level "有关规定" "应当按照" = some true := by
  simp [ready_8120980145dc_39, List.all_eq_true, and_assoc]
example : ready_8120980145dc_39 true true false (fun _ _ _ => some true) = true := by decide
example : ready_8120980145dc_39 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_8120980145dc_39 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_8120980145dc_39 true true true (fun _ _ _ => some true) = false := by decide
example : ready_8120980145dc_39 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
