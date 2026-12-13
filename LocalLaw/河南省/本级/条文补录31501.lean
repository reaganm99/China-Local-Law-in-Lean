import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第六条（节选）　建立工作协调机制
制度或文件的指定形成与实施阶段
-/
def instrument_8de74ae6bae2_6 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "工作协调" "机制" "建立" = some true)
theorem rule_8de74ae6bae2_6 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_8de74ae6bae2_6 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "工作协调" "机制" "建立" = some true := by
  simp [instrument_8de74ae6bae2_6]
example : instrument_8de74ae6bae2_6 true (fun n k _ => some (n == "工作协调" && k == "机制")) = true := by decide
example : instrument_8de74ae6bae2_6 true (fun _ _ _ => none) = false := by decide
example : instrument_8de74ae6bae2_6 true (fun _ _ _ => some false) = false := by decide
example : instrument_8de74ae6bae2_6 false (fun _ _ _ => some true) = false := by decide

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第三十七条（节选）　实施农用地分类管理制度
制度或文件的指定形成与实施阶段
-/
def instrument_e299141fd178_37 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "农用地分类" "管理制度" "实施" = some true)
theorem rule_e299141fd178_37 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_e299141fd178_37 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "农用地分类" "管理制度" "实施" = some true := by
  simp [instrument_e299141fd178_37]
example : instrument_e299141fd178_37 true (fun n k _ => some (n == "农用地分类" && k == "管理制度")) = true := by decide
example : instrument_e299141fd178_37 true (fun _ _ _ => none) = false := by decide
example : instrument_e299141fd178_37 true (fun _ _ _ => some false) = false := by decide
example : instrument_e299141fd178_37 false (fun _ _ _ => some true) = false := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第三十条（节选）　执行安全生产规章制度
制度或文件的指定形成与实施阶段
-/
def instrument_7112b0c8b543_30 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "安全生产规章" "制度" "执行" = some true)
theorem rule_7112b0c8b543_30 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_7112b0c8b543_30 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "安全生产规章" "制度" "执行" = some true := by
  simp [instrument_7112b0c8b543_30]
example : instrument_7112b0c8b543_30 true (fun n k _ => some (n == "安全生产规章" && k == "制度")) = true := by decide
example : instrument_7112b0c8b543_30 true (fun _ _ _ => none) = false := by decide
example : instrument_7112b0c8b543_30 true (fun _ _ _ => some false) = false := by decide
example : instrument_7112b0c8b543_30 false (fun _ _ _ => some true) = false := by decide

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第十条（节选）　建立健康档案
制度或文件的指定形成与实施阶段
-/
def instrument_7cfaf9c5b680_10 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "健康" "档案" "建立" = some true)
theorem rule_7cfaf9c5b680_10 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_7cfaf9c5b680_10 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "健康" "档案" "建立" = some true := by
  simp [instrument_7cfaf9c5b680_10]
example : instrument_7cfaf9c5b680_10 true (fun n k _ => some (n == "健康" && k == "档案")) = true := by decide
example : instrument_7cfaf9c5b680_10 true (fun _ _ _ => none) = false := by decide
example : instrument_7cfaf9c5b680_10 true (fun _ _ _ => some false) = false := by decide
example : instrument_7cfaf9c5b680_10 false (fun _ _ _ => some true) = false := by decide

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第八条（节选）　建立健全社会治安快速反应机制
制度或文件的并列阶段要求
-/
def instrument_e3c15382db1c_8 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "社会治安快速反应" "机制" "建立" = some true ∧ evidence "社会治安快速反应" "机制" "健全" = some true)
theorem rule_e3c15382db1c_8 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_e3c15382db1c_8 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "社会治安快速反应" "机制" "建立" = some true ∧ evidence "社会治安快速反应" "机制" "健全" = some true := by
  simp [instrument_e3c15382db1c_8]
example : instrument_e3c15382db1c_8 true (fun n k _ => some (n == "社会治安快速反应" && k == "机制")) = true := by decide
example : instrument_e3c15382db1c_8 true (fun _ _ _ => none) = false := by decide
example : instrument_e3c15382db1c_8 true (fun _ _ _ => some false) = false := by decide
example : instrument_e3c15382db1c_8 false (fun _ _ _ => some true) = false := by decide
example : instrument_e3c15382db1c_8 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第十九条（节选）　建立统一的基层治理平台
制度或文件的指定形成与实施阶段
-/
def instrument_414b8e932f98_19 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "统一的基层治理" "平台" "建立" = some true)
theorem rule_414b8e932f98_19 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_414b8e932f98_19 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "统一的基层治理" "平台" "建立" = some true := by
  simp [instrument_414b8e932f98_19]
example : instrument_414b8e932f98_19 true (fun n k _ => some (n == "统一的基层治理" && k == "平台")) = true := by decide
example : instrument_414b8e932f98_19 true (fun _ _ _ => none) = false := by decide
example : instrument_414b8e932f98_19 true (fun _ _ _ => some false) = false := by decide
example : instrument_414b8e932f98_19 false (fun _ _ _ => some true) = false := by decide

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第四十九条（节选）　设立青年科学基金
制度或文件的指定形成与实施阶段
-/
def instrument_5f8c0b41b568_49 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "青年科学" "基金" "设立" = some true)
theorem rule_5f8c0b41b568_49 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_5f8c0b41b568_49 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "青年科学" "基金" "设立" = some true := by
  simp [instrument_5f8c0b41b568_49]
example : instrument_5f8c0b41b568_49 true (fun n k _ => some (n == "青年科学" && k == "基金")) = true := by decide
example : instrument_5f8c0b41b568_49 true (fun _ _ _ => none) = false := by decide
example : instrument_5f8c0b41b568_49 true (fun _ _ _ => some false) = false := by decide
example : instrument_5f8c0b41b568_49 false (fun _ _ _ => some true) = false := by decide

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第五十三条（节选）　建立协同联动和信息共享机制
制度或文件的指定形成与实施阶段
-/
def instrument_0ff8642d12ef_53 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "协同联动和信息共享" "机制" "建立" = some true)
theorem rule_0ff8642d12ef_53 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_0ff8642d12ef_53 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "协同联动和信息共享" "机制" "建立" = some true := by
  simp [instrument_0ff8642d12ef_53]
example : instrument_0ff8642d12ef_53 true (fun n k _ => some (n == "协同联动和信息共享" && k == "机制")) = true := by decide
example : instrument_0ff8642d12ef_53 true (fun _ _ _ => none) = false := by decide
example : instrument_0ff8642d12ef_53 true (fun _ _ _ => some false) = false := by decide
example : instrument_0ff8642d12ef_53 false (fun _ _ _ => some true) = false := by decide

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第十七条（节选）　执行刑事强制措施
制度或文件的指定形成与实施阶段
-/
def instrument_7a31d4aad759_17 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true)
theorem rule_7a31d4aad759_17 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_7a31d4aad759_17 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true := by
  simp [instrument_7a31d4aad759_17]
example : instrument_7a31d4aad759_17 true (fun n k _ => some (n == "刑事强制" && k == "措施")) = true := by decide
example : instrument_7a31d4aad759_17 true (fun _ _ _ => none) = false := by decide
example : instrument_7a31d4aad759_17 true (fun _ _ _ => some false) = false := by decide
example : instrument_7a31d4aad759_17 false (fun _ _ _ => some true) = false := by decide

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第二十九条（节选）　建立大通关协作机制
制度或文件的指定形成与实施阶段
-/
def instrument_06a9b1e47c9b_29 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "大通关协作" "机制" "建立" = some true)
theorem rule_06a9b1e47c9b_29 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_06a9b1e47c9b_29 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "大通关协作" "机制" "建立" = some true := by
  simp [instrument_06a9b1e47c9b_29]
example : instrument_06a9b1e47c9b_29 true (fun n k _ => some (n == "大通关协作" && k == "机制")) = true := by decide
example : instrument_06a9b1e47c9b_29 true (fun _ _ _ => none) = false := by decide
example : instrument_06a9b1e47c9b_29 true (fun _ _ _ => some false) = false := by decide
example : instrument_06a9b1e47c9b_29 false (fun _ _ _ => some true) = false := by decide

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第三十九条（节选）　实行双创企业奖励制度
制度或文件的指定形成与实施阶段
-/
def instrument_06a9b1e47c9b_39 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "双创企业奖励" "制度" "实行" = some true)
theorem rule_06a9b1e47c9b_39 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_06a9b1e47c9b_39 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "双创企业奖励" "制度" "实行" = some true := by
  simp [instrument_06a9b1e47c9b_39]
example : instrument_06a9b1e47c9b_39 true (fun n k _ => some (n == "双创企业奖励" && k == "制度")) = true := by decide
example : instrument_06a9b1e47c9b_39 true (fun _ _ _ => none) = false := by decide
example : instrument_06a9b1e47c9b_39 true (fun _ _ _ => some false) = false := by decide
example : instrument_06a9b1e47c9b_39 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
