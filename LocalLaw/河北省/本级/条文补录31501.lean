import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第四条（节选）　完善农村集体产权制度
制度或文件的指定形成与实施阶段
-/
def instrument_8d090338a9f8_4 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "农村集体产权" "制度" "完善" = some true)
theorem rule_8d090338a9f8_4 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_8d090338a9f8_4 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "农村集体产权" "制度" "完善" = some true := by
  simp [instrument_8d090338a9f8_4]
example : instrument_8d090338a9f8_4 true (fun n k _ => some (n == "农村集体产权" && k == "制度")) = true := by decide
example : instrument_8d090338a9f8_4 true (fun _ _ _ => none) = false := by decide
example : instrument_8d090338a9f8_4 true (fun _ _ _ => some false) = false := by decide
example : instrument_8d090338a9f8_4 false (fun _ _ _ => some true) = false := by decide

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第二条（节选）　完善人民代表大会制度
制度或文件的指定形成与实施阶段
-/
def instrument_f3694bfb8133_2 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "人民代表大会" "制度" "完善" = some true)
theorem rule_f3694bfb8133_2 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_f3694bfb8133_2 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "人民代表大会" "制度" "完善" = some true := by
  simp [instrument_f3694bfb8133_2]
example : instrument_f3694bfb8133_2 true (fun n k _ => some (n == "人民代表大会" && k == "制度")) = true := by decide
example : instrument_f3694bfb8133_2 true (fun _ _ _ => none) = false := by decide
example : instrument_f3694bfb8133_2 true (fun _ _ _ => some false) = false := by decide
example : instrument_f3694bfb8133_2 false (fun _ _ _ => some true) = false := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第八条（节选）　建立健全区域联防联控机制
制度或文件的并列阶段要求
-/
def instrument_91cccdceef71_8 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "区域联防联控" "机制" "建立" = some true ∧ evidence "区域联防联控" "机制" "健全" = some true)
theorem rule_91cccdceef71_8 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_91cccdceef71_8 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "区域联防联控" "机制" "建立" = some true ∧ evidence "区域联防联控" "机制" "健全" = some true := by
  simp [instrument_91cccdceef71_8]
example : instrument_91cccdceef71_8 true (fun n k _ => some (n == "区域联防联控" && k == "机制")) = true := by decide
example : instrument_91cccdceef71_8 true (fun _ _ _ => none) = false := by decide
example : instrument_91cccdceef71_8 true (fun _ _ _ => some false) = false := by decide
example : instrument_91cccdceef71_8 false (fun _ _ _ => some true) = false := by decide
example : instrument_91cccdceef71_8 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第六十五条（节选）　设立省级土壤污染防治基金
制度或文件的指定形成与实施阶段
-/
def instrument_81c1a6dd6b79_65 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "省级土壤污染防治" "基金" "设立" = some true)
theorem rule_81c1a6dd6b79_65 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_81c1a6dd6b79_65 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "省级土壤污染防治" "基金" "设立" = some true := by
  simp [instrument_81c1a6dd6b79_65]
example : instrument_81c1a6dd6b79_65 true (fun n k _ => some (n == "省级土壤污染防治" && k == "基金")) = true := by decide
example : instrument_81c1a6dd6b79_65 true (fun _ _ _ => none) = false := by decide
example : instrument_81c1a6dd6b79_65 true (fun _ _ _ => some false) = false := by decide
example : instrument_81c1a6dd6b79_65 false (fun _ _ _ => some true) = false := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第四十条（节选）　建立健全安全生产管理信息系统
制度或文件的并列阶段要求
-/
def instrument_16c5d607e5bb_40 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "安全生产管理信息" "系统" "建立" = some true ∧ evidence "安全生产管理信息" "系统" "健全" = some true)
theorem rule_16c5d607e5bb_40 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_16c5d607e5bb_40 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "安全生产管理信息" "系统" "建立" = some true ∧ evidence "安全生产管理信息" "系统" "健全" = some true := by
  simp [instrument_16c5d607e5bb_40]
example : instrument_16c5d607e5bb_40 true (fun n k _ => some (n == "安全生产管理信息" && k == "系统")) = true := by decide
example : instrument_16c5d607e5bb_40 true (fun _ _ _ => none) = false := by decide
example : instrument_16c5d607e5bb_40 true (fun _ _ _ => some false) = false := by decide
example : instrument_16c5d607e5bb_40 false (fun _ _ _ => some true) = false := by decide
example : instrument_16c5d607e5bb_40 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第二十条（节选）　制定脱贫计划
制度或文件的指定形成与实施阶段
-/
def instrument_3a2385d78f22_20 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "脱贫" "计划" "制定" = some true)
theorem rule_3a2385d78f22_20 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_3a2385d78f22_20 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "脱贫" "计划" "制定" = some true := by
  simp [instrument_3a2385d78f22_20]
example : instrument_3a2385d78f22_20 true (fun n k _ => some (n == "脱贫" && k == "计划")) = true := by decide
example : instrument_3a2385d78f22_20 true (fun _ _ _ => none) = false := by decide
example : instrument_3a2385d78f22_20 true (fun _ _ _ => some false) = false := by decide
example : instrument_3a2385d78f22_20 false (fun _ _ _ => some true) = false := by decide

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第十六条（节选）　制定气象灾害应急预案
制度或文件的指定形成与实施阶段
-/
def instrument_4f4e48859405_16 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "气象灾害应急" "预案" "制定" = some true)
theorem rule_4f4e48859405_16 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_4f4e48859405_16 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "气象灾害应急" "预案" "制定" = some true := by
  simp [instrument_4f4e48859405_16]
example : instrument_4f4e48859405_16 true (fun n k _ => some (n == "气象灾害应急" && k == "预案")) = true := by decide
example : instrument_4f4e48859405_16 true (fun _ _ _ => none) = false := by decide
example : instrument_4f4e48859405_16 true (fun _ _ _ => some false) = false := by decide
example : instrument_4f4e48859405_16 false (fun _ _ _ => some true) = false := by decide

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第五条（节选）　制定全省法治宣传教育规划
制度或文件的指定形成与实施阶段
-/
def instrument_413d8c4abd9b_5 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "全省法治宣传教育" "规划" "制定" = some true)
theorem rule_413d8c4abd9b_5 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_413d8c4abd9b_5 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "全省法治宣传教育" "规划" "制定" = some true := by
  simp [instrument_413d8c4abd9b_5]
example : instrument_413d8c4abd9b_5 true (fun n k _ => some (n == "全省法治宣传教育" && k == "规划")) = true := by decide
example : instrument_413d8c4abd9b_5 true (fun _ _ _ => none) = false := by decide
example : instrument_413d8c4abd9b_5 true (fun _ _ _ => some false) = false := by decide
example : instrument_413d8c4abd9b_5 false (fun _ _ _ => some true) = false := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第四十六条（节选）　制定帮教和戒毒计划
制度或文件的指定形成与实施阶段
-/
def instrument_4797477adf6c_46 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "帮教和戒毒" "计划" "制定" = some true)
theorem rule_4797477adf6c_46 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_4797477adf6c_46 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "帮教和戒毒" "计划" "制定" = some true := by
  simp [instrument_4797477adf6c_46]
example : instrument_4797477adf6c_46 true (fun n k _ => some (n == "帮教和戒毒" && k == "计划")) = true := by decide
example : instrument_4797477adf6c_46 true (fun _ _ _ => none) = false := by decide
example : instrument_4797477adf6c_46 true (fun _ _ _ => some false) = false := by decide
example : instrument_4797477adf6c_46 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
