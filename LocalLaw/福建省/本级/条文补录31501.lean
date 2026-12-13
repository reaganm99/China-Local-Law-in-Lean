import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第四十条（节选）　建立闽台通关合作机制
制度或文件的指定形成与实施阶段
-/
def instrument_8238a70eabf2_40 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "闽台通关合作" "机制" "建立" = some true)
theorem rule_8238a70eabf2_40 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_8238a70eabf2_40 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "闽台通关合作" "机制" "建立" = some true := by
  simp [instrument_8238a70eabf2_40]
example : instrument_8238a70eabf2_40 true (fun n k _ => some (n == "闽台通关合作" && k == "机制")) = true := by decide
example : instrument_8238a70eabf2_40 true (fun _ _ _ => none) = false := by decide
example : instrument_8238a70eabf2_40 true (fun _ _ _ => some false) = false := by decide
example : instrument_8238a70eabf2_40 false (fun _ _ _ => some true) = false := by decide

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第五十三条（节选）　建立风险防控和预警体系
制度或文件的指定形成与实施阶段
-/
def instrument_8238a70eabf2_53 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "风险防控和预警" "体系" "建立" = some true)
theorem rule_8238a70eabf2_53 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_8238a70eabf2_53 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "风险防控和预警" "体系" "建立" = some true := by
  simp [instrument_8238a70eabf2_53]
example : instrument_8238a70eabf2_53 true (fun n k _ => some (n == "风险防控和预警" && k == "体系")) = true := by decide
example : instrument_8238a70eabf2_53 true (fun _ _ _ => none) = false := by decide
example : instrument_8238a70eabf2_53 true (fun _ _ _ => some false) = false := by decide
example : instrument_8238a70eabf2_53 false (fun _ _ _ => some true) = false := by decide

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第十三条（节选）　推行行政权力清单
制度或文件的指定形成与实施阶段
-/
def instrument_f566009be44a_13 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "行政权力" "清单" "推行" = some true)
theorem rule_f566009be44a_13 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_f566009be44a_13 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "行政权力" "清单" "推行" = some true := by
  simp [instrument_f566009be44a_13]
example : instrument_f566009be44a_13 true (fun n k _ => some (n == "行政权力" && k == "清单")) = true := by decide
example : instrument_f566009be44a_13 true (fun _ _ _ => none) = false := by decide
example : instrument_f566009be44a_13 true (fun _ _ _ => some false) = false := by decide
example : instrument_f566009be44a_13 false (fun _ _ _ => some true) = false := by decide

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第二十二条（节选）　设立合作研发平台
制度或文件的指定形成与实施阶段
-/
def instrument_f566009be44a_22 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "合作研发" "平台" "设立" = some true)
theorem rule_f566009be44a_22 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_f566009be44a_22 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "合作研发" "平台" "设立" = some true := by
  simp [instrument_f566009be44a_22]
example : instrument_f566009be44a_22 true (fun n k _ => some (n == "合作研发" && k == "平台")) = true := by decide
example : instrument_f566009be44a_22 true (fun _ _ _ => none) = false := by decide
example : instrument_f566009be44a_22 true (fun _ _ _ => some false) = false := by decide
example : instrument_f566009be44a_22 false (fun _ _ _ => some true) = false := by decide

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第四十四条（节选）　实行更加开放与便利的出入境管理措施
制度或文件的指定形成与实施阶段
-/
def instrument_f566009be44a_44 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "更加开放与便利的出入境管理" "措施" "实行" = some true)
theorem rule_f566009be44a_44 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_f566009be44a_44 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "更加开放与便利的出入境管理" "措施" "实行" = some true := by
  simp [instrument_f566009be44a_44]
example : instrument_f566009be44a_44 true (fun n k _ => some (n == "更加开放与便利的出入境管理" && k == "措施")) = true := by decide
example : instrument_f566009be44a_44 true (fun _ _ _ => none) = false := by decide
example : instrument_f566009be44a_44 true (fun _ _ _ => some false) = false := by decide
example : instrument_f566009be44a_44 false (fun _ _ _ => some true) = false := by decide

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文节选
第六条（节选）　执行国家认证制度
制度或文件的指定形成与实施阶段
-/
def instrument_adacbab48a8b_6 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "国家认证" "制度" "执行" = some true)
theorem rule_adacbab48a8b_6 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_adacbab48a8b_6 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "国家认证" "制度" "执行" = some true := by
  simp [instrument_adacbab48a8b_6]
example : instrument_adacbab48a8b_6 true (fun n k _ => some (n == "国家认证" && k == "制度")) = true := by decide
example : instrument_adacbab48a8b_6 true (fun _ _ _ => none) = false := by decide
example : instrument_adacbab48a8b_6 true (fun _ _ _ => some false) = false := by decide
example : instrument_adacbab48a8b_6 false (fun _ _ _ => some true) = false := by decide

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第二十七条（节选）　建立健全联防联控机制
制度或文件的并列阶段要求
-/
def instrument_3111ea86d4ef_27 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "联防联控" "机制" "建立" = some true ∧ evidence "联防联控" "机制" "健全" = some true)
theorem rule_3111ea86d4ef_27 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_3111ea86d4ef_27 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "联防联控" "机制" "建立" = some true ∧ evidence "联防联控" "机制" "健全" = some true := by
  simp [instrument_3111ea86d4ef_27]
example : instrument_3111ea86d4ef_27 true (fun n k _ => some (n == "联防联控" && k == "机制")) = true := by decide
example : instrument_3111ea86d4ef_27 true (fun _ _ _ => none) = false := by decide
example : instrument_3111ea86d4ef_27 true (fun _ _ _ => some false) = false := by decide
example : instrument_3111ea86d4ef_27 false (fun _ _ _ => some true) = false := by decide
example : instrument_3111ea86d4ef_27 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第十七条（节选）　执行治安管理制度
制度或文件的指定形成与实施阶段
-/
def instrument_2a297d8fe7c6_17 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "治安" "管理制度" "执行" = some true)
theorem rule_2a297d8fe7c6_17 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_2a297d8fe7c6_17 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "治安" "管理制度" "执行" = some true := by
  simp [instrument_2a297d8fe7c6_17]
example : instrument_2a297d8fe7c6_17 true (fun n k _ => some (n == "治安" && k == "管理制度")) = true := by decide
example : instrument_2a297d8fe7c6_17 true (fun _ _ _ => none) = false := by decide
example : instrument_2a297d8fe7c6_17 true (fun _ _ _ => some false) = false := by decide
example : instrument_2a297d8fe7c6_17 false (fun _ _ _ => some true) = false := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第十条（节选）　实行消防安全责任制
制度或文件的指定形成与实施阶段
-/
def instrument_ef8e53219b83_10 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "消防安全" "责任制" "实行" = some true)
theorem rule_ef8e53219b83_10 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_ef8e53219b83_10 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "消防安全" "责任制" "实行" = some true := by
  simp [instrument_ef8e53219b83_10]
example : instrument_ef8e53219b83_10 true (fun n k _ => some (n == "消防安全" && k == "责任制")) = true := by decide
example : instrument_ef8e53219b83_10 true (fun _ _ _ => none) = false := by decide
example : instrument_ef8e53219b83_10 true (fun _ _ _ => some false) = false := by decide
example : instrument_ef8e53219b83_10 false (fun _ _ _ => some true) = false := by decide

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第十四条（节选）　建立商业秘密管理制度
制度或文件的指定形成与实施阶段
-/
def instrument_1a181ee11d8c_14 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "商业秘密" "管理制度" "建立" = some true)
theorem rule_1a181ee11d8c_14 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_1a181ee11d8c_14 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "商业秘密" "管理制度" "建立" = some true := by
  simp [instrument_1a181ee11d8c_14]
example : instrument_1a181ee11d8c_14 true (fun n k _ => some (n == "商业秘密" && k == "管理制度")) = true := by decide
example : instrument_1a181ee11d8c_14 true (fun _ _ _ => none) = false := by decide
example : instrument_1a181ee11d8c_14 true (fun _ _ _ => some false) = false := by decide
example : instrument_1a181ee11d8c_14 false (fun _ _ _ => some true) = false := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第二十三条（节选）　建立内部巡查制度
制度或文件的指定形成与实施阶段
-/
def instrument_573f0acfc483_23 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "内部巡查" "制度" "建立" = some true)
theorem rule_573f0acfc483_23 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_573f0acfc483_23 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "内部巡查" "制度" "建立" = some true := by
  simp [instrument_573f0acfc483_23]
example : instrument_573f0acfc483_23 true (fun n k _ => some (n == "内部巡查" && k == "制度")) = true := by decide
example : instrument_573f0acfc483_23 true (fun _ _ _ => none) = false := by decide
example : instrument_573f0acfc483_23 true (fun _ _ _ => some false) = false := by decide
example : instrument_573f0acfc483_23 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
