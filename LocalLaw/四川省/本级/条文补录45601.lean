import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第九条（节选）　反恐怖主义工作领导机构履行下列反恐怖主义工作职责：（一）制定反恐怖主义工作规划、年度计划，定期向同级党委政府报告反恐怖主义工作情况；
公共服务及行政工作列举的职责
-/
-- 仅核对第一项规划和报告义务。第一项取「反恐怖主义工作领导机构」这类主体或条件，第二项取「制定反恐怖主义工作规划」这类对应事项。
def listedPair_2734ba00ba2a_9 (scope item : String) : Bool :=
  (["反恐怖主义工作领导机构"] : List String).contains scope && (["制定反恐怖主义工作规划", "年度计划", "定期向同级党委政府报告反恐怖主义工作情况"] : List String).contains item
theorem rule_2734ba00ba2a_9 (s i : String) :
    listedPair_2734ba00ba2a_9 s i = true ↔ s ∈ (["反恐怖主义工作领导机构"] : List String) ∧ i ∈ (["制定反恐怖主义工作规划", "年度计划", "定期向同级党委政府报告反恐怖主义工作情况"] : List String) := by
  simp only [listedPair_2734ba00ba2a_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2734ba00ba2a_9 "反恐怖主义工作领导机构" "制定反恐怖主义工作规划" = true := by decide
example : listedPair_2734ba00ba2a_9 "反恐怖主义工作领导机构" "定期向同级党委政府报告反恐怖主义工作情况" = true := by decide
example : listedPair_2734ba00ba2a_9 "反恐怖主义工作领导机构" "未列事项" = false := by decide
example : listedPair_2734ba00ba2a_9 "未列对象" "定期向同级党委政府报告反恐怖主义工作情况" = false := by decide

end LocalLaw.Supplement
