import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第四十四条（节选）　按照国家和本市的有关规定
地方条文所列复数依据的逐项核对
-/
def bases_fd2c5a07b0f7_44 : List String := ["国家", "本市"]
def ready_fd2c5a07b0f7_44 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_fd2c5a07b0f7_44.all fun level => evidence level "的有关规定" "按照" == some true)
theorem rule_fd2c5a07b0f7_44 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_fd2c5a07b0f7_44 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_fd2c5a07b0f7_44, r level "的有关规定" "按照" = some true := by
  simp [ready_fd2c5a07b0f7_44, List.all_eq_true, and_assoc]
example : ready_fd2c5a07b0f7_44 true true false (fun _ _ _ => some true) = true := by decide
example : ready_fd2c5a07b0f7_44 true true false (fun l _ _ => if l == "本市" then none else some true) = false := by decide
example : ready_fd2c5a07b0f7_44 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_fd2c5a07b0f7_44 true true true (fun _ _ _ => some true) = false := by decide
example : ready_fd2c5a07b0f7_44 false true false (fun _ _ _ => some true) = false := by decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第四十八条（节选）　依照法律、行政法规的规定
地方条文所列复数依据的逐项核对
-/
def bases_d30e0f7c973c_48 : List String := ["法律", "行政法规"]
def ready_d30e0f7c973c_48 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_d30e0f7c973c_48.all fun level => evidence level "的规定" "依照" == some true)
theorem rule_d30e0f7c973c_48 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_d30e0f7c973c_48 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_d30e0f7c973c_48, r level "的规定" "依照" = some true := by
  simp [ready_d30e0f7c973c_48, List.all_eq_true, and_assoc]
example : ready_d30e0f7c973c_48 true true false (fun _ _ _ => some true) = true := by decide
example : ready_d30e0f7c973c_48 true true false (fun l _ _ => if l == "行政法规" then none else some true) = false := by decide
example : ready_d30e0f7c973c_48 true true false (fun l _ _ => some (l != "法律")) = false := by decide
example : ready_d30e0f7c973c_48 true true true (fun _ _ _ => some true) = false := by decide
example : ready_d30e0f7c973c_48 false true false (fun _ _ _ => some true) = false := by decide

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第十九条（节选）　必须符合国家规定
明示义务与依据的逐项核对
-/
def bases_56e5d664e1ad_19 : List String := ["国家"]
def ready_56e5d664e1ad_19 (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_56e5d664e1ad_19.all fun level => evidence level "规定" "必须符合" == some true)
theorem rule_56e5d664e1ad_19 (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_56e5d664e1ad_19 s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_56e5d664e1ad_19, r level "规定" "必须符合" = some true := by
  simp [ready_56e5d664e1ad_19, List.all_eq_true, and_assoc]
example : ready_56e5d664e1ad_19 true true false (fun _ _ _ => some true) = true := by decide
example : ready_56e5d664e1ad_19 true true false (fun l _ _ => if l == "国家" then none else some true) = false := by decide
example : ready_56e5d664e1ad_19 true true false (fun l _ _ => some (l != "国家")) = false := by decide
example : ready_56e5d664e1ad_19 true true true (fun _ _ _ => some true) = false := by decide
example : ready_56e5d664e1ad_19 false true false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
