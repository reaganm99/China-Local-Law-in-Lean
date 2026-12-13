import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第四十六条（节选）　建立预防和制止家庭暴力联动工作机制
制度或文件的指定形成与实施阶段
-/
def instrument_b4f23f7b5c93_46 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "预防和制止家庭暴力联动工作" "机制" "建立" = some true)
theorem rule_b4f23f7b5c93_46 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_b4f23f7b5c93_46 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "预防和制止家庭暴力联动工作" "机制" "建立" = some true := by
  simp [instrument_b4f23f7b5c93_46]
example : instrument_b4f23f7b5c93_46 true (fun n k _ => some (n == "预防和制止家庭暴力联动工作" && k == "机制")) = true := by decide
example : instrument_b4f23f7b5c93_46 true (fun _ _ _ => none) = false := by decide
example : instrument_b4f23f7b5c93_46 true (fun _ _ _ => some false) = false := by decide
example : instrument_b4f23f7b5c93_46 false (fun _ _ _ => some true) = false := by decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第四十四条（节选）　建立联合执法机制
制度或文件的指定形成与实施阶段
-/
def instrument_263f170233a2_44 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "联合执法" "机制" "建立" = some true)
theorem rule_263f170233a2_44 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_263f170233a2_44 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "联合执法" "机制" "建立" = some true := by
  simp [instrument_263f170233a2_44]
example : instrument_263f170233a2_44 true (fun n k _ => some (n == "联合执法" && k == "机制")) = true := by decide
example : instrument_263f170233a2_44 true (fun _ _ _ => none) = false := by decide
example : instrument_263f170233a2_44 true (fun _ _ _ => some false) = false := by decide
example : instrument_263f170233a2_44 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
