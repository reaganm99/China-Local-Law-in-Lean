import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文节选
第十二条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_44f9854dd5e5_12 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_44f9854dd5e5_12 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_44f9854dd5e5_12 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_44f9854dd5e5_12]
example : linked_44f9854dd5e5_12 true true (fun _ _ _ => some true) = true := by decide
example : linked_44f9854dd5e5_12 true true (fun _ _ _ => some false) = false := by decide
example : linked_44f9854dd5e5_12 true true (fun _ _ _ => none) = false := by decide
example : linked_44f9854dd5e5_12 false true (fun _ _ _ => some true) = false := by decide

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第三十三条（节选）　按照省有关规定
本地事项的依据条件与匹配结果
-/
def linked_93489db5f353_33 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "省" "规定" "按照" = some true))
theorem rule_93489db5f353_33 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_93489db5f353_33 a v r = true ↔ a = true ∧ v = true ∧ (r "省" "规定" "按照" = some true) := by
  simp [linked_93489db5f353_33]
example : linked_93489db5f353_33 true true (fun _ _ _ => some true) = true := by decide
example : linked_93489db5f353_33 true true (fun _ _ _ => some false) = false := by decide
example : linked_93489db5f353_33 true true (fun _ _ _ => none) = false := by decide
example : linked_93489db5f353_33 false true (fun _ _ _ => some true) = false := by decide

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第八条（节选）　依照国家规定
本地事项的依据条件与匹配结果
-/
def linked_59148009aa74_8 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "依照" = some true))
theorem rule_59148009aa74_8 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_59148009aa74_8 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "依照" = some true) := by
  simp [linked_59148009aa74_8]
example : linked_59148009aa74_8 true true (fun _ _ _ => some true) = true := by decide
example : linked_59148009aa74_8 true true (fun _ _ _ => some false) = false := by decide
example : linked_59148009aa74_8 true true (fun _ _ _ => none) = false := by decide
example : linked_59148009aa74_8 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
