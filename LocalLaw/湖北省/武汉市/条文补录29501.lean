import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第三十八条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_9ac0f760eb03_38 : List String := ["国家"]
def ready_9ac0f760eb03_38 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_9ac0f760eb03_38.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_9ac0f760eb03_38 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_9ac0f760eb03_38 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_9ac0f760eb03_38, r level "规定" "应当按照" = some true := by
  simp [ready_9ac0f760eb03_38, List.all_eq_true, and_assoc]
example : ready_9ac0f760eb03_38 true true false (fun _ _ _ => some true) = true := by decide
example : ready_9ac0f760eb03_38 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_9ac0f760eb03_38 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_9ac0f760eb03_38 true true true (fun _ _ _ => some true) = false := by decide
example : ready_9ac0f760eb03_38 false true false (fun _ _ _ => some true) = false := by decide

/- 《武汉市机关、团体、企业、事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236de6f52370
原文节选
第六条（节选）　必须按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_b0afc697cd86_6 : List String := ["国家"]
def ready_b0afc697cd86_6 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_b0afc697cd86_6.all fun level => evidence level "有关规定" "必须按照" == some true)
theorem rule_b0afc697cd86_6 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_b0afc697cd86_6 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_b0afc697cd86_6, r level "有关规定" "必须按照" = some true := by
  simp [ready_b0afc697cd86_6, List.all_eq_true, and_assoc]
example : ready_b0afc697cd86_6 true true false (fun _ _ _ => some true) = true := by decide
example : ready_b0afc697cd86_6 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_b0afc697cd86_6 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_b0afc697cd86_6 true true true (fun _ _ _ => some true) = false := by decide
example : ready_b0afc697cd86_6 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
