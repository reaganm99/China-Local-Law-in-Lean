import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第七条（节选）　依照《中华人民共和国军事设施保护法》和国务院、中央军事委员会的有关规定，海域军事禁区、军事管理区范围的划定和调整，应当在确保军事设施安全保密和使用效能的前提下，兼顾经济建设、自然环境保护和当地群众的生产、生活。
地方条文的公共服务对象和行政事项
-/
-- 限海域所列范围，符合本条安全保密和使用效能前提下应兼顾的两项民事利益。第一项取「划定」这类主体或条件，第二项取「经济建设」这类对应事项。
def listedPair_8cd26a304bbc_7 (scope item : String) : Bool :=
  (["划定", "调整"] : List String).contains scope && (["经济建设", "自然环境保护"] : List String).contains item
theorem rule_8cd26a304bbc_7 (s i : String) :
    listedPair_8cd26a304bbc_7 s i = true ↔ s ∈ (["划定", "调整"] : List String) ∧ i ∈ (["经济建设", "自然环境保护"] : List String) := by
  simp only [listedPair_8cd26a304bbc_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8cd26a304bbc_7 "划定" "经济建设" = true := by decide
example : listedPair_8cd26a304bbc_7 "调整" "自然环境保护" = true := by decide
example : listedPair_8cd26a304bbc_7 "划定" "未列事项" = false := by decide
example : listedPair_8cd26a304bbc_7 "未列对象" "自然环境保护" = false := by decide

end LocalLaw.Supplement
