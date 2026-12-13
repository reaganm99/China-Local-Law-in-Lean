import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第三条（节选）　反恐怖主义工作应当依法进行，尊重和保障人权，维护公民和组织的合法权益。
公共服务及行政工作列举的职责
-/
-- 只核对反恐怖主义工作应依法维护合法权益的对象。第一项取「公民」这类主体或条件，第二项取「合法权益」这类对应事项。
def listedPair_9a3a72d2880f_3 (scope item : String) : Bool :=
  (["公民", "组织"] : List String).contains scope && (["合法权益"] : List String).contains item
theorem rule_9a3a72d2880f_3 (s i : String) :
    listedPair_9a3a72d2880f_3 s i = true ↔ s ∈ (["公民", "组织"] : List String) ∧ i ∈ (["合法权益"] : List String) := by
  simp only [listedPair_9a3a72d2880f_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9a3a72d2880f_3 "公民" "合法权益" = true := by decide
example : listedPair_9a3a72d2880f_3 "组织" "合法权益" = true := by decide
example : listedPair_9a3a72d2880f_3 "公民" "未列事项" = false := by decide
example : listedPair_9a3a72d2880f_3 "未列对象" "合法权益" = false := by decide

end LocalLaw.Supplement
