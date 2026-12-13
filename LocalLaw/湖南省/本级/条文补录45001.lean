import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第三十五条（节选）　禁止吸食、注射毒品后驾驶机动车。
地方民生与行业管理的明确范围及对应职责
-/
-- 仅核对首句所列毒品使用后的机动车驾驶禁令。第一项取「吸食」这类主体或条件，第二项取「驾驶机动车」这类对应事项。
def listedPair_796b1feae33f_35 (scope item : String) : Bool :=
  (["吸食", "注射"] : List String).contains scope && (["驾驶机动车"] : List String).contains item
theorem rule_796b1feae33f_35 (s i : String) :
    listedPair_796b1feae33f_35 s i = true ↔ s ∈ (["吸食", "注射"] : List String) ∧ i ∈ (["驾驶机动车"] : List String) := by
  simp only [listedPair_796b1feae33f_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_796b1feae33f_35 "吸食" "驾驶机动车" = true := by decide
example : listedPair_796b1feae33f_35 "注射" "驾驶机动车" = true := by decide
example : listedPair_796b1feae33f_35 "吸食" "未列事项" = false := by decide
example : listedPair_796b1feae33f_35 "未列对象" "驾驶机动车" = false := by decide

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第十五条（节选）　向未成年人提供毒品，教唆、胁迫、诱骗未成年人吸食、注射毒品，或者为未成年人吸食、注射毒品提供便利条件的，依法从严惩处。
地方民生与行业管理的明确范围及对应职责
-/
-- 限针对未成年人吸食注射毒品的所列行为，处罚种类与幅度不作推断。第一项取「教唆」这类主体或条件，第二项取「依法从严惩处」这类对应事项。
def listedPair_edab4d55ca21_15 (scope item : String) : Bool :=
  (["教唆", "胁迫", "诱骗"] : List String).contains scope && (["依法从严惩处"] : List String).contains item
theorem rule_edab4d55ca21_15 (s i : String) :
    listedPair_edab4d55ca21_15 s i = true ↔ s ∈ (["教唆", "胁迫", "诱骗"] : List String) ∧ i ∈ (["依法从严惩处"] : List String) := by
  simp only [listedPair_edab4d55ca21_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_edab4d55ca21_15 "教唆" "依法从严惩处" = true := by decide
example : listedPair_edab4d55ca21_15 "诱骗" "依法从严惩处" = true := by decide
example : listedPair_edab4d55ca21_15 "教唆" "未列事项" = false := by decide
example : listedPair_edab4d55ca21_15 "未列对象" "依法从严惩处" = false := by decide

end LocalLaw.Supplement
