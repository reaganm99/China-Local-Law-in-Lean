import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第十条（节选）　按照国家和本省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_53829ec33b70_10 : List String := ["国家", "本省"]
def ready_53829ec33b70_10 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_53829ec33b70_10.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_53829ec33b70_10 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_53829ec33b70_10 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_53829ec33b70_10, r level "有关规定" "按照" = some true := by
  simp [ready_53829ec33b70_10, List.all_eq_true, and_assoc]
example : ready_53829ec33b70_10 true true false (fun _ _ _ => some true) = true := by decide
example : ready_53829ec33b70_10 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_53829ec33b70_10 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_53829ec33b70_10 true true true (fun _ _ _ => some true) = false := by decide
example : ready_53829ec33b70_10 false true false (fun _ _ _ => some true) = false := by decide

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第二十条（节选）　按照国家和本省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_53829ec33b70_20 : List String := ["国家", "本省"]
def ready_53829ec33b70_20 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_53829ec33b70_20.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_53829ec33b70_20 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_53829ec33b70_20 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_53829ec33b70_20, r level "有关规定" "按照" = some true := by
  simp [ready_53829ec33b70_20, List.all_eq_true, and_assoc]
example : ready_53829ec33b70_20 true true false (fun _ _ _ => some true) = true := by decide
example : ready_53829ec33b70_20 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_53829ec33b70_20 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_53829ec33b70_20 true true true (fun _ _ _ => some true) = false := by decide
example : ready_53829ec33b70_20 false true false (fun _ _ _ => some true) = false := by decide

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第二十六条（节选）　应当按照国家和省有关规定
明示义务与依据的逐项核对
-/
def bases_2fc163dd2369_26 : List String := ["国家", "省"]
def ready_2fc163dd2369_26 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_2fc163dd2369_26.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_2fc163dd2369_26 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_2fc163dd2369_26 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_2fc163dd2369_26, r level "有关规定" "应当按照" = some true := by
  simp [ready_2fc163dd2369_26, List.all_eq_true, and_assoc]
example : ready_2fc163dd2369_26 true true false (fun _ _ _ => some true) = true := by decide
example : ready_2fc163dd2369_26 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_2fc163dd2369_26 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_2fc163dd2369_26 true true true (fun _ _ _ => some true) = false := by decide
example : ready_2fc163dd2369_26 false true false (fun _ _ _ => some true) = false := by decide

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第四十四条（节选）　依照国家和本省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_67c069c82dd8_44 : List String := ["国家", "本省"]
def ready_67c069c82dd8_44 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_67c069c82dd8_44.all fun level => evidence level "有关规定" "依照" == some true)
theorem rule_67c069c82dd8_44 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_67c069c82dd8_44 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_67c069c82dd8_44, r level "有关规定" "依照" = some true := by
  simp [ready_67c069c82dd8_44, List.all_eq_true, and_assoc]
example : ready_67c069c82dd8_44 true true false (fun _ _ _ => some true) = true := by decide
example : ready_67c069c82dd8_44 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_67c069c82dd8_44 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_67c069c82dd8_44 true true true (fun _ _ _ => some true) = false := by decide
example : ready_67c069c82dd8_44 false true false (fun _ _ _ => some true) = false := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第五十七条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_7f6d626aee9b_57 : List String := ["国家"]
def ready_7f6d626aee9b_57 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_7f6d626aee9b_57.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_7f6d626aee9b_57 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_7f6d626aee9b_57 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_7f6d626aee9b_57, r level "规定" "应当按照" = some true := by
  simp [ready_7f6d626aee9b_57, List.all_eq_true, and_assoc]
example : ready_7f6d626aee9b_57 true true false (fun _ _ _ => some true) = true := by decide
example : ready_7f6d626aee9b_57 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_7f6d626aee9b_57 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_7f6d626aee9b_57 true true true (fun _ _ _ => some true) = false := by decide
example : ready_7f6d626aee9b_57 false true false (fun _ _ _ => some true) = false := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第四十八条（节选）　应当按照国家要求
明示义务与依据的逐项核对
-/
def bases_072129e34398_48 : List String := ["国家"]
def ready_072129e34398_48 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_072129e34398_48.all fun level => evidence level "要求" "应当按照" == some true)
theorem rule_072129e34398_48 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_072129e34398_48 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_072129e34398_48, r level "要求" "应当按照" = some true := by
  simp [ready_072129e34398_48, List.all_eq_true, and_assoc]
example : ready_072129e34398_48 true true false (fun _ _ _ => some true) = true := by decide
example : ready_072129e34398_48 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_072129e34398_48 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_072129e34398_48 true true true (fun _ _ _ => some true) = false := by decide
example : ready_072129e34398_48 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
