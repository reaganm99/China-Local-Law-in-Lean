import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第三十四条（节选）　建立一体化发展体制机制
制度或文件的指定形成与实施阶段
-/
def instrument_2448ebc1a6ee_34 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "一体化发展体制" "机制" "建立" = some true)
theorem rule_2448ebc1a6ee_34 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_2448ebc1a6ee_34 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "一体化发展体制" "机制" "建立" = some true := by
  simp [instrument_2448ebc1a6ee_34]
example : instrument_2448ebc1a6ee_34 true (fun n k _ => some (n == "一体化发展体制" && k == "机制")) = true := by decide
example : instrument_2448ebc1a6ee_34 true (fun _ _ _ => none) = false := by decide
example : instrument_2448ebc1a6ee_34 true (fun _ _ _ => some false) = false := by decide
example : instrument_2448ebc1a6ee_34 false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第十二条（节选）　执行刑事强制措施
制度或文件的指定形成与实施阶段
-/
def instrument_0725ff15442c_12 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true)
theorem rule_0725ff15442c_12 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_0725ff15442c_12 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true := by
  simp [instrument_0725ff15442c_12]
example : instrument_0725ff15442c_12 true (fun n k _ => some (n == "刑事强制" && k == "措施")) = true := by decide
example : instrument_0725ff15442c_12 true (fun _ _ _ => none) = false := by decide
example : instrument_0725ff15442c_12 true (fun _ _ _ => some false) = false := by decide
example : instrument_0725ff15442c_12 false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第二十四条（节选）　建立特种行业违法行为警示记录系统
制度或文件的指定形成与实施阶段
-/
def instrument_a57812cb04a6_24 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "特种行业违法行为警示记录" "系统" "建立" = some true)
theorem rule_a57812cb04a6_24 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_a57812cb04a6_24 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "特种行业违法行为警示记录" "系统" "建立" = some true := by
  simp [instrument_a57812cb04a6_24]
example : instrument_a57812cb04a6_24 true (fun n k _ => some (n == "特种行业违法行为警示记录" && k == "系统")) = true := by decide
example : instrument_a57812cb04a6_24 true (fun _ _ _ => none) = false := by decide
example : instrument_a57812cb04a6_24 true (fun _ _ _ => some false) = false := by decide
example : instrument_a57812cb04a6_24 false (fun _ _ _ => some true) = false := by decide

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第十六条（节选）　编制各专项规划
制度或文件的指定形成与实施阶段
-/
def instrument_ad85c9b891b0_16 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "各专项" "规划" "编制" = some true)
theorem rule_ad85c9b891b0_16 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_ad85c9b891b0_16 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "各专项" "规划" "编制" = some true := by
  simp [instrument_ad85c9b891b0_16]
example : instrument_ad85c9b891b0_16 true (fun n k _ => some (n == "各专项" && k == "规划")) = true := by decide
example : instrument_ad85c9b891b0_16 true (fun _ _ _ => none) = false := by decide
example : instrument_ad85c9b891b0_16 true (fun _ _ _ => some false) = false := by decide
example : instrument_ad85c9b891b0_16 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
