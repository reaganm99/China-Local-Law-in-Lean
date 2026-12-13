import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第四十四条（节选）　鼓励开展中医药对外合作、文化传播、推广应用和服务贸易，
地方条文中可独立核对的职责、事项和对象
-/
-- 鼓励开展的领域。第一项取「中医药」这类主体或条件，第二项取「对外合作」这类对应事项。
def listedPair_83c1cf6cfbdb_44 (scope item : String) : Bool :=
  (["中医药"] : List String).contains scope && (["对外合作", "文化传播", "推广应用", "服务贸易"] : List String).contains item
theorem rule_83c1cf6cfbdb_44 (s i : String) :
    listedPair_83c1cf6cfbdb_44 s i = true ↔ s ∈ (["中医药"] : List String) ∧ i ∈ (["对外合作", "文化传播", "推广应用", "服务贸易"] : List String) := by
  simp only [listedPair_83c1cf6cfbdb_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_83c1cf6cfbdb_44 "中医药" "对外合作" = true := by decide
example : listedPair_83c1cf6cfbdb_44 "中医药" "服务贸易" = true := by decide
example : listedPair_83c1cf6cfbdb_44 "中医药" "未列事项" = false := by decide
example : listedPair_83c1cf6cfbdb_44 "未列对象" "服务贸易" = false := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第十五条（节选）　动物养殖场等单位内部设置的兽医室应当具备下列执业条件：（一）具有执业兽医；
地方条文中可独立核对的职责、事项和对象
-/
-- 单位内部设置兽医室的第一项人员条件。第一项取「兽医室」这类主体或条件，第二项取「执业兽医」这类对应事项。
def listedPair_dd716b4fb974_15 (scope item : String) : Bool :=
  (["兽医室"] : List String).contains scope && (["执业兽医"] : List String).contains item
theorem rule_dd716b4fb974_15 (s i : String) :
    listedPair_dd716b4fb974_15 s i = true ↔ s ∈ (["兽医室"] : List String) ∧ i ∈ (["执业兽医"] : List String) := by
  simp only [listedPair_dd716b4fb974_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_dd716b4fb974_15 "兽医室" "执业兽医" = true := by decide
example : listedPair_dd716b4fb974_15 "兽医室" "执业兽医" = true := by decide
example : listedPair_dd716b4fb974_15 "兽医室" "未列事项" = false := by decide
example : listedPair_dd716b4fb974_15 "未列对象" "执业兽医" = false := by decide

end LocalLaw.Supplement
