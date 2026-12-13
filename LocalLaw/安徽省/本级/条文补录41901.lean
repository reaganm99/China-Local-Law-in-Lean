import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第八条（节选）　禁止在风景区内从事下列活动：\（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动，擅自挖沙、取土；\（二）烧砖瓦、烧石灰；
地方条文中可独立核对的职责、事项和对象
-/
-- 区域内禁止的第二项所列活动。第一项取「风景区」这类主体或条件，第二项取「烧砖瓦」这类对应事项。
def listedPair_e398a73395eb_8 (scope item : String) : Bool :=
  (["风景区"] : List String).contains scope && (["烧砖瓦", "烧石灰"] : List String).contains item
theorem rule_e398a73395eb_8 (s i : String) :
    listedPair_e398a73395eb_8 s i = true ↔ s ∈ (["风景区"] : List String) ∧ i ∈ (["烧砖瓦", "烧石灰"] : List String) := by
  simp only [listedPair_e398a73395eb_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e398a73395eb_8 "风景区" "烧砖瓦" = true := by decide
example : listedPair_e398a73395eb_8 "风景区" "烧石灰" = true := by decide
example : listedPair_e398a73395eb_8 "风景区" "未列事项" = false := by decide
example : listedPair_e398a73395eb_8 "未列对象" "烧石灰" = false := by decide

/- 《安徽省全民国防教育条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d012870fde
原文节选
第十六条（节选）　国防教育的师资可从下列人员中选任：（一）各级领导干部、理论宣传工作者、学校教师；
地方条文中可独立核对的职责、事项和对象
-/
-- 第一项可供选任的人员范围。第一项取「国防教育的师资」这类主体或条件，第二项取「各级领导干部」这类对应事项。
def listedPair_d6a58bc94946_16 (scope item : String) : Bool :=
  (["国防教育的师资"] : List String).contains scope && (["各级领导干部", "理论宣传工作者", "学校教师"] : List String).contains item
theorem rule_d6a58bc94946_16 (s i : String) :
    listedPair_d6a58bc94946_16 s i = true ↔ s ∈ (["国防教育的师资"] : List String) ∧ i ∈ (["各级领导干部", "理论宣传工作者", "学校教师"] : List String) := by
  simp only [listedPair_d6a58bc94946_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d6a58bc94946_16 "国防教育的师资" "各级领导干部" = true := by decide
example : listedPair_d6a58bc94946_16 "国防教育的师资" "学校教师" = true := by decide
example : listedPair_d6a58bc94946_16 "国防教育的师资" "未列事项" = false := by decide
example : listedPair_d6a58bc94946_16 "未列对象" "学校教师" = false := by decide

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第十八条（节选）　劳动者在生产经营过程中，必须遵守劳动安全卫生制度
地方条文中可独立核对的职责、事项和对象
-/
-- 在生产经营过程中必须遵守的制度。第一项取「劳动者」这类主体或条件，第二项取「劳动安全卫生制度」这类对应事项。
def listedPair_4c8391f57392_18 (scope item : String) : Bool :=
  (["劳动者"] : List String).contains scope && (["劳动安全卫生制度"] : List String).contains item
theorem rule_4c8391f57392_18 (s i : String) :
    listedPair_4c8391f57392_18 s i = true ↔ s ∈ (["劳动者"] : List String) ∧ i ∈ (["劳动安全卫生制度"] : List String) := by
  simp only [listedPair_4c8391f57392_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4c8391f57392_18 "劳动者" "劳动安全卫生制度" = true := by decide
example : listedPair_4c8391f57392_18 "劳动者" "劳动安全卫生制度" = true := by decide
example : listedPair_4c8391f57392_18 "劳动者" "未列事项" = false := by decide
example : listedPair_4c8391f57392_18 "未列对象" "劳动安全卫生制度" = false := by decide

end LocalLaw.Supplement
