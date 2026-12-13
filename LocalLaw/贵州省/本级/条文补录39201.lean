import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第二十三条（节选）　乡、民族乡、镇人民代表大会专职办事人员（代表联络人员）协助主席、副主席开展工作。
地方制度涉及的职责范围与受益对象
-/
-- 仅限乡、民族乡、镇人大代表联络人员协助工作的对象。第一项取「专职办事人员」这类主体或条件，第二项取「主席」这类对应事项。
def listedPair_4e7888ee4e7a_23 (scope item : String) : Bool :=
  (["专职办事人员"] : List String).contains scope && (["主席", "副主席"] : List String).contains item
theorem rule_4e7888ee4e7a_23 (s i : String) :
    listedPair_4e7888ee4e7a_23 s i = true ↔ s ∈ (["专职办事人员"] : List String) ∧ i ∈ (["主席", "副主席"] : List String) := by
  simp only [listedPair_4e7888ee4e7a_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4e7888ee4e7a_23 "专职办事人员" "主席" = true := by decide
example : listedPair_4e7888ee4e7a_23 "专职办事人员" "副主席" = true := by decide
example : listedPair_4e7888ee4e7a_23 "专职办事人员" "未列事项" = false := by decide
example : listedPair_4e7888ee4e7a_23 "未列对象" "副主席" = false := by decide

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第三十二条（节选）　代表建议的办理工作纳入各承办单位的年度目标考核内容。
地方制度涉及的职责范围与受益对象
-/
-- 限各承办单位应当纳入的考核内容。第一项取「代表建议的办理工作」这类主体或条件，第二项取「年度目标考核」这类对应事项。
def listedPair_50fde4d989b9_32 (scope item : String) : Bool :=
  (["代表建议的办理工作"] : List String).contains scope && (["年度目标考核"] : List String).contains item
theorem rule_50fde4d989b9_32 (s i : String) :
    listedPair_50fde4d989b9_32 s i = true ↔ s ∈ (["代表建议的办理工作"] : List String) ∧ i ∈ (["年度目标考核"] : List String) := by
  simp only [listedPair_50fde4d989b9_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_50fde4d989b9_32 "代表建议的办理工作" "年度目标考核" = true := by decide
example : listedPair_50fde4d989b9_32 "代表建议的办理工作" "年度目标考核" = true := by decide
example : listedPair_50fde4d989b9_32 "代表建议的办理工作" "未列事项" = false := by decide
example : listedPair_50fde4d989b9_32 "未列对象" "年度目标考核" = false := by decide

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第十七条（节选）　科研基建费用于科技发展的设施建设和科研单位的基本建设。
地方制度涉及的职责范围与受益对象
-/
-- 核对适用的两类用途。第一项取「科研基建费」这类主体或条件，第二项取「科技发展的设施建设」这类对应事项。
def listedPair_4f9d5559754f_17 (scope item : String) : Bool :=
  (["科研基建费"] : List String).contains scope && (["科技发展的设施建设", "科研单位的基本建设"] : List String).contains item
theorem rule_4f9d5559754f_17 (s i : String) :
    listedPair_4f9d5559754f_17 s i = true ↔ s ∈ (["科研基建费"] : List String) ∧ i ∈ (["科技发展的设施建设", "科研单位的基本建设"] : List String) := by
  simp only [listedPair_4f9d5559754f_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4f9d5559754f_17 "科研基建费" "科技发展的设施建设" = true := by decide
example : listedPair_4f9d5559754f_17 "科研基建费" "科研单位的基本建设" = true := by decide
example : listedPair_4f9d5559754f_17 "科研基建费" "未列事项" = false := by decide
example : listedPair_4f9d5559754f_17 "未列对象" "科研单位的基本建设" = false := by decide

end LocalLaw.Supplement
