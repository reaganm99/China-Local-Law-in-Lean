import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第十三条（节选）　按照国家和本市有关规定
地方条文所列复数依据的逐项核对
-/
def bases_28c4a859cadc_13 : List String := ["国家", "本市"]
def ready_28c4a859cadc_13 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_28c4a859cadc_13.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_28c4a859cadc_13 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_28c4a859cadc_13 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_28c4a859cadc_13, r level "有关规定" "按照" = some true := by
  simp [ready_28c4a859cadc_13, List.all_eq_true, and_assoc]
example : ready_28c4a859cadc_13 true true false (fun _ _ _ => some true) = true := by decide
example : ready_28c4a859cadc_13 true true false (fun l _ _ => if l == "本市" then none else some true) = false := by decide
example : ready_28c4a859cadc_13 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_28c4a859cadc_13 true true true (fun _ _ _ => some true) = false := by decide
example : ready_28c4a859cadc_13 false true false (fun _ _ _ => some true) = false := by decide

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第二十五条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_8babb139263a_25 : List String := ["国家"]
def ready_8babb139263a_25 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_8babb139263a_25.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_8babb139263a_25 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_8babb139263a_25 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_8babb139263a_25, r level "规定" "应当按照" = some true := by
  simp [ready_8babb139263a_25, List.all_eq_true, and_assoc]
example : ready_8babb139263a_25 true true false (fun _ _ _ => some true) = true := by decide
example : ready_8babb139263a_25 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_8babb139263a_25 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_8babb139263a_25 true true true (fun _ _ _ => some true) = false := by decide
example : ready_8babb139263a_25 false true false (fun _ _ _ => some true) = false := by decide

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第四十三条（节选）　按照国家和本市有关规定
地方条文所列复数依据的逐项核对
-/
def bases_61edc11408c6_43 : List String := ["国家", "本市"]
def ready_61edc11408c6_43 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_61edc11408c6_43.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_61edc11408c6_43 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_61edc11408c6_43 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_61edc11408c6_43, r level "有关规定" "按照" = some true := by
  simp [ready_61edc11408c6_43, List.all_eq_true, and_assoc]
example : ready_61edc11408c6_43 true true false (fun _ _ _ => some true) = true := by decide
example : ready_61edc11408c6_43 true true false (fun l _ _ => if l == "本市" then none else some true) = false := by decide
example : ready_61edc11408c6_43 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_61edc11408c6_43 true true true (fun _ _ _ => some true) = false := by decide
example : ready_61edc11408c6_43 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
