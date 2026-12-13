import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第十六条（节选）　完善突发事件应急预案
制度或文件的指定形成与实施阶段
-/
def instrument_4568229a5cfb_16 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "突发事件应急" "预案" "完善" = some true)
theorem rule_4568229a5cfb_16 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_4568229a5cfb_16 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "突发事件应急" "预案" "完善" = some true := by
  simp [instrument_4568229a5cfb_16]
example : instrument_4568229a5cfb_16 true (fun n k _ => some (n == "突发事件应急" && k == "预案")) = true := by decide
example : instrument_4568229a5cfb_16 true (fun _ _ _ => none) = false := by decide
example : instrument_4568229a5cfb_16 true (fun _ _ _ => some false) = false := by decide
example : instrument_4568229a5cfb_16 false (fun _ _ _ => some true) = false := by decide

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第十二条（节选）　落实技术措施
制度或文件的指定形成与实施阶段
-/
def instrument_207bebde888f_12 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "技术" "措施" "落实" = some true)
theorem rule_207bebde888f_12 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_207bebde888f_12 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "技术" "措施" "落实" = some true := by
  simp [instrument_207bebde888f_12]
example : instrument_207bebde888f_12 true (fun n k _ => some (n == "技术" && k == "措施")) = true := by decide
example : instrument_207bebde888f_12 true (fun _ _ _ => none) = false := by decide
example : instrument_207bebde888f_12 true (fun _ _ _ => some false) = false := by decide
example : instrument_207bebde888f_12 false (fun _ _ _ => some true) = false := by decide

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第十一条（节选）　落实保护复壮措施
制度或文件的指定形成与实施阶段
-/
def instrument_d05e811d8f05_11 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "保护复壮" "措施" "落实" = some true)
theorem rule_d05e811d8f05_11 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_d05e811d8f05_11 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "保护复壮" "措施" "落实" = some true := by
  simp [instrument_d05e811d8f05_11]
example : instrument_d05e811d8f05_11 true (fun n k _ => some (n == "保护复壮" && k == "措施")) = true := by decide
example : instrument_d05e811d8f05_11 true (fun _ _ _ => none) = false := by decide
example : instrument_d05e811d8f05_11 true (fun _ _ _ => some false) = false := by decide
example : instrument_d05e811d8f05_11 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
