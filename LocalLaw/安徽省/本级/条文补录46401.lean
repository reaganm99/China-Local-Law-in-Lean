import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第八条（节选）　城市和重要经济目标是人民防空的重点。
条文明列的对象与对应事项
-/
-- 仅核对本条列为人民防空重点或防护重点的两类对象，具体认定另核。第一项取「城市」这类主体或条件，第二项取「人民防空」这类对应事项。
def listedPair_13a30ea78c84_8 (scope item : String) : Bool :=
  (["城市", "重要经济目标"] : List String).contains scope && (["人民防空"] : List String).contains item
theorem rule_13a30ea78c84_8 (s i : String) :
    listedPair_13a30ea78c84_8 s i = true ↔ s ∈ (["城市", "重要经济目标"] : List String) ∧ i ∈ (["人民防空"] : List String) := by
  simp only [listedPair_13a30ea78c84_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_13a30ea78c84_8 "城市" "人民防空" = true := by decide
example : listedPair_13a30ea78c84_8 "重要经济目标" "人民防空" = true := by decide
example : listedPair_13a30ea78c84_8 "城市" "未列事项" = false := by decide
example : listedPair_13a30ea78c84_8 "未列对象" "人民防空" = false := by decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第十四条（节选）　人民防空工程属国防设施，
条文明列的对象与对应事项
-/
-- 仅译该条首句所列的设施类别。第一项取「人民防空工程」这类主体或条件，第二项取「国防设施」这类对应事项。
def listedPair_13a30ea78c84_14 (scope item : String) : Bool :=
  (["人民防空工程"] : List String).contains scope && (["国防设施"] : List String).contains item
theorem rule_13a30ea78c84_14 (s i : String) :
    listedPair_13a30ea78c84_14 s i = true ↔ s ∈ (["人民防空工程"] : List String) ∧ i ∈ (["国防设施"] : List String) := by
  simp only [listedPair_13a30ea78c84_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_13a30ea78c84_14 "人民防空工程" "国防设施" = true := by decide
example : listedPair_13a30ea78c84_14 "人民防空工程" "国防设施" = true := by decide
example : listedPair_13a30ea78c84_14 "人民防空工程" "未列事项" = false := by decide
example : listedPair_13a30ea78c84_14 "未列对象" "国防设施" = false := by decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第三十八条（节选）　平时应当纳入应急救援体系，协助应急管理等部门担负抢险救灾任务。
条文明列的对象与对应事项
-/
-- 仅译群众防空组织的平时归属和协助职责。第一项取「平时」这类主体或条件，第二项取「纳入应急救援体系」这类对应事项。
def listedPair_13a30ea78c84_38 (scope item : String) : Bool :=
  (["平时"] : List String).contains scope && (["纳入应急救援体系", "协助应急管理等部门担负抢险救灾任务"] : List String).contains item
theorem rule_13a30ea78c84_38 (s i : String) :
    listedPair_13a30ea78c84_38 s i = true ↔ s ∈ (["平时"] : List String) ∧ i ∈ (["纳入应急救援体系", "协助应急管理等部门担负抢险救灾任务"] : List String) := by
  simp only [listedPair_13a30ea78c84_38, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_13a30ea78c84_38 "平时" "纳入应急救援体系" = true := by decide
example : listedPair_13a30ea78c84_38 "平时" "协助应急管理等部门担负抢险救灾任务" = true := by decide
example : listedPair_13a30ea78c84_38 "平时" "未列事项" = false := by decide
example : listedPair_13a30ea78c84_38 "未列对象" "协助应急管理等部门担负抢险救灾任务" = false := by decide

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第十五条（节选）　动物饲养场、屠宰企业的执业兽医、动物防疫技术人员或者兽医卫生检验等有关人员，应当协助官方兽医实施检疫。
条文明列的对象与对应事项
-/
-- 仅限动物饲养场和屠宰企业所列有关人员的协助职责。第一项取「执业兽医」这类主体或条件，第二项取「协助官方兽医实施检疫」这类对应事项。
def listedPair_5c36008aaeb7_15 (scope item : String) : Bool :=
  (["执业兽医", "动物防疫技术人员", "兽医卫生检验"] : List String).contains scope && (["协助官方兽医实施检疫"] : List String).contains item
theorem rule_5c36008aaeb7_15 (s i : String) :
    listedPair_5c36008aaeb7_15 s i = true ↔ s ∈ (["执业兽医", "动物防疫技术人员", "兽医卫生检验"] : List String) ∧ i ∈ (["协助官方兽医实施检疫"] : List String) := by
  simp only [listedPair_5c36008aaeb7_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5c36008aaeb7_15 "执业兽医" "协助官方兽医实施检疫" = true := by decide
example : listedPair_5c36008aaeb7_15 "兽医卫生检验" "协助官方兽医实施检疫" = true := by decide
example : listedPair_5c36008aaeb7_15 "执业兽医" "未列事项" = false := by decide
example : listedPair_5c36008aaeb7_15 "未列对象" "协助官方兽医实施检疫" = false := by decide

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第十六条（节选）　自然保护区应当加强野外保护站点、巡护路网、监测监控、应急救灾、森林草原防火、有害生物防治和疫源疫病防控等保护管理设施建设。
条文明列的对象与对应事项
-/
-- 仅译自然保护区应当加强的四类保护管理设施建设。第一项取「自然保护区」这类主体或条件，第二项取「应急救灾」这类对应事项。
def listedPair_49216ee8e179_16 (scope item : String) : Bool :=
  (["自然保护区"] : List String).contains scope && (["应急救灾", "森林草原防火", "有害生物防治", "疫源疫病防控"] : List String).contains item
theorem rule_49216ee8e179_16 (s i : String) :
    listedPair_49216ee8e179_16 s i = true ↔ s ∈ (["自然保护区"] : List String) ∧ i ∈ (["应急救灾", "森林草原防火", "有害生物防治", "疫源疫病防控"] : List String) := by
  simp only [listedPair_49216ee8e179_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_49216ee8e179_16 "自然保护区" "应急救灾" = true := by decide
example : listedPair_49216ee8e179_16 "自然保护区" "疫源疫病防控" = true := by decide
example : listedPair_49216ee8e179_16 "自然保护区" "未列事项" = false := by decide
example : listedPair_49216ee8e179_16 "未列对象" "疫源疫病防控" = false := by decide

end LocalLaw.Supplement
