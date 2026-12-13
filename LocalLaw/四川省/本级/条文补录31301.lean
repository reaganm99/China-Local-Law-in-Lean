import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第十条（节选）　依照国家规定
本地事项的依据条件与匹配结果
-/
def linked_ad3144615eaa_10 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "依照" = some true))
theorem rule_ad3144615eaa_10 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_ad3144615eaa_10 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "依照" = some true) := by
  simp [linked_ad3144615eaa_10]
example : linked_ad3144615eaa_10 true true (fun _ _ _ => some true) = true := by decide
example : linked_ad3144615eaa_10 true true (fun _ _ _ => some false) = false := by decide
example : linked_ad3144615eaa_10 true true (fun _ _ _ => none) = false := by decide
example : linked_ad3144615eaa_10 false true (fun _ _ _ => some true) = false := by decide

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第二十四条（节选）　按国家技术规范
本地事项的依据条件与匹配结果
-/
def linked_971ca9ff90e5_24 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "技术规范" "按照" = some true))
theorem rule_971ca9ff90e5_24 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_971ca9ff90e5_24 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "技术规范" "按照" = some true) := by
  simp [linked_971ca9ff90e5_24]
example : linked_971ca9ff90e5_24 true true (fun _ _ _ => some true) = true := by decide
example : linked_971ca9ff90e5_24 true true (fun _ _ _ => some false) = false := by decide
example : linked_971ca9ff90e5_24 true true (fun _ _ _ => none) = false := by decide
example : linked_971ca9ff90e5_24 false true (fun _ _ _ => some true) = false := by decide

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第十四条（节选）　按照国务院规定
本地事项的依据条件与匹配结果
-/
def linked_cbb4cd943c9c_14 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国务院" "规定" "按照" = some true))
theorem rule_cbb4cd943c9c_14 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_cbb4cd943c9c_14 a v r = true ↔ a = true ∧ v = true ∧ (r "国务院" "规定" "按照" = some true) := by
  simp [linked_cbb4cd943c9c_14]
example : linked_cbb4cd943c9c_14 true true (fun _ _ _ => some true) = true := by decide
example : linked_cbb4cd943c9c_14 true true (fun _ _ _ => some false) = false := by decide
example : linked_cbb4cd943c9c_14 true true (fun _ _ _ => none) = false := by decide
example : linked_cbb4cd943c9c_14 false true (fun _ _ _ => some true) = false := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第五十八条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_41b71eea06fb_58 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_41b71eea06fb_58 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_41b71eea06fb_58 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_41b71eea06fb_58]
example : linked_41b71eea06fb_58 true true (fun _ _ _ => some true) = true := by decide
example : linked_41b71eea06fb_58 true true (fun _ _ _ => some false) = false := by decide
example : linked_41b71eea06fb_58 true true (fun _ _ _ => none) = false := by decide
example : linked_41b71eea06fb_58 false true (fun _ _ _ => some true) = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第五条（节选）　按国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_e3255757ff90_5 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_e3255757ff90_5 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_e3255757ff90_5 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_e3255757ff90_5]
example : linked_e3255757ff90_5 true true (fun _ _ _ => some true) = true := by decide
example : linked_e3255757ff90_5 true true (fun _ _ _ => some false) = false := by decide
example : linked_e3255757ff90_5 true true (fun _ _ _ => none) = false := by decide
example : linked_e3255757ff90_5 false true (fun _ _ _ => some true) = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第十八条（节选）　按国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_e3255757ff90_18 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_e3255757ff90_18 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_e3255757ff90_18 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_e3255757ff90_18]
example : linked_e3255757ff90_18 true true (fun _ _ _ => some true) = true := by decide
example : linked_e3255757ff90_18 true true (fun _ _ _ => some false) = false := by decide
example : linked_e3255757ff90_18 true true (fun _ _ _ => none) = false := by decide
example : linked_e3255757ff90_18 false true (fun _ _ _ => some true) = false := by decide

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第三十七条（节选）　根据国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_1da57659e7a6_37 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "根据" = some true))
theorem rule_1da57659e7a6_37 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_1da57659e7a6_37 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "根据" = some true) := by
  simp [linked_1da57659e7a6_37]
example : linked_1da57659e7a6_37 true true (fun _ _ _ => some true) = true := by decide
example : linked_1da57659e7a6_37 true true (fun _ _ _ => some false) = false := by decide
example : linked_1da57659e7a6_37 true true (fun _ _ _ => none) = false := by decide
example : linked_1da57659e7a6_37 false true (fun _ _ _ => some true) = false := by decide

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第三十二条（节选）　按照国家规定
本地事项的依据条件与匹配结果
-/
def linked_1cce285f864f_32 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_1cce285f864f_32 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_1cce285f864f_32 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_1cce285f864f_32]
example : linked_1cce285f864f_32 true true (fun _ _ _ => some true) = true := by decide
example : linked_1cce285f864f_32 true true (fun _ _ _ => some false) = false := by decide
example : linked_1cce285f864f_32 true true (fun _ _ _ => none) = false := by decide
example : linked_1cce285f864f_32 false true (fun _ _ _ => some true) = false := by decide

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第三十八条（节选）　按照国家有关规定
本地事项的依据条件与匹配结果
-/
def linked_5cd03b01ac95_38 (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ (r "国家" "规定" "按照" = some true))
theorem rule_5cd03b01ac95_38 (a v : Bool) (r : String → String → String → Option Bool) :
    linked_5cd03b01ac95_38 a v r = true ↔ a = true ∧ v = true ∧ (r "国家" "规定" "按照" = some true) := by
  simp [linked_5cd03b01ac95_38]
example : linked_5cd03b01ac95_38 true true (fun _ _ _ => some true) = true := by decide
example : linked_5cd03b01ac95_38 true true (fun _ _ _ => some false) = false := by decide
example : linked_5cd03b01ac95_38 true true (fun _ _ _ => none) = false := by decide
example : linked_5cd03b01ac95_38 false true (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
