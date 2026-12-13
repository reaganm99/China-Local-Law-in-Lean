import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第十二条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_51d89eaec1fd_12 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_51d89eaec1fd_12 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_51d89eaec1fd_12 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_51d89eaec1fd_12]
example : linked_51d89eaec1fd_12 true true (fun _ _ _ => some true) = true := by decide
example : linked_51d89eaec1fd_12 true true (fun _ _ _ => some false) = false := by decide
example : linked_51d89eaec1fd_12 true true (fun _ _ _ => none) = false := by decide
example : linked_51d89eaec1fd_12 false true (fun _ _ _ => some true) = false := by decide

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第二十六条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_51d89eaec1fd_26 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_51d89eaec1fd_26 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_51d89eaec1fd_26 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_51d89eaec1fd_26]
example : linked_51d89eaec1fd_26 true true (fun _ _ _ => some true) = true := by decide
example : linked_51d89eaec1fd_26 true true (fun _ _ _ => some false) = false := by decide
example : linked_51d89eaec1fd_26 true true (fun _ _ _ => none) = false := by decide
example : linked_51d89eaec1fd_26 false true (fun _ _ _ => some true) = false := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第三十一条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_3c2745aeaba3_31 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_3c2745aeaba3_31 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_3c2745aeaba3_31 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_3c2745aeaba3_31]
example : linked_3c2745aeaba3_31 true true (fun _ _ _ => some true) = true := by decide
example : linked_3c2745aeaba3_31 true true (fun _ _ _ => some false) = false := by decide
example : linked_3c2745aeaba3_31 true true (fun _ _ _ => none) = false := by decide
example : linked_3c2745aeaba3_31 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
