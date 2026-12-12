import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第十七条（节选）　市人民代表大会常务委员会法制工作机构负责研究编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_d463517bf8b4_17 : Rule := ⟨.direct, "市人民代表大会常务委员会法制工作机构", "研究编制立法规划草案和年度立法计划草案"⟩
theorem rule_d463517bf8b4_17 (x : Record) :
    assess check_d463517bf8b4_17 x = .missing ↔
      x.inScope check_d463517bf8b4_17.office check_d463517bf8b4_17.matter = .yes ∧
      allocation check_d463517bf8b4_17 x = .yes ∧ x.performed check_d463517bf8b4_17.office check_d463517bf8b4_17.matter = .no :=
  missing_iff _ _
example : tests check_d463517bf8b4_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第六条（节选）　市、县（市、区）人民政府文化行政主管部门负责本行政区域内传统地方戏剧保护工作。
直接负责事项
-/
def check_4b4f180cab7f_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文化行政主管部门", "本行政区域内传统地方戏剧保护工作"⟩
theorem rule_4b4f180cab7f_6 (x : Record) :
    assess check_4b4f180cab7f_6 x = .missing ↔
      x.inScope check_4b4f180cab7f_6.office check_4b4f180cab7f_6.matter = .yes ∧
      allocation check_4b4f180cab7f_6 x = .yes ∧ x.performed check_4b4f180cab7f_6.office check_4b4f180cab7f_6.matter = .no :=
  missing_iff _ _
example : tests check_4b4f180cab7f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第五条（节选）　市、县（市、区）城市园林绿化主管部门负责城市园林绿化工作。
直接负责事项
-/
def check_76e0923632b9_5 : Rule := ⟨.direct, "市、县（市、区）城市园林绿化主管部门", "城市园林绿化工作"⟩
theorem rule_76e0923632b9_5 (x : Record) :
    assess check_76e0923632b9_5 x = .missing ↔
      x.inScope check_76e0923632b9_5.office check_76e0923632b9_5.matter = .yes ∧
      allocation check_76e0923632b9_5 x = .yes ∧ x.performed check_76e0923632b9_5.office check_76e0923632b9_5.matter = .no :=
  missing_iff _ _
example : tests check_76e0923632b9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第五条（节选）　公安机关交通管理部门负责城市道路车辆通行管理工作。
直接负责事项
-/
def check_6e3f3fc1d996_5 : Rule := ⟨.direct, "公安机关交通管理部门", "城市道路车辆通行管理工作"⟩
theorem rule_6e3f3fc1d996_5 (x : Record) :
    assess check_6e3f3fc1d996_5 x = .missing ↔
      x.inScope check_6e3f3fc1d996_5.office check_6e3f3fc1d996_5.matter = .yes ∧
      allocation check_6e3f3fc1d996_5 x = .yes ∧ x.performed check_6e3f3fc1d996_5.office check_6e3f3fc1d996_5.matter = .no :=
  missing_iff _ _
example : tests check_6e3f3fc1d996_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第九条（节选）　公安机关交通管理部门负责已投入使用的城市道路交通信号灯、交通标志、交通标线、防护设施等交通安全设施的管理、维护和增设。
直接负责事项
-/
def check_6e3f3fc1d996_9 : Rule := ⟨.direct, "公安机关交通管理部门", "已投入使用的城市道路交通信号灯、交通标志、交通标线、防护设施等交通安全设施的管理、维护和增设"⟩
theorem rule_6e3f3fc1d996_9 (x : Record) :
    assess check_6e3f3fc1d996_9 x = .missing ↔
      x.inScope check_6e3f3fc1d996_9.office check_6e3f3fc1d996_9.matter = .yes ∧
      allocation check_6e3f3fc1d996_9 x = .yes ∧ x.performed check_6e3f3fc1d996_9.office check_6e3f3fc1d996_9.matter = .no :=
  missing_iff _ _
example : tests check_6e3f3fc1d996_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第四条（节选）　其工作机构负责文明行为促进工作的组织协调、指导监督等具体工作。
直接负责事项
-/
def check_8d200477b451_4 : Rule := ⟨.direct, "其工作机构", "文明行为促进工作的组织协调、指导监督等具体工作"⟩
theorem rule_8d200477b451_4 (x : Record) :
    assess check_8d200477b451_4 x = .missing ↔
      x.inScope check_8d200477b451_4.office check_8d200477b451_4.matter = .yes ∧
      allocation check_8d200477b451_4 x = .yes ∧ x.performed check_8d200477b451_4.office check_8d200477b451_4.matter = .no :=
  missing_iff _ _
example : tests check_8d200477b451_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第五条（节选）　南充市、仪陇县人民政府文物行政部门负责朱德纪念地文物保护监督管理工作。
直接负责事项
-/
def check_2e0867b974c7_5 : Rule := ⟨.direct, "南充市、仪陇县人民政府文物行政部门", "朱德纪念地文物保护监督管理工作"⟩
theorem rule_2e0867b974c7_5 (x : Record) :
    assess check_2e0867b974c7_5 x = .missing ↔
      x.inScope check_2e0867b974c7_5.office check_2e0867b974c7_5.matter = .yes ∧
      allocation check_2e0867b974c7_5 x = .yes ∧ x.performed check_2e0867b974c7_5.office check_2e0867b974c7_5.matter = .no :=
  missing_iff _ _
example : tests check_2e0867b974c7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第六条（节选）　朱德纪念地管理机构负责朱德纪念地的保护、管理和传承弘扬具体工作。
直接负责事项
-/
def check_2e0867b974c7_6 : Rule := ⟨.direct, "朱德纪念地管理机构", "朱德纪念地的保护、管理和传承弘扬具体工作"⟩
theorem rule_2e0867b974c7_6 (x : Record) :
    assess check_2e0867b974c7_6 x = .missing ↔
      x.inScope check_2e0867b974c7_6.office check_2e0867b974c7_6.matter = .yes ∧
      allocation check_2e0867b974c7_6 x = .yes ∧ x.performed check_2e0867b974c7_6.office check_2e0867b974c7_6.matter = .no :=
  missing_iff _ _
example : tests check_2e0867b974c7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第五条（节选）　住房和城乡建设部门负责海绵城市建设管理的统筹协调、技术指导、监督管理、考核验收等工作。
直接负责事项
-/
def check_5e3af66f11c0_5 : Rule := ⟨.direct, "住房和城乡建设部门", "海绵城市建设管理的统筹协调、技术指导、监督管理、考核验收等工作"⟩
theorem rule_5e3af66f11c0_5 (x : Record) :
    assess check_5e3af66f11c0_5 x = .missing ↔
      x.inScope check_5e3af66f11c0_5.office check_5e3af66f11c0_5.matter = .yes ∧
      allocation check_5e3af66f11c0_5 x = .yes ∧ x.performed check_5e3af66f11c0_5.office check_5e3af66f11c0_5.matter = .no :=
  missing_iff _ _
example : tests check_5e3af66f11c0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第十六条（节选）　县（市、区）物业管理主管部门负责辖区内物业服务招投标活动的指导和监督。
直接负责事项
-/
def check_9f4dbcbcf9e2_16 : Rule := ⟨.direct, "县（市、区）物业管理主管部门", "辖区内物业服务招投标活动的指导和监督"⟩
theorem rule_9f4dbcbcf9e2_16 (x : Record) :
    assess check_9f4dbcbcf9e2_16 x = .missing ↔
      x.inScope check_9f4dbcbcf9e2_16.office check_9f4dbcbcf9e2_16.matter = .yes ∧
      allocation check_9f4dbcbcf9e2_16 x = .yes ∧ x.performed check_9f4dbcbcf9e2_16.office check_9f4dbcbcf9e2_16.matter = .no :=
  missing_iff _ _
example : tests check_9f4dbcbcf9e2_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第六条（节选）　城市管理主管部门负责生活垃圾管理工作的组织实施、协调指导、监督等工作。
直接负责事项
-/
def check_5c8363c90964_6 : Rule := ⟨.direct, "城市管理主管部门", "生活垃圾管理工作的组织实施、协调指导、监督等工作"⟩
theorem rule_5c8363c90964_6 (x : Record) :
    assess check_5c8363c90964_6 x = .missing ↔
      x.inScope check_5c8363c90964_6.office check_5c8363c90964_6.matter = .yes ∧
      allocation check_5c8363c90964_6 x = .yes ∧ x.performed check_5c8363c90964_6.office check_5c8363c90964_6.matter = .no :=
  missing_iff _ _
example : tests check_5c8363c90964_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第七条（节选）　市、县（市、区）人民政府文化和旅游、退役军人事务、住房和城乡建设、自然资源和规划等主管部门按照各自职责，负责红色资源保护传承的具体工作。
职责分工事项
-/
def check_fc50e20508c1_7 : Rule := ⟨.allocated, "市、县（市、区）人民政府文化和旅游、退役军人事务、住房和城乡建设、自然资源和规划等主管部门", "负责红色资源保护传承的具体工作"⟩
theorem rule_fc50e20508c1_7 (x : Record) :
    assess check_fc50e20508c1_7 x = .missing ↔
      x.inScope check_fc50e20508c1_7.office check_fc50e20508c1_7.matter = .yes ∧
      allocation check_fc50e20508c1_7 x = .yes ∧ x.performed check_fc50e20508c1_7.office check_fc50e20508c1_7.matter = .no :=
  missing_iff _ _
example : tests check_fc50e20508c1_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
