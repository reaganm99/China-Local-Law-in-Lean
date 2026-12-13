import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第二十八条（节选）　依照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_14effadbe613_28 : List String := ["国家", "省"]
def ready_14effadbe613_28 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_14effadbe613_28.all fun level => evidence level "有关规定" "依照" == some true)
theorem rule_14effadbe613_28 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_14effadbe613_28 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_14effadbe613_28, r level "有关规定" "依照" = some true := by
  simp [ready_14effadbe613_28, List.all_eq_true, and_assoc]
example : ready_14effadbe613_28 true true false (fun _ _ _ => some true) = true := by decide
example : ready_14effadbe613_28 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_14effadbe613_28 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_14effadbe613_28 true true true (fun _ _ _ => some true) = false := by decide
example : ready_14effadbe613_28 false true false (fun _ _ _ => some true) = false := by decide

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第七条（节选）　按照国家和省有关规定
地方条文所列复数依据的逐项核对
-/
def bases_fc8eb89f6135_7 : List String := ["国家", "省"]
def ready_fc8eb89f6135_7 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_fc8eb89f6135_7.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_fc8eb89f6135_7 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_fc8eb89f6135_7 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_fc8eb89f6135_7, r level "有关规定" "按照" = some true := by
  simp [ready_fc8eb89f6135_7, List.all_eq_true, and_assoc]
example : ready_fc8eb89f6135_7 true true false (fun _ _ _ => some true) = true := by decide
example : ready_fc8eb89f6135_7 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_fc8eb89f6135_7 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_fc8eb89f6135_7 true true true (fun _ _ _ => some true) = false := by decide
example : ready_fc8eb89f6135_7 false true false (fun _ _ _ => some true) = false := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第二十四条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_1328765c49c7_24 : List String := ["国家"]
def ready_1328765c49c7_24 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_1328765c49c7_24.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_1328765c49c7_24 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_1328765c49c7_24 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_1328765c49c7_24, r level "规定" "应当按照" = some true := by
  simp [ready_1328765c49c7_24, List.all_eq_true, and_assoc]
example : ready_1328765c49c7_24 true true false (fun _ _ _ => some true) = true := by decide
example : ready_1328765c49c7_24 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_1328765c49c7_24 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_1328765c49c7_24 true true true (fun _ _ _ => some true) = false := by decide
example : ready_1328765c49c7_24 false true false (fun _ _ _ => some true) = false := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第二十九条（节选）　应当按照国家规定
明示义务与依据的逐项核对
-/
def bases_e69e766c658f_29 : List String := ["国家"]
def ready_e69e766c658f_29 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_e69e766c658f_29.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_e69e766c658f_29 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_e69e766c658f_29 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_e69e766c658f_29, r level "规定" "应当按照" = some true := by
  simp [ready_e69e766c658f_29, List.all_eq_true, and_assoc]
example : ready_e69e766c658f_29 true true false (fun _ _ _ => some true) = true := by decide
example : ready_e69e766c658f_29 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_e69e766c658f_29 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_e69e766c658f_29 true true true (fun _ _ _ => some true) = false := by decide
example : ready_e69e766c658f_29 false true false (fun _ _ _ => some true) = false := by decide

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第四十六条（节选）　应当符合国家相关规定
明示义务与依据的逐项核对
-/
def bases_2229c3ad0e74_46 : List String := ["国家"]
def ready_2229c3ad0e74_46 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_2229c3ad0e74_46.all fun level => evidence level "相关规定" "应当符合" == some true)
theorem rule_2229c3ad0e74_46 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_2229c3ad0e74_46 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_2229c3ad0e74_46, r level "相关规定" "应当符合" = some true := by
  simp [ready_2229c3ad0e74_46, List.all_eq_true, and_assoc]
example : ready_2229c3ad0e74_46 true true false (fun _ _ _ => some true) = true := by decide
example : ready_2229c3ad0e74_46 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_2229c3ad0e74_46 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_2229c3ad0e74_46 true true true (fun _ _ _ => some true) = false := by decide
example : ready_2229c3ad0e74_46 false true false (fun _ _ _ => some true) = false := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第二十条（节选）　应当严格执行国家和省有关规定
明示义务与依据的逐项核对
-/
def bases_e3534dd3b7ce_20 : List String := ["国家", "省"]
def ready_e3534dd3b7ce_20 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_e3534dd3b7ce_20.all fun level => evidence level "有关规定" "应当严格执行" == some true)
theorem rule_e3534dd3b7ce_20 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_e3534dd3b7ce_20 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_e3534dd3b7ce_20, r level "有关规定" "应当严格执行" = some true := by
  simp [ready_e3534dd3b7ce_20, List.all_eq_true, and_assoc]
example : ready_e3534dd3b7ce_20 true true false (fun _ _ _ => some true) = true := by decide
example : ready_e3534dd3b7ce_20 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_e3534dd3b7ce_20 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_e3534dd3b7ce_20 true true true (fun _ _ _ => some true) = false := by decide
example : ready_e3534dd3b7ce_20 false true false (fun _ _ _ => some true) = false := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第十五条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_b2882868ba6d_15 : List String := ["国家"]
def ready_b2882868ba6d_15 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_b2882868ba6d_15.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_b2882868ba6d_15 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_b2882868ba6d_15 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_b2882868ba6d_15, r level "有关规定" "应当按照" = some true := by
  simp [ready_b2882868ba6d_15, List.all_eq_true, and_assoc]
example : ready_b2882868ba6d_15 true true false (fun _ _ _ => some true) = true := by decide
example : ready_b2882868ba6d_15 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_b2882868ba6d_15 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_b2882868ba6d_15 true true true (fun _ _ _ => some true) = false := by decide
example : ready_b2882868ba6d_15 false true false (fun _ _ _ => some true) = false := by decide

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第三十条（节选）　应当符合国家和省规定
明示义务与依据的逐项核对
-/
def bases_0da37261e464_30 : List String := ["国家", "省"]
def ready_0da37261e464_30 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_0da37261e464_30.all fun level => evidence level "规定" "应当符合" == some true)
theorem rule_0da37261e464_30 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_0da37261e464_30 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_0da37261e464_30, r level "规定" "应当符合" = some true := by
  simp [ready_0da37261e464_30, List.all_eq_true, and_assoc]
example : ready_0da37261e464_30 true true false (fun _ _ _ => some true) = true := by decide
example : ready_0da37261e464_30 true true false (fun l _ _ => if l == "省" then none else some true) = false := by decide
example : ready_0da37261e464_30 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_0da37261e464_30 true true true (fun _ _ _ => some true) = false := by decide
example : ready_0da37261e464_30 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
