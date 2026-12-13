import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第十八条（节选）　（九）社会治安防范、交通安全、禁毒、反诈骗等宣传教育；
条文明列的对象与对应事项
-/
-- 仅核对勤务辅警可协助开展的第九项宣传教育主题，不扩展为独立职权。第一项取「社会治安防范」这类主体或条件，第二项取「宣传教育」这类对应事项。
def listedPair_8259e09b21f0_18 (scope item : String) : Bool :=
  (["社会治安防范", "交通安全", "禁毒", "反诈骗"] : List String).contains scope && (["宣传教育"] : List String).contains item
theorem rule_8259e09b21f0_18 (s i : String) :
    listedPair_8259e09b21f0_18 s i = true ↔ s ∈ (["社会治安防范", "交通安全", "禁毒", "反诈骗"] : List String) ∧ i ∈ (["宣传教育"] : List String) := by
  simp only [listedPair_8259e09b21f0_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8259e09b21f0_18 "社会治安防范" "宣传教育" = true := by decide
example : listedPair_8259e09b21f0_18 "反诈骗" "宣传教育" = true := by decide
example : listedPair_8259e09b21f0_18 "社会治安防范" "未列事项" = false := by decide
example : listedPair_8259e09b21f0_18 "未列对象" "宣传教育" = false := by decide

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第十六条（节选）　矿山爆破作业和爆炸物品的管理，必须执行国务院《民用爆炸物品安全管理条例》和国家有关爆破安全的规定。
条文明列的对象与对应事项
-/
-- 仅译两类事项的转引依据，不涉及作业细节。第一项取「矿山爆破作业」这类主体或条件，第二项取「《民用爆炸物品安全管理条例》」这类对应事项。
def listedPair_92ee84967417_16 (scope item : String) : Bool :=
  (["矿山爆破作业", "爆炸物品的管理"] : List String).contains scope && (["《民用爆炸物品安全管理条例》", "国家有关爆破安全的规定"] : List String).contains item
theorem rule_92ee84967417_16 (s i : String) :
    listedPair_92ee84967417_16 s i = true ↔ s ∈ (["矿山爆破作业", "爆炸物品的管理"] : List String) ∧ i ∈ (["《民用爆炸物品安全管理条例》", "国家有关爆破安全的规定"] : List String) := by
  simp only [listedPair_92ee84967417_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_92ee84967417_16 "矿山爆破作业" "《民用爆炸物品安全管理条例》" = true := by decide
example : listedPair_92ee84967417_16 "爆炸物品的管理" "国家有关爆破安全的规定" = true := by decide
example : listedPair_92ee84967417_16 "矿山爆破作业" "未列事项" = false := by decide
example : listedPair_92ee84967417_16 "未列对象" "国家有关爆破安全的规定" = false := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第二十三条（节选）　民兵、预备役人员的军事训练，应当按照训用一致、突出重点、分类施训、注重实效、适应高科技条件下局部战争和维护社会治安任务需要的原则进行。
条文明列的对象与对应事项
-/
-- 仅译条文所列人员训练遵循的四项一般原则。第一项取「民兵」这类主体或条件，第二项取「训用一致」这类对应事项。
def listedPair_36f94840e319_23 (scope item : String) : Bool :=
  (["民兵", "预备役人员"] : List String).contains scope && (["训用一致", "突出重点", "分类施训", "注重实效"] : List String).contains item
theorem rule_36f94840e319_23 (s i : String) :
    listedPair_36f94840e319_23 s i = true ↔ s ∈ (["民兵", "预备役人员"] : List String) ∧ i ∈ (["训用一致", "突出重点", "分类施训", "注重实效"] : List String) := by
  simp only [listedPair_36f94840e319_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_36f94840e319_23 "民兵" "训用一致" = true := by decide
example : listedPair_36f94840e319_23 "预备役人员" "注重实效" = true := by decide
example : listedPair_36f94840e319_23 "民兵" "未列事项" = false := by decide
example : listedPair_36f94840e319_23 "未列对象" "注重实效" = false := by decide

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第三十条（节选）　（二）侵占、哄抢、盗窃电信设施；
条文明列的对象与对应事项
-/
-- 只译本条第二项禁止的侵害电信设施财产行为。第一项取「侵占」这类主体或条件，第二项取「电信设施」这类对应事项。
def listedPair_78c568db1442_30 (scope item : String) : Bool :=
  (["侵占", "哄抢", "盗窃"] : List String).contains scope && (["电信设施"] : List String).contains item
theorem rule_78c568db1442_30 (s i : String) :
    listedPair_78c568db1442_30 s i = true ↔ s ∈ (["侵占", "哄抢", "盗窃"] : List String) ∧ i ∈ (["电信设施"] : List String) := by
  simp only [listedPair_78c568db1442_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_78c568db1442_30 "侵占" "电信设施" = true := by decide
example : listedPair_78c568db1442_30 "盗窃" "电信设施" = true := by decide
example : listedPair_78c568db1442_30 "侵占" "未列事项" = false := by decide
example : listedPair_78c568db1442_30 "未列对象" "电信设施" = false := by decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第三十七条（节选）　（三）卫生处理，是指消毒、杀虫、灭鼠等卫生措施以及隔离、留验、就地检验等医学措施。
条文明列的对象与对应事项
-/
-- 仅核对本条定义将卫生处理分为的两个类别，不用于决定采取何种措施。第一项取「卫生处理」这类主体或条件，第二项取「卫生措施」这类对应事项。
def listedPair_58cc30052bb3_37 (scope item : String) : Bool :=
  (["卫生处理"] : List String).contains scope && (["卫生措施", "医学措施"] : List String).contains item
theorem rule_58cc30052bb3_37 (s i : String) :
    listedPair_58cc30052bb3_37 s i = true ↔ s ∈ (["卫生处理"] : List String) ∧ i ∈ (["卫生措施", "医学措施"] : List String) := by
  simp only [listedPair_58cc30052bb3_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_58cc30052bb3_37 "卫生处理" "卫生措施" = true := by decide
example : listedPair_58cc30052bb3_37 "卫生处理" "医学措施" = true := by decide
example : listedPair_58cc30052bb3_37 "卫生处理" "未列事项" = false := by decide
example : listedPair_58cc30052bb3_37 "未列对象" "医学措施" = false := by decide

end LocalLaw.Supplement
