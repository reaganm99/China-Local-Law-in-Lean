import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第二条（节选）　本省行政区域内专利的促进、保护及其相关活动，适用本条例。
地域与主事项核对
-/
def check_7c9c807c1a6a_2 : Rule := ⟨"本省行政区域内", "专利的促进、保护及其相关活动", none⟩
theorem rule_7c9c807c1a6a_2 (e : Evidence) :
    matched (review check_7c9c807c1a6a_2 e) ↔ (e check_7c9c807c1a6a_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7c9c807c1a6a_2).excluded = .no ∧
      ((e check_7c9c807c1a6a_2).primary "专利的促进、保护及其相关活动" = .yes ∨ extensionFact check_7c9c807c1a6a_2 (e check_7c9c807c1a6a_2) = .yes) :=
  review_iff check_7c9c807c1a6a_2 e
example : tests check_7c9c807c1a6a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第二条（节选）　本省行政区域内中小微企业发展促进活动适用本条例。
地域与主事项核对
-/
def check_5c94361fb9ef_2 : Rule := ⟨"本省行政区域内", "中小微企业发展促进活动", none⟩
theorem rule_5c94361fb9ef_2 (e : Evidence) :
    matched (review check_5c94361fb9ef_2 e) ↔ (e check_5c94361fb9ef_2).withinArea "本省行政区域内" = .yes ∧
      (e check_5c94361fb9ef_2).excluded = .no ∧
      ((e check_5c94361fb9ef_2).primary "中小微企业发展促进活动" = .yes ∨ extensionFact check_5c94361fb9ef_2 (e check_5c94361fb9ef_2) = .yes) :=
  review_iff check_5c94361fb9ef_2 e
example : tests check_5c94361fb9ef_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第二条（节选）　本条例适用于本省行政区域内的乡村振兴促进工作。
地域与主事项核对
-/
def check_5f8b6588fa94_2 : Rule := ⟨"本省行政区域内", "的乡村振兴促进工作", none⟩
theorem rule_5f8b6588fa94_2 (e : Evidence) :
    matched (review check_5f8b6588fa94_2 e) ↔ (e check_5f8b6588fa94_2).withinArea "本省行政区域内" = .yes ∧
      (e check_5f8b6588fa94_2).excluded = .no ∧
      ((e check_5f8b6588fa94_2).primary "的乡村振兴促进工作" = .yes ∨ extensionFact check_5f8b6588fa94_2 (e check_5f8b6588fa94_2) = .yes) :=
  review_iff check_5f8b6588fa94_2 e
example : tests check_5f8b6588fa94_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第二条（节选）　本省行政区域内事业单位改革发展工作适用本条例。
地域与主事项核对
-/
def check_c5bf98457382_2 : Rule := ⟨"本省行政区域内", "事业单位改革发展工作", none⟩
theorem rule_c5bf98457382_2 (e : Evidence) :
    matched (review check_c5bf98457382_2 e) ↔ (e check_c5bf98457382_2).withinArea "本省行政区域内" = .yes ∧
      (e check_c5bf98457382_2).excluded = .no ∧
      ((e check_c5bf98457382_2).primary "事业单位改革发展工作" = .yes ∨ extensionFact check_c5bf98457382_2 (e check_c5bf98457382_2) = .yes) :=
  review_iff check_c5bf98457382_2 e
example : tests check_c5bf98457382_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第二条（节选）　本省行政区域内的供用电及其相关监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_257d9f1ff3e6_2 : Rule := ⟨"本省行政区域内", "的供用电", (some "及其相关监督管理活动")⟩
theorem rule_257d9f1ff3e6_2 (e : Evidence) :
    matched (review check_257d9f1ff3e6_2 e) ↔ (e check_257d9f1ff3e6_2).withinArea "本省行政区域内" = .yes ∧
      (e check_257d9f1ff3e6_2).excluded = .no ∧
      ((e check_257d9f1ff3e6_2).primary "的供用电" = .yes ∨ extensionFact check_257d9f1ff3e6_2 (e check_257d9f1ff3e6_2) = .yes) :=
  review_iff check_257d9f1ff3e6_2 e
example : tests check_257d9f1ff3e6_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第二条（节选）　在本省行政区域内的科技成果转化及其相关活动,适用本条例。
地域与主事项核对
-/
def check_42ea0b1b1720_2 : Rule := ⟨"本省行政区域内", "的科技成果转化及其相关活动,", none⟩
theorem rule_42ea0b1b1720_2 (e : Evidence) :
    matched (review check_42ea0b1b1720_2 e) ↔ (e check_42ea0b1b1720_2).withinArea "本省行政区域内" = .yes ∧
      (e check_42ea0b1b1720_2).excluded = .no ∧
      ((e check_42ea0b1b1720_2).primary "的科技成果转化及其相关活动," = .yes ∨ extensionFact check_42ea0b1b1720_2 (e check_42ea0b1b1720_2) = .yes) :=
  review_iff check_42ea0b1b1720_2 e
example : tests check_42ea0b1b1720_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第二条（节选）　本省行政区域内公共文化设施建设与管理、公共文化服务提供、群众文化活动组织、公共文化品牌培育等公共文化服务的保障和促进活动适用本条例。
地域与主事项核对
-/
def check_b66457cdcfc8_2 : Rule := ⟨"本省行政区域内", "公共文化设施建设与管理、公共文化服务提供、群众文化活动组织、公共文化品牌培育等公共文化服务的保障和促进活动", none⟩
theorem rule_b66457cdcfc8_2 (e : Evidence) :
    matched (review check_b66457cdcfc8_2 e) ↔ (e check_b66457cdcfc8_2).withinArea "本省行政区域内" = .yes ∧
      (e check_b66457cdcfc8_2).excluded = .no ∧
      ((e check_b66457cdcfc8_2).primary "公共文化设施建设与管理、公共文化服务提供、群众文化活动组织、公共文化品牌培育等公共文化服务的保障和促进活动" = .yes ∨ extensionFact check_b66457cdcfc8_2 (e check_b66457cdcfc8_2) = .yes) :=
  review_iff check_b66457cdcfc8_2 e
example : tests check_b66457cdcfc8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第二条（节选）　本省行政区域内农村公路的规划、建设、养护、使用和管理适用本条例。
地域和管理活动扩展核对
-/
def check_9104310cc12f_2 : Rule := ⟨"本省行政区域内", "农村公路的规划、建设、养护、使用", (some "和管理")⟩
theorem rule_9104310cc12f_2 (e : Evidence) :
    matched (review check_9104310cc12f_2 e) ↔ (e check_9104310cc12f_2).withinArea "本省行政区域内" = .yes ∧
      (e check_9104310cc12f_2).excluded = .no ∧
      ((e check_9104310cc12f_2).primary "农村公路的规划、建设、养护、使用" = .yes ∨ extensionFact check_9104310cc12f_2 (e check_9104310cc12f_2) = .yes) :=
  review_iff check_9104310cc12f_2 e
example : tests check_9104310cc12f_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第二条（节选）　本省行政区域内创新驱动高质量发展工作适用本条例。
地域与主事项核对
-/
def check_10eb2a81027e_2 : Rule := ⟨"本省行政区域内", "创新驱动高质量发展工作", none⟩
theorem rule_10eb2a81027e_2 (e : Evidence) :
    matched (review check_10eb2a81027e_2 e) ↔ (e check_10eb2a81027e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_10eb2a81027e_2).excluded = .no ∧
      ((e check_10eb2a81027e_2).primary "创新驱动高质量发展工作" = .yes ∨ extensionFact check_10eb2a81027e_2 (e check_10eb2a81027e_2) = .yes) :=
  review_iff check_10eb2a81027e_2 e
example : tests check_10eb2a81027e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第二条（节选）　本省行政区域内南水北调饮用水水源的保护、管理及其保障等活动，适用本条例。
地域与主事项核对
-/
def check_8c4887704ab6_2 : Rule := ⟨"本省行政区域内", "南水北调饮用水水源的保护、管理及其保障等活动", none⟩
theorem rule_8c4887704ab6_2 (e : Evidence) :
    matched (review check_8c4887704ab6_2 e) ↔ (e check_8c4887704ab6_2).withinArea "本省行政区域内" = .yes ∧
      (e check_8c4887704ab6_2).excluded = .no ∧
      ((e check_8c4887704ab6_2).primary "南水北调饮用水水源的保护、管理及其保障等活动" = .yes ∨ extensionFact check_8c4887704ab6_2 (e check_8c4887704ab6_2) = .yes) :=
  review_iff check_8c4887704ab6_2 e
example : tests check_8c4887704ab6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第二条（节选）　本省行政区域内对家庭暴力的预防、处置等有关活动适用本条例。
地域与主事项核对
-/
def check_88c8522c2377_2 : Rule := ⟨"本省行政区域内", "对家庭暴力的预防、处置等有关活动", none⟩
theorem rule_88c8522c2377_2 (e : Evidence) :
    matched (review check_88c8522c2377_2 e) ↔ (e check_88c8522c2377_2).withinArea "本省行政区域内" = .yes ∧
      (e check_88c8522c2377_2).excluded = .no ∧
      ((e check_88c8522c2377_2).primary "对家庭暴力的预防、处置等有关活动" = .yes ∨ extensionFact check_88c8522c2377_2 (e check_88c8522c2377_2) = .yes) :=
  review_iff check_88c8522c2377_2 e
example : tests check_88c8522c2377_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第三条（节选）　本省行政区域内文物的保护、利用和管理及其相关活动适用本办法。
地域与主事项核对
-/
def check_25ba3f7da0ea_3 : Rule := ⟨"本省行政区域内", "文物的保护、利用和管理及其相关活动", none⟩
theorem rule_25ba3f7da0ea_3 (e : Evidence) :
    matched (review check_25ba3f7da0ea_3 e) ↔ (e check_25ba3f7da0ea_3).withinArea "本省行政区域内" = .yes ∧
      (e check_25ba3f7da0ea_3).excluded = .no ∧
      ((e check_25ba3f7da0ea_3).primary "文物的保护、利用和管理及其相关活动" = .yes ∨ extensionFact check_25ba3f7da0ea_3 (e check_25ba3f7da0ea_3) = .yes) :=
  review_iff check_25ba3f7da0ea_3 e
example : tests check_25ba3f7da0ea_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第二条（节选）　本省行政区域内黄河流域生态保护和高质量发展各类活动，适用本办法。
地域与主事项核对
-/
def check_4cc19201a494_2 : Rule := ⟨"本省行政区域内", "黄河流域生态保护和高质量发展各类活动", none⟩
theorem rule_4cc19201a494_2 (e : Evidence) :
    matched (review check_4cc19201a494_2 e) ↔ (e check_4cc19201a494_2).withinArea "本省行政区域内" = .yes ∧
      (e check_4cc19201a494_2).excluded = .no ∧
      ((e check_4cc19201a494_2).primary "黄河流域生态保护和高质量发展各类活动" = .yes ∨ extensionFact check_4cc19201a494_2 (e check_4cc19201a494_2) = .yes) :=
  review_iff check_4cc19201a494_2 e
example : tests check_4cc19201a494_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第二条（节选）　本省行政区域内开发区的管理体制、运行机制、规划建设、科技创新、产业发展、保障促进等适用本条例。
地域与主事项核对
-/
def check_1674a4dea68b_2 : Rule := ⟨"本省行政区域内", "开发区的管理体制、运行机制、规划建设、科技创新、产业发展、保障促进等", none⟩
theorem rule_1674a4dea68b_2 (e : Evidence) :
    matched (review check_1674a4dea68b_2 e) ↔ (e check_1674a4dea68b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_1674a4dea68b_2).excluded = .no ∧
      ((e check_1674a4dea68b_2).primary "开发区的管理体制、运行机制、规划建设、科技创新、产业发展、保障促进等" = .yes ∨ extensionFact check_1674a4dea68b_2 (e check_1674a4dea68b_2) = .yes) :=
  review_iff check_1674a4dea68b_2 e
example : tests check_1674a4dea68b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第二条（节选）　本省行政区域内的扶贫开发及其相关活动适用本条例。
地域与主事项核对
-/
def check_67d22869f36d_2 : Rule := ⟨"本省行政区域内", "的扶贫开发及其相关活动", none⟩
theorem rule_67d22869f36d_2 (e : Evidence) :
    matched (review check_67d22869f36d_2 e) ↔ (e check_67d22869f36d_2).withinArea "本省行政区域内" = .yes ∧
      (e check_67d22869f36d_2).excluded = .no ∧
      ((e check_67d22869f36d_2).primary "的扶贫开发及其相关活动" = .yes ∨ extensionFact check_67d22869f36d_2 (e check_67d22869f36d_2) = .yes) :=
  review_iff check_67d22869f36d_2 e
example : tests check_67d22869f36d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第二条（节选）　本省行政区域内促进数字经济发展、保障数字经济安全等相关活动适用本条例。
地域与主事项核对
-/
def check_377cd21f679c_2 : Rule := ⟨"本省行政区域内", "促进数字经济发展、保障数字经济安全等相关活动", none⟩
theorem rule_377cd21f679c_2 (e : Evidence) :
    matched (review check_377cd21f679c_2 e) ↔ (e check_377cd21f679c_2).withinArea "本省行政区域内" = .yes ∧
      (e check_377cd21f679c_2).excluded = .no ∧
      ((e check_377cd21f679c_2).primary "促进数字经济发展、保障数字经济安全等相关活动" = .yes ∨ extensionFact check_377cd21f679c_2 (e check_377cd21f679c_2) = .yes) :=
  review_iff check_377cd21f679c_2 e
example : tests check_377cd21f679c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第二条（节选）　本省行政区域内司法机关、行政执法机关涉案财物的保管、移送、价格认定、处置和监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_7a7a9e3bc31f_2 : Rule := ⟨"本省行政区域内", "司法机关、行政执法机关涉案财物的保管、移送、价格认定、处置和监督管理等活动", none⟩
theorem rule_7a7a9e3bc31f_2 (e : Evidence) :
    matched (review check_7a7a9e3bc31f_2 e) ↔ (e check_7a7a9e3bc31f_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7a7a9e3bc31f_2).excluded = .no ∧
      ((e check_7a7a9e3bc31f_2).primary "司法机关、行政执法机关涉案财物的保管、移送、价格认定、处置和监督管理等活动" = .yes ∨ extensionFact check_7a7a9e3bc31f_2 (e check_7a7a9e3bc31f_2) = .yes) :=
  review_iff check_7a7a9e3bc31f_2 e
example : tests check_7a7a9e3bc31f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第二条（节选）　在本省行政区域内从事烟草专卖品的生产、销售、运输、储存以及相关监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_c80d7d012819_2 : Rule := ⟨"本省行政区域内", "从事烟草专卖品的生产、销售、运输、储存以及相关监督管理等活动", none⟩
theorem rule_c80d7d012819_2 (e : Evidence) :
    matched (review check_c80d7d012819_2 e) ↔ (e check_c80d7d012819_2).withinArea "本省行政区域内" = .yes ∧
      (e check_c80d7d012819_2).excluded = .no ∧
      ((e check_c80d7d012819_2).primary "从事烟草专卖品的生产、销售、运输、储存以及相关监督管理等活动" = .yes ∨ extensionFact check_c80d7d012819_2 (e check_c80d7d012819_2) = .yes) :=
  review_iff check_c80d7d012819_2 e
example : tests check_c80d7d012819_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第二条（节选）　本省行政区域内的矛盾纠纷多元预防化解工作适用本条例。
地域与主事项核对
-/
def check_2b4ffb3c0643_2 : Rule := ⟨"本省行政区域内", "的矛盾纠纷多元预防化解工作", none⟩
theorem rule_2b4ffb3c0643_2 (e : Evidence) :
    matched (review check_2b4ffb3c0643_2 e) ↔ (e check_2b4ffb3c0643_2).withinArea "本省行政区域内" = .yes ∧
      (e check_2b4ffb3c0643_2).excluded = .no ∧
      ((e check_2b4ffb3c0643_2).primary "的矛盾纠纷多元预防化解工作" = .yes ∨ extensionFact check_2b4ffb3c0643_2 (e check_2b4ffb3c0643_2) = .yes) :=
  review_iff check_2b4ffb3c0643_2 e
example : tests check_2b4ffb3c0643_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第二条（节选）　本省行政区域内的社会治理及其监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_414b8e932f98_2 : Rule := ⟨"本省行政区域内", "的社会治理", (some "及其监督管理活动")⟩
theorem rule_414b8e932f98_2 (e : Evidence) :
    matched (review check_414b8e932f98_2 e) ↔ (e check_414b8e932f98_2).withinArea "本省行政区域内" = .yes ∧
      (e check_414b8e932f98_2).excluded = .no ∧
      ((e check_414b8e932f98_2).primary "的社会治理" = .yes ∨ extensionFact check_414b8e932f98_2 (e check_414b8e932f98_2) = .yes) :=
  review_iff check_414b8e932f98_2 e
example : tests check_414b8e932f98_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第二条（节选）　本省行政区域内的粮食生产、储备、流通、加工、调控、应急以及监督管理等粮食安全保障活动，适用本条例。
地域与主事项核对
-/
def check_0ff8642d12ef_2 : Rule := ⟨"本省行政区域内", "的粮食生产、储备、流通、加工、调控、应急以及监督管理等粮食安全保障活动", none⟩
theorem rule_0ff8642d12ef_2 (e : Evidence) :
    matched (review check_0ff8642d12ef_2 e) ↔ (e check_0ff8642d12ef_2).withinArea "本省行政区域内" = .yes ∧
      (e check_0ff8642d12ef_2).excluded = .no ∧
      ((e check_0ff8642d12ef_2).primary "的粮食生产、储备、流通、加工、调控、应急以及监督管理等粮食安全保障活动" = .yes ∨ extensionFact check_0ff8642d12ef_2 (e check_0ff8642d12ef_2) = .yes) :=
  review_iff check_0ff8642d12ef_2 e
example : tests check_0ff8642d12ef_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第二条（节选）　本省行政区域内豫剧的保护传承发展相关工作适用本条例。
地域与主事项核对
-/
def check_53b46cfad359_2 : Rule := ⟨"本省行政区域内", "豫剧的保护传承发展相关工作", none⟩
theorem rule_53b46cfad359_2 (e : Evidence) :
    matched (review check_53b46cfad359_2 e) ↔ (e check_53b46cfad359_2).withinArea "本省行政区域内" = .yes ∧
      (e check_53b46cfad359_2).excluded = .no ∧
      ((e check_53b46cfad359_2).primary "豫剧的保护传承发展相关工作" = .yes ∨ extensionFact check_53b46cfad359_2 (e check_53b46cfad359_2) = .yes) :=
  review_iff check_53b46cfad359_2 e
example : tests check_53b46cfad359_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第二条（节选）　本省行政区域内革命文物的调查认定、保护管理、传承利用及其相关活动适用本条例。
地域与主事项核对
-/
def check_79fafb9e3bc0_2 : Rule := ⟨"本省行政区域内", "革命文物的调查认定、保护管理、传承利用及其相关活动", none⟩
theorem rule_79fafb9e3bc0_2 (e : Evidence) :
    matched (review check_79fafb9e3bc0_2 e) ↔ (e check_79fafb9e3bc0_2).withinArea "本省行政区域内" = .yes ∧
      (e check_79fafb9e3bc0_2).excluded = .no ∧
      ((e check_79fafb9e3bc0_2).primary "革命文物的调查认定、保护管理、传承利用及其相关活动" = .yes ∨ extensionFact check_79fafb9e3bc0_2 (e check_79fafb9e3bc0_2) = .yes) :=
  review_iff check_79fafb9e3bc0_2 e
example : tests check_79fafb9e3bc0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第二条（节选）　本市行政区域内居民住宅区的消防安全管理，适用本条例。
地域与主事项核对
-/
def check_0c1eaaead68c_2 : Rule := ⟨"本市行政区域内", "居民住宅区的消防安全管理", none⟩
theorem rule_0c1eaaead68c_2 (e : Evidence) :
    matched (review check_0c1eaaead68c_2 e) ↔ (e check_0c1eaaead68c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0c1eaaead68c_2).excluded = .no ∧
      ((e check_0c1eaaead68c_2).primary "居民住宅区的消防安全管理" = .yes ∨ extensionFact check_0c1eaaead68c_2 (e check_0c1eaaead68c_2) = .yes) :=
  review_iff check_0c1eaaead68c_2 e
example : tests check_0c1eaaead68c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
