import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第三十三条（节选）　现役军人、军内在编职工破坏军事设施的，依法给予军纪处分。
地方条文的公共服务对象和行政事项
-/
-- 限本条所列人员破坏军事设施时的纪律责任，未推定具体处分方式。第一项取「现役军人」这类主体或条件，第二项取「依法给予军纪处分」这类对应事项。
def listedPair_99c123dc9228_33 (scope item : String) : Bool :=
  (["现役军人", "军内在编职工"] : List String).contains scope && (["依法给予军纪处分"] : List String).contains item
theorem rule_99c123dc9228_33 (s i : String) :
    listedPair_99c123dc9228_33 s i = true ↔ s ∈ (["现役军人", "军内在编职工"] : List String) ∧ i ∈ (["依法给予军纪处分"] : List String) := by
  simp only [listedPair_99c123dc9228_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_99c123dc9228_33 "现役军人" "依法给予军纪处分" = true := by decide
example : listedPair_99c123dc9228_33 "军内在编职工" "依法给予军纪处分" = true := by decide
example : listedPair_99c123dc9228_33 "现役军人" "未列事项" = false := by decide
example : listedPair_99c123dc9228_33 "未列对象" "依法给予军纪处分" = false := by decide

end LocalLaw.Supplement
