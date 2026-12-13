import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第二十五条（节选）　实行竣工验收备案制度
制度或文件的指定形成与实施阶段
-/
def instrument_46bc5766f329_25 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "竣工验收备案" "制度" "实行" = some true)
theorem rule_46bc5766f329_25 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_46bc5766f329_25 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "竣工验收备案" "制度" "实行" = some true := by
  simp [instrument_46bc5766f329_25]
example : instrument_46bc5766f329_25 true (fun n k _ => some (n == "竣工验收备案" && k == "制度")) = true := by decide
example : instrument_46bc5766f329_25 true (fun _ _ _ => none) = false := by decide
example : instrument_46bc5766f329_25 true (fun _ _ _ => some false) = false := by decide
example : instrument_46bc5766f329_25 false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第二十七条（节选）　制定平战功能转换方案
制度或文件的指定形成与实施阶段
-/
def instrument_46bc5766f329_27 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "平战功能转换" "方案" "制定" = some true)
theorem rule_46bc5766f329_27 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_46bc5766f329_27 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "平战功能转换" "方案" "制定" = some true := by
  simp [instrument_46bc5766f329_27]
example : instrument_46bc5766f329_27 true (fun n k _ => some (n == "平战功能转换" && k == "方案")) = true := by decide
example : instrument_46bc5766f329_27 true (fun _ _ _ => none) = false := by decide
example : instrument_46bc5766f329_27 true (fun _ _ _ => some false) = false := by decide
example : instrument_46bc5766f329_27 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
