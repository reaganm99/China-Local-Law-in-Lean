import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第三十七条（节选）　符合国家相关标准
本地事项的依据条件与匹配结果
-/
def linked_f52b376657da_37 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some true))
theorem rule_f52b376657da_37 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_f52b376657da_37 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some true) := by
  simp [linked_f52b376657da_37]
example : linked_f52b376657da_37 true true (fun _ _ _ => some true) = true := by decide
example : linked_f52b376657da_37 true true (fun _ _ _ => some false) = false := by decide
example : linked_f52b376657da_37 true true (fun _ _ _ => none) = false := by decide
example : linked_f52b376657da_37 false true (fun _ _ _ => some true) = false := by decide

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第二十一条（节选）　不符合国家规定
明示不符合或违反情形的依据核验
-/
def linked_ba83d0091929_21 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some false))
theorem rule_ba83d0091929_21 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_ba83d0091929_21 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some false) := by
  simp [linked_ba83d0091929_21]
example : linked_ba83d0091929_21 true true (fun _ _ _ => some false) = true := by decide
example : linked_ba83d0091929_21 true true (fun _ _ _ => some true) = false := by decide
example : linked_ba83d0091929_21 true true (fun _ _ _ => none) = false := by decide
example : linked_ba83d0091929_21 false true (fun _ _ _ => some false) = false := by decide

end LocalLaw.Supplement
