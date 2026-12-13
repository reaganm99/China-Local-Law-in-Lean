import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第二十四条（节选）　制定年度计划
制度或文件的指定形成与实施阶段
-/
def instrument_21c924dc56f4_24 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "年度" "计划" "制定" = some true)
theorem rule_21c924dc56f4_24 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_21c924dc56f4_24 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "年度" "计划" "制定" = some true := by
  simp [instrument_21c924dc56f4_24]
example : instrument_21c924dc56f4_24 true (fun n k _ => some (n == "年度" && k == "计划")) = true := by decide
example : instrument_21c924dc56f4_24 true (fun _ _ _ => none) = false := by decide
example : instrument_21c924dc56f4_24 true (fun _ _ _ => some false) = false := by decide
example : instrument_21c924dc56f4_24 false (fun _ _ _ => some true) = false := by decide

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第十七条（节选）　建立平等协商制度
制度或文件的指定形成与实施阶段
-/
def instrument_0fb94d727ff2_17 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "平等协商" "制度" "建立" = some true)
theorem rule_0fb94d727ff2_17 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_0fb94d727ff2_17 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "平等协商" "制度" "建立" = some true := by
  simp [instrument_0fb94d727ff2_17]
example : instrument_0fb94d727ff2_17 true (fun n k _ => some (n == "平等协商" && k == "制度")) = true := by decide
example : instrument_0fb94d727ff2_17 true (fun _ _ _ => none) = false := by decide
example : instrument_0fb94d727ff2_17 true (fun _ _ _ => some false) = false := by decide
example : instrument_0fb94d727ff2_17 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
