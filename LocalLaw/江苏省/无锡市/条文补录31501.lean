import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第五十八条（节选）　建立建设工程有关单位及从业人员信用考核评价体系
制度或文件的指定形成与实施阶段
-/
def instrument_baea46f1855e_58 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "建设工程有关单位及从业人员信用考核评价" "体系" "建立" = some true)
theorem rule_baea46f1855e_58 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_baea46f1855e_58 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "建设工程有关单位及从业人员信用考核评价" "体系" "建立" = some true := by
  simp [instrument_baea46f1855e_58]
example : instrument_baea46f1855e_58 true (fun n k _ => some (n == "建设工程有关单位及从业人员信用考核评价" && k == "体系")) = true := by decide
example : instrument_baea46f1855e_58 true (fun _ _ _ => none) = false := by decide
example : instrument_baea46f1855e_58 true (fun _ _ _ => some false) = false := by decide
example : instrument_baea46f1855e_58 false (fun _ _ _ => some true) = false := by decide

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第二十三条（节选）　建立工作衔接和定期通报制度
制度或文件的指定形成与实施阶段
-/
def instrument_53e35a4c877b_23 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "工作衔接和定期通报" "制度" "建立" = some true)
theorem rule_53e35a4c877b_23 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_53e35a4c877b_23 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "工作衔接和定期通报" "制度" "建立" = some true := by
  simp [instrument_53e35a4c877b_23]
example : instrument_53e35a4c877b_23 true (fun n k _ => some (n == "工作衔接和定期通报" && k == "制度")) = true := by decide
example : instrument_53e35a4c877b_23 true (fun _ _ _ => none) = false := by decide
example : instrument_53e35a4c877b_23 true (fun _ _ _ => some false) = false := by decide
example : instrument_53e35a4c877b_23 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
