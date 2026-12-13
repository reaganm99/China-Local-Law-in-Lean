import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第五十六条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_583625fa1c80_56 : List String := ["国家", "省"]
def ready_583625fa1c80_56 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_583625fa1c80_56.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_583625fa1c80_56 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_583625fa1c80_56 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_583625fa1c80_56, r level "有关规定" "按照" = some true := by
  simp [ready_583625fa1c80_56, List.all_eq_true, and_assoc]
example : ready_583625fa1c80_56 true true false (fun _ _ _ => some true) = true := by decide
example : ready_583625fa1c80_56 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_583625fa1c80_56 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_583625fa1c80_56 true true true (fun _ _ _ => some true) = false := by decide
example : ready_583625fa1c80_56 false true false (fun _ _ _ => some true) = false := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第四十三条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_0ff0fc08b1af_43 : List String := ["国家", "省"]
def ready_0ff0fc08b1af_43 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_0ff0fc08b1af_43.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_0ff0fc08b1af_43 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_0ff0fc08b1af_43 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_0ff0fc08b1af_43, r level "有关规定" "按照" = some true := by
  simp [ready_0ff0fc08b1af_43, List.all_eq_true, and_assoc]
example : ready_0ff0fc08b1af_43 true true false (fun _ _ _ => some true) = true := by decide
example : ready_0ff0fc08b1af_43 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_0ff0fc08b1af_43 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_0ff0fc08b1af_43 true true true (fun _ _ _ => some true) = false := by decide
example : ready_0ff0fc08b1af_43 false true false (fun _ _ _ => some true) = false := by decide

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第二十九条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_9dd445fd9ce9_29 : List String := ["国家", "省"]
def ready_9dd445fd9ce9_29 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_9dd445fd9ce9_29.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_9dd445fd9ce9_29 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_9dd445fd9ce9_29 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_9dd445fd9ce9_29, r level "有关规定" "按照" = some true := by
  simp [ready_9dd445fd9ce9_29, List.all_eq_true, and_assoc]
example : ready_9dd445fd9ce9_29 true true false (fun _ _ _ => some true) = true := by decide
example : ready_9dd445fd9ce9_29 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_9dd445fd9ce9_29 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_9dd445fd9ce9_29 true true true (fun _ _ _ => some true) = false := by decide
example : ready_9dd445fd9ce9_29 false true false (fun _ _ _ => some true) = false := by decide

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第十四条（节选）　按照国家、省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_ae5cdf40cfd9_14 : List String := ["国家", "省"]
def ready_ae5cdf40cfd9_14 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_ae5cdf40cfd9_14.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_ae5cdf40cfd9_14 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_ae5cdf40cfd9_14 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_ae5cdf40cfd9_14, r level "有关规定" "按照" = some true := by
  simp [ready_ae5cdf40cfd9_14, List.all_eq_true, and_assoc]
example : ready_ae5cdf40cfd9_14 true true false (fun _ _ _ => some true) = true := by decide
example : ready_ae5cdf40cfd9_14 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_ae5cdf40cfd9_14 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_ae5cdf40cfd9_14 true true true (fun _ _ _ => some true) = false := by decide
example : ready_ae5cdf40cfd9_14 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
