import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第十八条（节选）　空运的货物、航空邮件应当依法进行安全检查或者对其采取国家规定的其他安全措施，旅客及其携带、托运的行李物品在登机前应当依法接受安全检查。
行政职权、教育责任和公益事项的范围
-/
-- 限首分句对货物或邮件二选一的法定要求，旅客及行李义务另计。第一项取「空运的货物」这类主体或条件，第二项取「依法进行安全检查」这类对应事项。
def listedPair_c16980c9bd82_18 (scope item : String) : Bool :=
  (["空运的货物", "航空邮件"] : List String).contains scope && (["依法进行安全检查", "国家规定的其他安全措施"] : List String).contains item
theorem rule_c16980c9bd82_18 (s i : String) :
    listedPair_c16980c9bd82_18 s i = true ↔ s ∈ (["空运的货物", "航空邮件"] : List String) ∧ i ∈ (["依法进行安全检查", "国家规定的其他安全措施"] : List String) := by
  simp only [listedPair_c16980c9bd82_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c16980c9bd82_18 "空运的货物" "依法进行安全检查" = true := by decide
example : listedPair_c16980c9bd82_18 "航空邮件" "国家规定的其他安全措施" = true := by decide
example : listedPair_c16980c9bd82_18 "空运的货物" "未列事项" = false := by decide
example : listedPair_c16980c9bd82_18 "未列对象" "国家规定的其他安全措施" = false := by decide

end LocalLaw.Supplement
