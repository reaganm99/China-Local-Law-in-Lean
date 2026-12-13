import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第二条（节选）　人民防空是国防的重要组成部分，是利国利民的社会公益事业。
行政职权、教育责任和公益事项的范围
-/
-- 仅核对本条所列两种工作性质。第一项取「人民防空」这类主体或条件，第二项取「国防的重要组成部分」这类对应事项。
def listedPair_e41c11b29d9b_2 (scope item : String) : Bool :=
  (["人民防空"] : List String).contains scope && (["国防的重要组成部分", "利国利民的社会公益事业"] : List String).contains item
theorem rule_e41c11b29d9b_2 (s i : String) :
    listedPair_e41c11b29d9b_2 s i = true ↔ s ∈ (["人民防空"] : List String) ∧ i ∈ (["国防的重要组成部分", "利国利民的社会公益事业"] : List String) := by
  simp only [listedPair_e41c11b29d9b_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e41c11b29d9b_2 "人民防空" "国防的重要组成部分" = true := by decide
example : listedPair_e41c11b29d9b_2 "人民防空" "利国利民的社会公益事业" = true := by decide
example : listedPair_e41c11b29d9b_2 "人民防空" "未列事项" = false := by decide
example : listedPair_e41c11b29d9b_2 "未列对象" "利国利民的社会公益事业" = false := by decide

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第十三条（节选）　对航空货物、航空邮件应当依法进行安全检查或者采取国家规定的其他安全措施。
行政职权、教育责任和公益事项的范围
-/
-- 只列法定可选路径，二者择一，旅客义务另计。第一项取「航空货物」这类主体或条件，第二项取「依法进行安全检查」这类对应事项。
def listedPair_98fe292538e0_13 (scope item : String) : Bool :=
  (["航空货物", "航空邮件"] : List String).contains scope && (["依法进行安全检查", "采取国家规定的其他安全措施"] : List String).contains item
theorem rule_98fe292538e0_13 (s i : String) :
    listedPair_98fe292538e0_13 s i = true ↔ s ∈ (["航空货物", "航空邮件"] : List String) ∧ i ∈ (["依法进行安全检查", "采取国家规定的其他安全措施"] : List String) := by
  simp only [listedPair_98fe292538e0_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_98fe292538e0_13 "航空货物" "依法进行安全检查" = true := by decide
example : listedPair_98fe292538e0_13 "航空邮件" "采取国家规定的其他安全措施" = true := by decide
example : listedPair_98fe292538e0_13 "航空货物" "未列事项" = false := by decide
example : listedPair_98fe292538e0_13 "未列对象" "采取国家规定的其他安全措施" = false := by decide

end LocalLaw.Supplement
