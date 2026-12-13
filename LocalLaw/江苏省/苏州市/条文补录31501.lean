import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第三十五条（节选）　建立专利特派员制度
制度或文件的指定形成与实施阶段
-/
def instrument_8b84fdd07b63_35 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "专利特派员" "制度" "建立" = some true)
theorem rule_8b84fdd07b63_35 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_8b84fdd07b63_35 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "专利特派员" "制度" "建立" = some true := by
  simp [instrument_8b84fdd07b63_35]
example : instrument_8b84fdd07b63_35 true (fun n k _ => some (n == "专利特派员" && k == "制度")) = true := by decide
example : instrument_8b84fdd07b63_35 true (fun _ _ _ => none) = false := by decide
example : instrument_8b84fdd07b63_35 true (fun _ _ _ => some false) = false := by decide
example : instrument_8b84fdd07b63_35 false (fun _ _ _ => some true) = false := by decide

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第三十四条（节选）　制定和实施科技人才发展规划
制度或文件的并列阶段要求
-/
def instrument_89dce6e46fe9_34 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "科技人才发展" "规划" "制定" = some true ∧ evidence "科技人才发展" "规划" "实施" = some true)
theorem rule_89dce6e46fe9_34 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_89dce6e46fe9_34 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "科技人才发展" "规划" "制定" = some true ∧ evidence "科技人才发展" "规划" "实施" = some true := by
  simp [instrument_89dce6e46fe9_34]
example : instrument_89dce6e46fe9_34 true (fun n k _ => some (n == "科技人才发展" && k == "规划")) = true := by decide
example : instrument_89dce6e46fe9_34 true (fun _ _ _ => none) = false := by decide
example : instrument_89dce6e46fe9_34 true (fun _ _ _ => some false) = false := by decide
example : instrument_89dce6e46fe9_34 false (fun _ _ _ => some true) = false := by decide
example : instrument_89dce6e46fe9_34 true (fun _ _ s => some (s == "制定")) = false := by decide

end LocalLaw.Supplement
