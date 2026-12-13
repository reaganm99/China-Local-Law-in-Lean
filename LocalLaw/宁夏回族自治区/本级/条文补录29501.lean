import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第二十三条（节选）　符合国家和自治区标准
地方条文所列复数依据的逐项核对
-/
def bases_fbf0b50c0bdb_23 : List String := ["国家", "自治区"]
def ready_fbf0b50c0bdb_23 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_fbf0b50c0bdb_23.all fun level => evidence level "标准" "符合" == some true)
theorem rule_fbf0b50c0bdb_23 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_fbf0b50c0bdb_23 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_fbf0b50c0bdb_23, r level "标准" "符合" = some true := by
  simp [ready_fbf0b50c0bdb_23, List.all_eq_true, and_assoc]
example : ready_fbf0b50c0bdb_23 true true false (fun _ _ _ => some true) = true := by decide
example : ready_fbf0b50c0bdb_23 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_fbf0b50c0bdb_23 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_fbf0b50c0bdb_23 true true true (fun _ _ _ => some true) = false := by decide
example : ready_fbf0b50c0bdb_23 false true false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第三条（节选）　按照国家和自治区有关规定
地方条文所列复数依据的逐项核对
-/
def bases_dc8ed44634e3_3 : List String := ["国家", "自治区"]
def ready_dc8ed44634e3_3 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_dc8ed44634e3_3.all fun level => evidence level "有关规定" "按照" == some true)
theorem rule_dc8ed44634e3_3 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_dc8ed44634e3_3 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_dc8ed44634e3_3, r level "有关规定" "按照" = some true := by
  simp [ready_dc8ed44634e3_3, List.all_eq_true, and_assoc]
example : ready_dc8ed44634e3_3 true true false (fun _ _ _ => some true) = true := by decide
example : ready_dc8ed44634e3_3 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_dc8ed44634e3_3 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_dc8ed44634e3_3 true true true (fun _ _ _ => some true) = false := by decide
example : ready_dc8ed44634e3_3 false true false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第二十五条（节选）　应当符合国家相关规定
明示义务与依据的逐项核对
-/
def bases_7927c0488fde_25 : List String := ["国家"]
def ready_7927c0488fde_25 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_7927c0488fde_25.all fun level => evidence level "相关规定" "应当符合" == some true)
theorem rule_7927c0488fde_25 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_7927c0488fde_25 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_7927c0488fde_25, r level "相关规定" "应当符合" = some true := by
  simp [ready_7927c0488fde_25, List.all_eq_true, and_assoc]
example : ready_7927c0488fde_25 true true false (fun _ _ _ => some true) = true := by decide
example : ready_7927c0488fde_25 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_7927c0488fde_25 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_7927c0488fde_25 true true true (fun _ _ _ => some true) = false := by decide
example : ready_7927c0488fde_25 false true false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第十三条（节选）　应当执行国家有关规定
明示义务与依据的逐项核对
-/
def bases_031f7a523a6c_13 : List String := ["国家"]
def ready_031f7a523a6c_13 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_031f7a523a6c_13.all fun level => evidence level "有关规定" "应当执行" == some true)
theorem rule_031f7a523a6c_13 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_031f7a523a6c_13 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_031f7a523a6c_13, r level "有关规定" "应当执行" = some true := by
  simp [ready_031f7a523a6c_13, List.all_eq_true, and_assoc]
example : ready_031f7a523a6c_13 true true false (fun _ _ _ => some true) = true := by decide
example : ready_031f7a523a6c_13 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_031f7a523a6c_13 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_031f7a523a6c_13 true true true (fun _ _ _ => some true) = false := by decide
example : ready_031f7a523a6c_13 false true false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第十九条（节选）　应当根据国家有关规定
明示义务与依据的逐项核对
-/
def bases_2e395d601de4_19 : List String := ["国家"]
def ready_2e395d601de4_19 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_2e395d601de4_19.all fun level => evidence level "有关规定" "应当根据" == some true)
theorem rule_2e395d601de4_19 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_2e395d601de4_19 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_2e395d601de4_19, r level "有关规定" "应当根据" = some true := by
  simp [ready_2e395d601de4_19, List.all_eq_true, and_assoc]
example : ready_2e395d601de4_19 true true false (fun _ _ _ => some true) = true := by decide
example : ready_2e395d601de4_19 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_2e395d601de4_19 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_2e395d601de4_19 true true true (fun _ _ _ => some true) = false := by decide
example : ready_2e395d601de4_19 false true false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第二十三条（节选）　依照法律、法规、规章规定
地方条文所列复数依据的逐项核对
-/
def bases_df8f935d28cb_23 : List String := ["法律", "法规", "规章"]
def ready_df8f935d28cb_23 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_df8f935d28cb_23.all fun level => evidence level "规定" "依照" == some true)
theorem rule_df8f935d28cb_23 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_df8f935d28cb_23 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_df8f935d28cb_23, r level "规定" "依照" = some true := by
  simp [ready_df8f935d28cb_23, List.all_eq_true, and_assoc]
example : ready_df8f935d28cb_23 true true false (fun _ _ _ => some true) = true := by decide
example : ready_df8f935d28cb_23 true true false (fun l _ _ => if l == "规章" then none else some true) = false := by decide
example : ready_df8f935d28cb_23 true true false (fun l _ _ => some (l != "法律")) = false := by decide
example : ready_df8f935d28cb_23 true true true (fun _ _ _ => some true) = false := by decide
example : ready_df8f935d28cb_23 false true false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第十七条（节选）　严格执行国家和自治区的有关规定
地方条文所列复数依据的逐项核对
-/
def bases_0df778fd1941_17 : List String := ["国家", "自治区"]
def ready_0df778fd1941_17 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_0df778fd1941_17.all fun level => evidence level "的有关规定" "严格执行" == some true)
theorem rule_0df778fd1941_17 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_0df778fd1941_17 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_0df778fd1941_17, r level "的有关规定" "严格执行" = some true := by
  simp [ready_0df778fd1941_17, List.all_eq_true, and_assoc]
example : ready_0df778fd1941_17 true true false (fun _ _ _ => some true) = true := by decide
example : ready_0df778fd1941_17 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_0df778fd1941_17 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_0df778fd1941_17 true true true (fun _ _ _ => some true) = false := by decide
example : ready_0df778fd1941_17 false true false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第十一条（节选）　应当按照国家和自治区规定
明示义务与依据的逐项核对
-/
def bases_e7c441122edf_11 : List String := ["国家", "自治区"]
def ready_e7c441122edf_11 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_e7c441122edf_11.all fun level => evidence level "规定" "应当按照" == some true)
theorem rule_e7c441122edf_11 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_e7c441122edf_11 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_e7c441122edf_11, r level "规定" "应当按照" = some true := by
  simp [ready_e7c441122edf_11, List.all_eq_true, and_assoc]
example : ready_e7c441122edf_11 true true false (fun _ _ _ => some true) = true := by decide
example : ready_e7c441122edf_11 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_e7c441122edf_11 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_e7c441122edf_11 true true true (fun _ _ _ => some true) = false := by decide
example : ready_e7c441122edf_11 false true false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第三十一条（节选）　依照国家和自治区的有关规定
地方条文所列复数依据的逐项核对
-/
def bases_e7c441122edf_31 : List String := ["国家", "自治区"]
def ready_e7c441122edf_31 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_e7c441122edf_31.all fun level => evidence level "的有关规定" "依照" == some true)
theorem rule_e7c441122edf_31 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_e7c441122edf_31 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_e7c441122edf_31, r level "的有关规定" "依照" = some true := by
  simp [ready_e7c441122edf_31, List.all_eq_true, and_assoc]
example : ready_e7c441122edf_31 true true false (fun _ _ _ => some true) = true := by decide
example : ready_e7c441122edf_31 true true false (fun l _ _ => if l == "自治区" then none else some true) = false := by decide
example : ready_e7c441122edf_31 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_e7c441122edf_31 true true true (fun _ _ _ => some true) = false := by decide
example : ready_e7c441122edf_31 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
