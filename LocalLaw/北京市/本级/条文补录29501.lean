import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第二十四条（节选）　按照国家和本市有关规定
地方条文所列复数依据的逐项核对
-/
def bases_45fd5cbb52ca_24 : List String := ["国家", "本市"]
def ready_45fd5cbb52ca_24 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_45fd5cbb52ca_24.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_45fd5cbb52ca_24 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_45fd5cbb52ca_24 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_45fd5cbb52ca_24, r level "有关规定" "按照" = some true := by
  simp [ready_45fd5cbb52ca_24, List.all_eq_true, and_assoc]
example : ready_45fd5cbb52ca_24 true true false (fun _ _ _ => some true) = true := by decide
example : ready_45fd5cbb52ca_24 true true false (fun l _ _ => if l == "本市" then none else some true) = false := by decide
example : ready_45fd5cbb52ca_24 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_45fd5cbb52ca_24 true true true (fun _ _ _ => some true) = false := by decide
example : ready_45fd5cbb52ca_24 false true false (fun _ _ _ => some true) = false := by decide

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第二十四条（节选）　按照国家和本市的有关规定
地方条文所列复数依据的逐项核对
-/
def bases_de0bb4aa3ade_24 : List String := ["国家", "本市"]
def ready_de0bb4aa3ade_24 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_de0bb4aa3ade_24.all fun level => evidence level "的有关规定" "按照" == some true)
theorem rule_de0bb4aa3ade_24 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_de0bb4aa3ade_24 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_de0bb4aa3ade_24, r level "的有关规定" "按照" = some true := by
  simp [ready_de0bb4aa3ade_24, List.all_eq_true, and_assoc]
example : ready_de0bb4aa3ade_24 true true false (fun _ _ _ => some true) = true := by decide
example : ready_de0bb4aa3ade_24 true true false (fun l _ _ => if l == "本市" then none else some true) = false := by decide
example : ready_de0bb4aa3ade_24 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_de0bb4aa3ade_24 true true true (fun _ _ _ => some true) = false := by decide
example : ready_de0bb4aa3ade_24 false true false (fun _ _ _ => some true) = false := by decide

/- 《北京市实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
原文节选
第二十七条（节选）　应当按照国家和本市规定
明示义务与依据的逐项核对
-/
def bases_114fb6490470_27 : List String := ["国家", "本市"]
def ready_114fb6490470_27 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_114fb6490470_27.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_114fb6490470_27 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_114fb6490470_27 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_114fb6490470_27, r level "规定" "应当按照" = some true := by
  simp [ready_114fb6490470_27, List.all_eq_true, and_assoc]
example : ready_114fb6490470_27 true true false (fun _ _ _ => some true) = true := by decide
example : ready_114fb6490470_27 true true false (fun l _ _ => if l == "本市" then none else some true) = false := by decide
example : ready_114fb6490470_27 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_114fb6490470_27 true true true (fun _ _ _ => some true) = false := by decide
example : ready_114fb6490470_27 false true false (fun _ _ _ => some true) = false := by decide

/- 《北京市实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
原文节选
第二十八条（节选）　符合国家和本市要求
地方条文所列复数依据的逐项核对
-/
def bases_114fb6490470_28 : List String := ["国家", "本市"]
def ready_114fb6490470_28 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_114fb6490470_28.all fun level => evidence level "要求" "符合" == some true)
theorem rule_114fb6490470_28 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_114fb6490470_28 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_114fb6490470_28, r level "要求" "符合" = some true := by
  simp [ready_114fb6490470_28, List.all_eq_true, and_assoc]
example : ready_114fb6490470_28 true true false (fun _ _ _ => some true) = true := by decide
example : ready_114fb6490470_28 true true false (fun l _ _ => if l == "本市" then none else some true) = false := by decide
example : ready_114fb6490470_28 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_114fb6490470_28 true true true (fun _ _ _ => some true) = false := by decide
example : ready_114fb6490470_28 false true false (fun _ _ _ => some true) = false := by decide

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第七十六条（节选）　按照国家和本市有关规定
地方条文所列复数依据的逐项核对
-/
def bases_e9ae54ac125c_76 : List String := ["国家", "本市"]
def ready_e9ae54ac125c_76 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_e9ae54ac125c_76.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_e9ae54ac125c_76 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_e9ae54ac125c_76 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_e9ae54ac125c_76, r level "有关规定" "按照" = some true := by
  simp [ready_e9ae54ac125c_76, List.all_eq_true, and_assoc]
example : ready_e9ae54ac125c_76 true true false (fun _ _ _ => some true) = true := by decide
example : ready_e9ae54ac125c_76 true true false (fun l _ _ => if l == "本市" then none else some true) = false := by decide
example : ready_e9ae54ac125c_76 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_e9ae54ac125c_76 true true true (fun _ _ _ => some true) = false := by decide
example : ready_e9ae54ac125c_76 false true false (fun _ _ _ => some true) = false := by decide

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第十九条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_ea0d759128f0_19 : List String := ["国家"]
def ready_ea0d759128f0_19 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_ea0d759128f0_19.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_ea0d759128f0_19 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_ea0d759128f0_19 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_ea0d759128f0_19, r level "有关规定" "应当按照" = some true := by
  simp [ready_ea0d759128f0_19, List.all_eq_true, and_assoc]
example : ready_ea0d759128f0_19 true true false (fun _ _ _ => some true) = true := by decide
example : ready_ea0d759128f0_19 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_ea0d759128f0_19 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_ea0d759128f0_19 true true true (fun _ _ _ => some true) = false := by decide
example : ready_ea0d759128f0_19 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
