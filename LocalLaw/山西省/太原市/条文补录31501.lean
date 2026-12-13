import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第七条（节选）　实行申报制度
制度或文件的指定形成与实施阶段
-/
def instrument_6db6170ec30e_7 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "申报" "制度" "实行" = some true)
theorem rule_6db6170ec30e_7 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_6db6170ec30e_7 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "申报" "制度" "实行" = some true := by
  simp [instrument_6db6170ec30e_7]
example : instrument_6db6170ec30e_7 true (fun n k _ => some (n == "申报" && k == "制度")) = true := by decide
example : instrument_6db6170ec30e_7 true (fun _ _ _ => none) = false := by decide
example : instrument_6db6170ec30e_7 true (fun _ _ _ => some false) = false := by decide
example : instrument_6db6170ec30e_7 false (fun _ _ _ => some true) = false := by decide

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第二十二条（节选）　编制森林资源开发保护规划
制度或文件的指定形成与实施阶段
-/
def instrument_85861e3d6f3a_22 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "森林资源开发保护" "规划" "编制" = some true)
theorem rule_85861e3d6f3a_22 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_85861e3d6f3a_22 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "森林资源开发保护" "规划" "编制" = some true := by
  simp [instrument_85861e3d6f3a_22]
example : instrument_85861e3d6f3a_22 true (fun n k _ => some (n == "森林资源开发保护" && k == "规划")) = true := by decide
example : instrument_85861e3d6f3a_22 true (fun _ _ _ => none) = false := by decide
example : instrument_85861e3d6f3a_22 true (fun _ _ _ => some false) = false := by decide
example : instrument_85861e3d6f3a_22 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
