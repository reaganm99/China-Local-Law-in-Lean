import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第三十三条（节选）　制定年度安全生产监督检查计划
制度或文件的指定形成与实施阶段
-/
def instrument_0d54bd2d8dd6_33 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "年度安全生产监督检查" "计划" "制定" = some true)
theorem rule_0d54bd2d8dd6_33 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_0d54bd2d8dd6_33 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "年度安全生产监督检查" "计划" "制定" = some true := by
  simp [instrument_0d54bd2d8dd6_33]
example : instrument_0d54bd2d8dd6_33 true (fun n k _ => some (n == "年度安全生产监督检查" && k == "计划")) = true := by decide
example : instrument_0d54bd2d8dd6_33 true (fun _ _ _ => none) = false := by decide
example : instrument_0d54bd2d8dd6_33 true (fun _ _ _ => some false) = false := by decide
example : instrument_0d54bd2d8dd6_33 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
