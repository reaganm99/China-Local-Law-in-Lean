import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第五条（节选）　按照国家的有关规定
本地事项的依据条件与匹配结果
-/
def linked_d11e8bc92dbf_5 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_d11e8bc92dbf_5 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_d11e8bc92dbf_5 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_d11e8bc92dbf_5]
example : linked_d11e8bc92dbf_5 true true (fun _ _ _ => some true) = true := by decide
example : linked_d11e8bc92dbf_5 true true (fun _ _ _ => some false) = false := by decide
example : linked_d11e8bc92dbf_5 true true (fun _ _ _ => none) = false := by decide
example : linked_d11e8bc92dbf_5 false true (fun _ _ _ => some true) = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第九条（节选）　按国家规定
本地事项的依据条件与匹配结果
-/
def linked_1ad0fbf75278_9 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_1ad0fbf75278_9 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_1ad0fbf75278_9 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_1ad0fbf75278_9]
example : linked_1ad0fbf75278_9 true true (fun _ _ _ => some true) = true := by decide
example : linked_1ad0fbf75278_9 true true (fun _ _ _ => some false) = false := by decide
example : linked_1ad0fbf75278_9 true true (fun _ _ _ => none) = false := by decide
example : linked_1ad0fbf75278_9 false true (fun _ _ _ => some true) = false := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第十二条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_1ad0fbf75278_12 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_1ad0fbf75278_12 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_1ad0fbf75278_12 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_1ad0fbf75278_12]
example : linked_1ad0fbf75278_12 true true (fun _ _ _ => some true) = true := by decide
example : linked_1ad0fbf75278_12 true true (fun _ _ _ => some false) = false := by decide
example : linked_1ad0fbf75278_12 true true (fun _ _ _ => none) = false := by decide
example : linked_1ad0fbf75278_12 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
