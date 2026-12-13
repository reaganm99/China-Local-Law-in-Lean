import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第三十条（节选）　加强沿海经济带口岸设施和功能建设，推动海关、边检、海事、检验检疫等口岸查验部门实行便利通关服务，提高通关服务的质量和效率。
所在地适用对象与文件或任务的关系
-/
-- 限沿海经济带口岸查验部门的通关便利政策。第一项取「海关」这类主体或条件，第二项取「实行便利通关服务」这类对应事项。
def listedPair_0021bdbda01c_30 (scope item : String) : Bool :=
  (["海关", "边检", "海事", "检验检疫"] : List String).contains scope && (["实行便利通关服务"] : List String).contains item
theorem rule_0021bdbda01c_30 (s i : String) :
    listedPair_0021bdbda01c_30 s i = true ↔ s ∈ (["海关", "边检", "海事", "检验检疫"] : List String) ∧ i ∈ (["实行便利通关服务"] : List String) := by
  simp only [listedPair_0021bdbda01c_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0021bdbda01c_30 "海关" "实行便利通关服务" = true := by decide
example : listedPair_0021bdbda01c_30 "检验检疫" "实行便利通关服务" = true := by decide
example : listedPair_0021bdbda01c_30 "海关" "未列事项" = false := by decide
example : listedPair_0021bdbda01c_30 "未列对象" "实行便利通关服务" = false := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第十八条（节选）　屠宰、经营、运输以及参加展览、演出和比赛的动物，应当附有检疫证明。
所在地适用对象与文件或任务的关系
-/
-- 只列首句中动物应当附有证明的活动。第一项取「屠宰」这类主体或条件，第二项取「检疫证明」这类对应事项。
def listedPair_5f807ff1a5ba_18 (scope item : String) : Bool :=
  (["屠宰", "经营", "运输", "展览", "演出", "比赛"] : List String).contains scope && (["检疫证明"] : List String).contains item
theorem rule_5f807ff1a5ba_18 (s i : String) :
    listedPair_5f807ff1a5ba_18 s i = true ↔ s ∈ (["屠宰", "经营", "运输", "展览", "演出", "比赛"] : List String) ∧ i ∈ (["检疫证明"] : List String) := by
  simp only [listedPair_5f807ff1a5ba_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5f807ff1a5ba_18 "屠宰" "检疫证明" = true := by decide
example : listedPair_5f807ff1a5ba_18 "比赛" "检疫证明" = true := by decide
example : listedPair_5f807ff1a5ba_18 "屠宰" "未列事项" = false := by decide
example : listedPair_5f807ff1a5ba_18 "未列对象" "检疫证明" = false := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第十九条（节选）　禁止转让、伪造、变造检疫证明、检疫标志、畜禽标识。
所在地适用对象与文件或任务的关系
-/
-- 禁止的行为与对象交叉核对。第一项取「转让」这类主体或条件，第二项取「检疫证明」这类对应事项。
def listedPair_5f807ff1a5ba_19 (scope item : String) : Bool :=
  (["转让", "伪造", "变造"] : List String).contains scope && (["检疫证明", "检疫标志", "畜禽标识"] : List String).contains item
theorem rule_5f807ff1a5ba_19 (s i : String) :
    listedPair_5f807ff1a5ba_19 s i = true ↔ s ∈ (["转让", "伪造", "变造"] : List String) ∧ i ∈ (["检疫证明", "检疫标志", "畜禽标识"] : List String) := by
  simp only [listedPair_5f807ff1a5ba_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5f807ff1a5ba_19 "转让" "检疫证明" = true := by decide
example : listedPair_5f807ff1a5ba_19 "变造" "畜禽标识" = true := by decide
example : listedPair_5f807ff1a5ba_19 "转让" "未列事项" = false := by decide
example : listedPair_5f807ff1a5ba_19 "未列对象" "畜禽标识" = false := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第二十一条（节选）　产地检疫合格的，由林业防治检疫机构签发产地检疫合格证。
所在地适用对象与文件或任务的关系
-/
-- 限产地检疫合格后的签发义务，不涉及调运检疫。第一项取「产地检疫合格」这类主体或条件，第二项取「由林业防治检疫机构签发产地检疫合格证」这类对应事项。
def listedPair_a57b32c2d1d4_21 (scope item : String) : Bool :=
  (["产地检疫合格"] : List String).contains scope && (["由林业防治检疫机构签发产地检疫合格证"] : List String).contains item
theorem rule_a57b32c2d1d4_21 (s i : String) :
    listedPair_a57b32c2d1d4_21 s i = true ↔ s ∈ (["产地检疫合格"] : List String) ∧ i ∈ (["由林业防治检疫机构签发产地检疫合格证"] : List String) := by
  simp only [listedPair_a57b32c2d1d4_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a57b32c2d1d4_21 "产地检疫合格" "由林业防治检疫机构签发产地检疫合格证" = true := by decide
example : listedPair_a57b32c2d1d4_21 "产地检疫合格" "由林业防治检疫机构签发产地检疫合格证" = true := by decide
example : listedPair_a57b32c2d1d4_21 "产地检疫合格" "未列事项" = false := by decide
example : listedPair_a57b32c2d1d4_21 "未列对象" "由林业防治检疫机构签发产地检疫合格证" = false := by decide

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第十八条（节选）　畜禽屠宰厂（点）应当在畜禽进场时，查验检疫证明、畜禽标识；
所在地适用对象与文件或任务的关系
-/
-- 限畜禽进场时的两项查验义务。第一项取「畜禽屠宰厂（点）」这类主体或条件，第二项取「检疫证明」这类对应事项。
def listedPair_95a90ad40c50_18 (scope item : String) : Bool :=
  (["畜禽屠宰厂（点）"] : List String).contains scope && (["检疫证明", "畜禽标识"] : List String).contains item
theorem rule_95a90ad40c50_18 (s i : String) :
    listedPair_95a90ad40c50_18 s i = true ↔ s ∈ (["畜禽屠宰厂（点）"] : List String) ∧ i ∈ (["检疫证明", "畜禽标识"] : List String) := by
  simp only [listedPair_95a90ad40c50_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_95a90ad40c50_18 "畜禽屠宰厂（点）" "检疫证明" = true := by decide
example : listedPair_95a90ad40c50_18 "畜禽屠宰厂（点）" "畜禽标识" = true := by decide
example : listedPair_95a90ad40c50_18 "畜禽屠宰厂（点）" "未列事项" = false := by decide
example : listedPair_95a90ad40c50_18 "未列对象" "畜禽标识" = false := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第十五条（节选）　畜禽定点屠宰厂、点屠宰的畜禽，应当持有畜禽产地动物卫生监督机构出具的检疫合格证明和畜禽标识。
所在地适用对象与文件或任务的关系
-/
-- 仅译在该厂屠宰的畜禽须持有的证明和标识，检疫证明须由产地动物卫生监督机构出具。第一项取「畜禽定点屠宰厂」这类主体或条件，第二项取「检疫合格证明」这类对应事项。
def listedPair_c7178334f4ab_15 (scope item : String) : Bool :=
  (["畜禽定点屠宰厂"] : List String).contains scope && (["检疫合格证明", "畜禽标识"] : List String).contains item
theorem rule_c7178334f4ab_15 (s i : String) :
    listedPair_c7178334f4ab_15 s i = true ↔ s ∈ (["畜禽定点屠宰厂"] : List String) ∧ i ∈ (["检疫合格证明", "畜禽标识"] : List String) := by
  simp only [listedPair_c7178334f4ab_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c7178334f4ab_15 "畜禽定点屠宰厂" "检疫合格证明" = true := by decide
example : listedPair_c7178334f4ab_15 "畜禽定点屠宰厂" "畜禽标识" = true := by decide
example : listedPair_c7178334f4ab_15 "畜禽定点屠宰厂" "未列事项" = false := by decide
example : listedPair_c7178334f4ab_15 "未列对象" "畜禽标识" = false := by decide

end LocalLaw.Supplement
