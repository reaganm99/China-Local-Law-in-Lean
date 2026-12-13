import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第十五条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_9a942f8bab6c_15 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_9a942f8bab6c_15 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_9a942f8bab6c_15 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_9a942f8bab6c_15]
example : linked_9a942f8bab6c_15 true true (fun _ _ _ => some true) = true := by decide
example : linked_9a942f8bab6c_15 true true (fun _ _ _ => some false) = false := by decide
example : linked_9a942f8bab6c_15 true true (fun _ _ _ => none) = false := by decide
example : linked_9a942f8bab6c_15 false true (fun _ _ _ => some true) = false := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第二十七条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_91cccdceef71_27 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_91cccdceef71_27 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_91cccdceef71_27 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_91cccdceef71_27]
example : linked_91cccdceef71_27 true true (fun _ _ _ => some true) = true := by decide
example : linked_91cccdceef71_27 true true (fun _ _ _ => some false) = false := by decide
example : linked_91cccdceef71_27 true true (fun _ _ _ => none) = false := by decide
example : linked_91cccdceef71_27 false true (fun _ _ _ => some true) = false := by decide

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第二十四条（节选）　符合国家规定
本地事项的依据条件与匹配结果
-/
def linked_abfd3a490c9c_24 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some true))
theorem rule_abfd3a490c9c_24 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_abfd3a490c9c_24 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some true) := by
  simp [linked_abfd3a490c9c_24]
example : linked_abfd3a490c9c_24 true true (fun _ _ _ => some true) = true := by decide
example : linked_abfd3a490c9c_24 true true (fun _ _ _ => some false) = false := by decide
example : linked_abfd3a490c9c_24 true true (fun _ _ _ => none) = false := by decide
example : linked_abfd3a490c9c_24 false true (fun _ _ _ => some true) = false := by decide

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第十一条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_9542cafb405c_11 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_9542cafb405c_11 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_9542cafb405c_11 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_9542cafb405c_11]
example : linked_9542cafb405c_11 true true (fun _ _ _ => some true) = true := by decide
example : linked_9542cafb405c_11 true true (fun _ _ _ => some false) = false := by decide
example : linked_9542cafb405c_11 true true (fun _ _ _ => none) = false := by decide
example : linked_9542cafb405c_11 false true (fun _ _ _ => some true) = false := by decide

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第五十四条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_9542cafb405c_54 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_9542cafb405c_54 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_9542cafb405c_54 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_9542cafb405c_54]
example : linked_9542cafb405c_54 true true (fun _ _ _ => some true) = true := by decide
example : linked_9542cafb405c_54 true true (fun _ _ _ => some false) = false := by decide
example : linked_9542cafb405c_54 true true (fun _ _ _ => none) = false := by decide
example : linked_9542cafb405c_54 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
