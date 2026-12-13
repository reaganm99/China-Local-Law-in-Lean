import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第一条（节选）　为确保军事设施的安全保密和使用效能，保障军事活动正常进行，巩固国防，维护国家安全，根据《中华人民共和国军事设施保护法》，结合云南省实际，制定本条例。
地方条文的公共服务对象和行政事项
-/
-- 仅译地方条例明列的制定依据和目的。第一项取「《中华人民共和国军事设施保护法》」这类主体或条件，第二项取「巩固国防」这类对应事项。
def listedPair_e58606bd90ad_1 (scope item : String) : Bool :=
  (["《中华人民共和国军事设施保护法》"] : List String).contains scope && (["巩固国防", "维护国家安全"] : List String).contains item
theorem rule_e58606bd90ad_1 (s i : String) :
    listedPair_e58606bd90ad_1 s i = true ↔ s ∈ (["《中华人民共和国军事设施保护法》"] : List String) ∧ i ∈ (["巩固国防", "维护国家安全"] : List String) := by
  simp only [listedPair_e58606bd90ad_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e58606bd90ad_1 "《中华人民共和国军事设施保护法》" "巩固国防" = true := by decide
example : listedPair_e58606bd90ad_1 "《中华人民共和国军事设施保护法》" "维护国家安全" = true := by decide
example : listedPair_e58606bd90ad_1 "《中华人民共和国军事设施保护法》" "未列事项" = false := by decide
example : listedPair_e58606bd90ad_1 "未列对象" "维护国家安全" = false := by decide

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第五条（节选）　军事设施的保护工作应当在确保军事设施安全保密和使用效能的前提下，兼顾经济建设和当地群众的生产、生活。
地方条文的公共服务对象和行政事项
-/
-- 只列具备原文所述前提时兼顾的部分事项。第一项取「军事设施的保护工作」这类主体或条件，第二项取「经济建设」这类对应事项。
def listedPair_e58606bd90ad_5 (scope item : String) : Bool :=
  (["军事设施的保护工作"] : List String).contains scope && (["经济建设", "当地群众的生产"] : List String).contains item
theorem rule_e58606bd90ad_5 (s i : String) :
    listedPair_e58606bd90ad_5 s i = true ↔ s ∈ (["军事设施的保护工作"] : List String) ∧ i ∈ (["经济建设", "当地群众的生产"] : List String) := by
  simp only [listedPair_e58606bd90ad_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e58606bd90ad_5 "军事设施的保护工作" "经济建设" = true := by decide
example : listedPair_e58606bd90ad_5 "军事设施的保护工作" "当地群众的生产" = true := by decide
example : listedPair_e58606bd90ad_5 "军事设施的保护工作" "未列事项" = false := by decide
example : listedPair_e58606bd90ad_5 "未列对象" "当地群众的生产" = false := by decide

end LocalLaw.Supplement
