import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第三条（节选）　自贸试验区以制度创新为核心，以可复制可推广为基本要求，服务共建"一带一路"，推进西部大开发形成新格局、黄河流域生态保护和高质量发展，加大西部地区门户城市开放力度，建设全面改革开放试验田、内陆改革开放高地、"一带一路"经济合作和人文交流重要支点。
区域协作及地方政策中明确对应的对象与事项
-/
-- 逐项核对制度创新的基本要求。第一项取「自贸试验区」这类主体或条件，第二项取「可复制」这类对应事项。
def listedPair_614625c854e5_3 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["可复制", "可推广"] : List String).contains item
theorem rule_614625c854e5_3 (s i : String) :
    listedPair_614625c854e5_3 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["可复制", "可推广"] : List String) := by
  simp only [listedPair_614625c854e5_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_614625c854e5_3 "自贸试验区" "可复制" = true := by decide
example : listedPair_614625c854e5_3 "自贸试验区" "可推广" = true := by decide
example : listedPair_614625c854e5_3 "自贸试验区" "未列事项" = false := by decide
example : listedPair_614625c854e5_3 "未列对象" "可推广" = false := by decide

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第四十条（节选）　自贸试验区应当与"一带一路"沿线国家共同建设经贸合作区、产业聚集区、农业合作区等园区，探索"两国双园"国际产能合作新模式，在海关、边检、原产地证书、物流、金融等方面为符合条件的境外合作提供便利。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限与一带一路沿线国家应共同建设的园区。第一项取「沿线国家」这类主体或条件，第二项取「经贸合作区」这类对应事项。
def listedPair_614625c854e5_40 (scope item : String) : Bool :=
  (["沿线国家"] : List String).contains scope && (["经贸合作区", "产业聚集区", "农业合作区"] : List String).contains item
theorem rule_614625c854e5_40 (s i : String) :
    listedPair_614625c854e5_40 s i = true ↔ s ∈ (["沿线国家"] : List String) ∧ i ∈ (["经贸合作区", "产业聚集区", "农业合作区"] : List String) := by
  simp only [listedPair_614625c854e5_40, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_614625c854e5_40 "沿线国家" "经贸合作区" = true := by decide
example : listedPair_614625c854e5_40 "沿线国家" "农业合作区" = true := by decide
example : listedPair_614625c854e5_40 "沿线国家" "未列事项" = false := by decide
example : listedPair_614625c854e5_40 "未列对象" "农业合作区" = false := by decide

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第四十一条（节选）　支持自贸试验区内企业面向"一带一路"沿线国家开展服务外包，在境外设立分支机构、建立国际（离岸）接包中心以及研发中心，促进外贸增长方式转变。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对面向沿线国家开展服务外包所支持的境外机构。第一项取「自贸试验区内企业」这类主体或条件，第二项取「分支机构」这类对应事项。
def listedPair_614625c854e5_41 (scope item : String) : Bool :=
  (["自贸试验区内企业"] : List String).contains scope && (["分支机构", "国际（离岸）接包中心"] : List String).contains item
theorem rule_614625c854e5_41 (s i : String) :
    listedPair_614625c854e5_41 s i = true ↔ s ∈ (["自贸试验区内企业"] : List String) ∧ i ∈ (["分支机构", "国际（离岸）接包中心"] : List String) := by
  simp only [listedPair_614625c854e5_41, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_614625c854e5_41 "自贸试验区内企业" "分支机构" = true := by decide
example : listedPair_614625c854e5_41 "自贸试验区内企业" "国际（离岸）接包中心" = true := by decide
example : listedPair_614625c854e5_41 "自贸试验区内企业" "未列事项" = false := by decide
example : listedPair_614625c854e5_41 "未列对象" "国际（离岸）接包中心" = false := by decide

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第四十八条（节选）　支持自贸试验区开展与"一带一路"沿线国家旅游合作，开发丝绸之路起点旅游走廊和精品旅游线路，推动旅游与研学、工业、文化、商业、生态、中医药等相融合的新业态发展。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限丝绸之路起点旅游合作项目。第一项取「沿线国家」这类主体或条件，第二项取「旅游走廊」这类对应事项。
def listedPair_614625c854e5_48 (scope item : String) : Bool :=
  (["沿线国家"] : List String).contains scope && (["旅游走廊", "精品旅游线路"] : List String).contains item
theorem rule_614625c854e5_48 (s i : String) :
    listedPair_614625c854e5_48 s i = true ↔ s ∈ (["沿线国家"] : List String) ∧ i ∈ (["旅游走廊", "精品旅游线路"] : List String) := by
  simp only [listedPair_614625c854e5_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_614625c854e5_48 "沿线国家" "旅游走廊" = true := by decide
example : listedPair_614625c854e5_48 "沿线国家" "精品旅游线路" = true := by decide
example : listedPair_614625c854e5_48 "沿线国家" "未列事项" = false := by decide
example : listedPair_614625c854e5_48 "未列对象" "精品旅游线路" = false := by decide

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第五十三条（节选）　自贸试验区建立与关中平原城市群联动发展工作机制，开展交通互联、产业互动、资源开放、服务共享、污染共治，推动关中平原城市群整体发展水平的提升。
区域协作及地方政策中明确对应的对象与事项
-/
-- 联动发展机制的工作事项。第一项取「关中平原城市群」这类主体或条件，第二项取「交通互联」这类对应事项。
def listedPair_614625c854e5_53 (scope item : String) : Bool :=
  (["关中平原城市群"] : List String).contains scope && (["交通互联", "产业互动", "资源开放", "服务共享", "污染共治"] : List String).contains item
theorem rule_614625c854e5_53 (s i : String) :
    listedPair_614625c854e5_53 s i = true ↔ s ∈ (["关中平原城市群"] : List String) ∧ i ∈ (["交通互联", "产业互动", "资源开放", "服务共享", "污染共治"] : List String) := by
  simp only [listedPair_614625c854e5_53, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_614625c854e5_53 "关中平原城市群" "交通互联" = true := by decide
example : listedPair_614625c854e5_53 "关中平原城市群" "污染共治" = true := by decide
example : listedPair_614625c854e5_53 "关中平原城市群" "未列事项" = false := by decide
example : listedPair_614625c854e5_53 "未列对象" "污染共治" = false := by decide

end LocalLaw.Supplement
