import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第二十条（节选）　执行刑事强制措施
制度或文件的指定形成与实施阶段
-/
def instrument_8259e09b21f0_20 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true)
theorem rule_8259e09b21f0_20 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_8259e09b21f0_20 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true := by
  simp [instrument_8259e09b21f0_20]
example : instrument_8259e09b21f0_20 true (fun n k _ => some (n == "刑事强制" && k == "措施")) = true := by decide
example : instrument_8259e09b21f0_20 true (fun _ _ _ => none) = false := by decide
example : instrument_8259e09b21f0_20 true (fun _ _ _ => some false) = false := by decide
example : instrument_8259e09b21f0_20 false (fun _ _ _ => some true) = false := by decide

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第三十九条（节选）　建立食品摊贩档案
制度或文件的指定形成与实施阶段
-/
def instrument_356f829d330f_39 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "食品摊贩" "档案" "建立" = some true)
theorem rule_356f829d330f_39 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_356f829d330f_39 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "食品摊贩" "档案" "建立" = some true := by
  simp [instrument_356f829d330f_39]
example : instrument_356f829d330f_39 true (fun n k _ => some (n == "食品摊贩" && k == "档案")) = true := by decide
example : instrument_356f829d330f_39 true (fun _ _ _ => none) = false := by decide
example : instrument_356f829d330f_39 true (fun _ _ _ => some false) = false := by decide
example : instrument_356f829d330f_39 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
