import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第二条（节选）　本条例所称中医药，是包括汉族和少数民族医药在内的我国各民族医药的统称，是反映中华民族对生命、健康和疾病的认识，具有悠久历史传统和独特理论及技术方法的医药学体系。
地方机构、程序依据及政策事项
-/
-- 定义包括的医药来源。第一项取「中医药」这类主体或条件，第二项取「汉族」这类对应事项。
def listedPair_2856aecad94c_2 (scope item : String) : Bool :=
  (["中医药"] : List String).contains scope && (["汉族", "少数民族"] : List String).contains item
theorem rule_2856aecad94c_2 (s i : String) :
    listedPair_2856aecad94c_2 s i = true ↔ s ∈ (["中医药"] : List String) ∧ i ∈ (["汉族", "少数民族"] : List String) := by
  simp only [listedPair_2856aecad94c_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2856aecad94c_2 "中医药" "汉族" = true := by decide
example : listedPair_2856aecad94c_2 "中医药" "少数民族" = true := by decide
example : listedPair_2856aecad94c_2 "中医药" "未列事项" = false := by decide
example : listedPair_2856aecad94c_2 "未列对象" "少数民族" = false := by decide

end LocalLaw.Supplement
