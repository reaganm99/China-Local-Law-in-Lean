import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第四条（节选）　根据国家规定
本地事项的依据条件与匹配结果
-/
def linked_68c14068fbf3_4 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "根据" = some true))
theorem rule_68c14068fbf3_4 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_68c14068fbf3_4 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "根据" = some true) := by
  simp [linked_68c14068fbf3_4]
example : linked_68c14068fbf3_4 true true (fun _ _ _ => some true) = true := by decide
example : linked_68c14068fbf3_4 true true (fun _ _ _ => some false) = false := by decide
example : linked_68c14068fbf3_4 true true (fun _ _ _ => none) = false := by decide
example : linked_68c14068fbf3_4 false true (fun _ _ _ => some true) = false := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第八条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_68c14068fbf3_8 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_68c14068fbf3_8 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_68c14068fbf3_8 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_68c14068fbf3_8]
example : linked_68c14068fbf3_8 true true (fun _ _ _ => some true) = true := by decide
example : linked_68c14068fbf3_8 true true (fun _ _ _ => some false) = false := by decide
example : linked_68c14068fbf3_8 true true (fun _ _ _ => none) = false := by decide
example : linked_68c14068fbf3_8 false true (fun _ _ _ => some true) = false := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第十一条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_68c14068fbf3_11 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_68c14068fbf3_11 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_68c14068fbf3_11 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_68c14068fbf3_11]
example : linked_68c14068fbf3_11 true true (fun _ _ _ => some true) = true := by decide
example : linked_68c14068fbf3_11 true true (fun _ _ _ => some false) = false := by decide
example : linked_68c14068fbf3_11 true true (fun _ _ _ => none) = false := by decide
example : linked_68c14068fbf3_11 false true (fun _ _ _ => some true) = false := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第十四条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_68c14068fbf3_14 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_68c14068fbf3_14 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_68c14068fbf3_14 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_68c14068fbf3_14]
example : linked_68c14068fbf3_14 true true (fun _ _ _ => some true) = true := by decide
example : linked_68c14068fbf3_14 true true (fun _ _ _ => some false) = false := by decide
example : linked_68c14068fbf3_14 true true (fun _ _ _ => none) = false := by decide
example : linked_68c14068fbf3_14 false true (fun _ _ _ => some true) = false := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第十五条（节选）　按国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_68c14068fbf3_15 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_68c14068fbf3_15 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_68c14068fbf3_15 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_68c14068fbf3_15]
example : linked_68c14068fbf3_15 true true (fun _ _ _ => some true) = true := by decide
example : linked_68c14068fbf3_15 true true (fun _ _ _ => some false) = false := by decide
example : linked_68c14068fbf3_15 true true (fun _ _ _ => none) = false := by decide
example : linked_68c14068fbf3_15 false true (fun _ _ _ => some true) = false := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第十六条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_68c14068fbf3_16 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_68c14068fbf3_16 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_68c14068fbf3_16 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_68c14068fbf3_16]
example : linked_68c14068fbf3_16 true true (fun _ _ _ => some true) = true := by decide
example : linked_68c14068fbf3_16 true true (fun _ _ _ => some false) = false := by decide
example : linked_68c14068fbf3_16 true true (fun _ _ _ => none) = false := by decide
example : linked_68c14068fbf3_16 false true (fun _ _ _ => some true) = false := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第九条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_36f94840e319_9 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_36f94840e319_9 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_36f94840e319_9 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_36f94840e319_9]
example : linked_36f94840e319_9 true true (fun _ _ _ => some true) = true := by decide
example : linked_36f94840e319_9 true true (fun _ _ _ => some false) = false := by decide
example : linked_36f94840e319_9 true true (fun _ _ _ => none) = false := by decide
example : linked_36f94840e319_9 false true (fun _ _ _ => some true) = false := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第三十八条（节选）　按国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_36f94840e319_38 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_36f94840e319_38 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_36f94840e319_38 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_36f94840e319_38]
example : linked_36f94840e319_38 true true (fun _ _ _ => some true) = true := by decide
example : linked_36f94840e319_38 true true (fun _ _ _ => some false) = false := by decide
example : linked_36f94840e319_38 true true (fun _ _ _ => none) = false := by decide
example : linked_36f94840e319_38 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
