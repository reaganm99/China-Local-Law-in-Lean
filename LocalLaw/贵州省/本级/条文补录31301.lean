import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第十条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_0eed7c43ff5b_10 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_0eed7c43ff5b_10 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_0eed7c43ff5b_10 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_0eed7c43ff5b_10]
example : linked_0eed7c43ff5b_10 true true (fun _ _ _ => some true) = true := by decide
example : linked_0eed7c43ff5b_10 true true (fun _ _ _ => some false) = false := by decide
example : linked_0eed7c43ff5b_10 true true (fun _ _ _ => none) = false := by decide
example : linked_0eed7c43ff5b_10 false true (fun _ _ _ => some true) = false := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第十九条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_77cfc6987009_19 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_77cfc6987009_19 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_77cfc6987009_19 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_77cfc6987009_19]
example : linked_77cfc6987009_19 true true (fun _ _ _ => some true) = true := by decide
example : linked_77cfc6987009_19 true true (fun _ _ _ => some false) = false := by decide
example : linked_77cfc6987009_19 true true (fun _ _ _ => none) = false := by decide
example : linked_77cfc6987009_19 false true (fun _ _ _ => some true) = false := by decide

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第十八条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_fc22918bcd9f_18 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_fc22918bcd9f_18 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_fc22918bcd9f_18 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_fc22918bcd9f_18]
example : linked_fc22918bcd9f_18 true true (fun _ _ _ => some true) = true := by decide
example : linked_fc22918bcd9f_18 true true (fun _ _ _ => some false) = false := by decide
example : linked_fc22918bcd9f_18 true true (fun _ _ _ => none) = false := by decide
example : linked_fc22918bcd9f_18 false true (fun _ _ _ => some true) = false := by decide

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第二十一条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_a05095de9da9_21 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_a05095de9da9_21 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_a05095de9da9_21 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_a05095de9da9_21]
example : linked_a05095de9da9_21 true true (fun _ _ _ => some true) = true := by decide
example : linked_a05095de9da9_21 true true (fun _ _ _ => some false) = false := by decide
example : linked_a05095de9da9_21 true true (fun _ _ _ => none) = false := by decide
example : linked_a05095de9da9_21 false true (fun _ _ _ => some true) = false := by decide

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第三十三条（节选）　按照国家相关标准
本地事项的依据条件与匹配结果
-/
def linked_ff441e9bcb99_33 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "按照" = some true))
theorem rule_ff441e9bcb99_33 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_ff441e9bcb99_33 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "按照" = some true) := by
  simp [linked_ff441e9bcb99_33]
example : linked_ff441e9bcb99_33 true true (fun _ _ _ => some true) = true := by decide
example : linked_ff441e9bcb99_33 true true (fun _ _ _ => some false) = false := by decide
example : linked_ff441e9bcb99_33 true true (fun _ _ _ => none) = false := by decide
example : linked_ff441e9bcb99_33 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
