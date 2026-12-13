import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文节选
第十四条（节选）　按照国家和本省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_8dcbb980fafe_14 : List String := ["国家", "本省"]
def ready_8dcbb980fafe_14 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_8dcbb980fafe_14.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_8dcbb980fafe_14 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_8dcbb980fafe_14 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_8dcbb980fafe_14, r level "有关规定" "按照" = some true := by
  simp [ready_8dcbb980fafe_14, List.all_eq_true, and_assoc]
example : ready_8dcbb980fafe_14 true true false (fun _ _ _ => some true) = true := by decide
example : ready_8dcbb980fafe_14 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_8dcbb980fafe_14 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_8dcbb980fafe_14 true true true (fun _ _ _ => some true) = false := by decide
example : ready_8dcbb980fafe_14 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
