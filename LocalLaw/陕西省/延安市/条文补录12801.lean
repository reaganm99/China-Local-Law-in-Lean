import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第二十四条（节选）　在公共环境卫生方面，重点治理下列不文明行为：（一）乱扔烟头、果皮、口香糖、饮料瓶等废弃物，随意倾倒生活垃圾；（二）随地吐痰、便溺；（三）在禁止区域露天烧烤；（四）在城市的建（构）筑物、公共设施、路面和树木等处刻画、涂写、喷涂等影响市容的行为；（五）随意张贴、悬挂宣传品；（六）携带犬只出户，不及时清理犬只排泄物。
列举事项的分项归属
-/
def check_ba56def81081_24 : Rule :=
  ⟨"在公共环境卫生方面，重点治理下列不文明行为：", .candidate, ["乱扔烟头、果皮、口香糖、饮料瓶等废弃物，随意倾倒生活垃圾", "随地吐痰、便溺", "在禁止区域露天烧烤", "在城市的建（构）筑物、公共设施、路面和树木等处刻画、涂写、喷涂等影响市容的行为", "随意张贴、悬挂宣传品", "携带犬只出户，不及时清理犬只排泄物"]⟩
theorem rule_ba56def81081_24 (e : Evidence) :
    confirmed check_ba56def81081_24 e = true ↔ e.sameCase = true ∧ e.common check_ba56def81081_24.head = .yes ∧
      (∃ s ∈ check_ba56def81081_24.items, matched check_ba56def81081_24 e s = true) ∧
      (requiresAll check_ba56def81081_24.mode = true → ∀ s ∈ check_ba56def81081_24.items, accounted check_ba56def81081_24 e s = true) :=
  confirmed_iff check_ba56def81081_24 e
set_option maxRecDepth 4096 in
example : tests check_ba56def81081_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第二十六条（节选）　在旅游方面，重点治理下列不文明行为：（一）诱导、欺骗、强迫或者变相强迫游客购物、参加另行付费旅游项目；（二）刻画、污损人文景观、自然景观、文物古迹、革命旧址、英雄烈士纪念设施；（三）歪曲、丑化、亵渎、否定延安精神、英雄烈士事迹和精神。
列举事项的分项归属
-/
def check_ba56def81081_26 : Rule :=
  ⟨"在旅游方面，重点治理下列不文明行为：", .candidate, ["诱导、欺骗、强迫或者变相强迫游客购物、参加另行付费旅游项目", "刻画、污损人文景观、自然景观、文物古迹、革命旧址、英雄烈士纪念设施", "歪曲、丑化、亵渎、否定延安精神、英雄烈士事迹和精神"]⟩
theorem rule_ba56def81081_26 (e : Evidence) :
    confirmed check_ba56def81081_26 e = true ↔ e.sameCase = true ∧ e.common check_ba56def81081_26.head = .yes ∧
      (∃ s ∈ check_ba56def81081_26.items, matched check_ba56def81081_26 e s = true) ∧
      (requiresAll check_ba56def81081_26.mode = true → ∀ s ∈ check_ba56def81081_26.items, accounted check_ba56def81081_26 e s = true) :=
  confirmed_iff check_ba56def81081_26 e
set_option maxRecDepth 4096 in
example : tests check_ba56def81081_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第二十七条（节选）　在城乡社区生活方面，重点治理下列不文明行为：（一）违反规定搭建建（构）筑物；（二）在城区街道搭建灵棚、摆设花圈，在午休、夜晚时段吹奏、播放哀乐；（三）组织或者参与赌博、色情、封建迷信和邪教活动；（四）在建筑物内的共用通道、电梯间、楼梯间、安全出口处等公共区域停放电动自行车、电动摩托车和电动三轮车或者充电，堆放杂物；（五）在室外悬挂摆放危害公共安全的物品，从建（构）筑物内向外抛掷物品；（六）装饰装修时违反有关作业、作息时间和环境噪声污染防治等规定。
列举事项的分项归属
-/
def check_ba56def81081_27 : Rule :=
  ⟨"在城乡社区生活方面，重点治理下列不文明行为：", .candidate, ["违反规定搭建建（构）筑物", "在城区街道搭建灵棚、摆设花圈，在午休、夜晚时段吹奏、播放哀乐", "组织或者参与赌博、色情、封建迷信和邪教活动", "在建筑物内的共用通道、电梯间、楼梯间、安全出口处等公共区域停放电动自行车、电动摩托车和电动三轮车或者充电，堆放杂物", "在室外悬挂摆放危害公共安全的物品，从建（构）筑物内向外抛掷物品", "装饰装修时违反有关作业、作息时间和环境噪声污染防治等规定"]⟩
theorem rule_ba56def81081_27 (e : Evidence) :
    confirmed check_ba56def81081_27 e = true ↔ e.sameCase = true ∧ e.common check_ba56def81081_27.head = .yes ∧
      (∃ s ∈ check_ba56def81081_27.items, matched check_ba56def81081_27 e s = true) ∧
      (requiresAll check_ba56def81081_27.mode = true → ∀ s ∈ check_ba56def81081_27.items, accounted check_ba56def81081_27 e s = true) :=
  confirmed_iff check_ba56def81081_27 e
set_option maxRecDepth 4096 in
example : tests check_ba56def81081_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
