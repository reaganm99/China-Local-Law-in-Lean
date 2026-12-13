import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第八条（节选）　国防教育的内容包括:国防理论、国防法制、国防地理、国防经济、
地方条文中可独立核对的职责、事项和对象
-/
-- 本条明列的部分教育内容。第一项取「国防教育」这类主体或条件，第二项取「国防理论」这类对应事项。
def listedPair_6a34983e078d_8 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["国防理论", "国防法制", "国防地理", "国防经济"] : List String).contains item
theorem rule_6a34983e078d_8 (s i : String) :
    listedPair_6a34983e078d_8 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["国防理论", "国防法制", "国防地理", "国防经济"] : List String) := by
  simp only [listedPair_6a34983e078d_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6a34983e078d_8 "国防教育" "国防理论" = true := by decide
example : listedPair_6a34983e078d_8 "国防教育" "国防经济" = true := by decide
example : listedPair_6a34983e078d_8 "国防教育" "未列事项" = false := by decide
example : listedPair_6a34983e078d_8 "未列对象" "国防经济" = false := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第二条（节选）　本条例所称母婴保健是指为了保证母亲和婴幼儿的健康而进行的婚前保健、
地方条文中可独立核对的职责、事项和对象
-/
-- 首项列明的服务类型。第一项取「母婴保健」这类主体或条件，第二项取「婚前保健」这类对应事项。
def listedPair_2faecfb8e650_2 (scope item : String) : Bool :=
  (["母婴保健"] : List String).contains scope && (["婚前保健"] : List String).contains item
theorem rule_2faecfb8e650_2 (s i : String) :
    listedPair_2faecfb8e650_2 s i = true ↔ s ∈ (["母婴保健"] : List String) ∧ i ∈ (["婚前保健"] : List String) := by
  simp only [listedPair_2faecfb8e650_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2faecfb8e650_2 "母婴保健" "婚前保健" = true := by decide
example : listedPair_2faecfb8e650_2 "母婴保健" "婚前保健" = true := by decide
example : listedPair_2faecfb8e650_2 "母婴保健" "未列事项" = false := by decide
example : listedPair_2faecfb8e650_2 "未列对象" "婚前保健" = false := by decide

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第五十五条（节选）　支持民营经济组织通过加强技能培训、扩大吸纳就业、
地方条文中可独立核对的职责、事项和对象
-/
-- 支持的政策措施。第一项取「民营经济组织」这类主体或条件，第二项取「加强技能培训」这类对应事项。
def listedPair_ed5cd00fb3b2_55 (scope item : String) : Bool :=
  (["民营经济组织"] : List String).contains scope && (["加强技能培训", "扩大吸纳就业"] : List String).contains item
theorem rule_ed5cd00fb3b2_55 (s i : String) :
    listedPair_ed5cd00fb3b2_55 s i = true ↔ s ∈ (["民营经济组织"] : List String) ∧ i ∈ (["加强技能培训", "扩大吸纳就业"] : List String) := by
  simp only [listedPair_ed5cd00fb3b2_55, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ed5cd00fb3b2_55 "民营经济组织" "加强技能培训" = true := by decide
example : listedPair_ed5cd00fb3b2_55 "民营经济组织" "扩大吸纳就业" = true := by decide
example : listedPair_ed5cd00fb3b2_55 "民营经济组织" "未列事项" = false := by decide
example : listedPair_ed5cd00fb3b2_55 "未列对象" "扩大吸纳就业" = false := by decide

end LocalLaw.Supplement
