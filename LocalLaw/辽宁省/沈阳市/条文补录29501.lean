import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文节选
第二十二条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_61f5ef844891_22 : List String := ["国家"]
def ready_61f5ef844891_22 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_61f5ef844891_22.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_61f5ef844891_22 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_61f5ef844891_22 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_61f5ef844891_22, r level "有关规定" "应当按照" = some true := by
  simp [ready_61f5ef844891_22, List.all_eq_true, and_assoc]
example : ready_61f5ef844891_22 true true false (fun _ _ _ => some true) = true := by decide
example : ready_61f5ef844891_22 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_61f5ef844891_22 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_61f5ef844891_22 true true true (fun _ _ _ => some true) = false := by decide
example : ready_61f5ef844891_22 false true false (fun _ _ _ => some true) = false := by decide

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第十七条（节选）　必须符合国家规定
明示义务与依据的逐项核对
-/
def bases_ba83d0091929_17 : List String := ["国家"]
def ready_ba83d0091929_17 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_ba83d0091929_17.all fun level => evidence level "规定" "必须符合" == some true)
theorem rule_ba83d0091929_17 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_ba83d0091929_17 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_ba83d0091929_17, r level "规定" "必须符合" = some true := by
  simp [ready_ba83d0091929_17, List.all_eq_true, and_assoc]
example : ready_ba83d0091929_17 true true false (fun _ _ _ => some true) = true := by decide
example : ready_ba83d0091929_17 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_ba83d0091929_17 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_ba83d0091929_17 true true true (fun _ _ _ => some true) = false := by decide
example : ready_ba83d0091929_17 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
