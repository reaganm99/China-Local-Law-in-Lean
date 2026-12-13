import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第十七条（节选）　应当按国家和省规定
明示义务与依据的逐项核对
-/
def bases_7b8e5a0b6768_17 : List String := ["国家", "省"]
def ready_7b8e5a0b6768_17 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_7b8e5a0b6768_17.all fun level => evidence level "规定" "应当按" == some true)
theorem rule_7b8e5a0b6768_17 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_7b8e5a0b6768_17 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_7b8e5a0b6768_17, r level "规定" "应当按" = some true := by
  simp [ready_7b8e5a0b6768_17, List.all_eq_true, and_assoc]
example : ready_7b8e5a0b6768_17 true true false (fun _ _ _ => some true) = true := by decide
example : ready_7b8e5a0b6768_17 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_7b8e5a0b6768_17 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_7b8e5a0b6768_17 true true true (fun _ _ _ => some true) = false := by decide
example : ready_7b8e5a0b6768_17 false true false (fun _ _ _ => some true) = false := by decide

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第十条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_60469e0e59da_10 : List String := ["国家", "省"]
def ready_60469e0e59da_10 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_60469e0e59da_10.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_60469e0e59da_10 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_60469e0e59da_10 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_60469e0e59da_10, r level "有关规定" "按照" = some true := by
  simp [ready_60469e0e59da_10, List.all_eq_true, and_assoc]
example : ready_60469e0e59da_10 true true false (fun _ _ _ => some true) = true := by decide
example : ready_60469e0e59da_10 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_60469e0e59da_10 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_60469e0e59da_10 true true true (fun _ _ _ => some true) = false := by decide
example : ready_60469e0e59da_10 false true false (fun _ _ _ => some true) = false := by decide

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第十二条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_5ef15016643f_12 : List String := ["国家"]
def ready_5ef15016643f_12 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_5ef15016643f_12.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_5ef15016643f_12 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_5ef15016643f_12 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_5ef15016643f_12, r level "有关规定" "应当按照" = some true := by
  simp [ready_5ef15016643f_12, List.all_eq_true, and_assoc]
example : ready_5ef15016643f_12 true true false (fun _ _ _ => some true) = true := by decide
example : ready_5ef15016643f_12 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_5ef15016643f_12 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_5ef15016643f_12 true true true (fun _ _ _ => some true) = false := by decide
example : ready_5ef15016643f_12 false true false (fun _ _ _ => some true) = false := by decide

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第十条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_016e878c4211_10 : List String := ["国家", "省"]
def ready_016e878c4211_10 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_016e878c4211_10.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_016e878c4211_10 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_016e878c4211_10 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_016e878c4211_10, r level "有关规定" "按照" = some true := by
  simp [ready_016e878c4211_10, List.all_eq_true, and_assoc]
example : ready_016e878c4211_10 true true false (fun _ _ _ => some true) = true := by decide
example : ready_016e878c4211_10 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_016e878c4211_10 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_016e878c4211_10 true true true (fun _ _ _ => some true) = false := by decide
example : ready_016e878c4211_10 false true false (fun _ _ _ => some true) = false := by decide

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第十九条（节选）　应当符合国家和省的有关规定
明示义务与依据的逐项核对
-/
def bases_91b31d7a41ce_19 : List String := ["国家", "省"]
def ready_91b31d7a41ce_19 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_91b31d7a41ce_19.all fun level => evidence level "的有关规定" "应当符合" == some true)
theorem rule_91b31d7a41ce_19 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_91b31d7a41ce_19 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_91b31d7a41ce_19, r level "的有关规定" "应当符合" = some true := by
  simp [ready_91b31d7a41ce_19, List.all_eq_true, and_assoc]
example : ready_91b31d7a41ce_19 true true false (fun _ _ _ => some true) = true := by decide
example : ready_91b31d7a41ce_19 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_91b31d7a41ce_19 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_91b31d7a41ce_19 true true true (fun _ _ _ => some true) = false := by decide
example : ready_91b31d7a41ce_19 false true false (fun _ _ _ => some true) = false := by decide

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第二十五条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_d20e77ef9e0b_25 : List String := ["国家", "省"]
def ready_d20e77ef9e0b_25 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_d20e77ef9e0b_25.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_d20e77ef9e0b_25 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_d20e77ef9e0b_25 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_d20e77ef9e0b_25, r level "有关规定" "按照" = some true := by
  simp [ready_d20e77ef9e0b_25, List.all_eq_true, and_assoc]
example : ready_d20e77ef9e0b_25 true true false (fun _ _ _ => some true) = true := by decide
example : ready_d20e77ef9e0b_25 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_d20e77ef9e0b_25 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_d20e77ef9e0b_25 true true true (fun _ _ _ => some true) = false := by decide
example : ready_d20e77ef9e0b_25 false true false (fun _ _ _ => some true) = false := by decide

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第四十五条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_5bf8b144e547_45 : List String := ["国家", "省"]
def ready_5bf8b144e547_45 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_5bf8b144e547_45.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_5bf8b144e547_45 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_5bf8b144e547_45 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_5bf8b144e547_45, r level "有关规定" "按照" = some true := by
  simp [ready_5bf8b144e547_45, List.all_eq_true, and_assoc]
example : ready_5bf8b144e547_45 true true false (fun _ _ _ => some true) = true := by decide
example : ready_5bf8b144e547_45 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_5bf8b144e547_45 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_5bf8b144e547_45 true true true (fun _ _ _ => some true) = false := by decide
example : ready_5bf8b144e547_45 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
