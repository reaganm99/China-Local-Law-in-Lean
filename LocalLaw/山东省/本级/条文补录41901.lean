import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第四十七条（节选）　推动建立中日、中韩通关合作机制，加强中日、中韩海关间经认证的经营者互认合作，
地方条文中可独立核对的职责、事项和对象
-/
-- 通关与海关合作的双边范围。第一项取「中日」这类主体或条件，第二项取「通关合作机制」这类对应事项。
def listedPair_4568229a5cfb_47 (scope item : String) : Bool :=
  (["中日", "中韩"] : List String).contains scope && (["通关合作机制", "经认证的经营者互认合作"] : List String).contains item
theorem rule_4568229a5cfb_47 (s i : String) :
    listedPair_4568229a5cfb_47 s i = true ↔ s ∈ (["中日", "中韩"] : List String) ∧ i ∈ (["通关合作机制", "经认证的经营者互认合作"] : List String) := by
  simp only [listedPair_4568229a5cfb_47, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4568229a5cfb_47 "中日" "通关合作机制" = true := by decide
example : listedPair_4568229a5cfb_47 "中韩" "经认证的经营者互认合作" = true := by decide
example : listedPair_4568229a5cfb_47 "中日" "未列事项" = false := by decide
example : listedPair_4568229a5cfb_47 "未列对象" "经认证的经营者互认合作" = false := by decide

/- 《山东省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128345c0f746e
原文节选
第九条（节选）　国防教育内容包括时事政策、爱国主义、革命传统、法律法规、公民的权利和义务、
地方条文中可独立核对的职责、事项和对象
-/
-- 教育的部分明列内容。第一项取「国防教育」这类主体或条件，第二项取「时事政策」这类对应事项。
def listedPair_259f87002f4f_9 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["时事政策", "爱国主义", "革命传统", "法律法规", "公民的权利和义务"] : List String).contains item
theorem rule_259f87002f4f_9 (s i : String) :
    listedPair_259f87002f4f_9 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["时事政策", "爱国主义", "革命传统", "法律法规", "公民的权利和义务"] : List String) := by
  simp only [listedPair_259f87002f4f_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_259f87002f4f_9 "国防教育" "时事政策" = true := by decide
example : listedPair_259f87002f4f_9 "国防教育" "公民的权利和义务" = true := by decide
example : listedPair_259f87002f4f_9 "国防教育" "未列事项" = false := by decide
example : listedPair_259f87002f4f_9 "未列对象" "公民的权利和义务" = false := by decide

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第二十条（节选）　无偿献血者自献血之日起五年内免费享受五倍无偿献血量的医疗用血，五年后免费享受与无偿献血量等量的医疗用血，或者其配偶和直系亲属自献血三十日起免费享受与无偿献血量等量的医疗用血。
地方条文中可独立核对的职责、事项和对象
-/
-- 仅核对亲属优惠规定的相对起点，不折算具体日期。第一项取「配偶」这类主体或条件，第二项取「自献血三十日起」这类对应事项。
def listedPair_0a7041358959_20 (scope item : String) : Bool :=
  (["配偶", "直系亲属"] : List String).contains scope && (["自献血三十日起"] : List String).contains item
theorem rule_0a7041358959_20 (s i : String) :
    listedPair_0a7041358959_20 s i = true ↔ s ∈ (["配偶", "直系亲属"] : List String) ∧ i ∈ (["自献血三十日起"] : List String) := by
  simp only [listedPair_0a7041358959_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0a7041358959_20 "配偶" "自献血三十日起" = true := by decide
example : listedPair_0a7041358959_20 "直系亲属" "自献血三十日起" = true := by decide
example : listedPair_0a7041358959_20 "配偶" "未列事项" = false := by decide
example : listedPair_0a7041358959_20 "未列对象" "自献血三十日起" = false := by decide

end LocalLaw.Supplement
