import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第六条（节选）　按照国家和本省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_0038ef84349d_6 : List String := ["国家", "本省"]
def ready_0038ef84349d_6 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_0038ef84349d_6.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_0038ef84349d_6 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_0038ef84349d_6 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_0038ef84349d_6, r level "有关规定" "按照" = some true := by
  simp [ready_0038ef84349d_6, List.all_eq_true, and_assoc]
example : ready_0038ef84349d_6 true true false (fun _ _ _ => some true) = true := by decide
example : ready_0038ef84349d_6 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_0038ef84349d_6 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_0038ef84349d_6 true true true (fun _ _ _ => some true) = false := by decide
example : ready_0038ef84349d_6 false true false (fun _ _ _ => some true) = false := by decide

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第四十条（节选）　按照国家和本省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_85c5596222b0_40 : List String := ["国家", "本省"]
def ready_85c5596222b0_40 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_85c5596222b0_40.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_85c5596222b0_40 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_85c5596222b0_40 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_85c5596222b0_40, r level "有关规定" "按照" = some true := by
  simp [ready_85c5596222b0_40, List.all_eq_true, and_assoc]
example : ready_85c5596222b0_40 true true false (fun _ _ _ => some true) = true := by decide
example : ready_85c5596222b0_40 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_85c5596222b0_40 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_85c5596222b0_40 true true true (fun _ _ _ => some true) = false := by decide
example : ready_85c5596222b0_40 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
