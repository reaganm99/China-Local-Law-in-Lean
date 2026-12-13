import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第四十条（节选）　落实金融开放措施
制度或文件的指定形成与实施阶段
-/
def instrument_9698b9dfea35_40 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "金融开放" "措施" "落实" = some true)
theorem rule_9698b9dfea35_40 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_9698b9dfea35_40 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "金融开放" "措施" "落实" = some true := by
  simp [instrument_9698b9dfea35_40]
example : instrument_9698b9dfea35_40 true (fun n k _ => some (n == "金融开放" && k == "措施")) = true := by decide
example : instrument_9698b9dfea35_40 true (fun _ _ _ => none) = false := by decide
example : instrument_9698b9dfea35_40 true (fun _ _ _ => some false) = false := by decide
example : instrument_9698b9dfea35_40 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第十六条（节选）　实行许可制度
制度或文件的指定形成与实施阶段
-/
def instrument_13d312b14424_16 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "许可" "制度" "实行" = some true)
theorem rule_13d312b14424_16 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_13d312b14424_16 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "许可" "制度" "实行" = some true := by
  simp [instrument_13d312b14424_16]
example : instrument_13d312b14424_16 true (fun n k _ => some (n == "许可" && k == "制度")) = true := by decide
example : instrument_13d312b14424_16 true (fun _ _ _ => none) = false := by decide
example : instrument_13d312b14424_16 true (fun _ _ _ => some false) = false := by decide
example : instrument_13d312b14424_16 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第十二条（节选）　建立安全风险分级管控和隐患排查治理双重预防工作机制
制度或文件的指定形成与实施阶段
-/
def instrument_685a58746ce8_12 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "安全风险分级管控和隐患排查治理双重预防工作" "机制" "建立" = some true)
theorem rule_685a58746ce8_12 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_685a58746ce8_12 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "安全风险分级管控和隐患排查治理双重预防工作" "机制" "建立" = some true := by
  simp [instrument_685a58746ce8_12]
example : instrument_685a58746ce8_12 true (fun n k _ => some (n == "安全风险分级管控和隐患排查治理双重预防工作" && k == "机制")) = true := by decide
example : instrument_685a58746ce8_12 true (fun _ _ _ => none) = false := by decide
example : instrument_685a58746ce8_12 true (fun _ _ _ => some false) = false := by decide
example : instrument_685a58746ce8_12 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第十一条（节选）　执行机动车国家安全技术标准
制度或文件的指定形成与实施阶段
-/
def instrument_aef7a980b8d3_11 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "机动车国家安全技术" "标准" "执行" = some true)
theorem rule_aef7a980b8d3_11 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_aef7a980b8d3_11 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "机动车国家安全技术" "标准" "执行" = some true := by
  simp [instrument_aef7a980b8d3_11]
example : instrument_aef7a980b8d3_11 true (fun n k _ => some (n == "机动车国家安全技术" && k == "标准")) = true := by decide
example : instrument_aef7a980b8d3_11 true (fun _ _ _ => none) = false := by decide
example : instrument_aef7a980b8d3_11 true (fun _ _ _ => some false) = false := by decide
example : instrument_aef7a980b8d3_11 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第三十七条（节选）　实行累计记分制度
制度或文件的指定形成与实施阶段
-/
def instrument_43af8a84b3e8_37 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "累计记分" "制度" "实行" = some true)
theorem rule_43af8a84b3e8_37 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_43af8a84b3e8_37 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "累计记分" "制度" "实行" = some true := by
  simp [instrument_43af8a84b3e8_37]
example : instrument_43af8a84b3e8_37 true (fun n k _ => some (n == "累计记分" && k == "制度")) = true := by decide
example : instrument_43af8a84b3e8_37 true (fun _ _ _ => none) = false := by decide
example : instrument_43af8a84b3e8_37 true (fun _ _ _ => some false) = false := by decide
example : instrument_43af8a84b3e8_37 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
