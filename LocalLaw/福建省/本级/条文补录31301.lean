import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第三十二条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_f566009be44a_32 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_f566009be44a_32 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_f566009be44a_32 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_f566009be44a_32]
example : linked_f566009be44a_32 true true (fun _ _ _ => some true) = true := by decide
example : linked_f566009be44a_32 true true (fun _ _ _ => some false) = false := by decide
example : linked_f566009be44a_32 true true (fun _ _ _ => none) = false := by decide
example : linked_f566009be44a_32 false true (fun _ _ _ => some true) = false := by decide

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第二十四条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_a6343aa00a7a_24 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_a6343aa00a7a_24 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_a6343aa00a7a_24 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_a6343aa00a7a_24]
example : linked_a6343aa00a7a_24 true true (fun _ _ _ => some true) = true := by decide
example : linked_a6343aa00a7a_24 true true (fun _ _ _ => some false) = false := by decide
example : linked_a6343aa00a7a_24 true true (fun _ _ _ => none) = false := by decide
example : linked_a6343aa00a7a_24 false true (fun _ _ _ => some true) = false := by decide

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第十五条（节选）　符合国家标准
本地事项的依据条件与匹配结果
-/
def linked_476a402fd75c_15 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some true))
theorem rule_476a402fd75c_15 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_476a402fd75c_15 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some true) := by
  simp [linked_476a402fd75c_15]
example : linked_476a402fd75c_15 true true (fun _ _ _ => some true) = true := by decide
example : linked_476a402fd75c_15 true true (fun _ _ _ => some false) = false := by decide
example : linked_476a402fd75c_15 true true (fun _ _ _ => none) = false := by decide
example : linked_476a402fd75c_15 false true (fun _ _ _ => some true) = false := by decide

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第三十七条（节选）　符合国家技术规范
本地事项的依据条件与匹配结果
-/
def linked_6ab292aad60d_37 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "技术规范" "符合" = some true))
theorem rule_6ab292aad60d_37 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_6ab292aad60d_37 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "技术规范" "符合" = some true) := by
  simp [linked_6ab292aad60d_37]
example : linked_6ab292aad60d_37 true true (fun _ _ _ => some true) = true := by decide
example : linked_6ab292aad60d_37 true true (fun _ _ _ => some false) = false := by decide
example : linked_6ab292aad60d_37 true true (fun _ _ _ => none) = false := by decide
example : linked_6ab292aad60d_37 false true (fun _ _ _ => some true) = false := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第五十二条（节选）　符合国家标准
本地事项的依据条件与匹配结果
-/
def linked_0188c5294eeb_52 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "标准" "符合" = some true))
theorem rule_0188c5294eeb_52 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_0188c5294eeb_52 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "标准" "符合" = some true) := by
  simp [linked_0188c5294eeb_52]
example : linked_0188c5294eeb_52 true true (fun _ _ _ => some true) = true := by decide
example : linked_0188c5294eeb_52 true true (fun _ _ _ => some false) = false := by decide
example : linked_0188c5294eeb_52 true true (fun _ _ _ => none) = false := by decide
example : linked_0188c5294eeb_52 false true (fun _ _ _ => some true) = false := by decide

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第二十二条（节选）　符合国家规定
本地事项的依据条件与匹配结果
-/
def linked_3ff2f7382de5_22 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some true))
theorem rule_3ff2f7382de5_22 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_3ff2f7382de5_22 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some true) := by
  simp [linked_3ff2f7382de5_22]
example : linked_3ff2f7382de5_22 true true (fun _ _ _ => some true) = true := by decide
example : linked_3ff2f7382de5_22 true true (fun _ _ _ => some false) = false := by decide
example : linked_3ff2f7382de5_22 true true (fun _ _ _ => none) = false := by decide
example : linked_3ff2f7382de5_22 false true (fun _ _ _ => some true) = false := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第四十条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_ef8e53219b83_40 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_ef8e53219b83_40 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_ef8e53219b83_40 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_ef8e53219b83_40]
example : linked_ef8e53219b83_40 true true (fun _ _ _ => some true) = true := by decide
example : linked_ef8e53219b83_40 true true (fun _ _ _ => some false) = false := by decide
example : linked_ef8e53219b83_40 true true (fun _ _ _ => none) = false := by decide
example : linked_ef8e53219b83_40 false true (fun _ _ _ => some true) = false := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第十六条（节选）　符合国家规定
本地事项的依据条件与匹配结果
-/
def linked_f61940fa982d_16 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "符合" = some true))
theorem rule_f61940fa982d_16 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_f61940fa982d_16 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "符合" = some true) := by
  simp [linked_f61940fa982d_16]
example : linked_f61940fa982d_16 true true (fun _ _ _ => some true) = true := by decide
example : linked_f61940fa982d_16 true true (fun _ _ _ => some false) = false := by decide
example : linked_f61940fa982d_16 true true (fun _ _ _ => none) = false := by decide
example : linked_f61940fa982d_16 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
