import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第二十八条（节选）　人身安全保护令可以包括下列措施：（一）禁止被申请人实施家庭暴力；（二）禁止被申请人骚扰、跟踪、接触申请人及其相关近亲属；
公共事项、地方职责及规范适用范围
-/
-- 第二项各行为以申请人及相关近亲属为对象并受禁止，限可选措施。第一项取「人身安全保护令」这类主体或条件，第二项取「禁止被申请人实施家庭暴力」这类对应事项。
def listedPair_52977c5b15ff_28 (scope item : String) : Bool :=
  (["人身安全保护令"] : List String).contains scope && (["禁止被申请人实施家庭暴力", "骚扰", "跟踪", "接触"] : List String).contains item
theorem rule_52977c5b15ff_28 (s i : String) :
    listedPair_52977c5b15ff_28 s i = true ↔ s ∈ (["人身安全保护令"] : List String) ∧ i ∈ (["禁止被申请人实施家庭暴力", "骚扰", "跟踪", "接触"] : List String) := by
  simp only [listedPair_52977c5b15ff_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_52977c5b15ff_28 "人身安全保护令" "禁止被申请人实施家庭暴力" = true := by decide
example : listedPair_52977c5b15ff_28 "人身安全保护令" "接触" = true := by decide
example : listedPair_52977c5b15ff_28 "人身安全保护令" "未列事项" = false := by decide
example : listedPair_52977c5b15ff_28 "未列对象" "接触" = false := by decide

end LocalLaw.Supplement
