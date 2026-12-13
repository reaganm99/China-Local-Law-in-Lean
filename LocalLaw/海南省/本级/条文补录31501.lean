import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第四十二条（节选）　健全南繁再保险机制
制度或文件的指定形成与实施阶段
-/
def instrument_d9e6a14006ed_42 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "南繁再保险" "机制" "健全" = some true)
theorem rule_d9e6a14006ed_42 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_d9e6a14006ed_42 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "南繁再保险" "机制" "健全" = some true := by
  simp [instrument_d9e6a14006ed_42]
example : instrument_d9e6a14006ed_42 true (fun n k _ => some (n == "南繁再保险" && k == "机制")) = true := by decide
example : instrument_d9e6a14006ed_42 true (fun _ _ _ => none) = false := by decide
example : instrument_d9e6a14006ed_42 true (fun _ _ _ => some false) = false := by decide
example : instrument_d9e6a14006ed_42 false (fun _ _ _ => some true) = false := by decide

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第三十六条（节选）　建立船舶污染事故应急决策指挥支持平台
制度或文件的指定形成与实施阶段
-/
def instrument_3ea86ae5dc84_36 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "船舶污染事故应急决策指挥支持" "平台" "建立" = some true)
theorem rule_3ea86ae5dc84_36 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_3ea86ae5dc84_36 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "船舶污染事故应急决策指挥支持" "平台" "建立" = some true := by
  simp [instrument_3ea86ae5dc84_36]
example : instrument_3ea86ae5dc84_36 true (fun n k _ => some (n == "船舶污染事故应急决策指挥支持" && k == "平台")) = true := by decide
example : instrument_3ea86ae5dc84_36 true (fun _ _ _ => none) = false := by decide
example : instrument_3ea86ae5dc84_36 true (fun _ _ _ => some false) = false := by decide
example : instrument_3ea86ae5dc84_36 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
