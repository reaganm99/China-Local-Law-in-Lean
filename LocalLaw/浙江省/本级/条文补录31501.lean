import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第四十条（节选）　建立航运物流合作机制
制度或文件的指定形成与实施阶段
-/
def instrument_908c937e56f6_40 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "航运物流合作" "机制" "建立" = some true)
theorem rule_908c937e56f6_40 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_908c937e56f6_40 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "航运物流合作" "机制" "建立" = some true := by
  simp [instrument_908c937e56f6_40]
example : instrument_908c937e56f6_40 true (fun n k _ => some (n == "航运物流合作" && k == "机制")) = true := by decide
example : instrument_908c937e56f6_40 true (fun _ _ _ => none) = false := by decide
example : instrument_908c937e56f6_40 true (fun _ _ _ => some false) = false := by decide
example : instrument_908c937e56f6_40 false (fun _ _ _ => some true) = false := by decide

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第三条（节选）　建立健全公平开放的市场规则
制度或文件的并列阶段要求
-/
def instrument_f257573178d3_3 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "公平开放的市场" "规则" "建立" = some true ∧ evidence "公平开放的市场" "规则" "健全" = some true)
theorem rule_f257573178d3_3 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_f257573178d3_3 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "公平开放的市场" "规则" "建立" = some true ∧ evidence "公平开放的市场" "规则" "健全" = some true := by
  simp [instrument_f257573178d3_3]
example : instrument_f257573178d3_3 true (fun n k _ => some (n == "公平开放的市场" && k == "规则")) = true := by decide
example : instrument_f257573178d3_3 true (fun _ _ _ => none) = false := by decide
example : instrument_f257573178d3_3 true (fun _ _ _ => some false) = false := by decide
example : instrument_f257573178d3_3 false (fun _ _ _ => some true) = false := by decide
example : instrument_f257573178d3_3 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第三条（节选）　完善主要由市场决定价格的机制
制度或文件的指定形成与实施阶段
-/
def instrument_f86e7cb33047_3 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "主要由市场决定价格的" "机制" "完善" = some true)
theorem rule_f86e7cb33047_3 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_f86e7cb33047_3 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "主要由市场决定价格的" "机制" "完善" = some true := by
  simp [instrument_f86e7cb33047_3]
example : instrument_f86e7cb33047_3 true (fun n k _ => some (n == "主要由市场决定价格的" && k == "机制")) = true := by decide
example : instrument_f86e7cb33047_3 true (fun _ _ _ => none) = false := by decide
example : instrument_f86e7cb33047_3 true (fun _ _ _ => some false) = false := by decide
example : instrument_f86e7cb33047_3 false (fun _ _ _ => some true) = false := by decide

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第二十二条（节选）　执行刑事强制措施
制度或文件的指定形成与实施阶段
-/
def instrument_27ae4f0e088d_22 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true)
theorem rule_27ae4f0e088d_22 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_27ae4f0e088d_22 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true := by
  simp [instrument_27ae4f0e088d_22]
example : instrument_27ae4f0e088d_22 true (fun n k _ => some (n == "刑事强制" && k == "措施")) = true := by decide
example : instrument_27ae4f0e088d_22 true (fun _ _ _ => none) = false := by decide
example : instrument_27ae4f0e088d_22 true (fun _ _ _ => some false) = false := by decide
example : instrument_27ae4f0e088d_22 false (fun _ _ _ => some true) = false := by decide

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第三十六条（节选）　建立健全安全防范管理制度
制度或文件的并列阶段要求
-/
def instrument_0c1cdcfae74b_36 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "安全防范" "管理制度" "建立" = some true ∧ evidence "安全防范" "管理制度" "健全" = some true)
theorem rule_0c1cdcfae74b_36 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_0c1cdcfae74b_36 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "安全防范" "管理制度" "建立" = some true ∧ evidence "安全防范" "管理制度" "健全" = some true := by
  simp [instrument_0c1cdcfae74b_36]
example : instrument_0c1cdcfae74b_36 true (fun n k _ => some (n == "安全防范" && k == "管理制度")) = true := by decide
example : instrument_0c1cdcfae74b_36 true (fun _ _ _ => none) = false := by decide
example : instrument_0c1cdcfae74b_36 true (fun _ _ _ => some false) = false := by decide
example : instrument_0c1cdcfae74b_36 false (fun _ _ _ => some true) = false := by decide
example : instrument_0c1cdcfae74b_36 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第八条（节选）　建立健全本行业禁毒规范
制度或文件的并列阶段要求
-/
def instrument_45cded9256a2_8 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "本行业禁毒" "规范" "建立" = some true ∧ evidence "本行业禁毒" "规范" "健全" = some true)
theorem rule_45cded9256a2_8 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_45cded9256a2_8 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "本行业禁毒" "规范" "建立" = some true ∧ evidence "本行业禁毒" "规范" "健全" = some true := by
  simp [instrument_45cded9256a2_8]
example : instrument_45cded9256a2_8 true (fun n k _ => some (n == "本行业禁毒" && k == "规范")) = true := by decide
example : instrument_45cded9256a2_8 true (fun _ _ _ => none) = false := by decide
example : instrument_45cded9256a2_8 true (fun _ _ _ => some false) = false := by decide
example : instrument_45cded9256a2_8 false (fun _ _ _ => some true) = false := by decide
example : instrument_45cded9256a2_8 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第七条（节选）　建立院前医疗急救协同机制
制度或文件的指定形成与实施阶段
-/
def instrument_eadb481e1c82_7 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "院前医疗急救协同" "机制" "建立" = some true)
theorem rule_eadb481e1c82_7 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_eadb481e1c82_7 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "院前医疗急救协同" "机制" "建立" = some true := by
  simp [instrument_eadb481e1c82_7]
example : instrument_eadb481e1c82_7 true (fun n k _ => some (n == "院前医疗急救协同" && k == "机制")) = true := by decide
example : instrument_eadb481e1c82_7 true (fun _ _ _ => none) = false := by decide
example : instrument_eadb481e1c82_7 true (fun _ _ _ => some false) = false := by decide
example : instrument_eadb481e1c82_7 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
