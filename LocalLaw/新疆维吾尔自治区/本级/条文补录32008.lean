import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第九条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_5696afbbb09f_9 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_5696afbbb09f_9 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_5696afbbb09f_9 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_5696afbbb09f_9]
example : linked_5696afbbb09f_9 true true (fun _ _ _ => some true) = true := by decide
example : linked_5696afbbb09f_9 true true (fun _ _ _ => some false) = false := by decide
example : linked_5696afbbb09f_9 true true (fun _ _ _ => none) = false := by decide
example : linked_5696afbbb09f_9 false true (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第二十条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_5696afbbb09f_20 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_5696afbbb09f_20 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_5696afbbb09f_20 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_5696afbbb09f_20]
example : linked_5696afbbb09f_20 true true (fun _ _ _ => some true) = true := by decide
example : linked_5696afbbb09f_20 true true (fun _ _ _ => some false) = false := by decide
example : linked_5696afbbb09f_20 true true (fun _ _ _ => none) = false := by decide
example : linked_5696afbbb09f_20 false true (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第二十七条（节选）　按照国家的有关规定
本地事项的依据条件与匹配结果
-/
def linked_5696afbbb09f_27 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_5696afbbb09f_27 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_5696afbbb09f_27 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_5696afbbb09f_27]
example : linked_5696afbbb09f_27 true true (fun _ _ _ => some true) = true := by decide
example : linked_5696afbbb09f_27 true true (fun _ _ _ => some false) = false := by decide
example : linked_5696afbbb09f_27 true true (fun _ _ _ => none) = false := by decide
example : linked_5696afbbb09f_27 false true (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第九条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_b385f943b587_9 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_b385f943b587_9 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_b385f943b587_9 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_b385f943b587_9]
example : linked_b385f943b587_9 true true (fun _ _ _ => some true) = true := by decide
example : linked_b385f943b587_9 true true (fun _ _ _ => some false) = false := by decide
example : linked_b385f943b587_9 true true (fun _ _ _ => none) = false := by decide
example : linked_b385f943b587_9 false true (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第十六条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_b385f943b587_16 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_b385f943b587_16 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_b385f943b587_16 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_b385f943b587_16]
example : linked_b385f943b587_16 true true (fun _ _ _ => some true) = true := by decide
example : linked_b385f943b587_16 true true (fun _ _ _ => some false) = false := by decide
example : linked_b385f943b587_16 true true (fun _ _ _ => none) = false := by decide
example : linked_b385f943b587_16 false true (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第十八条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_b385f943b587_18 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_b385f943b587_18 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_b385f943b587_18 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_b385f943b587_18]
example : linked_b385f943b587_18 true true (fun _ _ _ => some true) = true := by decide
example : linked_b385f943b587_18 true true (fun _ _ _ => some false) = false := by decide
example : linked_b385f943b587_18 true true (fun _ _ _ => none) = false := by decide
example : linked_b385f943b587_18 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
