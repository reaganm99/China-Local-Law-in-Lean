import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第三条（节选）　促进清洁生产应当与发展循环经济、调整经济结构、促进企业技术进步和加强环境保护相结合。
地方立法依据及事项（链接取显示文字）
-/
-- 四项结合要求，档案链接仅取显示文字。第一项取「促进清洁生产」这类主体或条件，第二项取「发展循环经济」这类对应事项。
def listedPair_60933b87521f_3 (scope item : String) : Bool :=
  (["促进清洁生产"] : List String).contains scope && (["发展循环经济", "调整经济结构", "促进企业技术进步", "加强环境保护"] : List String).contains item
theorem rule_60933b87521f_3 (s i : String) :
    listedPair_60933b87521f_3 s i = true ↔ s ∈ (["促进清洁生产"] : List String) ∧ i ∈ (["发展循环经济", "调整经济结构", "促进企业技术进步", "加强环境保护"] : List String) := by
  simp only [listedPair_60933b87521f_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_60933b87521f_3 "促进清洁生产" "发展循环经济" = true := by decide
example : listedPair_60933b87521f_3 "促进清洁生产" "加强环境保护" = true := by decide
example : listedPair_60933b87521f_3 "促进清洁生产" "未列事项" = false := by decide
example : listedPair_60933b87521f_3 "未列对象" "加强环境保护" = false := by decide

end LocalLaw.Supplement
