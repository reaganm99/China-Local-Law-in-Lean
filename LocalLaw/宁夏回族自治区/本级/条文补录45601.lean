import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第十一条（节选）　涉及国家秘密计算机信息系统（以下简称涉密系统）应当依据涉密信息系统分级保护的管理规定和技术标准，按照秘密、机密、绝密三个等级的不同要求，实施分级保护。
公共服务及行政工作列举的职责
-/
-- 仅译第一句档案列明的三个等级须按相应要求分级保护，技术条件另计。第一项取「秘密」这类主体或条件，第二项取「分级保护」这类对应事项。
def listedPair_9eda0f7342eb_11 (scope item : String) : Bool :=
  (["秘密", "机密", "绝密"] : List String).contains scope && (["分级保护"] : List String).contains item
theorem rule_9eda0f7342eb_11 (s i : String) :
    listedPair_9eda0f7342eb_11 s i = true ↔ s ∈ (["秘密", "机密", "绝密"] : List String) ∧ i ∈ (["分级保护"] : List String) := by
  simp only [listedPair_9eda0f7342eb_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9eda0f7342eb_11 "秘密" "分级保护" = true := by decide
example : listedPair_9eda0f7342eb_11 "绝密" "分级保护" = true := by decide
example : listedPair_9eda0f7342eb_11 "秘密" "未列事项" = false := by decide
example : listedPair_9eda0f7342eb_11 "未列对象" "分级保护" = false := by decide

end LocalLaw.Supplement
