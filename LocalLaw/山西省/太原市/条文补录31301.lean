import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第十六条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_6db6170ec30e_16 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_6db6170ec30e_16 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_6db6170ec30e_16 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_6db6170ec30e_16]
example : linked_6db6170ec30e_16 true true (fun _ _ _ => some true) = true := by decide
example : linked_6db6170ec30e_16 true true (fun _ _ _ => some false) = false := by decide
example : linked_6db6170ec30e_16 true true (fun _ _ _ => none) = false := by decide
example : linked_6db6170ec30e_16 false true (fun _ _ _ => some true) = false := by decide

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第三十三条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_6db6170ec30e_33 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_6db6170ec30e_33 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_6db6170ec30e_33 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_6db6170ec30e_33]
example : linked_6db6170ec30e_33 true true (fun _ _ _ => some true) = true := by decide
example : linked_6db6170ec30e_33 true true (fun _ _ _ => some false) = false := by decide
example : linked_6db6170ec30e_33 true true (fun _ _ _ => none) = false := by decide
example : linked_6db6170ec30e_33 false true (fun _ _ _ => some true) = false := by decide

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第三十六条（节选）　依照国家规定
本地事项的依据条件与匹配结果
-/
def linked_1364724a2e98_36 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "依照" = some true))
theorem rule_1364724a2e98_36 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_1364724a2e98_36 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "依照" = some true) := by
  simp [linked_1364724a2e98_36]
example : linked_1364724a2e98_36 true true (fun _ _ _ => some true) = true := by decide
example : linked_1364724a2e98_36 true true (fun _ _ _ => some false) = false := by decide
example : linked_1364724a2e98_36 true true (fun _ _ _ => none) = false := by decide
example : linked_1364724a2e98_36 false true (fun _ _ _ => some true) = false := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第二十条（节选）　符合国家标准
本地事项的依据条件与匹配结果
-/
def linked_58a46af76686_20 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some true))
theorem rule_58a46af76686_20 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_58a46af76686_20 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some true) := by
  simp [linked_58a46af76686_20]
example : linked_58a46af76686_20 true true (fun _ _ _ => some true) = true := by decide
example : linked_58a46af76686_20 true true (fun _ _ _ => some false) = false := by decide
example : linked_58a46af76686_20 true true (fun _ _ _ => none) = false := by decide
example : linked_58a46af76686_20 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
