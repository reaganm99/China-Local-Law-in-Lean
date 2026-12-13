import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第四条（节选）　代表通过视察、座谈、走访等形式，在深入实际，调查研究的基础上，对有关机关和组织各方面的工作积极提出建议、批评和意见。
机构职责、服务范围及款项承担
-/
-- 核对原文列明的调研方式。第一项取「代表」这类主体或条件，第二项取「视察」这类对应事项。
def listedPair_e9a340d2d2fb_4 (scope item : String) : Bool :=
  (["代表"] : List String).contains scope && (["视察", "座谈", "走访"] : List String).contains item
theorem rule_e9a340d2d2fb_4 (s i : String) :
    listedPair_e9a340d2d2fb_4 s i = true ↔ s ∈ (["代表"] : List String) ∧ i ∈ (["视察", "座谈", "走访"] : List String) := by
  simp only [listedPair_e9a340d2d2fb_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e9a340d2d2fb_4 "代表" "视察" = true := by decide
example : listedPair_e9a340d2d2fb_4 "代表" "走访" = true := by decide
example : listedPair_e9a340d2d2fb_4 "代表" "未列事项" = false := by decide
example : listedPair_e9a340d2d2fb_4 "未列对象" "走访" = false := by decide

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第十九条（节选）　主席团决定按代表建议、批评和意见处理的代表议案，按《辽宁省人民代表大会代表建议、批评和意见工作条例》的规定办理。
机构职责、服务范围及款项承担
-/
-- 须由主席团决定按代表建议批评和意见处理，核对办理依据。第一项取「代表议案」这类主体或条件，第二项取「《辽宁省人民代表大会代表建议」这类对应事项。
def listedPair_a0b54798f6c9_19 (scope item : String) : Bool :=
  (["代表议案"] : List String).contains scope && (["《辽宁省人民代表大会代表建议", "批评和意见工作条例》"] : List String).contains item
theorem rule_a0b54798f6c9_19 (s i : String) :
    listedPair_a0b54798f6c9_19 s i = true ↔ s ∈ (["代表议案"] : List String) ∧ i ∈ (["《辽宁省人民代表大会代表建议", "批评和意见工作条例》"] : List String) := by
  simp only [listedPair_a0b54798f6c9_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a0b54798f6c9_19 "代表议案" "《辽宁省人民代表大会代表建议" = true := by decide
example : listedPair_a0b54798f6c9_19 "代表议案" "批评和意见工作条例》" = true := by decide
example : listedPair_a0b54798f6c9_19 "代表议案" "未列事项" = false := by decide
example : listedPair_a0b54798f6c9_19 "未列对象" "批评和意见工作条例》" = false := by decide

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第十六条（节选）　文职辅警依法协助公安机关非执法岗位人民警察开展行政管理、技术支持、警务保障等工作。
机构职责、服务范围及款项承担
-/
-- 限协助公安机关非执法岗位人民警察的工作范围。第一项取「文职辅警」这类主体或条件，第二项取「行政管理」这类对应事项。
def listedPair_5a79a9060513_16 (scope item : String) : Bool :=
  (["文职辅警"] : List String).contains scope && (["行政管理", "技术支持", "警务保障"] : List String).contains item
theorem rule_5a79a9060513_16 (s i : String) :
    listedPair_5a79a9060513_16 s i = true ↔ s ∈ (["文职辅警"] : List String) ∧ i ∈ (["行政管理", "技术支持", "警务保障"] : List String) := by
  simp only [listedPair_5a79a9060513_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5a79a9060513_16 "文职辅警" "行政管理" = true := by decide
example : listedPair_5a79a9060513_16 "文职辅警" "警务保障" = true := by decide
example : listedPair_5a79a9060513_16 "文职辅警" "未列事项" = false := by decide
example : listedPair_5a79a9060513_16 "未列对象" "警务保障" = false := by decide

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第二十四条（节选）　社区养老服务主要是依托社区养老服务设施，为老年人提供日间照护、短期托养、助餐等服务以及其他支持性服务。
机构职责、服务范围及款项承担
-/
-- 针对老年人并依托社区养老设施的服务类型。第一项取「社区养老服务」这类主体或条件，第二项取「日间照护」这类对应事项。
def listedPair_a83ad8cdf931_24 (scope item : String) : Bool :=
  (["社区养老服务"] : List String).contains scope && (["日间照护", "短期托养", "助餐"] : List String).contains item
theorem rule_a83ad8cdf931_24 (s i : String) :
    listedPair_a83ad8cdf931_24 s i = true ↔ s ∈ (["社区养老服务"] : List String) ∧ i ∈ (["日间照护", "短期托养", "助餐"] : List String) := by
  simp only [listedPair_a83ad8cdf931_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a83ad8cdf931_24 "社区养老服务" "日间照护" = true := by decide
example : listedPair_a83ad8cdf931_24 "社区养老服务" "助餐" = true := by decide
example : listedPair_a83ad8cdf931_24 "社区养老服务" "未列事项" = false := by decide
example : listedPair_a83ad8cdf931_24 "未列对象" "助餐" = false := by decide

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第十三条（节选）　劳动监察采取举报专查、日常检查、专项检查和年度检查等方式进行。
机构职责、服务范围及款项承担
-/
-- 仅核对检查方式。第一项取「劳动监察」这类主体或条件，第二项取「举报专查」这类对应事项。
def listedPair_507fe8d4dca0_13 (scope item : String) : Bool :=
  (["劳动监察"] : List String).contains scope && (["举报专查", "日常检查", "专项检查", "年度检查"] : List String).contains item
theorem rule_507fe8d4dca0_13 (s i : String) :
    listedPair_507fe8d4dca0_13 s i = true ↔ s ∈ (["劳动监察"] : List String) ∧ i ∈ (["举报专查", "日常检查", "专项检查", "年度检查"] : List String) := by
  simp only [listedPair_507fe8d4dca0_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_507fe8d4dca0_13 "劳动监察" "举报专查" = true := by decide
example : listedPair_507fe8d4dca0_13 "劳动监察" "年度检查" = true := by decide
example : listedPair_507fe8d4dca0_13 "劳动监察" "未列事项" = false := by decide
example : listedPair_507fe8d4dca0_13 "未列对象" "年度检查" = false := by decide

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第四条（节选）　使用标准地名、保护地名标志是单位和每个公民应尽的义务。
机构职责、服务范围及款项承担
-/
-- 核对应履行的两项地名义务。第一项取「单位」这类主体或条件，第二项取「使用标准地名」这类对应事项。
def listedPair_30a7c90e68c7_4 (scope item : String) : Bool :=
  (["单位", "公民"] : List String).contains scope && (["使用标准地名", "保护地名标志"] : List String).contains item
theorem rule_30a7c90e68c7_4 (s i : String) :
    listedPair_30a7c90e68c7_4 s i = true ↔ s ∈ (["单位", "公民"] : List String) ∧ i ∈ (["使用标准地名", "保护地名标志"] : List String) := by
  simp only [listedPair_30a7c90e68c7_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_30a7c90e68c7_4 "单位" "使用标准地名" = true := by decide
example : listedPair_30a7c90e68c7_4 "公民" "保护地名标志" = true := by decide
example : listedPair_30a7c90e68c7_4 "单位" "未列事项" = false := by decide
example : listedPair_30a7c90e68c7_4 "未列对象" "保护地名标志" = false := by decide

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第十六条（节选）　申请地名命名、更名，应填写《地名命名更名申报表》，并附文字说明材料。
机构职责、服务范围及款项承担
-/
-- 申请地名所列两类材料须同时提交，逐一核对材料种类。第一项取「命名」这类主体或条件，第二项取「《地名命名更名申报表》」这类对应事项。
def listedPair_30a7c90e68c7_16 (scope item : String) : Bool :=
  (["命名", "更名"] : List String).contains scope && (["《地名命名更名申报表》", "文字说明材料"] : List String).contains item
theorem rule_30a7c90e68c7_16 (s i : String) :
    listedPair_30a7c90e68c7_16 s i = true ↔ s ∈ (["命名", "更名"] : List String) ∧ i ∈ (["《地名命名更名申报表》", "文字说明材料"] : List String) := by
  simp only [listedPair_30a7c90e68c7_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_30a7c90e68c7_16 "命名" "《地名命名更名申报表》" = true := by decide
example : listedPair_30a7c90e68c7_16 "更名" "文字说明材料" = true := by decide
example : listedPair_30a7c90e68c7_16 "命名" "未列事项" = false := by decide
example : listedPair_30a7c90e68c7_16 "未列对象" "文字说明材料" = false := by decide

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第二十七条（节选）　生产经营单位在发生合并、分立、解散、破产、转让等情形时，其相关单位主要负责人应当首先明确安全生产责任，落实重大危险源和生产安全事故隐患监控治理责任。
机构职责、服务范围及款项承担
-/
-- 仅核对单位发生变化的列举情形，具体责任另核。第一项取「生产经营单位」这类主体或条件，第二项取「合并」这类对应事项。
def listedPair_bc112a34703f_27 (scope item : String) : Bool :=
  (["生产经营单位"] : List String).contains scope && (["合并", "分立", "解散", "破产", "转让"] : List String).contains item
theorem rule_bc112a34703f_27 (s i : String) :
    listedPair_bc112a34703f_27 s i = true ↔ s ∈ (["生产经营单位"] : List String) ∧ i ∈ (["合并", "分立", "解散", "破产", "转让"] : List String) := by
  simp only [listedPair_bc112a34703f_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bc112a34703f_27 "生产经营单位" "合并" = true := by decide
example : listedPair_bc112a34703f_27 "生产经营单位" "转让" = true := by decide
example : listedPair_bc112a34703f_27 "生产经营单位" "未列事项" = false := by decide
example : listedPair_bc112a34703f_27 "未列对象" "转让" = false := by decide

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第三十六条（节选）　矿长（含矿务局长、矿山公司经理，下同）是矿山安全生产的第一责任者，对本企业的安全生产全面负责。
机构职责、服务范围及款项承担
-/
-- 核对矿山安全生产的责任主体范围。第一项取「矿长」这类主体或条件，第二项取「第一责任者」这类对应事项。
def listedPair_8b7aaf407bf8_36 (scope item : String) : Bool :=
  (["矿长", "矿务局长", "矿山公司经理"] : List String).contains scope && (["第一责任者"] : List String).contains item
theorem rule_8b7aaf407bf8_36 (s i : String) :
    listedPair_8b7aaf407bf8_36 s i = true ↔ s ∈ (["矿长", "矿务局长", "矿山公司经理"] : List String) ∧ i ∈ (["第一责任者"] : List String) := by
  simp only [listedPair_8b7aaf407bf8_36, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8b7aaf407bf8_36 "矿长" "第一责任者" = true := by decide
example : listedPair_8b7aaf407bf8_36 "矿山公司经理" "第一责任者" = true := by decide
example : listedPair_8b7aaf407bf8_36 "矿长" "未列事项" = false := by decide
example : listedPair_8b7aaf407bf8_36 "未列对象" "第一责任者" = false := by decide

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第十五条（节选）　对生产领域涉案物品，按完工程度和成本折合计算。
机构职责、服务范围及款项承担
-/
-- 核对折合计算的两项依据，不虚设具体折算率。第一项取「生产领域涉案物品」这类主体或条件，第二项取「完工程度」这类对应事项。
def listedPair_a171c15d6162_15 (scope item : String) : Bool :=
  (["生产领域涉案物品"] : List String).contains scope && (["完工程度", "成本"] : List String).contains item
theorem rule_a171c15d6162_15 (s i : String) :
    listedPair_a171c15d6162_15 s i = true ↔ s ∈ (["生产领域涉案物品"] : List String) ∧ i ∈ (["完工程度", "成本"] : List String) := by
  simp only [listedPair_a171c15d6162_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a171c15d6162_15 "生产领域涉案物品" "完工程度" = true := by decide
example : listedPair_a171c15d6162_15 "生产领域涉案物品" "成本" = true := by decide
example : listedPair_a171c15d6162_15 "生产领域涉案物品" "未列事项" = false := by decide
example : listedPair_a171c15d6162_15 "未列对象" "成本" = false := by decide

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第十六条（节选）　对已使用或已陈旧的涉案物品，按成新率、尚存使用价值或残值折合计算。
机构职责、服务范围及款项承担
-/
-- 核对涉案物品类型与折合计算的相关依据。第一项取「已使用」这类主体或条件，第二项取「成新率」这类对应事项。
def listedPair_a171c15d6162_16 (scope item : String) : Bool :=
  (["已使用", "已陈旧"] : List String).contains scope && (["成新率", "尚存使用价值", "残值"] : List String).contains item
theorem rule_a171c15d6162_16 (s i : String) :
    listedPair_a171c15d6162_16 s i = true ↔ s ∈ (["已使用", "已陈旧"] : List String) ∧ i ∈ (["成新率", "尚存使用价值", "残值"] : List String) := by
  simp only [listedPair_a171c15d6162_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a171c15d6162_16 "已使用" "成新率" = true := by decide
example : listedPair_a171c15d6162_16 "已陈旧" "残值" = true := by decide
example : listedPair_a171c15d6162_16 "已使用" "未列事项" = false := by decide
example : listedPair_a171c15d6162_16 "未列对象" "残值" = false := by decide

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第十五条（节选）　渔船证件不准买卖、出租、转让、涂改和擅自制造。
机构职责、服务范围及款项承担
-/
-- 核对证件所涉禁止行为。第一项取「渔船证件」这类主体或条件，第二项取「买卖」这类对应事项。
def listedPair_4b4d8eff6f11_15 (scope item : String) : Bool :=
  (["渔船证件"] : List String).contains scope && (["买卖", "出租", "转让", "涂改", "擅自制造"] : List String).contains item
theorem rule_4b4d8eff6f11_15 (s i : String) :
    listedPair_4b4d8eff6f11_15 s i = true ↔ s ∈ (["渔船证件"] : List String) ∧ i ∈ (["买卖", "出租", "转让", "涂改", "擅自制造"] : List String) := by
  simp only [listedPair_4b4d8eff6f11_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4b4d8eff6f11_15 "渔船证件" "买卖" = true := by decide
example : listedPair_4b4d8eff6f11_15 "渔船证件" "擅自制造" = true := by decide
example : listedPair_4b4d8eff6f11_15 "渔船证件" "未列事项" = false := by decide
example : listedPair_4b4d8eff6f11_15 "未列对象" "擅自制造" = false := by decide

end LocalLaw.Supplement
