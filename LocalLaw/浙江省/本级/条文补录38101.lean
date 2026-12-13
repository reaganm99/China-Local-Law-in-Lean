import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第四十四条（节选）　自贸试验区推进"义新欧"中欧班列市场化、国际化、专业化经营，构建复合型多式联运通道，制定并推行标准化多式联运运单等单证，发展与"一带一路"相关国家和地区间的国际中转业务。
区域协作及地方政策中明确对应的对象与事项
-/
-- 限义新欧班列的经营方向。第一项取「中欧班列」这类主体或条件，第二项取「市场化」这类对应事项。
def listedPair_908c937e56f6_44 (scope item : String) : Bool :=
  (["中欧班列"] : List String).contains scope && (["市场化", "国际化", "专业化"] : List String).contains item
theorem rule_908c937e56f6_44 (s i : String) :
    listedPair_908c937e56f6_44 s i = true ↔ s ∈ (["中欧班列"] : List String) ∧ i ∈ (["市场化", "国际化", "专业化"] : List String) := by
  simp only [listedPair_908c937e56f6_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_908c937e56f6_44 "中欧班列" "市场化" = true := by decide
example : listedPair_908c937e56f6_44 "中欧班列" "专业化" = true := by decide
example : listedPair_908c937e56f6_44 "中欧班列" "未列事项" = false := by decide
example : listedPair_908c937e56f6_44 "未列对象" "专业化" = false := by decide

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第五条（节选）　义乌试验区应当按照简政放权、放管结合、优化服务的原则，深化"最多跑一次"改革，推进政府数字化转型，建立与大众贸易自由化和便利化相适应的行政管理体制。
区域协作及地方政策中明确对应的对象与事项
-/
-- 深化改革须遵循的原则。第一项取「义乌试验区」这类主体或条件，第二项取「简政放权」这类对应事项。
def listedPair_f257573178d3_5 (scope item : String) : Bool :=
  (["义乌试验区"] : List String).contains scope && (["简政放权", "放管结合", "优化服务"] : List String).contains item
theorem rule_f257573178d3_5 (s i : String) :
    listedPair_f257573178d3_5 s i = true ↔ s ∈ (["义乌试验区"] : List String) ∧ i ∈ (["简政放权", "放管结合", "优化服务"] : List String) := by
  simp only [listedPair_f257573178d3_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f257573178d3_5 "义乌试验区" "简政放权" = true := by decide
example : listedPair_f257573178d3_5 "义乌试验区" "优化服务" = true := by decide
example : listedPair_f257573178d3_5 "义乌试验区" "未列事项" = false := by decide
example : listedPair_f257573178d3_5 "未列对象" "优化服务" = false := by decide

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第十一条（节选）　义乌试验区内土地利用符合省级基础设施、重大产业、特色小镇等用地政策的，给予优先支持。
区域协作及地方政策中明确对应的对象与事项
-/
-- 以区内土地利用符合相应政策为前提，核对优先支持领域。第一项取「义乌试验区」这类主体或条件，第二项取「省级基础设施」这类对应事项。
def listedPair_f257573178d3_11 (scope item : String) : Bool :=
  (["义乌试验区"] : List String).contains scope && (["省级基础设施", "重大产业", "特色小镇"] : List String).contains item
theorem rule_f257573178d3_11 (s i : String) :
    listedPair_f257573178d3_11 s i = true ↔ s ∈ (["义乌试验区"] : List String) ∧ i ∈ (["省级基础设施", "重大产业", "特色小镇"] : List String) := by
  simp only [listedPair_f257573178d3_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f257573178d3_11 "义乌试验区" "省级基础设施" = true := by decide
example : listedPair_f257573178d3_11 "义乌试验区" "特色小镇" = true := by decide
example : listedPair_f257573178d3_11 "义乌试验区" "未列事项" = false := by decide
example : listedPair_f257573178d3_11 "未列对象" "特色小镇" = false := by decide

end LocalLaw.Supplement
