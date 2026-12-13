import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第六十八条（节选）　本条例所称南繁，是指利用我国南方特别是海南岛南部地区冬季特有的光温资源，缩短育种年限，加快繁育进程，开展农作物种子科研育种及加代、种植鉴定和种子生产等活动。
公共政策、机构分工与行政管理事项
-/
-- 法定定义所明确的目的。第一项取「南繁」这类主体或条件，第二项取「缩短育种年限」这类对应事项。
def listedPair_b2202d0dd9e2_68 (scope item : String) : Bool :=
  (["南繁"] : List String).contains scope && (["缩短育种年限", "加快繁育进程"] : List String).contains item
theorem rule_b2202d0dd9e2_68 (s i : String) :
    listedPair_b2202d0dd9e2_68 s i = true ↔ s ∈ (["南繁"] : List String) ∧ i ∈ (["缩短育种年限", "加快繁育进程"] : List String) := by
  simp only [listedPair_b2202d0dd9e2_68, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b2202d0dd9e2_68 "南繁" "缩短育种年限" = true := by decide
example : listedPair_b2202d0dd9e2_68 "南繁" "加快繁育进程" = true := by decide
example : listedPair_b2202d0dd9e2_68 "南繁" "未列事项" = false := by decide
example : listedPair_b2202d0dd9e2_68 "未列对象" "加快繁育进程" = false := by decide

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第二十四条（节选）　民航空中交通管理和机场管理部门在保证飞行安全的前提下，为实施人工影响天气作业提供时间、导航、机场机位等保障。
公共政策、机构分工与行政管理事项
-/
-- 保证飞行安全前提下提供的行政服务事项。第一项取「民航空中交通管理」这类主体或条件，第二项取「时间」这类对应事项。
def listedPair_4b4f544c5e69_24 (scope item : String) : Bool :=
  (["民航空中交通管理", "机场管理部门"] : List String).contains scope && (["时间", "导航", "机场机位"] : List String).contains item
theorem rule_4b4f544c5e69_24 (s i : String) :
    listedPair_4b4f544c5e69_24 s i = true ↔ s ∈ (["民航空中交通管理", "机场管理部门"] : List String) ∧ i ∈ (["时间", "导航", "机场机位"] : List String) := by
  simp only [listedPair_4b4f544c5e69_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4b4f544c5e69_24 "民航空中交通管理" "时间" = true := by decide
example : listedPair_4b4f544c5e69_24 "机场管理部门" "机场机位" = true := by decide
example : listedPair_4b4f544c5e69_24 "民航空中交通管理" "未列事项" = false := by decide
example : listedPair_4b4f544c5e69_24 "未列对象" "机场机位" = false := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第二十八条（节选）　本条例下列用语的含义：（一）畜禽新品种，是指通过人工选育，主要遗传性状具备一致性和稳定性，并具有一定经济价值的畜禽群体；
公共政策、机构分工与行政管理事项
-/
-- 定义所列主要遗传性状的两项属性，其他条件另计。第一项取「畜禽新品种」这类主体或条件，第二项取「一致性」这类对应事项。
def listedPair_41498039b0bb_28 (scope item : String) : Bool :=
  (["畜禽新品种"] : List String).contains scope && (["一致性", "稳定性"] : List String).contains item
theorem rule_41498039b0bb_28 (s i : String) :
    listedPair_41498039b0bb_28 s i = true ↔ s ∈ (["畜禽新品种"] : List String) ∧ i ∈ (["一致性", "稳定性"] : List String) := by
  simp only [listedPair_41498039b0bb_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_41498039b0bb_28 "畜禽新品种" "一致性" = true := by decide
example : listedPair_41498039b0bb_28 "畜禽新品种" "稳定性" = true := by decide
example : listedPair_41498039b0bb_28 "畜禽新品种" "未列事项" = false := by decide
example : listedPair_41498039b0bb_28 "未列对象" "稳定性" = false := by decide

end LocalLaw.Supplement
