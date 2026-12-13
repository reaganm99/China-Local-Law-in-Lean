import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第二十条（节选）　国防教育教员应当热爱国防教育事业，具有系统的国防知识、
地方条文中可独立核对的职责、事项和对象
-/
-- 任教所需的部分条件。第一项取「国防教育教员」这类主体或条件，第二项取「热爱国防教育事业」这类对应事项。
def listedPair_828322b7f24b_20 (scope item : String) : Bool :=
  (["国防教育教员"] : List String).contains scope && (["热爱国防教育事业", "系统的国防知识"] : List String).contains item
theorem rule_828322b7f24b_20 (s i : String) :
    listedPair_828322b7f24b_20 s i = true ↔ s ∈ (["国防教育教员"] : List String) ∧ i ∈ (["热爱国防教育事业", "系统的国防知识"] : List String) := by
  simp only [listedPair_828322b7f24b_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_828322b7f24b_20 "国防教育教员" "热爱国防教育事业" = true := by decide
example : listedPair_828322b7f24b_20 "国防教育教员" "系统的国防知识" = true := by decide
example : listedPair_828322b7f24b_20 "国防教育教员" "未列事项" = false := by decide
example : listedPair_828322b7f24b_20 "未列对象" "系统的国防知识" = false := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第十五条（节选）　民兵分为基干民兵和普通民兵。
地方条文中可独立核对的职责、事项和对象
-/
-- 本条规定的分类。第一项取「民兵」这类主体或条件，第二项取「基干民兵」这类对应事项。
def listedPair_44d0d7093bf8_15 (scope item : String) : Bool :=
  (["民兵"] : List String).contains scope && (["基干民兵", "普通民兵"] : List String).contains item
theorem rule_44d0d7093bf8_15 (s i : String) :
    listedPair_44d0d7093bf8_15 s i = true ↔ s ∈ (["民兵"] : List String) ∧ i ∈ (["基干民兵", "普通民兵"] : List String) := by
  simp only [listedPair_44d0d7093bf8_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44d0d7093bf8_15 "民兵" "基干民兵" = true := by decide
example : listedPair_44d0d7093bf8_15 "民兵" "普通民兵" = true := by decide
example : listedPair_44d0d7093bf8_15 "民兵" "未列事项" = false := by decide
example : listedPair_44d0d7093bf8_15 "未列对象" "普通民兵" = false := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第三十八条（节选）　民兵事业费按照省财政预算拨付，
地方条文中可独立核对的职责、事项和对象
-/
-- 事业费用的拨付依据。第一项取「民兵事业费」这类主体或条件，第二项取「省财政预算」这类对应事项。
def listedPair_44d0d7093bf8_38 (scope item : String) : Bool :=
  (["民兵事业费"] : List String).contains scope && (["省财政预算"] : List String).contains item
theorem rule_44d0d7093bf8_38 (s i : String) :
    listedPair_44d0d7093bf8_38 s i = true ↔ s ∈ (["民兵事业费"] : List String) ∧ i ∈ (["省财政预算"] : List String) := by
  simp only [listedPair_44d0d7093bf8_38, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44d0d7093bf8_38 "民兵事业费" "省财政预算" = true := by decide
example : listedPair_44d0d7093bf8_38 "民兵事业费" "省财政预算" = true := by decide
example : listedPair_44d0d7093bf8_38 "民兵事业费" "未列事项" = false := by decide
example : listedPair_44d0d7093bf8_38 "未列对象" "省财政预算" = false := by decide

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第二十条（节选）　支持符合条件的秦腔院团和专业院校通过委托培养、短期培训、合作办学等形式开展人才培养，
地方条文中可独立核对的职责、事项和对象
-/
-- 支持符合条件的单位开展人才培养的途径。第一项取「秦腔院团」这类主体或条件，第二项取「委托培养」这类对应事项。
def listedPair_e4bf013a2fbe_20 (scope item : String) : Bool :=
  (["秦腔院团", "专业院校"] : List String).contains scope && (["委托培养", "短期培训", "合作办学"] : List String).contains item
theorem rule_e4bf013a2fbe_20 (s i : String) :
    listedPair_e4bf013a2fbe_20 s i = true ↔ s ∈ (["秦腔院团", "专业院校"] : List String) ∧ i ∈ (["委托培养", "短期培训", "合作办学"] : List String) := by
  simp only [listedPair_e4bf013a2fbe_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e4bf013a2fbe_20 "秦腔院团" "委托培养" = true := by decide
example : listedPair_e4bf013a2fbe_20 "专业院校" "合作办学" = true := by decide
example : listedPair_e4bf013a2fbe_20 "秦腔院团" "未列事项" = false := by decide
example : listedPair_e4bf013a2fbe_20 "未列对象" "合作办学" = false := by decide

end LocalLaw.Supplement
