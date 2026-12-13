import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第二条（节选）　本办法所称人民防空，是指国家根据国防需要，动员和组织群众采取防护措施，防范和减轻空袭危害的活动。人民防空是国防建设的重要组成部分，是国民经济和社会发展的重要方面，是现代城市建设的重要内容，是利国利民的公益性事业。
行政职权、教育责任和公益事项的范围
-/
-- 只译第二句对工作性质的四项规定。第一项取「人民防空」这类主体或条件，第二项取「国防建设的重要组成部分」这类对应事项。
def listedPair_5696afbbb09f_2 (scope item : String) : Bool :=
  (["人民防空"] : List String).contains scope && (["国防建设的重要组成部分", "国民经济和社会发展的重要方面", "现代城市建设的重要内容", "利国利民的公益性事业"] : List String).contains item
theorem rule_5696afbbb09f_2 (s i : String) :
    listedPair_5696afbbb09f_2 s i = true ↔ s ∈ (["人民防空"] : List String) ∧ i ∈ (["国防建设的重要组成部分", "国民经济和社会发展的重要方面", "现代城市建设的重要内容", "利国利民的公益性事业"] : List String) := by
  simp only [listedPair_5696afbbb09f_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5696afbbb09f_2 "人民防空" "国防建设的重要组成部分" = true := by decide
example : listedPair_5696afbbb09f_2 "人民防空" "利国利民的公益性事业" = true := by decide
example : listedPair_5696afbbb09f_2 "人民防空" "未列事项" = false := by decide
example : listedPair_5696afbbb09f_2 "未列对象" "利国利民的公益性事业" = false := by decide

end LocalLaw.Supplement
