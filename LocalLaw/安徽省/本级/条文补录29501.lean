import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第二十条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_bf5cddcf6d71_20 : List String := ["国家", "省"]
def ready_bf5cddcf6d71_20 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_bf5cddcf6d71_20.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_bf5cddcf6d71_20 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_bf5cddcf6d71_20 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_bf5cddcf6d71_20, r level "有关规定" "按照" = some true := by
  simp [ready_bf5cddcf6d71_20, List.all_eq_true, and_assoc]
example : ready_bf5cddcf6d71_20 true true false (fun _ _ _ => some true) = true := by decide
example : ready_bf5cddcf6d71_20 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_bf5cddcf6d71_20 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_bf5cddcf6d71_20 true true true (fun _ _ _ => some true) = false := by decide
example : ready_bf5cddcf6d71_20 false true false (fun _ _ _ => some true) = false := by decide

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第八条（节选）　应当按国家有关规定
明示义务与依据的逐项核对
-/
def bases_13d312b14424_8 : List String := ["国家"]
def ready_13d312b14424_8 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_13d312b14424_8.all fun level => evidence level "有关规定" "应当按" == some true)
theorem rule_13d312b14424_8 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_13d312b14424_8 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_13d312b14424_8, r level "有关规定" "应当按" = some true := by
  simp [ready_13d312b14424_8, List.all_eq_true, and_assoc]
example : ready_13d312b14424_8 true true false (fun _ _ _ => some true) = true := by decide
example : ready_13d312b14424_8 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_13d312b14424_8 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_13d312b14424_8 true true true (fun _ _ _ => some true) = false := by decide
example : ready_13d312b14424_8 false true false (fun _ _ _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第六条（节选）　依照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_5c36008aaeb7_6 : List String := ["国家", "省"]
def ready_5c36008aaeb7_6 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_5c36008aaeb7_6.all fun level => evidence level "有关规定" "依照" == some true)
theorem rule_5c36008aaeb7_6 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_5c36008aaeb7_6 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_5c36008aaeb7_6, r level "有关规定" "依照" = some true := by
  simp [ready_5c36008aaeb7_6, List.all_eq_true, and_assoc]
example : ready_5c36008aaeb7_6 true true false (fun _ _ _ => some true) = true := by decide
example : ready_5c36008aaeb7_6 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_5c36008aaeb7_6 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_5c36008aaeb7_6 true true true (fun _ _ _ => some true) = false := by decide
example : ready_5c36008aaeb7_6 false true false (fun _ _ _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第八条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_5c36008aaeb7_8 : List String := ["国家", "省"]
def ready_5c36008aaeb7_8 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_5c36008aaeb7_8.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_5c36008aaeb7_8 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_5c36008aaeb7_8 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_5c36008aaeb7_8, r level "有关规定" "按照" = some true := by
  simp [ready_5c36008aaeb7_8, List.all_eq_true, and_assoc]
example : ready_5c36008aaeb7_8 true true false (fun _ _ _ => some true) = true := by decide
example : ready_5c36008aaeb7_8 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_5c36008aaeb7_8 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_5c36008aaeb7_8 true true true (fun _ _ _ => some true) = false := by decide
example : ready_5c36008aaeb7_8 false true false (fun _ _ _ => some true) = false := by decide

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第三十条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_95cb8e645411_30 : List String := ["国家", "省"]
def ready_95cb8e645411_30 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_95cb8e645411_30.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_95cb8e645411_30 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_95cb8e645411_30 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_95cb8e645411_30, r level "有关规定" "按照" = some true := by
  simp [ready_95cb8e645411_30, List.all_eq_true, and_assoc]
example : ready_95cb8e645411_30 true true false (fun _ _ _ => some true) = true := by decide
example : ready_95cb8e645411_30 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_95cb8e645411_30 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_95cb8e645411_30 true true true (fun _ _ _ => some true) = false := by decide
example : ready_95cb8e645411_30 false true false (fun _ _ _ => some true) = false := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第四十二条（节选）　应当按照国家和省有关规定
明示义务与依据的逐项核对
-/
def bases_f2a9deaf6849_42 : List String := ["国家", "省"]
def ready_f2a9deaf6849_42 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_f2a9deaf6849_42.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_f2a9deaf6849_42 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_f2a9deaf6849_42 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_f2a9deaf6849_42, r level "有关规定" "应当按照" = some true := by
  simp [ready_f2a9deaf6849_42, List.all_eq_true, and_assoc]
example : ready_f2a9deaf6849_42 true true false (fun _ _ _ => some true) = true := by decide
example : ready_f2a9deaf6849_42 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_f2a9deaf6849_42 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_f2a9deaf6849_42 true true true (fun _ _ _ => some true) = false := by decide
example : ready_f2a9deaf6849_42 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
