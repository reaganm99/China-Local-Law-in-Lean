import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第二十条（节选）　涉密计算机信息系统应当依据国家信息安全等级保护的要求，按照国家有关涉密计算机信息系统分级保护的管理规定和技术标准，结合计算机信息系统实际情况进行保护。
地方条文的公共服务对象和行政事项
-/
-- 仅列依据国家信息安全等级保护要求开展分级保护需遵循的文件类别。第一项取「涉密计算机信息系统」这类主体或条件，第二项取「管理规定」这类对应事项。
def listedPair_ff0f08617738_20 (scope item : String) : Bool :=
  (["涉密计算机信息系统"] : List String).contains scope && (["管理规定", "技术标准"] : List String).contains item
theorem rule_ff0f08617738_20 (s i : String) :
    listedPair_ff0f08617738_20 s i = true ↔ s ∈ (["涉密计算机信息系统"] : List String) ∧ i ∈ (["管理规定", "技术标准"] : List String) := by
  simp only [listedPair_ff0f08617738_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ff0f08617738_20 "涉密计算机信息系统" "管理规定" = true := by decide
example : listedPair_ff0f08617738_20 "涉密计算机信息系统" "技术标准" = true := by decide
example : listedPair_ff0f08617738_20 "涉密计算机信息系统" "未列事项" = false := by decide
example : listedPair_ff0f08617738_20 "未列对象" "技术标准" = false := by decide

end LocalLaw.Supplement
