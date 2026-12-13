import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第三十四条（节选）　制定相应的节能运行管理制度
制度或文件的指定形成与实施阶段
-/
def instrument_83ead596ad44_34 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "相应的节能运行" "管理制度" "制定" = some true)
theorem rule_83ead596ad44_34 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_83ead596ad44_34 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "相应的节能运行" "管理制度" "制定" = some true := by
  simp [instrument_83ead596ad44_34]
example : instrument_83ead596ad44_34 true (fun n k _ => some (n == "相应的节能运行" && k == "管理制度")) = true := by decide
example : instrument_83ead596ad44_34 true (fun _ _ _ => none) = false := by decide
example : instrument_83ead596ad44_34 true (fun _ _ _ => some false) = false := by decide
example : instrument_83ead596ad44_34 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
