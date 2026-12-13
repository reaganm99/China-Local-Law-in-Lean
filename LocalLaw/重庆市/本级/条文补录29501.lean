import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《重庆市单位内部治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd1e8d4d4d43
原文节选
第十一条（节选）　应当严格执行国家有关规定
明示义务与依据的逐项核对
-/
def bases_3a84a58ef79c_11 : List String := ["国家"]
def ready_3a84a58ef79c_11 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_3a84a58ef79c_11.all fun level => evidence level "有关规定" "应当严格执行" == some true)
theorem rule_3a84a58ef79c_11 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_3a84a58ef79c_11 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_3a84a58ef79c_11, r level "有关规定" "应当严格执行" = some true := by
  simp [ready_3a84a58ef79c_11, List.all_eq_true, and_assoc]
example : ready_3a84a58ef79c_11 true true false (fun _ _ _ => some true) = true := by decide
example : ready_3a84a58ef79c_11 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_3a84a58ef79c_11 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_3a84a58ef79c_11 true true true (fun _ _ _ => some true) = false := by decide
example : ready_3a84a58ef79c_11 false true false (fun _ _ _ => some true) = false := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第三十一条（节选）　依照法律、法规和本市有关规定
地方条文所列复数依据的逐项核对
-/
def bases_f9de6045d20c_31 : List String := ["法律", "法规", "本市"]
def ready_f9de6045d20c_31 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_f9de6045d20c_31.all fun level => evidence level "有关规定" "依照" == some true)
theorem rule_f9de6045d20c_31 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_f9de6045d20c_31 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_f9de6045d20c_31, r level "有关规定" "依照" = some true := by
  simp [ready_f9de6045d20c_31, List.all_eq_true, and_assoc]
example : ready_f9de6045d20c_31 true true false (fun _ _ _ => some true) = true := by decide
example : ready_f9de6045d20c_31 true true false (fun l _ _ => if l == "本市" then none else some true) = false := by decide
example : ready_f9de6045d20c_31 true true false (fun l _ _ => some (l != "法律")) = false := by decide
example : ready_f9de6045d20c_31 true true true (fun _ _ _ => some true) = false := by decide
example : ready_f9de6045d20c_31 false true false (fun _ _ _ => some true) = false := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第二十条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_cd55c1200222_20 : List String := ["国家"]
def ready_cd55c1200222_20 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_cd55c1200222_20.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_cd55c1200222_20 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_cd55c1200222_20 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_cd55c1200222_20, r level "有关规定" "应当按照" = some true := by
  simp [ready_cd55c1200222_20, List.all_eq_true, and_assoc]
example : ready_cd55c1200222_20 true true false (fun _ _ _ => some true) = true := by decide
example : ready_cd55c1200222_20 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_cd55c1200222_20 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_cd55c1200222_20 true true true (fun _ _ _ => some true) = false := by decide
example : ready_cd55c1200222_20 false true false (fun _ _ _ => some true) = false := by decide

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第十九条（节选）　应当按照国家标准
明示义务与依据的逐项核对
-/
def bases_fb96d22bf72a_19 : List String := ["国家"]
def ready_fb96d22bf72a_19 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_fb96d22bf72a_19.all fun level => evidence level "标准" "应当按照" == some true)
theorem rule_fb96d22bf72a_19 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_fb96d22bf72a_19 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_fb96d22bf72a_19, r level "标准" "应当按照" = some true := by
  simp [ready_fb96d22bf72a_19, List.all_eq_true, and_assoc]
example : ready_fb96d22bf72a_19 true true false (fun _ _ _ => some true) = true := by decide
example : ready_fb96d22bf72a_19 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_fb96d22bf72a_19 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_fb96d22bf72a_19 true true true (fun _ _ _ => some true) = false := by decide
example : ready_fb96d22bf72a_19 false true false (fun _ _ _ => some true) = false := by decide

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第六十九条（节选）　应当按照国家有关规定
明示义务与依据的逐项核对
-/
def bases_35b3ceb95a12_69 : List String := ["国家"]
def ready_35b3ceb95a12_69 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_35b3ceb95a12_69.all fun level => evidence level "有关规定" "应当按照" == some true)
theorem rule_35b3ceb95a12_69 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_35b3ceb95a12_69 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_35b3ceb95a12_69, r level "有关规定" "应当按照" = some true := by
  simp [ready_35b3ceb95a12_69, List.all_eq_true, and_assoc]
example : ready_35b3ceb95a12_69 true true false (fun _ _ _ => some true) = true := by decide
example : ready_35b3ceb95a12_69 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_35b3ceb95a12_69 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_35b3ceb95a12_69 true true true (fun _ _ _ => some true) = false := by decide
example : ready_35b3ceb95a12_69 false true false (fun _ _ _ => some true) = false := by decide

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第三十六条（节选）　应当符合国家有关规定
明示义务与依据的逐项核对
-/
def bases_bf2be12d91e4_36 : List String := ["国家"]
def ready_bf2be12d91e4_36 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_bf2be12d91e4_36.all fun level => evidence level "有关规定" "应当符合" == some true)
theorem rule_bf2be12d91e4_36 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_bf2be12d91e4_36 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_bf2be12d91e4_36, r level "有关规定" "应当符合" = some true := by
  simp [ready_bf2be12d91e4_36, List.all_eq_true, and_assoc]
example : ready_bf2be12d91e4_36 true true false (fun _ _ _ => some true) = true := by decide
example : ready_bf2be12d91e4_36 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_bf2be12d91e4_36 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_bf2be12d91e4_36 true true true (fun _ _ _ => some true) = false := by decide
example : ready_bf2be12d91e4_36 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
