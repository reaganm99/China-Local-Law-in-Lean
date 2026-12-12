import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文节选
第四条（节选）　市、县（区）人民政府负责组织领导、统筹协调农贸市场的监督管理工作。
直接负责事项
-/
def check_1ceda34ac6d6_4 : Rule := ⟨.direct, "市、县（区）人民政府", "组织领导、统筹协调农贸市场的监督管理工作"⟩
theorem rule_1ceda34ac6d6_4 (x : Record) :
    assess check_1ceda34ac6d6_4 x = .missing ↔
      x.inScope check_1ceda34ac6d6_4.office check_1ceda34ac6d6_4.matter = .yes ∧
      allocation check_1ceda34ac6d6_4 x = .yes ∧ x.performed check_1ceda34ac6d6_4.office check_1ceda34ac6d6_4.matter = .no :=
  missing_iff _ _
example : tests check_1ceda34ac6d6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第六条（节选）　市、县人民政府文物行政部门负责合浦汉墓群保护的管理、指导和监督工作。
直接负责事项
-/
def check_8db319d20e08_6 : Rule := ⟨.direct, "市、县人民政府文物行政部门", "合浦汉墓群保护的管理、指导和监督工作"⟩
theorem rule_8db319d20e08_6 (x : Record) :
    assess check_8db319d20e08_6 x = .missing ↔
      x.inScope check_8db319d20e08_6.office check_8db319d20e08_6.matter = .yes ∧
      allocation check_8db319d20e08_6 x = .yes ∧ x.performed check_8db319d20e08_6.office check_8db319d20e08_6.matter = .no :=
  missing_iff _ _
example : tests check_8db319d20e08_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第七条（节选）　合浦汉墓群管理机构负责合浦汉墓群保护的日常管理工作。
直接负责事项
-/
def check_8db319d20e08_7 : Rule := ⟨.direct, "合浦汉墓群管理机构", "合浦汉墓群保护的日常管理工作"⟩
theorem rule_8db319d20e08_7 (x : Record) :
    assess check_8db319d20e08_7 x = .missing ↔
      x.inScope check_8db319d20e08_7.office check_8db319d20e08_7.matter = .yes ∧
      allocation check_8db319d20e08_7 x = .yes ∧ x.performed check_8db319d20e08_7.office check_8db319d20e08_7.matter = .no :=
  missing_iff _ _
example : tests check_8db319d20e08_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第五条（节选）　市、县（区）人民政府市容环境卫生行政主管部门负责本行政区域内市容和环境卫生管理工作。
直接负责事项
-/
def check_1a2c3b94b74e_5 : Rule := ⟨.direct, "市、县（区）人民政府市容环境卫生行政主管部门", "本行政区域内市容和环境卫生管理工作"⟩
theorem rule_1a2c3b94b74e_5 (x : Record) :
    assess check_1a2c3b94b74e_5 x = .missing ↔
      x.inScope check_1a2c3b94b74e_5.office check_1a2c3b94b74e_5.matter = .yes ∧
      allocation check_1a2c3b94b74e_5 x = .yes ∧ x.performed check_1a2c3b94b74e_5.office check_1a2c3b94b74e_5.matter = .no :=
  missing_iff _ _
example : tests check_1a2c3b94b74e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第五条（节选）　市、区城市绿化行政主管部门负责本行政区域内的城市绿化工作。
直接负责事项
-/
def check_5beb8b9688e2_5 : Rule := ⟨.direct, "市、区城市绿化行政主管部门", "本行政区域内的城市绿化工作"⟩
theorem rule_5beb8b9688e2_5 (x : Record) :
    assess check_5beb8b9688e2_5 x = .missing ↔
      x.inScope check_5beb8b9688e2_5.office check_5beb8b9688e2_5.matter = .yes ∧
      allocation check_5beb8b9688e2_5 x = .yes ∧ x.performed check_5beb8b9688e2_5.office check_5beb8b9688e2_5.matter = .no :=
  missing_iff _ _
example : tests check_5beb8b9688e2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第六条（节选）　市、县（区）人民政府文物行政部门负责海丝史迹保护的监督管理工作。
直接负责事项
-/
def check_cdb6d0aa831b_6 : Rule := ⟨.direct, "市、县（区）人民政府文物行政部门", "海丝史迹保护的监督管理工作"⟩
theorem rule_cdb6d0aa831b_6 (x : Record) :
    assess check_cdb6d0aa831b_6 x = .missing ↔
      x.inScope check_cdb6d0aa831b_6.office check_cdb6d0aa831b_6.matter = .yes ∧
      allocation check_cdb6d0aa831b_6 x = .yes ∧ x.performed check_cdb6d0aa831b_6.office check_cdb6d0aa831b_6.matter = .no :=
  missing_iff _ _
example : tests check_cdb6d0aa831b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第四条（节选）　市环境保护、水利、农业、林业、公安交通、城乡规划、国土资源、海洋渔业、海事等有关行政主管部门应当在各自职责范围内共同做好涠洲岛生态环境保护工作。
职责分工事项
-/
def check_f3bf2095b7ad_4 : Rule := ⟨.allocated, "市环境保护、水利、农业、林业、公安交通、城乡规划、国土资源、海洋渔业、海事等有关行政主管部门", "共同做好涠洲岛生态环境保护工作"⟩
theorem rule_f3bf2095b7ad_4 (x : Record) :
    assess check_f3bf2095b7ad_4 x = .missing ↔
      x.inScope check_f3bf2095b7ad_4.office check_f3bf2095b7ad_4.matter = .yes ∧
      allocation check_f3bf2095b7ad_4 x = .yes ∧ x.performed check_f3bf2095b7ad_4.office check_f3bf2095b7ad_4.matter = .no :=
  missing_iff _ _
example : tests check_f3bf2095b7ad_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第五条（节选）　市、县（区）人民政府矿产资源行政主管部门负责本行政区域内矿产资源保护的监督管理工作。
直接负责事项
-/
def check_acc68d3d4573_5 : Rule := ⟨.direct, "市、县（区）人民政府矿产资源行政主管部门", "本行政区域内矿产资源保护的监督管理工作"⟩
theorem rule_acc68d3d4573_5 (x : Record) :
    assess check_acc68d3d4573_5 x = .missing ↔
      x.inScope check_acc68d3d4573_5.office check_acc68d3d4573_5.matter = .yes ∧
      allocation check_acc68d3d4573_5 x = .yes ∧ x.performed check_acc68d3d4573_5.office check_acc68d3d4573_5.matter = .no :=
  missing_iff _ _
example : tests check_acc68d3d4573_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第七十一条（节选）　常务委员会法制工作机构负责本市地方性法规的印制、汇编的审定工作。
直接负责事项
-/
def check_321b9ca12ad7_71 : Rule := ⟨.direct, "常务委员会法制工作机构", "本市地方性法规的印制、汇编的审定工作"⟩
theorem rule_321b9ca12ad7_71 (x : Record) :
    assess check_321b9ca12ad7_71 x = .missing ↔
      x.inScope check_321b9ca12ad7_71.office check_321b9ca12ad7_71.matter = .yes ∧
      allocation check_321b9ca12ad7_71 x = .yes ∧ x.performed check_321b9ca12ad7_71.office check_321b9ca12ad7_71.matter = .no :=
  missing_iff _ _
example : tests check_321b9ca12ad7_71 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第六条（节选）　市人民政府负责本行政区域内重点历史文化街区的保护和监督管理工作。
直接负责事项
-/
def check_8ac48433caf4_6 : Rule := ⟨.direct, "市人民政府", "本行政区域内重点历史文化街区的保护和监督管理工作"⟩
theorem rule_8ac48433caf4_6 (x : Record) :
    assess check_8ac48433caf4_6 x = .missing ↔
      x.inScope check_8ac48433caf4_6.office check_8ac48433caf4_6.matter = .yes ∧
      allocation check_8ac48433caf4_6 x = .yes ∧ x.performed check_8ac48433caf4_6.office check_8ac48433caf4_6.matter = .no :=
  missing_iff _ _
example : tests check_8ac48433caf4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第二十六条（节选）　市、县人民政府环境保护、公安等主管部门按照各自职责负责重点历史文化街区核心保护范围内噪声的监督和管理。
职责分工事项
-/
def check_8ac48433caf4_26 : Rule := ⟨.allocated, "市、县人民政府环境保护、公安等主管部门", "负责重点历史文化街区核心保护范围内噪声的监督和管理"⟩
theorem rule_8ac48433caf4_26 (x : Record) :
    assess check_8ac48433caf4_26 x = .missing ↔
      x.inScope check_8ac48433caf4_26.office check_8ac48433caf4_26.matter = .yes ∧
      allocation check_8ac48433caf4_26 x = .yes ∧ x.performed check_8ac48433caf4_26.office check_8ac48433caf4_26.matter = .no :=
  missing_iff _ _
example : tests check_8ac48433caf4_26 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第六条（节选）　文化和旅游主管部门负责本行政区域内非物质文化遗产保护的组织、协调、监督和管理工作。
直接负责事项
-/
def check_167d3175d0d2_6 : Rule := ⟨.direct, "文化和旅游主管部门", "本行政区域内非物质文化遗产保护的组织、协调、监督和管理工作"⟩
theorem rule_167d3175d0d2_6 (x : Record) :
    assess check_167d3175d0d2_6 x = .missing ↔
      x.inScope check_167d3175d0d2_6.office check_167d3175d0d2_6.matter = .yes ∧
      allocation check_167d3175d0d2_6 x = .yes ∧ x.performed check_167d3175d0d2_6.office check_167d3175d0d2_6.matter = .no :=
  missing_iff _ _
example : tests check_167d3175d0d2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
