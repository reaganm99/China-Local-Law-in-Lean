import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第二条（节选）　海上搜寻救助，是指船舶、设施在海上（含内河水域）发生火灾、爆炸、碰撞、搁浅、沉没，油类物质或者危险化学品泄漏，以及民用航空器海上遇险造成或者可能造成人员伤亡、水域污染的突发事件，海上搜寻救助机构组织、协调、指挥有关单位和人员，确定遇险船舶、设施、民用航空器和遇险人员位置，援救遇险人员和防治水域污染的行动。
地方民生与行业管理的明确范围及对应职责
-/
-- 只列法定海上搜寻救助情形中机构对有关人员和单位的职责。第一项取「海上搜寻救助机构」这类主体或条件，第二项取「组织」这类对应事项。
def listedPair_2042e8c3318b_2 (scope item : String) : Bool :=
  (["海上搜寻救助机构"] : List String).contains scope && (["组织", "协调", "指挥"] : List String).contains item
theorem rule_2042e8c3318b_2 (s i : String) :
    listedPair_2042e8c3318b_2 s i = true ↔ s ∈ (["海上搜寻救助机构"] : List String) ∧ i ∈ (["组织", "协调", "指挥"] : List String) := by
  simp only [listedPair_2042e8c3318b_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2042e8c3318b_2 "海上搜寻救助机构" "组织" = true := by decide
example : listedPair_2042e8c3318b_2 "海上搜寻救助机构" "指挥" = true := by decide
example : listedPair_2042e8c3318b_2 "海上搜寻救助机构" "未列事项" = false := by decide
example : listedPair_2042e8c3318b_2 "未列对象" "指挥" = false := by decide

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第三十条（节选）　禁止吸食、注射毒品；禁止强迫、引诱、教唆、欺骗和容留他人吸食、注射毒品；
地方民生与行业管理的明确范围及对应职责
-/
-- 限第二项以所列方式涉及他人使用毒品的禁令。第一项取「强迫」这类主体或条件，第二项取「吸食」这类对应事项。
def listedPair_fc4f32a08667_30 (scope item : String) : Bool :=
  (["强迫", "引诱", "教唆", "欺骗", "容留"] : List String).contains scope && (["吸食", "注射"] : List String).contains item
theorem rule_fc4f32a08667_30 (s i : String) :
    listedPair_fc4f32a08667_30 s i = true ↔ s ∈ (["强迫", "引诱", "教唆", "欺骗", "容留"] : List String) ∧ i ∈ (["吸食", "注射"] : List String) := by
  simp only [listedPair_fc4f32a08667_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fc4f32a08667_30 "强迫" "吸食" = true := by decide
example : listedPair_fc4f32a08667_30 "容留" "注射" = true := by decide
example : listedPair_fc4f32a08667_30 "强迫" "未列事项" = false := by decide
example : listedPair_fc4f32a08667_30 "未列对象" "注射" = false := by decide

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第十一条（节选）　钟乳石采集人必须按照批准的采集方案采集，禁止使用破坏性的爆破、击打等方式采集钟乳石。
地方民生与行业管理的明确范围及对应职责
-/
-- 限采集人须按获批方案采集的约束。第一项取「钟乳石采集人」这类主体或条件，第二项取「批准的采集方案」这类对应事项。
def listedPair_411729dea105_11 (scope item : String) : Bool :=
  (["钟乳石采集人"] : List String).contains scope && (["批准的采集方案"] : List String).contains item
theorem rule_411729dea105_11 (s i : String) :
    listedPair_411729dea105_11 s i = true ↔ s ∈ (["钟乳石采集人"] : List String) ∧ i ∈ (["批准的采集方案"] : List String) := by
  simp only [listedPair_411729dea105_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_411729dea105_11 "钟乳石采集人" "批准的采集方案" = true := by decide
example : listedPair_411729dea105_11 "钟乳石采集人" "批准的采集方案" = true := by decide
example : listedPair_411729dea105_11 "钟乳石采集人" "未列事项" = false := by decide
example : listedPair_411729dea105_11 "未列对象" "批准的采集方案" = false := by decide

end LocalLaw.Supplement
