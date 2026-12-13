import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第十条（节选）　执行刑事强制措施
制度或文件的指定形成与实施阶段
-/
def instrument_0038ef84349d_10 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true)
theorem rule_0038ef84349d_10 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_0038ef84349d_10 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true := by
  simp [instrument_0038ef84349d_10]
example : instrument_0038ef84349d_10 true (fun n k _ => some (n == "刑事强制" && k == "措施")) = true := by decide
example : instrument_0038ef84349d_10 true (fun _ _ _ => none) = false := by decide
example : instrument_0038ef84349d_10 true (fun _ _ _ => some false) = false := by decide
example : instrument_0038ef84349d_10 false (fun _ _ _ => some true) = false := by decide

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第三十一条（节选）　执行公路养护相关法律法规和技术标准
制度或文件的指定形成与实施阶段
-/
def instrument_85b302223cfa_31 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "公路养护相关法律法规和技术" "标准" "执行" = some true)
theorem rule_85b302223cfa_31 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_85b302223cfa_31 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "公路养护相关法律法规和技术" "标准" "执行" = some true := by
  simp [instrument_85b302223cfa_31]
example : instrument_85b302223cfa_31 true (fun n k _ => some (n == "公路养护相关法律法规和技术" && k == "标准")) = true := by decide
example : instrument_85b302223cfa_31 true (fun _ _ _ => none) = false := by decide
example : instrument_85b302223cfa_31 true (fun _ _ _ => some false) = false := by decide
example : instrument_85b302223cfa_31 false (fun _ _ _ => some true) = false := by decide

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第二十五条（节选）　制定突发事件应急预案
制度或文件的指定形成与实施阶段
-/
def instrument_977271dc10d2_25 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "突发事件应急" "预案" "制定" = some true)
theorem rule_977271dc10d2_25 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_977271dc10d2_25 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "突发事件应急" "预案" "制定" = some true := by
  simp [instrument_977271dc10d2_25]
example : instrument_977271dc10d2_25 true (fun n k _ => some (n == "突发事件应急" && k == "预案")) = true := by decide
example : instrument_977271dc10d2_25 true (fun _ _ _ => none) = false := by decide
example : instrument_977271dc10d2_25 true (fun _ _ _ => some false) = false := by decide
example : instrument_977271dc10d2_25 false (fun _ _ _ => some true) = false := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第六条（节选）　制定应急预案
制度或文件的指定形成与实施阶段
-/
def instrument_633c78c6f876_6 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "应急" "预案" "制定" = some true)
theorem rule_633c78c6f876_6 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_633c78c6f876_6 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "应急" "预案" "制定" = some true := by
  simp [instrument_633c78c6f876_6]
example : instrument_633c78c6f876_6 true (fun n k _ => some (n == "应急" && k == "预案")) = true := by decide
example : instrument_633c78c6f876_6 true (fun _ _ _ => none) = false := by decide
example : instrument_633c78c6f876_6 true (fun _ _ _ => some false) = false := by decide
example : instrument_633c78c6f876_6 false (fun _ _ _ => some true) = false := by decide

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第九条（节选）　建立红十字应急救援体系
制度或文件的指定形成与实施阶段
-/
def instrument_1fd4b000f950_9 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "红十字应急救援" "体系" "建立" = some true)
theorem rule_1fd4b000f950_9 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_1fd4b000f950_9 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "红十字应急救援" "体系" "建立" = some true := by
  simp [instrument_1fd4b000f950_9]
example : instrument_1fd4b000f950_9 true (fun n k _ => some (n == "红十字应急救援" && k == "体系")) = true := by decide
example : instrument_1fd4b000f950_9 true (fun _ _ _ => none) = false := by decide
example : instrument_1fd4b000f950_9 true (fun _ _ _ => some false) = false := by decide
example : instrument_1fd4b000f950_9 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
