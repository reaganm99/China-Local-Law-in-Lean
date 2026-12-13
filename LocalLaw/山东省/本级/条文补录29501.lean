import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第二十七条（节选）　应当符合国家有关标准
明示义务与依据的逐项核对
-/
def bases_15bfaf706842_27 : List String := ["国家"]
def ready_15bfaf706842_27 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_15bfaf706842_27.all fun level => evidence level "有关标准" "应当符合" == some true)
theorem rule_15bfaf706842_27 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_15bfaf706842_27 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_15bfaf706842_27, r level "有关标准" "应当符合" = some true := by
  simp [ready_15bfaf706842_27, List.all_eq_true, and_assoc]
example : ready_15bfaf706842_27 true true false (fun _ _ _ => some true) = true := by decide
example : ready_15bfaf706842_27 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_15bfaf706842_27 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_15bfaf706842_27 true true true (fun _ _ _ => some true) = false := by decide
example : ready_15bfaf706842_27 false true false (fun _ _ _ => some true) = false := by decide

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第二十九条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_0ee12b4ac75d_29 : List String := ["国家", "省"]
def ready_0ee12b4ac75d_29 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_0ee12b4ac75d_29.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_0ee12b4ac75d_29 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_0ee12b4ac75d_29 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_0ee12b4ac75d_29, r level "有关规定" "按照" = some true := by
  simp [ready_0ee12b4ac75d_29, List.all_eq_true, and_assoc]
example : ready_0ee12b4ac75d_29 true true false (fun _ _ _ => some true) = true := by decide
example : ready_0ee12b4ac75d_29 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_0ee12b4ac75d_29 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_0ee12b4ac75d_29 true true true (fun _ _ _ => some true) = false := by decide
example : ready_0ee12b4ac75d_29 false true false (fun _ _ _ => some true) = false := by decide

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第二十一条（节选）　按照国家和省规定
地方条文所列复数依据的逐项核对
-/
def bases_0a7041358959_21 : List String := ["国家", "省"]
def ready_0a7041358959_21 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_0a7041358959_21.all fun level => evidence level "规定" "按照" == some true)
theorem rule_0a7041358959_21 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_0a7041358959_21 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_0a7041358959_21, r level "规定" "按照" = some true := by
  simp [ready_0a7041358959_21, List.all_eq_true, and_assoc]
example : ready_0a7041358959_21 true true false (fun _ _ _ => some true) = true := by decide
example : ready_0a7041358959_21 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_0a7041358959_21 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_0a7041358959_21 true true true (fun _ _ _ => some true) = false := by decide
example : ready_0a7041358959_21 false true false (fun _ _ _ => some true) = false := by decide

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第十一条（节选）　必须按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_79f283f17670_11 : List String := ["国家"]
def ready_79f283f17670_11 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_79f283f17670_11.all fun level => evidence level "有关规定" "必须按照" == some true)
theorem rule_79f283f17670_11 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_79f283f17670_11 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_79f283f17670_11, r level "有关规定" "必须按照" = some true := by
  simp [ready_79f283f17670_11, List.all_eq_true, and_assoc]
example : ready_79f283f17670_11 true true false (fun _ _ _ => some true) = true := by decide
example : ready_79f283f17670_11 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_79f283f17670_11 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_79f283f17670_11 true true true (fun _ _ _ => some true) = false := by decide
example : ready_79f283f17670_11 false true false (fun _ _ _ => some true) = false := by decide

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第十条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_264d51e8f2ad_10 : List String := ["国家", "省"]
def ready_264d51e8f2ad_10 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_264d51e8f2ad_10.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_264d51e8f2ad_10 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_264d51e8f2ad_10 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_264d51e8f2ad_10, r level "有关规定" "按照" = some true := by
  simp [ready_264d51e8f2ad_10, List.all_eq_true, and_assoc]
example : ready_264d51e8f2ad_10 true true false (fun _ _ _ => some true) = true := by decide
example : ready_264d51e8f2ad_10 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_264d51e8f2ad_10 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_264d51e8f2ad_10 true true true (fun _ _ _ => some true) = false := by decide
example : ready_264d51e8f2ad_10 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
