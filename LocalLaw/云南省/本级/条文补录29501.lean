import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第十一条（节选）　按照国家和省的规定
地方条文所列复数依据的逐项核对
-/
def bases_423421a802a5_11 : List String := ["国家", "省"]
def ready_423421a802a5_11 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_423421a802a5_11.all fun level => evidence level "的规定" "按照" == some true)
theorem rule_423421a802a5_11 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_423421a802a5_11 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_423421a802a5_11, r level "的规定" "按照" = some true := by
  simp [ready_423421a802a5_11, List.all_eq_true, and_assoc]
example : ready_423421a802a5_11 true true false (fun _ _ _ => some true) = true := by decide
example : ready_423421a802a5_11 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_423421a802a5_11 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_423421a802a5_11 true true true (fun _ _ _ => some true) = false := by decide
example : ready_423421a802a5_11 false true false (fun _ _ _ => some true) = false := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第十二条（节选）　依照国家和省的规定
地方条文所列复数依据的逐项核对
-/
def bases_423421a802a5_12 : List String := ["国家", "省"]
def ready_423421a802a5_12 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_423421a802a5_12.all fun level => evidence level "的规定" "依照" == some true)
theorem rule_423421a802a5_12 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_423421a802a5_12 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_423421a802a5_12, r level "的规定" "依照" = some true := by
  simp [ready_423421a802a5_12, List.all_eq_true, and_assoc]
example : ready_423421a802a5_12 true true false (fun _ _ _ => some true) = true := by decide
example : ready_423421a802a5_12 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_423421a802a5_12 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_423421a802a5_12 true true true (fun _ _ _ => some true) = false := by decide
example : ready_423421a802a5_12 false true false (fun _ _ _ => some true) = false := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第十八条（节选）　应当按照国家和省的规定
明示义务与依据的逐项核对
-/
def bases_423421a802a5_18 : List String := ["国家", "省"]
def ready_423421a802a5_18 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_423421a802a5_18.all fun level => evidence level "的规定" "应当按照" == some true)
theorem rule_423421a802a5_18 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_423421a802a5_18 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_423421a802a5_18, r level "的规定" "应当按照" = some true := by
  simp [ready_423421a802a5_18, List.all_eq_true, and_assoc]
example : ready_423421a802a5_18 true true false (fun _ _ _ => some true) = true := by decide
example : ready_423421a802a5_18 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_423421a802a5_18 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_423421a802a5_18 true true true (fun _ _ _ => some true) = false := by decide
example : ready_423421a802a5_18 false true false (fun _ _ _ => some true) = false := by decide

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第三十五条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_517a249f2352_35 : List String := ["国家"]
def ready_517a249f2352_35 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_517a249f2352_35.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_517a249f2352_35 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_517a249f2352_35 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_517a249f2352_35, r level "规定" "应当按照" = some true := by
  simp [ready_517a249f2352_35, List.all_eq_true, and_assoc]
example : ready_517a249f2352_35 true true false (fun _ _ _ => some true) = true := by decide
example : ready_517a249f2352_35 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_517a249f2352_35 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_517a249f2352_35 true true true (fun _ _ _ => some true) = false := by decide
example : ready_517a249f2352_35 false true false (fun _ _ _ => some true) = false := by decide

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第十四条（节选）　按照法律、法规、规章的规定
地方条文所列复数依据的逐项核对
-/
def bases_a6c1c93fcfac_14 : List String := ["法律", "法规", "规章"]
def ready_a6c1c93fcfac_14 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_a6c1c93fcfac_14.all fun level => evidence level "的规定" "按照" == some true)
theorem rule_a6c1c93fcfac_14 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_a6c1c93fcfac_14 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_a6c1c93fcfac_14, r level "的规定" "按照" = some true := by
  simp [ready_a6c1c93fcfac_14, List.all_eq_true, and_assoc]
example : ready_a6c1c93fcfac_14 true true false (fun _ _ _ => some true) = true := by decide
example : ready_a6c1c93fcfac_14 true true false (fun l _ _ => if l == "规章" then none else some true) = false := by decide
example : ready_a6c1c93fcfac_14 true true false (fun l _ _ => some (l != "法律")) = false := by decide
example : ready_a6c1c93fcfac_14 true true true (fun _ _ _ => some true) = false := by decide
example : ready_a6c1c93fcfac_14 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
