import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第九条（节选）　在防洪工程设施保护范围内，禁止爆破、打井、采石、取土、开渠、挖窖、挖塘、葬坟、开采地下资源等危害防洪工程设施安全的活动。
地方民生与行业管理的明确范围及对应职责
-/
-- 限危害防洪工程设施安全的相应活动。第一项取「防洪工程设施保护范围」这类主体或条件，第二项取「打井」这类对应事项。
def listedPair_45377f78dd0a_9 (scope item : String) : Bool :=
  (["防洪工程设施保护范围"] : List String).contains scope && (["打井", "采石", "取土", "开渠", "挖窖", "挖塘", "葬坟", "开采地下资源"] : List String).contains item
theorem rule_45377f78dd0a_9 (s i : String) :
    listedPair_45377f78dd0a_9 s i = true ↔ s ∈ (["防洪工程设施保护范围"] : List String) ∧ i ∈ (["打井", "采石", "取土", "开渠", "挖窖", "挖塘", "葬坟", "开采地下资源"] : List String) := by
  simp only [listedPair_45377f78dd0a_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_45377f78dd0a_9 "防洪工程设施保护范围" "打井" = true := by decide
example : listedPair_45377f78dd0a_9 "防洪工程设施保护范围" "开采地下资源" = true := by decide
example : listedPair_45377f78dd0a_9 "防洪工程设施保护范围" "未列事项" = false := by decide
example : listedPair_45377f78dd0a_9 "未列对象" "开采地下资源" = false := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第三十二条（节选）　高低温作业、粉尘及有毒有害气体作业、放射性作业等可能造成职业危害的场所应当采用有效的职业病防治技术、工艺、原材料，并为从业人员配备符合规定的个人防护用品。
地方民生与行业管理的明确范围及对应职责
-/
-- 限可能造成职业危害的场所对从业人员配备符合规定防护用品的义务。第一项取「高低温作业」这类主体或条件，第二项取「个人防护用品」这类对应事项。
def listedPair_57de30009e03_32 (scope item : String) : Bool :=
  (["高低温作业", "粉尘及有毒有害气体作业", "放射性作业"] : List String).contains scope && (["个人防护用品"] : List String).contains item
theorem rule_57de30009e03_32 (s i : String) :
    listedPair_57de30009e03_32 s i = true ↔ s ∈ (["高低温作业", "粉尘及有毒有害气体作业", "放射性作业"] : List String) ∧ i ∈ (["个人防护用品"] : List String) := by
  simp only [listedPair_57de30009e03_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_57de30009e03_32 "高低温作业" "个人防护用品" = true := by decide
example : listedPair_57de30009e03_32 "放射性作业" "个人防护用品" = true := by decide
example : listedPair_57de30009e03_32 "高低温作业" "未列事项" = false := by decide
example : listedPair_57de30009e03_32 "未列对象" "个人防护用品" = false := by decide

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第二十五条（节选）　住宅、厂房等房屋的出租人、管理人、物业服务企业发现承租人或者出租房屋内有涉嫌毒品违法犯罪活动的，应当及时向公安机关报告。
地方民生与行业管理的明确范围及对应职责
-/
-- 首句限发现承租人或者出租房屋内有涉嫌毒品违法犯罪活动时应及时报告。第一项取「出租人」这类主体或条件，第二项取「向公安机关报告」这类对应事项。
def listedPair_7458e3c7f8a3_25 (scope item : String) : Bool :=
  (["出租人", "管理人", "物业服务企业"] : List String).contains scope && (["向公安机关报告"] : List String).contains item
theorem rule_7458e3c7f8a3_25 (s i : String) :
    listedPair_7458e3c7f8a3_25 s i = true ↔ s ∈ (["出租人", "管理人", "物业服务企业"] : List String) ∧ i ∈ (["向公安机关报告"] : List String) := by
  simp only [listedPair_7458e3c7f8a3_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7458e3c7f8a3_25 "出租人" "向公安机关报告" = true := by decide
example : listedPair_7458e3c7f8a3_25 "物业服务企业" "向公安机关报告" = true := by decide
example : listedPair_7458e3c7f8a3_25 "出租人" "未列事项" = false := by decide
example : listedPair_7458e3c7f8a3_25 "未列对象" "向公安机关报告" = false := by decide

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第二十九条（节选）　禁止在食品中添加罂粟壳、罂粟籽、罂粟苗等毒品原植物及其非法制品。
地方民生与行业管理的明确范围及对应职责
-/
-- 不得添加条列原植物及其非法制品，其他物品另计。第一项取「食品」这类主体或条件，第二项取「毒品原植物」这类对应事项。
def listedPair_7458e3c7f8a3_29 (scope item : String) : Bool :=
  (["食品"] : List String).contains scope && (["毒品原植物", "非法制品"] : List String).contains item
theorem rule_7458e3c7f8a3_29 (s i : String) :
    listedPair_7458e3c7f8a3_29 s i = true ↔ s ∈ (["食品"] : List String) ∧ i ∈ (["毒品原植物", "非法制品"] : List String) := by
  simp only [listedPair_7458e3c7f8a3_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7458e3c7f8a3_29 "食品" "毒品原植物" = true := by decide
example : listedPair_7458e3c7f8a3_29 "食品" "非法制品" = true := by decide
example : listedPair_7458e3c7f8a3_29 "食品" "未列事项" = false := by decide
example : listedPair_7458e3c7f8a3_29 "未列对象" "非法制品" = false := by decide

end LocalLaw.Supplement
