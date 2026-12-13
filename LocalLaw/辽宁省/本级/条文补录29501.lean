import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第四十条（节选）　按照国家和本省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_a83ad8cdf931_40 : List String := ["国家", "本省"]
def ready_a83ad8cdf931_40 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_a83ad8cdf931_40.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_a83ad8cdf931_40 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_a83ad8cdf931_40 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_a83ad8cdf931_40, r level "有关规定" "按照" = some true := by
  simp [ready_a83ad8cdf931_40, List.all_eq_true, and_assoc]
example : ready_a83ad8cdf931_40 true true false (fun _ _ _ => some true) = true := by decide
example : ready_a83ad8cdf931_40 true true false (fun l _ _ => if l == "本省" then none else some true) = false := by decide
example : ready_a83ad8cdf931_40 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_a83ad8cdf931_40 true true true (fun _ _ _ => some true) = false := by decide
example : ready_a83ad8cdf931_40 false true false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第十三条（节选）　符合国家和省规定
地方条文所列复数依据的逐项核对
-/
def bases_dd716b4fb974_13 : List String := ["国家", "省"]
def ready_dd716b4fb974_13 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_dd716b4fb974_13.all fun level => evidence level "规定" "符合" == some true)
theorem rule_dd716b4fb974_13 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_dd716b4fb974_13 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_dd716b4fb974_13, r level "规定" "符合" = some true := by
  simp [ready_dd716b4fb974_13, List.all_eq_true, and_assoc]
example : ready_dd716b4fb974_13 true true false (fun _ _ _ => some true) = true := by decide
example : ready_dd716b4fb974_13 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_dd716b4fb974_13 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_dd716b4fb974_13 true true true (fun _ _ _ => some true) = false := by decide
example : ready_dd716b4fb974_13 false true false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第三十七条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_5f807ff1a5ba_37 : List String := ["国家"]
def ready_5f807ff1a5ba_37 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_5f807ff1a5ba_37.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_5f807ff1a5ba_37 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_5f807ff1a5ba_37 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_5f807ff1a5ba_37, r level "规定" "应当按照" = some true := by
  simp [ready_5f807ff1a5ba_37, List.all_eq_true, and_assoc]
example : ready_5f807ff1a5ba_37 true true false (fun _ _ _ => some true) = true := by decide
example : ready_5f807ff1a5ba_37 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_5f807ff1a5ba_37 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_5f807ff1a5ba_37 true true true (fun _ _ _ => some true) = false := by decide
example : ready_5f807ff1a5ba_37 false true false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第十四条（节选）　必须符合国家规定
明示义务与依据的逐项核对
-/
def bases_cb6714bc0a13_14 : List String := ["国家"]
def ready_cb6714bc0a13_14 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_cb6714bc0a13_14.all fun level => evidence level "规定" "必须符合" == some true)
theorem rule_cb6714bc0a13_14 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_cb6714bc0a13_14 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_cb6714bc0a13_14, r level "规定" "必须符合" = some true := by
  simp [ready_cb6714bc0a13_14, List.all_eq_true, and_assoc]
example : ready_cb6714bc0a13_14 true true false (fun _ _ _ => some true) = true := by decide
example : ready_cb6714bc0a13_14 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_cb6714bc0a13_14 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_cb6714bc0a13_14 true true true (fun _ _ _ => some true) = false := by decide
example : ready_cb6714bc0a13_14 false true false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第二十一条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_031e4642103b_21 : List String := ["国家", "省"]
def ready_031e4642103b_21 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_031e4642103b_21.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_031e4642103b_21 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_031e4642103b_21 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_031e4642103b_21, r level "有关规定" "按照" = some true := by
  simp [ready_031e4642103b_21, List.all_eq_true, and_assoc]
example : ready_031e4642103b_21 true true false (fun _ _ _ => some true) = true := by decide
example : ready_031e4642103b_21 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_031e4642103b_21 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_031e4642103b_21 true true true (fun _ _ _ => some true) = false := by decide
example : ready_031e4642103b_21 false true false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第八条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_a57b32c2d1d4_8 : List String := ["国家", "省"]
def ready_a57b32c2d1d4_8 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_a57b32c2d1d4_8.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_a57b32c2d1d4_8 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_a57b32c2d1d4_8 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_a57b32c2d1d4_8, r level "有关规定" "按照" = some true := by
  simp [ready_a57b32c2d1d4_8, List.all_eq_true, and_assoc]
example : ready_a57b32c2d1d4_8 true true false (fun _ _ _ => some true) = true := by decide
example : ready_a57b32c2d1d4_8 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_a57b32c2d1d4_8 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_a57b32c2d1d4_8 true true true (fun _ _ _ => some true) = false := by decide
example : ready_a57b32c2d1d4_8 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
