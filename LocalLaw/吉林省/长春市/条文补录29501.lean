import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第十八条（节选）　应当符合国家有关标准
明示义务与依据的逐项核对
-/
def bases_5c11ad1a5271_18 : List String := ["国家"]
def ready_5c11ad1a5271_18 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_5c11ad1a5271_18.all fun level => evidence level "有关标准" "应当符合" == some true)
theorem rule_5c11ad1a5271_18 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_5c11ad1a5271_18 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_5c11ad1a5271_18, r level "有关标准" "应当符合" = some true := by
  simp [ready_5c11ad1a5271_18, List.all_eq_true, and_assoc]
example : ready_5c11ad1a5271_18 true true false (fun _ _ _ => some true) = true := by decide
example : ready_5c11ad1a5271_18 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_5c11ad1a5271_18 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_5c11ad1a5271_18 true true true (fun _ _ _ => some true) = false := by decide
example : ready_5c11ad1a5271_18 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
