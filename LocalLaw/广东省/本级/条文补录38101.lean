import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第七条（节选）　省人民政府自贸试验区工作领导小组负责统筹研究自贸试验区政策、发展规划，研究决定自贸试验区发展重大问题，统筹指导改革试点任务。
区域协作及地方政策中明确对应的对象与事项
-/
-- 列明工作领导小组统筹研究的事项。第一项取「省人民政府自贸试验区工作领导小组」这类主体或条件，第二项取「自贸试验区政策」这类对应事项。
def listedPair_15853e7aa7af_7 (scope item : String) : Bool :=
  (["省人民政府自贸试验区工作领导小组"] : List String).contains scope && (["自贸试验区政策", "发展规划"] : List String).contains item
theorem rule_15853e7aa7af_7 (s i : String) :
    listedPair_15853e7aa7af_7 s i = true ↔ s ∈ (["省人民政府自贸试验区工作领导小组"] : List String) ∧ i ∈ (["自贸试验区政策", "发展规划"] : List String) := by
  simp only [listedPair_15853e7aa7af_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_15853e7aa7af_7 "省人民政府自贸试验区工作领导小组" "自贸试验区政策" = true := by decide
example : listedPair_15853e7aa7af_7 "省人民政府自贸试验区工作领导小组" "发展规划" = true := by decide
example : listedPair_15853e7aa7af_7 "省人民政府自贸试验区工作领导小组" "未列事项" = false := by decide
example : listedPair_15853e7aa7af_7 "未列对象" "发展规划" = false := by decide

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第三十条（节选）　广州南沙新区片区重点发展航运物流、特色金融、国际商贸、高端制造等产业，建设以生产性服务业为主导的现代产业新高地和具有世界先进水平的综合服务枢纽。
区域协作及地方政策中明确对应的对象与事项
-/
-- 列明片区重点发展产业。第一项取「广州南沙新区片区」这类主体或条件，第二项取「航运物流」这类对应事项。
def listedPair_15853e7aa7af_30 (scope item : String) : Bool :=
  (["广州南沙新区片区"] : List String).contains scope && (["航运物流", "特色金融", "国际商贸", "高端制造"] : List String).contains item
theorem rule_15853e7aa7af_30 (s i : String) :
    listedPair_15853e7aa7af_30 s i = true ↔ s ∈ (["广州南沙新区片区"] : List String) ∧ i ∈ (["航运物流", "特色金融", "国际商贸", "高端制造"] : List String) := by
  simp only [listedPair_15853e7aa7af_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_15853e7aa7af_30 "广州南沙新区片区" "航运物流" = true := by decide
example : listedPair_15853e7aa7af_30 "广州南沙新区片区" "高端制造" = true := by decide
example : listedPair_15853e7aa7af_30 "广州南沙新区片区" "未列事项" = false := by decide
example : listedPair_15853e7aa7af_30 "未列对象" "高端制造" = false := by decide

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第四十八条（节选）　自贸试验区规划建设粤港澳创新产业基地和现代服务业集聚发展区，促进粤港澳服务要素便捷流动，推进粤港澳服务行业管理标准和规则相衔接，逐步试行粤港澳认证及相关检测业务互认制度、服务业人员职业资格互认制度。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对规划建设对象。第一项取「自贸试验区」这类主体或条件，第二项取「粤港澳创新产业基地」这类对应事项。
def listedPair_15853e7aa7af_48 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["粤港澳创新产业基地", "现代服务业集聚发展区"] : List String).contains item
theorem rule_15853e7aa7af_48 (s i : String) :
    listedPair_15853e7aa7af_48 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["粤港澳创新产业基地", "现代服务业集聚发展区"] : List String) := by
  simp only [listedPair_15853e7aa7af_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_15853e7aa7af_48 "自贸试验区" "粤港澳创新产业基地" = true := by decide
example : listedPair_15853e7aa7af_48 "自贸试验区" "现代服务业集聚发展区" = true := by decide
example : listedPair_15853e7aa7af_48 "自贸试验区" "未列事项" = false := by decide
example : listedPair_15853e7aa7af_48 "未列对象" "现代服务业集聚发展区" = false := by decide

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第五十九条（节选）　自贸试验区支持开展海上、陆路、航空货运代理服务及多式联运代理服务、集装箱班列承包等业务，服务"一带一路"沿线国家和地区的转口贸易发展。
区域协作及地方政策中明确对应的对象与事项
-/
-- 核对支持货运代理服务的运输方式。第一项取「自贸试验区」这类主体或条件，第二项取「海上」这类对应事项。
def listedPair_15853e7aa7af_59 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["海上", "陆路", "航空"] : List String).contains item
theorem rule_15853e7aa7af_59 (s i : String) :
    listedPair_15853e7aa7af_59 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["海上", "陆路", "航空"] : List String) := by
  simp only [listedPair_15853e7aa7af_59, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_15853e7aa7af_59 "自贸试验区" "海上" = true := by decide
example : listedPair_15853e7aa7af_59 "自贸试验区" "航空" = true := by decide
example : listedPair_15853e7aa7af_59 "自贸试验区" "未列事项" = false := by decide
example : listedPair_15853e7aa7af_59 "未列对象" "航空" = false := by decide

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第六十一条（节选）　支持自贸试验区企业加强与"一带一路"沿线自贸园区、国家合作开发具有丝绸之路特色的旅游线路和产品，广泛开展人文交流合作。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限与原文沿线自贸园区、国家合作开发且具有丝绸之路特色的项目。第一项取「自贸试验区企业」这类主体或条件，第二项取「旅游线路」这类对应事项。
def listedPair_15853e7aa7af_61 (scope item : String) : Bool :=
  (["自贸试验区企业"] : List String).contains scope && (["旅游线路", "产品"] : List String).contains item
theorem rule_15853e7aa7af_61 (s i : String) :
    listedPair_15853e7aa7af_61 s i = true ↔ s ∈ (["自贸试验区企业"] : List String) ∧ i ∈ (["旅游线路", "产品"] : List String) := by
  simp only [listedPair_15853e7aa7af_61, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_15853e7aa7af_61 "自贸试验区企业" "旅游线路" = true := by decide
example : listedPair_15853e7aa7af_61 "自贸试验区企业" "产品" = true := by decide
example : listedPair_15853e7aa7af_61 "自贸试验区企业" "未列事项" = false := by decide
example : listedPair_15853e7aa7af_61 "未列对象" "产品" = false := by decide

end LocalLaw.Supplement
