import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第十八条（节选）　符合国家规定
本地事项的依据条件与匹配结果
-/
def linked_ca579b765dad_18 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some true))
theorem rule_ca579b765dad_18 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_ca579b765dad_18 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some true) := by
  simp [linked_ca579b765dad_18]
example : linked_ca579b765dad_18 true true (fun _ _ _ => some true) = true := by decide
example : linked_ca579b765dad_18 true true (fun _ _ _ => some false) = false := by decide
example : linked_ca579b765dad_18 true true (fun _ _ _ => none) = false := by decide
example : linked_ca579b765dad_18 false true (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第十条（节选）　根据国家规定
本地事项的依据条件与匹配结果
-/
def linked_eee1ab8ac9ee_10 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "根据" = some true))
theorem rule_eee1ab8ac9ee_10 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_eee1ab8ac9ee_10 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "根据" = some true) := by
  simp [linked_eee1ab8ac9ee_10]
example : linked_eee1ab8ac9ee_10 true true (fun _ _ _ => some true) = true := by decide
example : linked_eee1ab8ac9ee_10 true true (fun _ _ _ => some false) = false := by decide
example : linked_eee1ab8ac9ee_10 true true (fun _ _ _ => none) = false := by decide
example : linked_eee1ab8ac9ee_10 false true (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第十四条（节选）　符合国家规定
本地事项的依据条件与匹配结果
-/
def linked_eee1ab8ac9ee_14 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some true))
theorem rule_eee1ab8ac9ee_14 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_eee1ab8ac9ee_14 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some true) := by
  simp [linked_eee1ab8ac9ee_14]
example : linked_eee1ab8ac9ee_14 true true (fun _ _ _ => some true) = true := by decide
example : linked_eee1ab8ac9ee_14 true true (fun _ _ _ => some false) = false := by decide
example : linked_eee1ab8ac9ee_14 true true (fun _ _ _ => none) = false := by decide
example : linked_eee1ab8ac9ee_14 false true (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第十五条（节选）　按国家规定
本地事项的依据条件与匹配结果
-/
def linked_eee1ab8ac9ee_15 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_eee1ab8ac9ee_15 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_eee1ab8ac9ee_15 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_eee1ab8ac9ee_15]
example : linked_eee1ab8ac9ee_15 true true (fun _ _ _ => some true) = true := by decide
example : linked_eee1ab8ac9ee_15 true true (fun _ _ _ => some false) = false := by decide
example : linked_eee1ab8ac9ee_15 true true (fun _ _ _ => none) = false := by decide
example : linked_eee1ab8ac9ee_15 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
