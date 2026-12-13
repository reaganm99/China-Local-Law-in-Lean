import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文节选
第九条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_44f9854dd5e5_9 : List String := ["国家"]
def ready_44f9854dd5e5_9 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_44f9854dd5e5_9.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_44f9854dd5e5_9 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_44f9854dd5e5_9 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_44f9854dd5e5_9, r level "有关规定" "应当按照" = some true := by
  simp [ready_44f9854dd5e5_9, List.all_eq_true, and_assoc]
example : ready_44f9854dd5e5_9 true true false (fun _ _ _ => some true) = true := by decide
example : ready_44f9854dd5e5_9 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_44f9854dd5e5_9 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_44f9854dd5e5_9 true true true (fun _ _ _ => some true) = false := by decide
example : ready_44f9854dd5e5_9 false true false (fun _ _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第十六条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_d836c11ece02_16 : List String := ["国家"]
def ready_d836c11ece02_16 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_d836c11ece02_16.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_d836c11ece02_16 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_d836c11ece02_16 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_d836c11ece02_16, r level "有关规定" "应当按照" = some true := by
  simp [ready_d836c11ece02_16, List.all_eq_true, and_assoc]
example : ready_d836c11ece02_16 true true false (fun _ _ _ => some true) = true := by decide
example : ready_d836c11ece02_16 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_d836c11ece02_16 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_d836c11ece02_16 true true true (fun _ _ _ => some true) = false := by decide
example : ready_d836c11ece02_16 false true false (fun _ _ _ => some true) = false := by decide

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第十六条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_796b1feae33f_16 : List String := ["国家"]
def ready_796b1feae33f_16 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_796b1feae33f_16.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_796b1feae33f_16 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_796b1feae33f_16 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_796b1feae33f_16, r level "有关规定" "应当按照" = some true := by
  simp [ready_796b1feae33f_16, List.all_eq_true, and_assoc]
example : ready_796b1feae33f_16 true true false (fun _ _ _ => some true) = true := by decide
example : ready_796b1feae33f_16 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_796b1feae33f_16 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_796b1feae33f_16 true true true (fun _ _ _ => some true) = false := by decide
example : ready_796b1feae33f_16 false true false (fun _ _ _ => some true) = false := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第四条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_6541e4dba106_4 : List String := ["国家"]
def ready_6541e4dba106_4 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_6541e4dba106_4.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_6541e4dba106_4 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_6541e4dba106_4 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_6541e4dba106_4, r level "有关规定" "应当按照" = some true := by
  simp [ready_6541e4dba106_4, List.all_eq_true, and_assoc]
example : ready_6541e4dba106_4 true true false (fun _ _ _ => some true) = true := by decide
example : ready_6541e4dba106_4 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_6541e4dba106_4 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_6541e4dba106_4 true true true (fun _ _ _ => some true) = false := by decide
example : ready_6541e4dba106_4 false true false (fun _ _ _ => some true) = false := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第十二条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_6541e4dba106_12 : List String := ["国家"]
def ready_6541e4dba106_12 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_6541e4dba106_12.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_6541e4dba106_12 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_6541e4dba106_12 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_6541e4dba106_12, r level "规定" "应当按照" = some true := by
  simp [ready_6541e4dba106_12, List.all_eq_true, and_assoc]
example : ready_6541e4dba106_12 true true false (fun _ _ _ => some true) = true := by decide
example : ready_6541e4dba106_12 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_6541e4dba106_12 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_6541e4dba106_12 true true true (fun _ _ _ => some true) = false := by decide
example : ready_6541e4dba106_12 false true false (fun _ _ _ => some true) = false := by decide

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第二十条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_59148009aa74_20 : List String := ["国家", "省"]
def ready_59148009aa74_20 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_59148009aa74_20.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_59148009aa74_20 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_59148009aa74_20 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_59148009aa74_20, r level "有关规定" "按照" = some true := by
  simp [ready_59148009aa74_20, List.all_eq_true, and_assoc]
example : ready_59148009aa74_20 true true false (fun _ _ _ => some true) = true := by decide
example : ready_59148009aa74_20 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_59148009aa74_20 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_59148009aa74_20 true true true (fun _ _ _ => some true) = false := by decide
example : ready_59148009aa74_20 false true false (fun _ _ _ => some true) = false := by decide

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第八条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_b42ffe59787e_8 : List String := ["国家"]
def ready_b42ffe59787e_8 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_b42ffe59787e_8.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_b42ffe59787e_8 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_b42ffe59787e_8 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_b42ffe59787e_8, r level "规定" "应当按照" = some true := by
  simp [ready_b42ffe59787e_8, List.all_eq_true, and_assoc]
example : ready_b42ffe59787e_8 true true false (fun _ _ _ => some true) = true := by decide
example : ready_b42ffe59787e_8 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_b42ffe59787e_8 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_b42ffe59787e_8 true true true (fun _ _ _ => some true) = false := by decide
example : ready_b42ffe59787e_8 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
