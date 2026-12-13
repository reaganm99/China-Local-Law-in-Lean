import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第二十八条（节选）　人民防空通信、警报设备设施，平时应为抢险救灾、突发事件服务。
地方民生与行业管理的明确范围及对应职责
-/
-- 仅核对平时民事公益服务范围。第一项取「平时」这类主体或条件，第二项取「抢险救灾」这类对应事项。
def listedPair_eee1ab8ac9ee_28 (scope item : String) : Bool :=
  (["平时"] : List String).contains scope && (["抢险救灾", "突发事件"] : List String).contains item
theorem rule_eee1ab8ac9ee_28 (s i : String) :
    listedPair_eee1ab8ac9ee_28 s i = true ↔ s ∈ (["平时"] : List String) ∧ i ∈ (["抢险救灾", "突发事件"] : List String) := by
  simp only [listedPair_eee1ab8ac9ee_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_eee1ab8ac9ee_28 "平时" "抢险救灾" = true := by decide
example : listedPair_eee1ab8ac9ee_28 "平时" "突发事件" = true := by decide
example : listedPair_eee1ab8ac9ee_28 "平时" "未列事项" = false := by decide
example : listedPair_eee1ab8ac9ee_28 "未列对象" "突发事件" = false := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第四十八条（节选）　军事设施、抢险救灾及其他临时性建筑和农民自建两层以下住宅的勘察、设计活动，不适用本条例。
地方民生与行业管理的明确范围及对应职责
-/
-- 仅核对本条例排除的两类建筑的勘察设计活动。第一项取「抢险救灾及其他临时性建筑」这类主体或条件，第二项取「勘察」这类对应事项。
def listedPair_b38087747f40_48 (scope item : String) : Bool :=
  (["抢险救灾及其他临时性建筑", "农民自建两层以下住宅"] : List String).contains scope && (["勘察", "设计"] : List String).contains item
theorem rule_b38087747f40_48 (s i : String) :
    listedPair_b38087747f40_48 s i = true ↔ s ∈ (["抢险救灾及其他临时性建筑", "农民自建两层以下住宅"] : List String) ∧ i ∈ (["勘察", "设计"] : List String) := by
  simp only [listedPair_b38087747f40_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b38087747f40_48 "抢险救灾及其他临时性建筑" "勘察" = true := by decide
example : listedPair_b38087747f40_48 "农民自建两层以下住宅" "设计" = true := by decide
example : listedPair_b38087747f40_48 "抢险救灾及其他临时性建筑" "未列事项" = false := by decide
example : listedPair_b38087747f40_48 "未列对象" "设计" = false := by decide

end LocalLaw.Supplement
