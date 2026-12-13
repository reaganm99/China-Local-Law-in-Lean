import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第六条（节选）　建立督察工作制度
制度或文件的指定形成与实施阶段
-/
def instrument_22c157c3bc7f_6 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "督察工作" "制度" "建立" = some true)
theorem rule_22c157c3bc7f_6 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_22c157c3bc7f_6 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "督察工作" "制度" "建立" = some true := by
  simp [instrument_22c157c3bc7f_6]
example : instrument_22c157c3bc7f_6 true (fun n k _ => some (n == "督察工作" && k == "制度")) = true := by decide
example : instrument_22c157c3bc7f_6 true (fun _ _ _ => none) = false := by decide
example : instrument_22c157c3bc7f_6 true (fun _ _ _ => some false) = false := by decide
example : instrument_22c157c3bc7f_6 false (fun _ _ _ => some true) = false := by decide

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第三十二条（节选）　建立科技伦理审查协作机制
制度或文件的指定形成与实施阶段
-/
def instrument_872ae7fb70a9_32 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "科技伦理审查协作" "机制" "建立" = some true)
theorem rule_872ae7fb70a9_32 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_872ae7fb70a9_32 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "科技伦理审查协作" "机制" "建立" = some true := by
  simp [instrument_872ae7fb70a9_32]
example : instrument_872ae7fb70a9_32 true (fun n k _ => some (n == "科技伦理审查协作" && k == "机制")) = true := by decide
example : instrument_872ae7fb70a9_32 true (fun _ _ _ => none) = false := by decide
example : instrument_872ae7fb70a9_32 true (fun _ _ _ => some false) = false := by decide
example : instrument_872ae7fb70a9_32 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
