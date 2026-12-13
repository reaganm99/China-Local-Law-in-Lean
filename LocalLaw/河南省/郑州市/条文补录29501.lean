import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第四十条（节选）　应当按照国家、省、市有关规定
明示义务与依据的逐项核对
-/
def bases_6c397e3ba8c3_40 : List String := ["国家", "省", "市"]
def ready_6c397e3ba8c3_40 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_6c397e3ba8c3_40.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_6c397e3ba8c3_40 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_6c397e3ba8c3_40 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_6c397e3ba8c3_40, r level "有关规定" "应当按照" = some true := by
  simp [ready_6c397e3ba8c3_40, List.all_eq_true, and_assoc]
example : ready_6c397e3ba8c3_40 true true false (fun _ _ _ => some true) = true := by decide
example : ready_6c397e3ba8c3_40 true true false (fun l _ _ => if l == "市" then none else some true) = false := by decide
example : ready_6c397e3ba8c3_40 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_6c397e3ba8c3_40 true true true (fun _ _ _ => some true) = false := by decide
example : ready_6c397e3ba8c3_40 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
