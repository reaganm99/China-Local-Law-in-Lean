import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第十七条（节选）　实施准入制度
制度或文件的指定形成与实施阶段
-/
def instrument_c16980c9bd82_17 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "准入" "制度" "实施" = some true)
theorem rule_c16980c9bd82_17 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_c16980c9bd82_17 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "准入" "制度" "实施" = some true := by
  simp [instrument_c16980c9bd82_17]
example : instrument_c16980c9bd82_17 true (fun n k _ => some (n == "准入" && k == "制度")) = true := by decide
example : instrument_c16980c9bd82_17 true (fun _ _ _ => none) = false := by decide
example : instrument_c16980c9bd82_17 true (fun _ _ _ => some false) = false := by decide
example : instrument_c16980c9bd82_17 false (fun _ _ _ => some true) = false := by decide

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第十三条（节选）　建立原材料验收制度
制度或文件的指定形成与实施阶段
-/
def instrument_801b24a25628_13 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "原材料验收" "制度" "建立" = some true)
theorem rule_801b24a25628_13 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_801b24a25628_13 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "原材料验收" "制度" "建立" = some true := by
  simp [instrument_801b24a25628_13]
example : instrument_801b24a25628_13 true (fun n k _ => some (n == "原材料验收" && k == "制度")) = true := by decide
example : instrument_801b24a25628_13 true (fun _ _ _ => none) = false := by decide
example : instrument_801b24a25628_13 true (fun _ _ _ => some false) = false := by decide
example : instrument_801b24a25628_13 false (fun _ _ _ => some true) = false := by decide

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第十五条（节选）　建立红色资源数据库
制度或文件的指定形成与实施阶段
-/
def instrument_de3c6091d0b1_15 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "红色资源" "数据库" "建立" = some true)
theorem rule_de3c6091d0b1_15 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_de3c6091d0b1_15 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "红色资源" "数据库" "建立" = some true := by
  simp [instrument_de3c6091d0b1_15]
example : instrument_de3c6091d0b1_15 true (fun n k _ => some (n == "红色资源" && k == "数据库")) = true := by decide
example : instrument_de3c6091d0b1_15 true (fun _ _ _ => none) = false := by decide
example : instrument_de3c6091d0b1_15 true (fun _ _ _ => some false) = false := by decide
example : instrument_de3c6091d0b1_15 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
