import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第二条（节选）　自治区行政区域内专利促进与保护及其相关活动，适用本条例。
地域与主事项核对
-/
def check_732d5ae21aba_2 : Rule := ⟨"自治区行政区域内", "专利促进与保护及其相关活动", none⟩
theorem rule_732d5ae21aba_2 (e : Evidence) :
    matched (review check_732d5ae21aba_2 e) ↔ (e check_732d5ae21aba_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_732d5ae21aba_2).excluded = .no ∧
      ((e check_732d5ae21aba_2).primary "专利促进与保护及其相关活动" = .yes ∨ extensionFact check_732d5ae21aba_2 (e check_732d5ae21aba_2) = .yes) :=
  review_iff check_732d5ae21aba_2 e
example : tests check_732d5ae21aba_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第二条（节选）　本条例适用于自治区行政区域内乌兰牧骑的设立、建设、发展、保护和管理。
地域和管理活动扩展核对
-/
def check_72351ed1f65a_2 : Rule := ⟨"自治区行政区域内", "乌兰牧骑的设立、建设、发展、保护", (some "和管理")⟩
theorem rule_72351ed1f65a_2 (e : Evidence) :
    matched (review check_72351ed1f65a_2 e) ↔ (e check_72351ed1f65a_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_72351ed1f65a_2).excluded = .no ∧
      ((e check_72351ed1f65a_2).primary "乌兰牧骑的设立、建设、发展、保护" = .yes ∨ extensionFact check_72351ed1f65a_2 (e check_72351ed1f65a_2) = .yes) :=
  review_iff check_72351ed1f65a_2 e
example : tests check_72351ed1f65a_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第二条（节选）　本条例适用于自治区行政区域内乌海市及周边地区的矿区和工业大气污染的防治及其监督管理。
地域和管理活动扩展核对
-/
def check_53686dbd0bf8_2 : Rule := ⟨"自治区行政区域内", "乌海市及周边地区的矿区和工业大气污染的防治", (some "及其监督管理")⟩
theorem rule_53686dbd0bf8_2 (e : Evidence) :
    matched (review check_53686dbd0bf8_2 e) ↔ (e check_53686dbd0bf8_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_53686dbd0bf8_2).excluded = .no ∧
      ((e check_53686dbd0bf8_2).primary "乌海市及周边地区的矿区和工业大气污染的防治" = .yes ∨ extensionFact check_53686dbd0bf8_2 (e check_53686dbd0bf8_2) = .yes) :=
  review_iff check_53686dbd0bf8_2 e
example : tests check_53686dbd0bf8_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第二条（节选）　自治区行政区域内人才培养开发、引进流动、评价激励、服务保障等工作，适用本条例。
地域与主事项核对
-/
def check_1ae0a7d47f2d_2 : Rule := ⟨"自治区行政区域内", "人才培养开发、引进流动、评价激励、服务保障等工作", none⟩
theorem rule_1ae0a7d47f2d_2 (e : Evidence) :
    matched (review check_1ae0a7d47f2d_2 e) ↔ (e check_1ae0a7d47f2d_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_1ae0a7d47f2d_2).excluded = .no ∧
      ((e check_1ae0a7d47f2d_2).primary "人才培养开发、引进流动、评价激励、服务保障等工作" = .yes ∨ extensionFact check_1ae0a7d47f2d_2 (e check_1ae0a7d47f2d_2) = .yes) :=
  review_iff check_1ae0a7d47f2d_2 e
example : tests check_1ae0a7d47f2d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115
原文节选
第二条（节选）　自治区行政区域内商品价格、服务价格和行政事业性收费的监督检查，适用本条例。
地域与主事项核对
-/
def check_b691a735d832_2 : Rule := ⟨"自治区行政区域内", "商品价格、服务价格和行政事业性收费的监督检查", none⟩
theorem rule_b691a735d832_2 (e : Evidence) :
    matched (review check_b691a735d832_2 e) ↔ (e check_b691a735d832_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_b691a735d832_2).excluded = .no ∧
      ((e check_b691a735d832_2).primary "商品价格、服务价格和行政事业性收费的监督检查" = .yes ∨ extensionFact check_b691a735d832_2 (e check_b691a735d832_2) = .yes) :=
  review_iff check_b691a735d832_2 e
example : tests check_b691a735d832_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第二条（节选）　自治区行政区域内的企业民主管理活动，适用本条例。
地域与主事项核对
-/
def check_29dc5e47fe27_2 : Rule := ⟨"自治区行政区域内", "的企业民主管理活动", none⟩
theorem rule_29dc5e47fe27_2 (e : Evidence) :
    matched (review check_29dc5e47fe27_2 e) ↔ (e check_29dc5e47fe27_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_29dc5e47fe27_2).excluded = .no ∧
      ((e check_29dc5e47fe27_2).primary "的企业民主管理活动" = .yes ∨ extensionFact check_29dc5e47fe27_2 (e check_29dc5e47fe27_2) = .yes) :=
  review_iff check_29dc5e47fe27_2 e
example : tests check_29dc5e47fe27_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第二条（节选）　本条例适用于自治区行政区域内的各类企业。
地域与主事项核对
-/
def check_71cb23cbecdd_2 : Rule := ⟨"自治区行政区域内", "的各类企业", none⟩
theorem rule_71cb23cbecdd_2 (e : Evidence) :
    matched (review check_71cb23cbecdd_2 e) ↔ (e check_71cb23cbecdd_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_71cb23cbecdd_2).excluded = .no ∧
      ((e check_71cb23cbecdd_2).primary "的各类企业" = .yes ∨ extensionFact check_71cb23cbecdd_2 (e check_71cb23cbecdd_2) = .yes) :=
  review_iff check_71cb23cbecdd_2 e
example : tests check_71cb23cbecdd_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第二条（节选）　自治区行政区域内供销合作社的组织运行、促进发展、监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_a4a016223cd9_2 : Rule := ⟨"自治区行政区域内", "供销合作社的组织运行、促进发展、监督管理等活动", none⟩
theorem rule_a4a016223cd9_2 (e : Evidence) :
    matched (review check_a4a016223cd9_2 e) ↔ (e check_a4a016223cd9_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_a4a016223cd9_2).excluded = .no ∧
      ((e check_a4a016223cd9_2).primary "供销合作社的组织运行、促进发展、监督管理等活动" = .yes ∨ extensionFact check_a4a016223cd9_2 (e check_a4a016223cd9_2) = .yes) :=
  review_iff check_a4a016223cd9_2 e
example : tests check_a4a016223cd9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第二条（节选）　本条例适用于自治区行政区域内的科技成果转化及其相关活动。
地域与主事项核对
-/
def check_f430d07044b0_2 : Rule := ⟨"自治区行政区域内", "的科技成果转化及其相关活动", none⟩
theorem rule_f430d07044b0_2 (e : Evidence) :
    matched (review check_f430d07044b0_2 e) ↔ (e check_f430d07044b0_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_f430d07044b0_2).excluded = .no ∧
      ((e check_f430d07044b0_2).primary "的科技成果转化及其相关活动" = .yes ∨ extensionFact check_f430d07044b0_2 (e check_f430d07044b0_2) = .yes) :=
  review_iff check_f430d07044b0_2 e
example : tests check_f430d07044b0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第二条（节选）　自治区行政区域内促进边境地区高质量发展工作及相关活动，适用本条例。
地域与主事项核对
-/
def check_03e33d7493e5_2 : Rule := ⟨"自治区行政区域内", "促进边境地区高质量发展工作及相关活动", none⟩
theorem rule_03e33d7493e5_2 (e : Evidence) :
    matched (review check_03e33d7493e5_2 e) ↔ (e check_03e33d7493e5_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_03e33d7493e5_2).excluded = .no ∧
      ((e check_03e33d7493e5_2).primary "促进边境地区高质量发展工作及相关活动" = .yes ∨ extensionFact check_03e33d7493e5_2 (e check_03e33d7493e5_2) = .yes) :=
  review_iff check_03e33d7493e5_2 e
example : tests check_03e33d7493e5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第二条（节选）　自治区行政区域内保障农民工工资支付，适用本条例。
地域与主事项核对
-/
def check_fc13c1e6f29c_2 : Rule := ⟨"自治区行政区域内", "保障农民工工资支付", none⟩
theorem rule_fc13c1e6f29c_2 (e : Evidence) :
    matched (review check_fc13c1e6f29c_2 e) ↔ (e check_fc13c1e6f29c_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_fc13c1e6f29c_2).excluded = .no ∧
      ((e check_fc13c1e6f29c_2).primary "保障农民工工资支付" = .yes ∨ extensionFact check_fc13c1e6f29c_2 (e check_fc13c1e6f29c_2) = .yes) :=
  review_iff check_fc13c1e6f29c_2 e
example : tests check_fc13c1e6f29c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第二条（节选）　自治区行政区域内全方位建设模范自治区促进工作及相关活动，适用本条例。
地域与主事项核对
-/
def check_930d1af38599_2 : Rule := ⟨"自治区行政区域内", "全方位建设模范自治区促进工作及相关活动", none⟩
theorem rule_930d1af38599_2 (e : Evidence) :
    matched (review check_930d1af38599_2 e) ↔ (e check_930d1af38599_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_930d1af38599_2).excluded = .no ∧
      ((e check_930d1af38599_2).primary "全方位建设模范自治区促进工作及相关活动" = .yes ∨ extensionFact check_930d1af38599_2 (e check_930d1af38599_2) = .yes) :=
  review_iff check_930d1af38599_2 e
example : tests check_930d1af38599_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第二条（节选）　在自治区行政区域内从事公共信用信息归集、披露、应用及其管理和服务活动，适用本条例。
地域与主事项核对
-/
def check_d3c87271b1e8_2 : Rule := ⟨"自治区行政区域内", "从事公共信用信息归集、披露、应用及其管理和服务活动", none⟩
theorem rule_d3c87271b1e8_2 (e : Evidence) :
    matched (review check_d3c87271b1e8_2 e) ↔ (e check_d3c87271b1e8_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_d3c87271b1e8_2).excluded = .no ∧
      ((e check_d3c87271b1e8_2).primary "从事公共信用信息归集、披露、应用及其管理和服务活动" = .yes ∨ extensionFact check_d3c87271b1e8_2 (e check_d3c87271b1e8_2) = .yes) :=
  review_iff check_d3c87271b1e8_2 e
example : tests check_d3c87271b1e8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第二条（节选）　在自治区行政区域内从事公证活动以及对公证的监督管理，适用本条例。
地域与主事项核对
-/
def check_72f411ea4910_2 : Rule := ⟨"自治区行政区域内", "从事公证活动以及对公证的监督管理", none⟩
theorem rule_72f411ea4910_2 (e : Evidence) :
    matched (review check_72f411ea4910_2 e) ↔ (e check_72f411ea4910_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_72f411ea4910_2).excluded = .no ∧
      ((e check_72f411ea4910_2).primary "从事公证活动以及对公证的监督管理" = .yes ∨ extensionFact check_72f411ea4910_2 (e check_72f411ea4910_2) = .yes) :=
  review_iff check_72f411ea4910_2 e
example : tests check_72f411ea4910_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第二条（节选）　在自治区行政区域内从事公路工程建设活动以及对公路工程质量实施监督，适用本条例。
地域与主事项核对
-/
def check_a1c634755d37_2 : Rule := ⟨"自治区行政区域内", "从事公路工程建设活动以及对公路工程质量实施监督", none⟩
theorem rule_a1c634755d37_2 (e : Evidence) :
    matched (review check_a1c634755d37_2 e) ↔ (e check_a1c634755d37_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_a1c634755d37_2).excluded = .no ∧
      ((e check_a1c634755d37_2).primary "从事公路工程建设活动以及对公路工程质量实施监督" = .yes ∨ extensionFact check_a1c634755d37_2 (e check_a1c634755d37_2) = .yes) :=
  review_iff check_a1c634755d37_2 e
example : tests check_a1c634755d37_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第二条（节选）　自治区行政区域内公路的规划、建设、养护、经营、使用和管理适用本条例。
地域和管理活动扩展核对
-/
def check_4efbf2d4673e_2 : Rule := ⟨"自治区行政区域内", "公路的规划、建设、养护、经营、使用", (some "和管理")⟩
theorem rule_4efbf2d4673e_2 (e : Evidence) :
    matched (review check_4efbf2d4673e_2 e) ↔ (e check_4efbf2d4673e_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_4efbf2d4673e_2).excluded = .no ∧
      ((e check_4efbf2d4673e_2).primary "公路的规划、建设、养护、经营、使用" = .yes ∨ extensionFact check_4efbf2d4673e_2 (e check_4efbf2d4673e_2) = .yes) :=
  review_iff check_4efbf2d4673e_2 e
example : tests check_4efbf2d4673e_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第二条（节选）　自治区行政区域内农用薄膜生产、销售、使用、回收、处理、再利用及其监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_9d63519564a1_2 : Rule := ⟨"自治区行政区域内", "农用薄膜生产、销售、使用、回收、处理、再利用", (some "及其监督管理")⟩
theorem rule_9d63519564a1_2 (e : Evidence) :
    matched (review check_9d63519564a1_2 e) ↔ (e check_9d63519564a1_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_9d63519564a1_2).excluded = .no ∧
      ((e check_9d63519564a1_2).primary "农用薄膜生产、销售、使用、回收、处理、再利用" = .yes ∨ extensionFact check_9d63519564a1_2 (e check_9d63519564a1_2) = .yes) :=
  review_iff check_9d63519564a1_2 e
example : tests check_9d63519564a1_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第二条（节选）　自治区行政区域内开展出生缺陷防治工作以及相关活动，适用本条例。
地域与主事项核对
-/
def check_196bc935b676_2 : Rule := ⟨"自治区行政区域内", "开展出生缺陷防治工作以及相关活动", none⟩
theorem rule_196bc935b676_2 (e : Evidence) :
    matched (review check_196bc935b676_2 e) ↔ (e check_196bc935b676_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_196bc935b676_2).excluded = .no ∧
      ((e check_196bc935b676_2).primary "开展出生缺陷防治工作以及相关活动" = .yes ∨ extensionFact check_196bc935b676_2 (e check_196bc935b676_2) = .yes) :=
  review_iff check_196bc935b676_2 e
example : tests check_196bc935b676_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第二条（节选）　自治区行政区域内对家庭暴力的预防、制止、处置等有关活动，适用本条例。
地域与主事项核对
-/
def check_ac0b4c0a419e_2 : Rule := ⟨"自治区行政区域内", "对家庭暴力的预防、制止、处置等有关活动", none⟩
theorem rule_ac0b4c0a419e_2 (e : Evidence) :
    matched (review check_ac0b4c0a419e_2 e) ↔ (e check_ac0b4c0a419e_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_ac0b4c0a419e_2).excluded = .no ∧
      ((e check_ac0b4c0a419e_2).primary "对家庭暴力的预防、制止、处置等有关活动" = .yes ∨ extensionFact check_ac0b4c0a419e_2 (e check_ac0b4c0a419e_2) = .yes) :=
  review_iff check_ac0b4c0a419e_2 e
example : tests check_ac0b4c0a419e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第二条（节选）　自治区行政区域内司法鉴定机构、司法鉴定人从事司法鉴定活动及其监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_0db48b5bed72_2 : Rule := ⟨"自治区行政区域内", "司法鉴定机构、司法鉴定人从事司法鉴定活动", (some "及其监督管理")⟩
theorem rule_0db48b5bed72_2 (e : Evidence) :
    matched (review check_0db48b5bed72_2 e) ↔ (e check_0db48b5bed72_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_0db48b5bed72_2).excluded = .no ∧
      ((e check_0db48b5bed72_2).primary "司法鉴定机构、司法鉴定人从事司法鉴定活动" = .yes ∨ extensionFact check_0db48b5bed72_2 (e check_0db48b5bed72_2) = .yes) :=
  review_iff check_0db48b5bed72_2 e
example : tests check_0db48b5bed72_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第三条（节选）　本条例适用于自治区行政区域内噪声污染的防治。
地域与主事项核对
-/
def check_66d365ca3cf3_3 : Rule := ⟨"自治区行政区域内", "噪声污染的防治", none⟩
theorem rule_66d365ca3cf3_3 (e : Evidence) :
    matched (review check_66d365ca3cf3_3 e) ↔ (e check_66d365ca3cf3_3).withinArea "自治区行政区域内" = .yes ∧
      (e check_66d365ca3cf3_3).excluded = .no ∧
      ((e check_66d365ca3cf3_3).primary "噪声污染的防治" = .yes ∨ extensionFact check_66d365ca3cf3_3 (e check_66d365ca3cf3_3) = .yes) :=
  review_iff check_66d365ca3cf3_3 e
example : tests check_66d365ca3cf3_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第二条（节选）　自治区行政区域内固体废物污染环境的防治及其监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_36263f3e8730_2 : Rule := ⟨"自治区行政区域内", "固体废物污染环境的防治", (some "及其监督管理")⟩
theorem rule_36263f3e8730_2 (e : Evidence) :
    matched (review check_36263f3e8730_2 e) ↔ (e check_36263f3e8730_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_36263f3e8730_2).excluded = .no ∧
      ((e check_36263f3e8730_2).primary "固体废物污染环境的防治" = .yes ∨ extensionFact check_36263f3e8730_2 (e check_36263f3e8730_2) = .yes) :=
  review_iff check_36263f3e8730_2 e
example : tests check_36263f3e8730_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第二条（节选）　自治区行政区域内因公共利益需要实施的国有土地上房屋征收与补偿活动，适用本条例。
地域与主事项核对
-/
def check_ffa789dfe62e_2 : Rule := ⟨"自治区行政区域内", "因公共利益需要实施的国有土地上房屋征收与补偿活动", none⟩
theorem rule_ffa789dfe62e_2 (e : Evidence) :
    matched (review check_ffa789dfe62e_2 e) ↔ (e check_ffa789dfe62e_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_ffa789dfe62e_2).excluded = .no ∧
      ((e check_ffa789dfe62e_2).primary "因公共利益需要实施的国有土地上房屋征收与补偿活动" = .yes ∨ extensionFact check_ffa789dfe62e_2 (e check_ffa789dfe62e_2) = .yes) :=
  review_iff check_ffa789dfe62e_2 e
example : tests check_ffa789dfe62e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第二条（节选）　本条例适用于自治区行政区域内的土壤污染防治及其相关活动。
地域与主事项核对
-/
def check_9e57b1f6a8cd_2 : Rule := ⟨"自治区行政区域内", "的土壤污染防治及其相关活动", none⟩
theorem rule_9e57b1f6a8cd_2 (e : Evidence) :
    matched (review check_9e57b1f6a8cd_2 e) ↔ (e check_9e57b1f6a8cd_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_9e57b1f6a8cd_2).excluded = .no ∧
      ((e check_9e57b1f6a8cd_2).primary "的土壤污染防治及其相关活动" = .yes ∨ extensionFact check_9e57b1f6a8cd_2 (e check_9e57b1f6a8cd_2) = .yes) :=
  review_iff check_9e57b1f6a8cd_2 e
example : tests check_9e57b1f6a8cd_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第二条（节选）　在自治区行政区域内从事地下水保护、利用、节约、管理及其相关工作，适用本条例。
地域与主事项核对
-/
def check_68fb8c479f28_2 : Rule := ⟨"自治区行政区域内", "从事地下水保护、利用、节约、管理及其相关工作", none⟩
theorem rule_68fb8c479f28_2 (e : Evidence) :
    matched (review check_68fb8c479f28_2 e) ↔ (e check_68fb8c479f28_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_68fb8c479f28_2).excluded = .no ∧
      ((e check_68fb8c479f28_2).primary "从事地下水保护、利用、节约、管理及其相关工作" = .yes ∨ extensionFact check_68fb8c479f28_2 (e check_68fb8c479f28_2) = .yes) :=
  review_iff check_68fb8c479f28_2 e
example : tests check_68fb8c479f28_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第二条（节选）　在自治区行政区域内生活垃圾的源头减量、投放、收集、运输、处理、资源化利用及其监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_e14b1fca1121_2 : Rule := ⟨"自治区行政区域内", "生活垃圾的源头减量、投放、收集、运输、处理、资源化利用及其监督管理等活动", none⟩
theorem rule_e14b1fca1121_2 (e : Evidence) :
    matched (review check_e14b1fca1121_2 e) ↔ (e check_e14b1fca1121_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_e14b1fca1121_2).excluded = .no ∧
      ((e check_e14b1fca1121_2).primary "生活垃圾的源头减量、投放、收集、运输、处理、资源化利用及其监督管理等活动" = .yes ∨ extensionFact check_e14b1fca1121_2 (e check_e14b1fca1121_2) = .yes) :=
  review_iff check_e14b1fca1121_2 e
example : tests check_e14b1fca1121_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第二条（节选）　在自治区行政区域内从事城镇供热规划、设计、建设、经营、使用以及相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_bf8296c44935_2 : Rule := ⟨"自治区行政区域内", "从事城镇供热规划、设计、建设、经营、使用", (some "以及相关管理活动")⟩
theorem rule_bf8296c44935_2 (e : Evidence) :
    matched (review check_bf8296c44935_2 e) ↔ (e check_bf8296c44935_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_bf8296c44935_2).excluded = .no ∧
      ((e check_bf8296c44935_2).primary "从事城镇供热规划、设计、建设、经营、使用" = .yes ∨ extensionFact check_bf8296c44935_2 (e check_bf8296c44935_2) = .yes) :=
  review_iff check_bf8296c44935_2 e
example : tests check_bf8296c44935_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第二条（节选）　自治区行政区域内城镇规划区城镇绿化的规划、建设、利用、保护和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_06852a159302_2 : Rule := ⟨"自治区行政区域内", "城镇规划区城镇绿化的规划、建设、利用、保护", (some "和管理")⟩
theorem rule_06852a159302_2 (e : Evidence) :
    matched (review check_06852a159302_2 e) ↔ (e check_06852a159302_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_06852a159302_2).excluded = .no ∧
      ((e check_06852a159302_2).primary "城镇规划区城镇绿化的规划、建设、利用、保护" = .yes ∨ extensionFact check_06852a159302_2 (e check_06852a159302_2) = .yes) :=
  review_iff check_06852a159302_2 e
example : tests check_06852a159302_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区基层综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3
原文节选
第二条（节选）　自治区行政区域内的基层综合行政执法活动，适用本条例。
地域与主事项核对
-/
def check_498c1b783817_2 : Rule := ⟨"自治区行政区域内", "的基层综合行政执法活动", none⟩
theorem rule_498c1b783817_2 (e : Evidence) :
    matched (review check_498c1b783817_2 e) ↔ (e check_498c1b783817_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_498c1b783817_2).excluded = .no ∧
      ((e check_498c1b783817_2).primary "的基层综合行政执法活动" = .yes ∨ extensionFact check_498c1b783817_2 (e check_498c1b783817_2) = .yes) :=
  review_iff check_498c1b783817_2 e
example : tests check_498c1b783817_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第二条（节选）　本条例适用于自治区行政区域内大气污染防治工作。
地域与主事项核对
-/
def check_d4b55fb3a4a9_2 : Rule := ⟨"自治区行政区域内", "大气污染防治工作", none⟩
theorem rule_d4b55fb3a4a9_2 (e : Evidence) :
    matched (review check_d4b55fb3a4a9_2 e) ↔ (e check_d4b55fb3a4a9_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_d4b55fb3a4a9_2).excluded = .no ∧
      ((e check_d4b55fb3a4a9_2).primary "大气污染防治工作" = .yes ∨ extensionFact check_d4b55fb3a4a9_2 (e check_d4b55fb3a4a9_2) = .yes) :=
  review_iff check_d4b55fb3a4a9_2 e
example : tests check_d4b55fb3a4a9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第二条（节选）　自治区行政区域内奶业高质量发展促进工作及相关活动，适用本条例。
地域与主事项核对
-/
def check_2c16d4a8301a_2 : Rule := ⟨"自治区行政区域内", "奶业高质量发展促进工作及相关活动", none⟩
theorem rule_2c16d4a8301a_2 (e : Evidence) :
    matched (review check_2c16d4a8301a_2 e) ↔ (e check_2c16d4a8301a_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_2c16d4a8301a_2).excluded = .no ∧
      ((e check_2c16d4a8301a_2).primary "奶业高质量发展促进工作及相关活动" = .yes ∨ extensionFact check_2c16d4a8301a_2 (e check_2c16d4a8301a_2) = .yes) :=
  review_iff check_2c16d4a8301a_2 e
example : tests check_2c16d4a8301a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第二条（节选）　本条例适用于自治区行政区域内的宗教事务及其管理活动。
地域和管理活动扩展核对
-/
def check_2e018201071f_2 : Rule := ⟨"自治区行政区域内", "的宗教事务", (some "及其管理活动")⟩
theorem rule_2e018201071f_2 (e : Evidence) :
    matched (review check_2e018201071f_2 e) ↔ (e check_2e018201071f_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_2e018201071f_2).excluded = .no ∧
      ((e check_2e018201071f_2).primary "的宗教事务" = .yes ∨ extensionFact check_2e018201071f_2 (e check_2e018201071f_2) = .yes) :=
  review_iff check_2e018201071f_2 e
example : tests check_2e018201071f_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第二条（节选）　本办法适用于自治区行政区域内的农村牧区土地承包经营及土地承包经营合同管理。
地域与主事项核对
-/
def check_b4e427d19eb2_2 : Rule := ⟨"自治区行政区域内", "的农村牧区土地承包经营及土地承包经营合同管理", none⟩
theorem rule_b4e427d19eb2_2 (e : Evidence) :
    matched (review check_b4e427d19eb2_2 e) ↔ (e check_b4e427d19eb2_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_b4e427d19eb2_2).excluded = .no ∧
      ((e check_b4e427d19eb2_2).primary "的农村牧区土地承包经营及土地承包经营合同管理" = .yes ∨ extensionFact check_b4e427d19eb2_2 (e check_b4e427d19eb2_2) = .yes) :=
  review_iff check_b4e427d19eb2_2 e
example : tests check_b4e427d19eb2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第二条（节选）　自治区行政区域内土地的保护、开发、利用和相关监督管理活动，适用本办法。
地域和管理活动扩展核对
-/
def check_6e04ed47fe64_2 : Rule := ⟨"自治区行政区域内", "土地的保护、开发、利用", (some "和相关监督管理活动")⟩
theorem rule_6e04ed47fe64_2 (e : Evidence) :
    matched (review check_6e04ed47fe64_2 e) ↔ (e check_6e04ed47fe64_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_6e04ed47fe64_2).excluded = .no ∧
      ((e check_6e04ed47fe64_2).primary "土地的保护、开发、利用" = .yes ∨ extensionFact check_6e04ed47fe64_2 (e check_6e04ed47fe64_2) = .yes) :=
  review_iff check_6e04ed47fe64_2 e
example : tests check_6e04ed47fe64_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第二条（节选）　自治区行政区域内归侨、侨眷权益保护工作，适用本办法。
地域与主事项核对
-/
def check_a6b2de6fe3bb_2 : Rule := ⟨"自治区行政区域内", "归侨、侨眷权益保护工作", none⟩
theorem rule_a6b2de6fe3bb_2 (e : Evidence) :
    matched (review check_a6b2de6fe3bb_2 e) ↔ (e check_a6b2de6fe3bb_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_a6b2de6fe3bb_2).excluded = .no ∧
      ((e check_a6b2de6fe3bb_2).primary "归侨、侨眷权益保护工作" = .yes ∨ extensionFact check_a6b2de6fe3bb_2 (e check_a6b2de6fe3bb_2) = .yes) :=
  review_iff check_a6b2de6fe3bb_2 e
example : tests check_a6b2de6fe3bb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第二条（节选）　本办法适用于自治区行政区域内的各级各类学校和其他教育机构中专门从事教育教学工作的教师。
地域与主事项核对
-/
def check_ffca3d5b83f3_2 : Rule := ⟨"自治区行政区域内", "的各级各类学校和其他教育机构中专门从事教育教学工作的教师", none⟩
theorem rule_ffca3d5b83f3_2 (e : Evidence) :
    matched (review check_ffca3d5b83f3_2 e) ↔ (e check_ffca3d5b83f3_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_ffca3d5b83f3_2).excluded = .no ∧
      ((e check_ffca3d5b83f3_2).primary "的各级各类学校和其他教育机构中专门从事教育教学工作的教师" = .yes ∨ extensionFact check_ffca3d5b83f3_2 (e check_ffca3d5b83f3_2) = .yes) :=
  review_iff check_ffca3d5b83f3_2 e
example : tests check_ffca3d5b83f3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第二条（节选）　自治区行政区域内从事森林、林木的保护、培育、利用和森林、林木、林地的经营管理活动，适用本办法。
地域与主事项核对
-/
def check_b5fc6387a56f_2 : Rule := ⟨"自治区行政区域内", "从事森林、林木的保护、培育、利用和森林、林木、林地的经营管理活动", none⟩
theorem rule_b5fc6387a56f_2 (e : Evidence) :
    matched (review check_b5fc6387a56f_2 e) ↔ (e check_b5fc6387a56f_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_b5fc6387a56f_2).excluded = .no ∧
      ((e check_b5fc6387a56f_2).primary "从事森林、林木的保护、培育、利用和森林、林木、林地的经营管理活动" = .yes ∨ extensionFact check_b5fc6387a56f_2 (e check_b5fc6387a56f_2) = .yes) :=
  review_iff check_b5fc6387a56f_2 e
example : tests check_b5fc6387a56f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第二条（节选）　自治区行政区域内残疾人保障工作，适用本办法。
地域与主事项核对
-/
def check_19b0aed66228_2 : Rule := ⟨"自治区行政区域内", "残疾人保障工作", none⟩
theorem rule_19b0aed66228_2 (e : Evidence) :
    matched (review check_19b0aed66228_2 e) ↔ (e check_19b0aed66228_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_19b0aed66228_2).excluded = .no ∧
      ((e check_19b0aed66228_2).primary "残疾人保障工作" = .yes ∨ extensionFact check_19b0aed66228_2 (e check_19b0aed66228_2) = .yes) :=
  review_iff check_19b0aed66228_2 e
example : tests check_19b0aed66228_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48bd9422668a
原文节选
第二条（节选）　本办法适用于自治区行政区域内的国家机关、社会团体、部队、企业事业单位、居民委员会、嘎查村民委员会和其他组织（以下简称单位）以及个人。
地域与主事项核对
-/
def check_e00354ccbff2_2 : Rule := ⟨"自治区行政区域内", "的国家机关、社会团体、部队、企业事业单位、居民委员会、嘎查村民委员会和其他组织（以下简称单位）以及个人", none⟩
theorem rule_e00354ccbff2_2 (e : Evidence) :
    matched (review check_e00354ccbff2_2 e) ↔ (e check_e00354ccbff2_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_e00354ccbff2_2).excluded = .no ∧
      ((e check_e00354ccbff2_2).primary "的国家机关、社会团体、部队、企业事业单位、居民委员会、嘎查村民委员会和其他组织（以下简称单位）以及个人" = .yes ∨ extensionFact check_e00354ccbff2_2 (e check_e00354ccbff2_2) = .yes) :=
  review_iff check_e00354ccbff2_2 e
example : tests check_e00354ccbff2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第二条（节选）　自治区行政区域内家庭教育的实施、指导、服务等活动,适用本条例。
地域与主事项核对
-/
def check_96cd3e3aa08c_2 : Rule := ⟨"自治区行政区域内", "家庭教育的实施、指导、服务等活动,", none⟩
theorem rule_96cd3e3aa08c_2 (e : Evidence) :
    matched (review check_96cd3e3aa08c_2 e) ↔ (e check_96cd3e3aa08c_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_96cd3e3aa08c_2).excluded = .no ∧
      ((e check_96cd3e3aa08c_2).primary "家庭教育的实施、指导、服务等活动," = .yes ∨ extensionFact check_96cd3e3aa08c_2 (e check_96cd3e3aa08c_2) = .yes) :=
  review_iff check_96cd3e3aa08c_2 e
example : tests check_96cd3e3aa08c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第二条（节选）　在自治区行政区域内实施工会劳动法律监督，适用本条例。
地域与主事项核对
-/
def check_2def0354ec73_2 : Rule := ⟨"自治区行政区域内", "实施工会劳动法律监督", none⟩
theorem rule_2def0354ec73_2 (e : Evidence) :
    matched (review check_2def0354ec73_2 e) ↔ (e check_2def0354ec73_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_2def0354ec73_2).excluded = .no ∧
      ((e check_2def0354ec73_2).primary "实施工会劳动法律监督" = .yes ∨ extensionFact check_2def0354ec73_2 (e check_2def0354ec73_2) = .yes) :=
  review_iff check_2def0354ec73_2 e
example : tests check_2def0354ec73_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第二条（节选）　自治区行政区域内建设国家向北开放重要桥头堡促进工作及相关活动，适用本条例。
地域与主事项核对
-/
def check_2f8fc2b24433_2 : Rule := ⟨"自治区行政区域内", "建设国家向北开放重要桥头堡促进工作及相关活动", none⟩
theorem rule_2f8fc2b24433_2 (e : Evidence) :
    matched (review check_2f8fc2b24433_2 e) ↔ (e check_2f8fc2b24433_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_2f8fc2b24433_2).excluded = .no ∧
      ((e check_2f8fc2b24433_2).primary "建设国家向北开放重要桥头堡促进工作及相关活动" = .yes ∨ extensionFact check_2f8fc2b24433_2 (e check_2f8fc2b24433_2) = .yes) :=
  review_iff check_2f8fc2b24433_2 e
example : tests check_2f8fc2b24433_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第二条（节选）　自治区行政区域内建设国家重要农畜产品生产基地促进工作及相关活动，适用本条例。
地域与主事项核对
-/
def check_27724aaca072_2 : Rule := ⟨"自治区行政区域内", "建设国家重要农畜产品生产基地促进工作及相关活动", none⟩
theorem rule_27724aaca072_2 (e : Evidence) :
    matched (review check_27724aaca072_2 e) ↔ (e check_27724aaca072_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_27724aaca072_2).excluded = .no ∧
      ((e check_27724aaca072_2).primary "建设国家重要农畜产品生产基地促进工作及相关活动" = .yes ∨ extensionFact check_27724aaca072_2 (e check_27724aaca072_2) = .yes) :=
  review_iff check_27724aaca072_2 e
example : tests check_27724aaca072_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第二条（节选）　自治区行政区域内建设国家重要能源和战略资源基地促进工作及相关活动，适用本条例。
地域与主事项核对
-/
def check_ef5c8663406c_2 : Rule := ⟨"自治区行政区域内", "建设国家重要能源和战略资源基地促进工作及相关活动", none⟩
theorem rule_ef5c8663406c_2 (e : Evidence) :
    matched (review check_ef5c8663406c_2 e) ↔ (e check_ef5c8663406c_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_ef5c8663406c_2).excluded = .no ∧
      ((e check_ef5c8663406c_2).primary "建设国家重要能源和战略资源基地促进工作及相关活动" = .yes ∨ extensionFact check_ef5c8663406c_2 (e check_ef5c8663406c_2) = .yes) :=
  review_iff check_ef5c8663406c_2 e
example : tests check_ef5c8663406c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第二条（节选）　自治区行政区域内建设我国北方重要生态安全屏障促进工作及相关活动，适用本条例。
地域与主事项核对
-/
def check_32c322bcd58d_2 : Rule := ⟨"自治区行政区域内", "建设我国北方重要生态安全屏障促进工作及相关活动", none⟩
theorem rule_32c322bcd58d_2 (e : Evidence) :
    matched (review check_32c322bcd58d_2 e) ↔ (e check_32c322bcd58d_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_32c322bcd58d_2).excluded = .no ∧
      ((e check_32c322bcd58d_2).primary "建设我国北方重要生态安全屏障促进工作及相关活动" = .yes ∨ extensionFact check_32c322bcd58d_2 (e check_32c322bcd58d_2) = .yes) :=
  review_iff check_32c322bcd58d_2 e
example : tests check_32c322bcd58d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第二条（节选）　在自治区行政区域内开展志愿服务以及与志愿服务有关的活动，适用本条例。
地域与主事项核对
-/
def check_14c79919037a_2 : Rule := ⟨"自治区行政区域内", "开展志愿服务以及与志愿服务有关的活动", none⟩
theorem rule_14c79919037a_2 (e : Evidence) :
    matched (review check_14c79919037a_2 e) ↔ (e check_14c79919037a_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_14c79919037a_2).excluded = .no ∧
      ((e check_14c79919037a_2).primary "开展志愿服务以及与志愿服务有关的活动" = .yes ∨ extensionFact check_14c79919037a_2 (e check_14c79919037a_2) = .yes) :=
  review_iff check_14c79919037a_2 e
example : tests check_14c79919037a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第二条（节选）　本条例适用于自治区行政区域内的学前教育、义务教育、普通高中教育、普通高等教育、职业教育、民办教育和其他教育活动。
地域与主事项核对
-/
def check_b3f9693070ff_2 : Rule := ⟨"自治区行政区域内", "的学前教育、义务教育、普通高中教育、普通高等教育、职业教育、民办教育和其他教育活动", none⟩
theorem rule_b3f9693070ff_2 (e : Evidence) :
    matched (review check_b3f9693070ff_2 e) ↔ (e check_b3f9693070ff_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_b3f9693070ff_2).excluded = .no ∧
      ((e check_b3f9693070ff_2).primary "的学前教育、义务教育、普通高中教育、普通高等教育、职业教育、民办教育和其他教育活动" = .yes ∨ extensionFact check_b3f9693070ff_2 (e check_b3f9693070ff_2) = .yes) :=
  review_iff check_b3f9693070ff_2 e
example : tests check_b3f9693070ff_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第二条（节选）　自治区行政区域内促进数字经济发展及其相关活动，适用本条例。
地域与主事项核对
-/
def check_dcd531c30732_2 : Rule := ⟨"自治区行政区域内", "促进数字经济发展及其相关活动", none⟩
theorem rule_dcd531c30732_2 (e : Evidence) :
    matched (review check_dcd531c30732_2 e) ↔ (e check_dcd531c30732_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_dcd531c30732_2).excluded = .no ∧
      ((e check_dcd531c30732_2).primary "促进数字经济发展及其相关活动" = .yes ∨ extensionFact check_dcd531c30732_2 (e check_dcd531c30732_2) = .yes) :=
  review_iff check_dcd531c30732_2 e
example : tests check_dcd531c30732_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第二条（节选）　本条例适用于自治区行政区域内文明行为促进及其相关工作。
地域与主事项核对
-/
def check_65c2a0754ffb_2 : Rule := ⟨"自治区行政区域内", "文明行为促进及其相关工作", none⟩
theorem rule_65c2a0754ffb_2 (e : Evidence) :
    matched (review check_65c2a0754ffb_2 e) ↔ (e check_65c2a0754ffb_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_65c2a0754ffb_2).excluded = .no ∧
      ((e check_65c2a0754ffb_2).primary "文明行为促进及其相关工作" = .yes ∨ extensionFact check_65c2a0754ffb_2 (e check_65c2a0754ffb_2) = .yes) :=
  review_iff check_65c2a0754ffb_2 e
example : tests check_65c2a0754ffb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第二条（节选）　自治区行政区域内文物的保护、研究、利用、监督管理及其相关活动，适用本条例。
地域与主事项核对
-/
def check_7a8372014cb8_2 : Rule := ⟨"自治区行政区域内", "文物的保护、研究、利用、监督管理及其相关活动", none⟩
theorem rule_7a8372014cb8_2 (e : Evidence) :
    matched (review check_7a8372014cb8_2 e) ↔ (e check_7a8372014cb8_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_7a8372014cb8_2).excluded = .no ∧
      ((e check_7a8372014cb8_2).primary "文物的保护、研究、利用、监督管理及其相关活动" = .yes ∨ extensionFact check_7a8372014cb8_2 (e check_7a8372014cb8_2) = .yes) :=
  review_iff check_7a8372014cb8_2 e
example : tests check_7a8372014cb8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第二条（节选）　自治区行政区域内的旅游规划促进、旅游资源保护开发、旅游公共服务、旅游经营活动、旅游者的旅游活动以及相关的监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_0a3696357db0_2 : Rule := ⟨"自治区行政区域内", "的旅游规划促进、旅游资源保护开发、旅游公共服务、旅游经营活动、旅游者的旅游活动", (some "以及相关的监督管理")⟩
theorem rule_0a3696357db0_2 (e : Evidence) :
    matched (review check_0a3696357db0_2 e) ↔ (e check_0a3696357db0_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_0a3696357db0_2).excluded = .no ∧
      ((e check_0a3696357db0_2).primary "的旅游规划促进、旅游资源保护开发、旅游公共服务、旅游经营活动、旅游者的旅游活动" = .yes ∨ extensionFact check_0a3696357db0_2 (e check_0a3696357db0_2) = .yes) :=
  review_iff check_0a3696357db0_2 e
example : tests check_0a3696357db0_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第二条（节选）　自治区行政区域内标准的制定、实施及其监督管理和服务等活动，适用本条例。
地域与主事项核对
-/
def check_b8d13eb8ca14_2 : Rule := ⟨"自治区行政区域内", "标准的制定、实施及其监督管理和服务等活动", none⟩
theorem rule_b8d13eb8ca14_2 (e : Evidence) :
    matched (review check_b8d13eb8ca14_2 e) ↔ (e check_b8d13eb8ca14_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_b8d13eb8ca14_2).excluded = .no ∧
      ((e check_b8d13eb8ca14_2).primary "标准的制定、实施及其监督管理和服务等活动" = .yes ∨ extensionFact check_b8d13eb8ca14_2 (e check_b8d13eb8ca14_2) = .yes) :=
  review_iff check_b8d13eb8ca14_2 e
example : tests check_b8d13eb8ca14_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第二条（节选）　在自治区行政区域内的民用建筑节能、绿色建筑发展及其监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_10b765ff0dd5_2 : Rule := ⟨"自治区行政区域内", "的民用建筑节能、绿色建筑发展", (some "及其监督管理活动")⟩
theorem rule_10b765ff0dd5_2 (e : Evidence) :
    matched (review check_10b765ff0dd5_2 e) ↔ (e check_10b765ff0dd5_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_10b765ff0dd5_2).excluded = .no ∧
      ((e check_10b765ff0dd5_2).primary "的民用建筑节能、绿色建筑发展" = .yes ∨ extensionFact check_10b765ff0dd5_2 (e check_10b765ff0dd5_2) = .yes) :=
  review_iff check_10b765ff0dd5_2 e
example : tests check_10b765ff0dd5_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第二条（节选）　本条例适用于自治区行政区域内促进民营经济发展工作。
地域与主事项核对
-/
def check_0905180b55ea_2 : Rule := ⟨"自治区行政区域内", "促进民营经济发展工作", none⟩
theorem rule_0905180b55ea_2 (e : Evidence) :
    matched (review check_0905180b55ea_2 e) ↔ (e check_0905180b55ea_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_0905180b55ea_2).excluded = .no ∧
      ((e check_0905180b55ea_2).primary "促进民营经济发展工作" = .yes ∨ extensionFact check_0905180b55ea_2 (e check_0905180b55ea_2) = .yes) :=
  review_iff check_0905180b55ea_2 e
example : tests check_0905180b55ea_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第二条（节选）　在自治区行政区域内从事水土保持及其相关活动，适用本条例。
地域与主事项核对
-/
def check_5119914f213f_2 : Rule := ⟨"自治区行政区域内", "从事水土保持及其相关活动", none⟩
theorem rule_5119914f213f_2 (e : Evidence) :
    matched (review check_5119914f213f_2 e) ↔ (e check_5119914f213f_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_5119914f213f_2).excluded = .no ∧
      ((e check_5119914f213f_2).primary "从事水土保持及其相关活动" = .yes ∨ extensionFact check_5119914f213f_2 (e check_5119914f213f_2) = .yes) :=
  review_iff check_5119914f213f_2 e
example : tests check_5119914f213f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文节选
第二条（节选）　本办法适用于自治区行政区域内国有水工程的管理保护。
地域与主事项核对
-/
def check_8611bd47808c_2 : Rule := ⟨"自治区行政区域内", "国有水工程的管理保护", none⟩
theorem rule_8611bd47808c_2 (e : Evidence) :
    matched (review check_8611bd47808c_2 e) ↔ (e check_8611bd47808c_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_8611bd47808c_2).excluded = .no ∧
      ((e check_8611bd47808c_2).primary "国有水工程的管理保护" = .yes ∨ extensionFact check_8611bd47808c_2 (e check_8611bd47808c_2) = .yes) :=
  review_iff check_8611bd47808c_2 e
example : tests check_8611bd47808c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第二条（节选）　本条例适用于自治区行政区域内的江河湖泊、渠道、水库等地表水体以及地下水体的污染防治。
地域与主事项核对
-/
def check_1e405dbf05f4_2 : Rule := ⟨"自治区行政区域内", "的江河湖泊、渠道、水库等地表水体以及地下水体的污染防治", none⟩
theorem rule_1e405dbf05f4_2 (e : Evidence) :
    matched (review check_1e405dbf05f4_2 e) ↔ (e check_1e405dbf05f4_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_1e405dbf05f4_2).excluded = .no ∧
      ((e check_1e405dbf05f4_2).primary "的江河湖泊、渠道、水库等地表水体以及地下水体的污染防治" = .yes ∨ extensionFact check_1e405dbf05f4_2 (e check_1e405dbf05f4_2) = .yes) :=
  review_iff check_1e405dbf05f4_2 e
example : tests check_1e405dbf05f4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第二条（节选）　自治区行政区域内河湖的保护、管理及其相关活动，适用本条例。
地域与主事项核对
-/
def check_9e9a8bd937d9_2 : Rule := ⟨"自治区行政区域内", "河湖的保护、管理及其相关活动", none⟩
theorem rule_9e9a8bd937d9_2 (e : Evidence) :
    matched (review check_9e9a8bd937d9_2 e) ↔ (e check_9e9a8bd937d9_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_9e9a8bd937d9_2).excluded = .no ∧
      ((e check_9e9a8bd937d9_2).primary "河湖的保护、管理及其相关活动" = .yes ∨ extensionFact check_9e9a8bd937d9_2 (e check_9e9a8bd937d9_2) = .yes) :=
  review_iff check_9e9a8bd937d9_2 e
example : tests check_9e9a8bd937d9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第二条（节选）　本条例适用于自治区行政区域内的消防安全和应急救援工作。
地域与主事项核对
-/
def check_f1006d1b24f5_2 : Rule := ⟨"自治区行政区域内", "的消防安全和应急救援工作", none⟩
theorem rule_f1006d1b24f5_2 (e : Evidence) :
    matched (review check_f1006d1b24f5_2 e) ↔ (e check_f1006d1b24f5_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_f1006d1b24f5_2).excluded = .no ∧
      ((e check_f1006d1b24f5_2).primary "的消防安全和应急救援工作" = .yes ∨ extensionFact check_f1006d1b24f5_2 (e check_f1006d1b24f5_2) = .yes) :=
  review_iff check_f1006d1b24f5_2 e
example : tests check_f1006d1b24f5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第二条（节选）　在自治区行政区域内从事煤炭生产、经营、清洁高效利用及相关监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_907ec407a9dd_2 : Rule := ⟨"自治区行政区域内", "从事煤炭生产、经营、清洁高效利用", (some "及相关监督管理活动")⟩
theorem rule_907ec407a9dd_2 (e : Evidence) :
    matched (review check_907ec407a9dd_2 e) ↔ (e check_907ec407a9dd_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_907ec407a9dd_2).excluded = .no ∧
      ((e check_907ec407a9dd_2).primary "从事煤炭生产、经营、清洁高效利用" = .yes ∨ extensionFact check_907ec407a9dd_2 (e check_907ec407a9dd_2) = .yes) :=
  review_iff check_907ec407a9dd_2 e
example : tests check_907ec407a9dd_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第二条（节选）　自治区行政区域内物业的使用、维护、服务及其相关监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_3a4804a65aff_2 : Rule := ⟨"自治区行政区域内", "物业的使用、维护、服务", (some "及其相关监督管理活动")⟩
theorem rule_3a4804a65aff_2 (e : Evidence) :
    matched (review check_3a4804a65aff_2 e) ↔ (e check_3a4804a65aff_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_3a4804a65aff_2).excluded = .no ∧
      ((e check_3a4804a65aff_2).primary "物业的使用、维护、服务" = .yes ∨ extensionFact check_3a4804a65aff_2 (e check_3a4804a65aff_2) = .yes) :=
  review_iff check_3a4804a65aff_2 e
example : tests check_3a4804a65aff_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第二条（节选）　本条例适用于自治区行政区域内生态环境保护及其监督管理活动。
地域和管理活动扩展核对
-/
def check_9dc84a2dd00b_2 : Rule := ⟨"自治区行政区域内", "生态环境保护", (some "及其监督管理活动")⟩
theorem rule_9dc84a2dd00b_2 (e : Evidence) :
    matched (review check_9dc84a2dd00b_2 e) ↔ (e check_9dc84a2dd00b_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_9dc84a2dd00b_2).excluded = .no ∧
      ((e check_9dc84a2dd00b_2).primary "生态环境保护" = .yes ∨ extensionFact check_9dc84a2dd00b_2 (e check_9dc84a2dd00b_2) = .yes) :=
  review_iff check_9dc84a2dd00b_2 e
example : tests check_9dc84a2dd00b_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第二条（节选）　自治区行政区域内电信设施的规划、建设和保护活动，适用本条例。
地域与主事项核对
-/
def check_4ec95f7c3ceb_2 : Rule := ⟨"自治区行政区域内", "电信设施的规划、建设和保护活动", none⟩
theorem rule_4ec95f7c3ceb_2 (e : Evidence) :
    matched (review check_4ec95f7c3ceb_2 e) ↔ (e check_4ec95f7c3ceb_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_4ec95f7c3ceb_2).excluded = .no ∧
      ((e check_4ec95f7c3ceb_2).primary "电信设施的规划、建设和保护活动" = .yes ∨ extensionFact check_4ec95f7c3ceb_2 (e check_4ec95f7c3ceb_2) = .yes) :=
  review_iff check_4ec95f7c3ceb_2 e
example : tests check_4ec95f7c3ceb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第二条（节选）　本条例适用于自治区行政区域内已建或者在建的电力设施，包括发电设施、变电设施和电力线路设施及其有关辅助设施。
地域与主事项核对
-/
def check_cf1ce8b61574_2 : Rule := ⟨"自治区行政区域内", "已建或者在建的电力设施，包括发电设施、变电设施和电力线路设施及其有关辅助设施", none⟩
theorem rule_cf1ce8b61574_2 (e : Evidence) :
    matched (review check_cf1ce8b61574_2 e) ↔ (e check_cf1ce8b61574_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_cf1ce8b61574_2).excluded = .no ∧
      ((e check_cf1ce8b61574_2).primary "已建或者在建的电力设施，包括发电设施、变电设施和电力线路设施及其有关辅助设施" = .yes ∨ extensionFact check_cf1ce8b61574_2 (e check_cf1ce8b61574_2) = .yes) :=
  review_iff check_cf1ce8b61574_2 e
example : tests check_cf1ce8b61574_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第二条（节选）　自治区行政区域内电动自行车的生产、销售、登记、通行、停放、充换电、租赁经营及其相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_9139632c2e46_2 : Rule := ⟨"自治区行政区域内", "电动自行车的生产、销售、登记、通行、停放、充换电、租赁经营", (some "及其相关管理活动")⟩
theorem rule_9139632c2e46_2 (e : Evidence) :
    matched (review check_9139632c2e46_2 e) ↔ (e check_9139632c2e46_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_9139632c2e46_2).excluded = .no ∧
      ((e check_9139632c2e46_2).primary "电动自行车的生产、销售、登记、通行、停放、充换电、租赁经营" = .yes ∨ extensionFact check_9139632c2e46_2 (e check_9139632c2e46_2) = .yes) :=
  review_iff check_9139632c2e46_2 e
example : tests check_9139632c2e46_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第二条（节选）　自治区行政区域内开展矛盾纠纷多元化解工作以及相关活动，适用本条例。
地域与主事项核对
-/
def check_e2f459ca545e_2 : Rule := ⟨"自治区行政区域内", "开展矛盾纠纷多元化解工作以及相关活动", none⟩
theorem rule_e2f459ca545e_2 (e : Evidence) :
    matched (review check_e2f459ca545e_2 e) ↔ (e check_e2f459ca545e_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_e2f459ca545e_2).excluded = .no ∧
      ((e check_e2f459ca545e_2).primary "开展矛盾纠纷多元化解工作以及相关活动" = .yes ∨ extensionFact check_e2f459ca545e_2 (e check_e2f459ca545e_2) = .yes) :=
  review_iff check_e2f459ca545e_2 e
example : tests check_e2f459ca545e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第二条（节选）　自治区行政区域内涉及社会保障卡居民服务一卡通服务管理等活动，适用本条例。
地域与主事项核对
-/
def check_a74ae414596f_2 : Rule := ⟨"自治区行政区域内", "涉及社会保障卡居民服务一卡通服务管理等活动", none⟩
theorem rule_a74ae414596f_2 (e : Evidence) :
    matched (review check_a74ae414596f_2 e) ↔ (e check_a74ae414596f_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_a74ae414596f_2).excluded = .no ∧
      ((e check_a74ae414596f_2).primary "涉及社会保障卡居民服务一卡通服务管理等活动" = .yes ∨ extensionFact check_a74ae414596f_2 (e check_a74ae414596f_2) = .yes) :=
  review_iff check_a74ae414596f_2 e
example : tests check_a74ae414596f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第二条（节选）　自治区行政区域内开展社会信用体系建设，从事社会信用信息管理、守信激励与失信惩戒、信用主体权益保护、信用服务行业规范与发展等活动，适用本条例。
地域与主事项核对
-/
def check_e5e4a3629762_2 : Rule := ⟨"自治区行政区域内", "开展社会信用体系建设，从事社会信用信息管理、守信激励与失信惩戒、信用主体权益保护、信用服务行业规范与发展等活动", none⟩
theorem rule_e5e4a3629762_2 (e : Evidence) :
    matched (review check_e5e4a3629762_2 e) ↔ (e check_e5e4a3629762_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_e5e4a3629762_2).excluded = .no ∧
      ((e check_e5e4a3629762_2).primary "开展社会信用体系建设，从事社会信用信息管理、守信激励与失信惩戒、信用主体权益保护、信用服务行业规范与发展等活动" = .yes ∨ extensionFact check_e5e4a3629762_2 (e check_e5e4a3629762_2) = .yes) :=
  review_iff check_e5e4a3629762_2 e
example : tests check_e5e4a3629762_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第二条（节选）　自治区行政区域内开展社会科学普及活动，适用本条例。
地域与主事项核对
-/
def check_2b2d1807d4ea_2 : Rule := ⟨"自治区行政区域内", "开展社会科学普及活动", none⟩
theorem rule_2b2d1807d4ea_2 (e : Evidence) :
    matched (review check_2b2d1807d4ea_2 e) ↔ (e check_2b2d1807d4ea_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_2b2d1807d4ea_2).excluded = .no ∧
      ((e check_2b2d1807d4ea_2).primary "开展社会科学普及活动" = .yes ∨ extensionFact check_2b2d1807d4ea_2 (e check_2b2d1807d4ea_2) = .yes) :=
  review_iff check_2b2d1807d4ea_2 e
example : tests check_2b2d1807d4ea_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第二条（节选）　在自治区行政区域内普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神的活动，适用本条例。
地域与主事项核对
-/
def check_f6e0eb5eba3b_2 : Rule := ⟨"自治区行政区域内", "普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神的活动", none⟩
theorem rule_f6e0eb5eba3b_2 (e : Evidence) :
    matched (review check_f6e0eb5eba3b_2 e) ↔ (e check_f6e0eb5eba3b_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_f6e0eb5eba3b_2).excluded = .no ∧
      ((e check_f6e0eb5eba3b_2).primary "普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神的活动" = .yes ∨ extensionFact check_f6e0eb5eba3b_2 (e check_f6e0eb5eba3b_2) = .yes) :=
  review_iff check_f6e0eb5eba3b_2 e
example : tests check_f6e0eb5eba3b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第二条（节选）　在自治区行政区域内开展科学技术进步以及相关服务和管理等活动，适用本条例。
地域与主事项核对
-/
def check_455e1f8db19a_2 : Rule := ⟨"自治区行政区域内", "开展科学技术进步以及相关服务和管理等活动", none⟩
theorem rule_455e1f8db19a_2 (e : Evidence) :
    matched (review check_455e1f8db19a_2 e) ↔ (e check_455e1f8db19a_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_455e1f8db19a_2).excluded = .no ∧
      ((e check_455e1f8db19a_2).primary "开展科学技术进步以及相关服务和管理等活动" = .yes ∨ extensionFact check_455e1f8db19a_2 (e check_455e1f8db19a_2) = .yes) :=
  review_iff check_455e1f8db19a_2 e
example : tests check_455e1f8db19a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第二条（节选）　自治区行政区域内筑牢祖国北疆安全稳定屏障促进工作及相关活动，适用本条例。
地域与主事项核对
-/
def check_18b607b76238_2 : Rule := ⟨"自治区行政区域内", "筑牢祖国北疆安全稳定屏障促进工作及相关活动", none⟩
theorem rule_18b607b76238_2 (e : Evidence) :
    matched (review check_18b607b76238_2 e) ↔ (e check_18b607b76238_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_18b607b76238_2).excluded = .no ∧
      ((e check_18b607b76238_2).primary "筑牢祖国北疆安全稳定屏障促进工作及相关活动" = .yes ∨ extensionFact check_18b607b76238_2 (e check_18b607b76238_2) = .yes) :=
  review_iff check_18b607b76238_2 e
example : tests check_18b607b76238_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第二条（节选）　自治区行政区域内从事粮食生产、流通、加工、储备、应急、节约和监督管理等粮食安全保障活动，适用本条例。
地域与主事项核对
-/
def check_feef28811da8_2 : Rule := ⟨"自治区行政区域内", "从事粮食生产、流通、加工、储备、应急、节约和监督管理等粮食安全保障活动", none⟩
theorem rule_feef28811da8_2 (e : Evidence) :
    matched (review check_feef28811da8_2 e) ↔ (e check_feef28811da8_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_feef28811da8_2).excluded = .no ∧
      ((e check_feef28811da8_2).primary "从事粮食生产、流通、加工、储备、应急、节约和监督管理等粮食安全保障活动" = .yes ∨ extensionFact check_feef28811da8_2 (e check_feef28811da8_2) = .yes) :=
  review_iff check_feef28811da8_2 e
example : tests check_feef28811da8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第二条（节选）　自治区行政区域内的老年人权益保障工作及相关活动，适用本条例。
地域与主事项核对
-/
def check_bbafc62abd6b_2 : Rule := ⟨"自治区行政区域内", "的老年人权益保障工作及相关活动", none⟩
theorem rule_bbafc62abd6b_2 (e : Evidence) :
    matched (review check_bbafc62abd6b_2 e) ↔ (e check_bbafc62abd6b_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_bbafc62abd6b_2).excluded = .no ∧
      ((e check_bbafc62abd6b_2).primary "的老年人权益保障工作及相关活动" = .yes ∨ extensionFact check_bbafc62abd6b_2 (e check_bbafc62abd6b_2) = .yes) :=
  review_iff check_bbafc62abd6b_2 e
example : tests check_bbafc62abd6b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第二条（节选）　自治区行政区域内肉业高质量发展促进工作及相关活动适用本条例。
地域与主事项核对
-/
def check_8c196b277867_2 : Rule := ⟨"自治区行政区域内", "肉业高质量发展促进工作及相关活动", none⟩
theorem rule_8c196b277867_2 (e : Evidence) :
    matched (review check_8c196b277867_2 e) ↔ (e check_8c196b277867_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_8c196b277867_2).excluded = .no ∧
      ((e check_8c196b277867_2).primary "肉业高质量发展促进工作及相关活动" = .yes ∨ extensionFact check_8c196b277867_2 (e check_8c196b277867_2) = .yes) :=
  review_iff check_8c196b277867_2 e
example : tests check_8c196b277867_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第二条（节选）　自治区行政区域内节约用水（以下简称节水）及其监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_ca4ab8dafed7_2 : Rule := ⟨"自治区行政区域内", "节约用水（以下简称节水）", (some "及其监督管理活动")⟩
theorem rule_ca4ab8dafed7_2 (e : Evidence) :
    matched (review check_ca4ab8dafed7_2 e) ↔ (e check_ca4ab8dafed7_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_ca4ab8dafed7_2).excluded = .no ∧
      ((e check_ca4ab8dafed7_2).primary "节约用水（以下简称节水）" = .yes ∨ extensionFact check_ca4ab8dafed7_2 (e check_ca4ab8dafed7_2) = .yes) :=
  review_iff check_ca4ab8dafed7_2 e
example : tests check_ca4ab8dafed7_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第二条（节选）　自治区行政区域内从事草原规划、建设、保护、利用和管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_0a9b6a3c3d84_2 : Rule := ⟨"自治区行政区域内", "从事草原规划、建设、保护、利用", (some "和管理活动")⟩
theorem rule_0a9b6a3c3d84_2 (e : Evidence) :
    matched (review check_0a9b6a3c3d84_2 e) ↔ (e check_0a9b6a3c3d84_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_0a9b6a3c3d84_2).excluded = .no ∧
      ((e check_0a9b6a3c3d84_2).primary "从事草原规划、建设、保护、利用" = .yes ∨ extensionFact check_0a9b6a3c3d84_2 (e check_0a9b6a3c3d84_2) = .yes) :=
  review_iff check_0a9b6a3c3d84_2 e
example : tests check_0a9b6a3c3d84_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第二条（节选）　在自治区行政区域内从事土地沙化的预防、沙化土地的治理和开发利用活动，适用本条例。
地域与主事项核对
-/
def check_25760ed43daa_2 : Rule := ⟨"自治区行政区域内", "从事土地沙化的预防、沙化土地的治理和开发利用活动", none⟩
theorem rule_25760ed43daa_2 (e : Evidence) :
    matched (review check_25760ed43daa_2 e) ↔ (e check_25760ed43daa_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_25760ed43daa_2).excluded = .no ∧
      ((e check_25760ed43daa_2).primary "从事土地沙化的预防、沙化土地的治理和开发利用活动" = .yes ∨ extensionFact check_25760ed43daa_2 (e check_25760ed43daa_2) = .yes) :=
  review_iff check_25760ed43daa_2 e
example : tests check_25760ed43daa_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第二条（节选）　自治区行政区域内非物质文化遗产的调查、保存、传承、传播、利用等保护活动及相关管理工作，适用本条例。
地域和管理活动扩展核对
-/
def check_6aff1fe5dfaf_2 : Rule := ⟨"自治区行政区域内", "非物质文化遗产的调查、保存、传承、传播、利用等保护活动", (some "及相关管理工作")⟩
theorem rule_6aff1fe5dfaf_2 (e : Evidence) :
    matched (review check_6aff1fe5dfaf_2 e) ↔ (e check_6aff1fe5dfaf_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_6aff1fe5dfaf_2).excluded = .no ∧
      ((e check_6aff1fe5dfaf_2).primary "非物质文化遗产的调查、保存、传承、传播、利用等保护活动" = .yes ∨ extensionFact check_6aff1fe5dfaf_2 (e check_6aff1fe5dfaf_2) = .yes) :=
  review_iff check_6aff1fe5dfaf_2 e
example : tests check_6aff1fe5dfaf_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第二条（节选）　自治区行政区域内革命文物的调查认定、保护管理和传承利用等活动，适用本条例。
地域与主事项核对
-/
def check_2076cf565ee9_2 : Rule := ⟨"自治区行政区域内", "革命文物的调查认定、保护管理和传承利用等活动", none⟩
theorem rule_2076cf565ee9_2 (e : Evidence) :
    matched (review check_2076cf565ee9_2 e) ↔ (e check_2076cf565ee9_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_2076cf565ee9_2).excluded = .no ∧
      ((e check_2076cf565ee9_2).primary "革命文物的调查认定、保护管理和传承利用等活动" = .yes ∨ extensionFact check_2076cf565ee9_2 (e check_2076cf565ee9_2) = .yes) :=
  review_iff check_2076cf565ee9_2 e
example : tests check_2076cf565ee9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第二条（节选）　本条例适用于自治区行政区域内各级人民政府、各部门、各单位实施事前绩效评估、绩效目标管理、绩效运行监控、绩效评价、绩效结果应用、绩效管理监督等预算绩效管理活动。
地域与主事项核对
-/
def check_dab818efd14d_2 : Rule := ⟨"自治区行政区域内", "各级人民政府、各部门、各单位实施事前绩效评估、绩效目标管理、绩效运行监控、绩效评价、绩效结果应用、绩效管理监督等预算绩效管理活动", none⟩
theorem rule_dab818efd14d_2 (e : Evidence) :
    matched (review check_dab818efd14d_2 e) ↔ (e check_dab818efd14d_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_dab818efd14d_2).excluded = .no ∧
      ((e check_dab818efd14d_2).primary "各级人民政府、各部门、各单位实施事前绩效评估、绩效目标管理、绩效运行监控、绩效评价、绩效结果应用、绩效管理监督等预算绩效管理活动" = .yes ∨ extensionFact check_dab818efd14d_2 (e check_dab818efd14d_2) = .yes) :=
  review_iff check_dab818efd14d_2 e
example : tests check_dab818efd14d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第二条（节选）　自治区行政区域内食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营及其监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_0c1b0e5c5225_2 : Rule := ⟨"自治区行政区域内", "食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营", (some "及其监督管理")⟩
theorem rule_0c1b0e5c5225_2 (e : Evidence) :
    matched (review check_0c1b0e5c5225_2 e) ↔ (e check_0c1b0e5c5225_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_0c1b0e5c5225_2).excluded = .no ∧
      ((e check_0c1b0e5c5225_2).primary "食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营" = .yes ∨ extensionFact check_0c1b0e5c5225_2 (e check_0c1b0e5c5225_2) = .yes) :=
  review_iff check_0c1b0e5c5225_2 e
example : tests check_0c1b0e5c5225_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第二条（节选）　自治区行政区域内高速公路的规划、建设、养护、经营、使用和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_3e52f676acb8_2 : Rule := ⟨"自治区行政区域内", "高速公路的规划、建设、养护、经营、使用", (some "和管理")⟩
theorem rule_3e52f676acb8_2 (e : Evidence) :
    matched (review check_3e52f676acb8_2 e) ↔ (e check_3e52f676acb8_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_3e52f676acb8_2).excluded = .no ∧
      ((e check_3e52f676acb8_2).primary "高速公路的规划、建设、养护、经营、使用" = .yes ∨ extensionFact check_3e52f676acb8_2 (e check_3e52f676acb8_2) = .yes) :=
  review_iff check_3e52f676acb8_2 e
example : tests check_3e52f676acb8_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第二条（节选）　在自治区行政区域内从事黑土地保护、利用和相关治理、修复等活动，适用本条例。
地域与主事项核对
-/
def check_25dcaf5699e7_2 : Rule := ⟨"自治区行政区域内", "从事黑土地保护、利用和相关治理、修复等活动", none⟩
theorem rule_25dcaf5699e7_2 (e : Evidence) :
    matched (review check_25dcaf5699e7_2 e) ↔ (e check_25dcaf5699e7_2).withinArea "自治区行政区域内" = .yes ∧
      (e check_25dcaf5699e7_2).excluded = .no ∧
      ((e check_25dcaf5699e7_2).primary "从事黑土地保护、利用和相关治理、修复等活动" = .yes ∨ extensionFact check_25dcaf5699e7_2 (e check_25dcaf5699e7_2) = .yes) :=
  review_iff check_25dcaf5699e7_2 e
example : tests check_25dcaf5699e7_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
