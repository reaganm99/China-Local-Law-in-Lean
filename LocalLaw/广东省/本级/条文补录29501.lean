import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第二十七条（节选）　按照国家和省的有关规定
地方条文所列复数依据的逐项核对
-/
def bases_15853e7aa7af_27 : List String := ["国家", "省"]
def ready_15853e7aa7af_27 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_15853e7aa7af_27.all fun level => evidence level "的有关规定" "按照" == some true)
theorem rule_15853e7aa7af_27 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_15853e7aa7af_27 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_15853e7aa7af_27, r level "的有关规定" "按照" = some true := by
  simp [ready_15853e7aa7af_27, List.all_eq_true, and_assoc]
example : ready_15853e7aa7af_27 true true false (fun _ _ _ => some true) = true := by decide
example : ready_15853e7aa7af_27 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_15853e7aa7af_27 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_15853e7aa7af_27 true true true (fun _ _ _ => some true) = false := by decide
example : ready_15853e7aa7af_27 false true false (fun _ _ _ => some true) = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第二十三条（节选）　应当按国家规定
明示义务与依据的逐项核对
-/
def bases_ffc39548f648_23 : List String := ["国家"]
def ready_ffc39548f648_23 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_ffc39548f648_23.all fun level => evidence level "规定" "应当按" == some true)
theorem rule_ffc39548f648_23 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_ffc39548f648_23 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_ffc39548f648_23, r level "规定" "应当按" = some true := by
  simp [ready_ffc39548f648_23, List.all_eq_true, and_assoc]
example : ready_ffc39548f648_23 true true false (fun _ _ _ => some true) = true := by decide
example : ready_ffc39548f648_23 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_ffc39548f648_23 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_ffc39548f648_23 true true true (fun _ _ _ => some true) = false := by decide
example : ready_ffc39548f648_23 false true false (fun _ _ _ => some true) = false := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第六十二条（节选）　按照国家和省的有关规定
地方条文所列复数依据的逐项核对
-/
def bases_bc79c915c2e6_62 : List String := ["国家", "省"]
def ready_bc79c915c2e6_62 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_bc79c915c2e6_62.all fun level => evidence level "的有关规定" "按照" == some true)
theorem rule_bc79c915c2e6_62 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_bc79c915c2e6_62 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_bc79c915c2e6_62, r level "的有关规定" "按照" = some true := by
  simp [ready_bc79c915c2e6_62, List.all_eq_true, and_assoc]
example : ready_bc79c915c2e6_62 true true false (fun _ _ _ => some true) = true := by decide
example : ready_bc79c915c2e6_62 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_bc79c915c2e6_62 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_bc79c915c2e6_62 true true true (fun _ _ _ => some true) = false := by decide
example : ready_bc79c915c2e6_62 false true false (fun _ _ _ => some true) = false := by decide

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第二十三条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_ff0f08617738_23 : List String := ["国家"]
def ready_ff0f08617738_23 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_ff0f08617738_23.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_ff0f08617738_23 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_ff0f08617738_23 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_ff0f08617738_23, r level "有关规定" "应当按照" = some true := by
  simp [ready_ff0f08617738_23, List.all_eq_true, and_assoc]
example : ready_ff0f08617738_23 true true false (fun _ _ _ => some true) = true := by decide
example : ready_ff0f08617738_23 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_ff0f08617738_23 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_ff0f08617738_23 true true true (fun _ _ _ => some true) = false := by decide
example : ready_ff0f08617738_23 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
