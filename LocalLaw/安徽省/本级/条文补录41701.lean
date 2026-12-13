import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《安徽省全民国防教育条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d012870fde
原文节选
第十八条（节选）　开展国防教育可以运用院校、民兵预备役训练基地、革命历史纪念馆、革命历史旧址、烈士陵园、体育场馆等场所。
公共政策、机构分工与行政管理事项
-/
-- 可供开展教育活动的部分场所。第一项取「国防教育」这类主体或条件，第二项取「院校」这类对应事项。
def listedPair_d6a58bc94946_18 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["院校", "革命历史纪念馆", "革命历史旧址", "烈士陵园", "体育场馆"] : List String).contains item
theorem rule_d6a58bc94946_18 (s i : String) :
    listedPair_d6a58bc94946_18 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["院校", "革命历史纪念馆", "革命历史旧址", "烈士陵园", "体育场馆"] : List String) := by
  simp only [listedPair_d6a58bc94946_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d6a58bc94946_18 "国防教育" "院校" = true := by decide
example : listedPair_d6a58bc94946_18 "国防教育" "体育场馆" = true := by decide
example : listedPair_d6a58bc94946_18 "国防教育" "未列事项" = false := by decide
example : listedPair_d6a58bc94946_18 "未列对象" "体育场馆" = false := by decide

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第四十条（节选）　本条例规定处理土地权属争议时间界限的依据是：一九六二年九月二十七日为《农村人民公社工作条例修正草案》实施之日；
公共政策、机构分工与行政管理事项
-/
-- 本地处理土地权属争议采用的第一项实施日期。第一项取「一九六二年九月二十七日」这类主体或条件，第二项取「农村人民公社工作条例修正草案」这类对应事项。
def listedPair_a790cf29f769_40 (scope item : String) : Bool :=
  (["一九六二年九月二十七日"] : List String).contains scope && (["农村人民公社工作条例修正草案"] : List String).contains item
theorem rule_a790cf29f769_40 (s i : String) :
    listedPair_a790cf29f769_40 s i = true ↔ s ∈ (["一九六二年九月二十七日"] : List String) ∧ i ∈ (["农村人民公社工作条例修正草案"] : List String) := by
  simp only [listedPair_a790cf29f769_40, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a790cf29f769_40 "一九六二年九月二十七日" "农村人民公社工作条例修正草案" = true := by decide
example : listedPair_a790cf29f769_40 "一九六二年九月二十七日" "农村人民公社工作条例修正草案" = true := by decide
example : listedPair_a790cf29f769_40 "一九六二年九月二十七日" "未列事项" = false := by decide
example : listedPair_a790cf29f769_40 "未列对象" "农村人民公社工作条例修正草案" = false := by decide

end LocalLaw.Supplement
