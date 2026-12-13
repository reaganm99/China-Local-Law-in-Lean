import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第十七条（节选）　应当符合国家和省规定
明示义务与依据的逐项核对
-/
def bases_27bf1934bd0d_17 : List String := ["国家", "省"]
def ready_27bf1934bd0d_17 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_27bf1934bd0d_17.all fun level => evidence level "规定" "应当符合" == some true)
theorem rule_27bf1934bd0d_17 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_27bf1934bd0d_17 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_27bf1934bd0d_17, r level "规定" "应当符合" = some true := by
  simp [ready_27bf1934bd0d_17, List.all_eq_true, and_assoc]
example : ready_27bf1934bd0d_17 true true false (fun _ _ _ => some true) = true := by decide
example : ready_27bf1934bd0d_17 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_27bf1934bd0d_17 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_27bf1934bd0d_17 true true true (fun _ _ _ => some true) = false := by decide
example : ready_27bf1934bd0d_17 false true false (fun _ _ _ => some true) = false := by decide

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第七条（节选）　应当按照国家和本省有关规定
明示义务与依据的逐项核对
-/
def bases_e2edd1c806f3_7 : List String := ["国家", "本省"]
def ready_e2edd1c806f3_7 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_e2edd1c806f3_7.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_e2edd1c806f3_7 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_e2edd1c806f3_7 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_e2edd1c806f3_7, r level "有关规定" "应当按照" = some true := by
  simp [ready_e2edd1c806f3_7, List.all_eq_true, and_assoc]
example : ready_e2edd1c806f3_7 true true false (fun _ _ _ => some true) = true := by decide
example : ready_e2edd1c806f3_7 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_e2edd1c806f3_7 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_e2edd1c806f3_7 true true true (fun _ _ _ => some true) = false := by decide
example : ready_e2edd1c806f3_7 false true false (fun _ _ _ => some true) = false := by decide

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第二十六条（节选）　符合国家和本省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_4fc0fa2ae057_26 : List String := ["国家", "本省"]
def ready_4fc0fa2ae057_26 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_4fc0fa2ae057_26.all fun level => evidence level "有关规定" "符合" == some true)
theorem rule_4fc0fa2ae057_26 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_4fc0fa2ae057_26 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_4fc0fa2ae057_26, r level "有关规定" "符合" = some true := by
  simp [ready_4fc0fa2ae057_26, List.all_eq_true, and_assoc]
example : ready_4fc0fa2ae057_26 true true false (fun _ _ _ => some true) = true := by decide
example : ready_4fc0fa2ae057_26 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_4fc0fa2ae057_26 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_4fc0fa2ae057_26 true true true (fun _ _ _ => some true) = false := by decide
example : ready_4fc0fa2ae057_26 false true false (fun _ _ _ => some true) = false := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第四十六条（节选）　按照国家及省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_e318118f0e45_46 : List String := ["国家", "省"]
def ready_e318118f0e45_46 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_e318118f0e45_46.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_e318118f0e45_46 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_e318118f0e45_46 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_e318118f0e45_46, r level "有关规定" "按照" = some true := by
  simp [ready_e318118f0e45_46, List.all_eq_true, and_assoc]
example : ready_e318118f0e45_46 true true false (fun _ _ _ => some true) = true := by decide
example : ready_e318118f0e45_46 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_e318118f0e45_46 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_e318118f0e45_46 true true true (fun _ _ _ => some true) = false := by decide
example : ready_e318118f0e45_46 false true false (fun _ _ _ => some true) = false := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第十四条（节选）　依照法律、法规和本省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_eaf6eb99cbef_14 : List String := ["法律", "法规", "本省"]
def ready_eaf6eb99cbef_14 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_eaf6eb99cbef_14.all fun level => evidence level "有关规定" "依照" == some true)
theorem rule_eaf6eb99cbef_14 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_eaf6eb99cbef_14 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_eaf6eb99cbef_14, r level "有关规定" "依照" = some true := by
  simp [ready_eaf6eb99cbef_14, List.all_eq_true, and_assoc]
example : ready_eaf6eb99cbef_14 true true false (fun _ _ _ => some true) = true := by decide
example : ready_eaf6eb99cbef_14 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_eaf6eb99cbef_14 true true false (fun l _ _ => some (l != "法律")) = false := by decide
example : ready_eaf6eb99cbef_14 true true true (fun _ _ _ => some true) = false := by decide
example : ready_eaf6eb99cbef_14 false true false (fun _ _ _ => some true) = false := by decide

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第九条（节选）　应当按照国家和省有关规定
明示义务与依据的逐项核对
-/
def bases_061885a49bbc_9 : List String := ["国家", "省"]
def ready_061885a49bbc_9 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_061885a49bbc_9.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_061885a49bbc_9 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_061885a49bbc_9 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_061885a49bbc_9, r level "有关规定" "应当按照" = some true := by
  simp [ready_061885a49bbc_9, List.all_eq_true, and_assoc]
example : ready_061885a49bbc_9 true true false (fun _ _ _ => some true) = true := by decide
example : ready_061885a49bbc_9 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_061885a49bbc_9 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_061885a49bbc_9 true true true (fun _ _ _ => some true) = false := by decide
example : ready_061885a49bbc_9 false true false (fun _ _ _ => some true) = false := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第二十二条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_57b3eac4a48f_22 : List String := ["国家", "省"]
def ready_57b3eac4a48f_22 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_57b3eac4a48f_22.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_57b3eac4a48f_22 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_57b3eac4a48f_22 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_57b3eac4a48f_22, r level "有关规定" "按照" = some true := by
  simp [ready_57b3eac4a48f_22, List.all_eq_true, and_assoc]
example : ready_57b3eac4a48f_22 true true false (fun _ _ _ => some true) = true := by decide
example : ready_57b3eac4a48f_22 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_57b3eac4a48f_22 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_57b3eac4a48f_22 true true true (fun _ _ _ => some true) = false := by decide
example : ready_57b3eac4a48f_22 false true false (fun _ _ _ => some true) = false := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第十条（节选）　按照国家和本省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_af7a4912421b_10 : List String := ["国家", "本省"]
def ready_af7a4912421b_10 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_af7a4912421b_10.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_af7a4912421b_10 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_af7a4912421b_10 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_af7a4912421b_10, r level "有关规定" "按照" = some true := by
  simp [ready_af7a4912421b_10, List.all_eq_true, and_assoc]
example : ready_af7a4912421b_10 true true false (fun _ _ _ => some true) = true := by decide
example : ready_af7a4912421b_10 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_af7a4912421b_10 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_af7a4912421b_10 true true true (fun _ _ _ => some true) = false := by decide
example : ready_af7a4912421b_10 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
