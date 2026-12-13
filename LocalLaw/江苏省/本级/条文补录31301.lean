import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第三十二条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_270edf5e71bd_32 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_270edf5e71bd_32 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_270edf5e71bd_32 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_270edf5e71bd_32]
example : linked_270edf5e71bd_32 true true (fun _ _ _ => some true) = true := by decide
example : linked_270edf5e71bd_32 true true (fun _ _ _ => some false) = false := by decide
example : linked_270edf5e71bd_32 true true (fun _ _ _ => none) = false := by decide
example : linked_270edf5e71bd_32 false true (fun _ _ _ => some true) = false := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第八十二条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_270edf5e71bd_82 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_270edf5e71bd_82 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_270edf5e71bd_82 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_270edf5e71bd_82]
example : linked_270edf5e71bd_82 true true (fun _ _ _ => some true) = true := by decide
example : linked_270edf5e71bd_82 true true (fun _ _ _ => some false) = false := by decide
example : linked_270edf5e71bd_82 true true (fun _ _ _ => none) = false := by decide
example : linked_270edf5e71bd_82 false true (fun _ _ _ => some true) = false := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第二十四条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_e69e766c658f_24 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_e69e766c658f_24 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_e69e766c658f_24 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_e69e766c658f_24]
example : linked_e69e766c658f_24 true true (fun _ _ _ => some true) = true := by decide
example : linked_e69e766c658f_24 true true (fun _ _ _ => some false) = false := by decide
example : linked_e69e766c658f_24 true true (fun _ _ _ => none) = false := by decide
example : linked_e69e766c658f_24 false true (fun _ _ _ => some true) = false := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第二十七条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_e69e766c658f_27 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_e69e766c658f_27 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_e69e766c658f_27 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_e69e766c658f_27]
example : linked_e69e766c658f_27 true true (fun _ _ _ => some true) = true := by decide
example : linked_e69e766c658f_27 true true (fun _ _ _ => some false) = false := by decide
example : linked_e69e766c658f_27 true true (fun _ _ _ => none) = false := by decide
example : linked_e69e766c658f_27 false true (fun _ _ _ => some true) = false := by decide

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第二十条（节选）　执行国家规定
本地事项的依据条件与匹配结果
-/
def linked_1d40a7474914_20 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "执行" = some true))
theorem rule_1d40a7474914_20 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_1d40a7474914_20 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "执行" = some true) := by
  simp [linked_1d40a7474914_20]
example : linked_1d40a7474914_20 true true (fun _ _ _ => some true) = true := by decide
example : linked_1d40a7474914_20 true true (fun _ _ _ => some false) = false := by decide
example : linked_1d40a7474914_20 true true (fun _ _ _ => none) = false := by decide
example : linked_1d40a7474914_20 false true (fun _ _ _ => some true) = false := by decide

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第十五条（节选）　依照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_bad29c58b597_15 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "依照" = some true))
theorem rule_bad29c58b597_15 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_bad29c58b597_15 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "依照" = some true) := by
  simp [linked_bad29c58b597_15]
example : linked_bad29c58b597_15 true true (fun _ _ _ => some true) = true := by decide
example : linked_bad29c58b597_15 true true (fun _ _ _ => some false) = false := by decide
example : linked_bad29c58b597_15 true true (fun _ _ _ => none) = false := by decide
example : linked_bad29c58b597_15 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
