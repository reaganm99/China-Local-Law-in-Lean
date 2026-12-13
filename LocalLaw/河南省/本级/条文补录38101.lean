import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第七十七条（节选）　支持黄河流域城市融入一带一路建设，协同推进空中、陆上、网上、海上丝绸之路，发挥郑州航空港经济综合实验区、中国（河南）自由贸易试验区等国家战略平台功能，推动中欧班列（郑州）运贸一体化发展，构建完善的跨境电商、跨国采购生态圈和产业链，打造创新开放和绿色发展的黄河经济带。
区域协作及地方政策中明确对应的对象与事项
-/
-- 融入一带一路建设中的丝绸之路协同方向。第一项取「黄河流域城市」这类主体或条件，第二项取「空中」这类对应事项。
def listedPair_4cc19201a494_77 (scope item : String) : Bool :=
  (["黄河流域城市"] : List String).contains scope && (["空中", "陆上", "网上", "海上"] : List String).contains item
theorem rule_4cc19201a494_77 (s i : String) :
    listedPair_4cc19201a494_77 s i = true ↔ s ∈ (["黄河流域城市"] : List String) ∧ i ∈ (["空中", "陆上", "网上", "海上"] : List String) := by
  simp only [listedPair_4cc19201a494_77, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4cc19201a494_77 "黄河流域城市" "空中" = true := by decide
example : listedPair_4cc19201a494_77 "黄河流域城市" "海上" = true := by decide
example : listedPair_4cc19201a494_77 "黄河流域城市" "未列事项" = false := by decide
example : listedPair_4cc19201a494_77 "未列对象" "海上" = false := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第八十七条（节选）　济源示范区、郑州航空港区参照设区的市管理。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对参照管理的层级。第一项取「济源示范区」这类主体或条件，第二项取「设区的市」这类对应事项。
def listedPair_59572cad7cb7_87 (scope item : String) : Bool :=
  (["济源示范区", "郑州航空港区"] : List String).contains scope && (["设区的市"] : List String).contains item
theorem rule_59572cad7cb7_87 (s i : String) :
    listedPair_59572cad7cb7_87 s i = true ↔ s ∈ (["济源示范区", "郑州航空港区"] : List String) ∧ i ∈ (["设区的市"] : List String) := by
  simp only [listedPair_59572cad7cb7_87, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_59572cad7cb7_87 "济源示范区" "设区的市" = true := by decide
example : listedPair_59572cad7cb7_87 "郑州航空港区" "设区的市" = true := by decide
example : listedPair_59572cad7cb7_87 "济源示范区" "未列事项" = false := by decide
example : listedPair_59572cad7cb7_87 "未列对象" "设区的市" = false := by decide

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第十一条（节选）　探索体制机制创新，授权实验区设立具有特定管理职能的法定机构。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限获授权可设立的机构类别。第一项取「实验区」这类主体或条件，第二项取「具有特定管理职能的法定机构」这类对应事项。
def listedPair_06a9b1e47c9b_11 (scope item : String) : Bool :=
  (["实验区"] : List String).contains scope && (["具有特定管理职能的法定机构"] : List String).contains item
theorem rule_06a9b1e47c9b_11 (s i : String) :
    listedPair_06a9b1e47c9b_11 s i = true ↔ s ∈ (["实验区"] : List String) ∧ i ∈ (["具有特定管理职能的法定机构"] : List String) := by
  simp only [listedPair_06a9b1e47c9b_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_06a9b1e47c9b_11 "实验区" "具有特定管理职能的法定机构" = true := by decide
example : listedPair_06a9b1e47c9b_11 "实验区" "具有特定管理职能的法定机构" = true := by decide
example : listedPair_06a9b1e47c9b_11 "实验区" "未列事项" = false := by decide
example : listedPair_06a9b1e47c9b_11 "未列对象" "具有特定管理职能的法定机构" = false := by decide

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第三十二条（节选）　实验区发展跨境电子商务，探索跨境电子商务新规则、新标准，完善海关监管、税收征退、跨境支付、信息物流等支撑系统，提供便捷高效的配套服务。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对实验区拟完善的领域。第一项取「跨境电子商务」这类主体或条件，第二项取「海关监管」这类对应事项。
def listedPair_06a9b1e47c9b_32 (scope item : String) : Bool :=
  (["跨境电子商务"] : List String).contains scope && (["海关监管", "税收征退", "跨境支付", "信息物流"] : List String).contains item
theorem rule_06a9b1e47c9b_32 (s i : String) :
    listedPair_06a9b1e47c9b_32 s i = true ↔ s ∈ (["跨境电子商务"] : List String) ∧ i ∈ (["海关监管", "税收征退", "跨境支付", "信息物流"] : List String) := by
  simp only [listedPair_06a9b1e47c9b_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_06a9b1e47c9b_32 "跨境电子商务" "海关监管" = true := by decide
example : listedPair_06a9b1e47c9b_32 "跨境电子商务" "信息物流" = true := by decide
example : listedPair_06a9b1e47c9b_32 "跨境电子商务" "未列事项" = false := by decide
example : listedPair_06a9b1e47c9b_32 "未列对象" "信息物流" = false := by decide

end LocalLaw.Supplement
