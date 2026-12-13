import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《海口市城市环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401682cfd8b66060f
原文节选
第十三条（节选）　必须按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_e38fa7fd1a7f_13 : List String := ["国家"]
def ready_e38fa7fd1a7f_13 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_e38fa7fd1a7f_13.all fun level => evidence level "有关规定" "必须按照" == some true)
theorem rule_e38fa7fd1a7f_13 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_e38fa7fd1a7f_13 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_e38fa7fd1a7f_13, r level "有关规定" "必须按照" = some true := by
  simp [ready_e38fa7fd1a7f_13, List.all_eq_true, and_assoc]
example : ready_e38fa7fd1a7f_13 true true false (fun _ _ _ => some true) = true := by decide
example : ready_e38fa7fd1a7f_13 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_e38fa7fd1a7f_13 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_e38fa7fd1a7f_13 true true true (fun _ _ _ => some true) = false := by decide
example : ready_e38fa7fd1a7f_13 false true false (fun _ _ _ => some true) = false := by decide

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第二十六条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_bb1b3e249e94_26 : List String := ["国家"]
def ready_bb1b3e249e94_26 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_bb1b3e249e94_26.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_bb1b3e249e94_26 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_bb1b3e249e94_26 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_bb1b3e249e94_26, r level "规定" "应当按照" = some true := by
  simp [ready_bb1b3e249e94_26, List.all_eq_true, and_assoc]
example : ready_bb1b3e249e94_26 true true false (fun _ _ _ => some true) = true := by decide
example : ready_bb1b3e249e94_26 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_bb1b3e249e94_26 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_bb1b3e249e94_26 true true true (fun _ _ _ => some true) = false := by decide
example : ready_bb1b3e249e94_26 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
