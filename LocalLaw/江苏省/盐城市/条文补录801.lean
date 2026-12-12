import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第四条（节选）　其他有关部门应当按照各自职责，共同做好优化营商环境工作。
职责分工事项
-/
def check_6933ba02e798_4 : Rule := ⟨.allocated, "其他有关部门", "共同做好优化营商环境工作"⟩
theorem rule_6933ba02e798_4 (x : Record) :
    assess check_6933ba02e798_4 x = .missing ↔
      x.inScope check_6933ba02e798_4.office check_6933ba02e798_4.matter = .yes ∧
      allocation check_6933ba02e798_4 x = .yes ∧ x.performed check_6933ba02e798_4.office check_6933ba02e798_4.matter = .no :=
  missing_iff _ _
example : tests check_6933ba02e798_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第七十条（节选）　盐城经济技术开发区、盐南高新技术产业开发区等功能区管理机构在各自职责范围内做好优化营商环境工作。
职责分工事项
-/
def check_6933ba02e798_70 : Rule := ⟨.allocated, "盐城经济技术开发区、盐南高新技术产业开发区等功能区管理机构", "做好优化营商环境工作"⟩
theorem rule_6933ba02e798_70 (x : Record) :
    assess check_6933ba02e798_70 x = .missing ↔
      x.inScope check_6933ba02e798_70.office check_6933ba02e798_70.matter = .yes ∧
      allocation check_6933ba02e798_70 x = .yes ∧ x.performed check_6933ba02e798_70.office check_6933ba02e798_70.matter = .no :=
  missing_iff _ _
example : tests check_6933ba02e798_70 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第五条（节选）　工业和信息化、财政、交通运输、行政审批、消防救援、园林管理等有关部门和机构按照各自职责，做好停车管理相关工作。
职责分工事项
-/
def check_03b784ddc9c4_5 : Rule := ⟨.allocated, "工业和信息化、财政、交通运输、行政审批、消防救援、园林管理等有关部门和机构", "做好停车管理相关工作"⟩
theorem rule_03b784ddc9c4_5 (x : Record) :
    assess check_03b784ddc9c4_5 x = .missing ↔
      x.inScope check_03b784ddc9c4_5.office check_03b784ddc9c4_5.matter = .yes ∧
      allocation check_03b784ddc9c4_5 x = .yes ∧ x.performed check_03b784ddc9c4_5.office check_03b784ddc9c4_5.matter = .no :=
  missing_iff _ _
example : tests check_03b784ddc9c4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第六条（节选）　市公安机关交通管理部门负责建设全市统一的停车信息综合管理服务系统。
直接负责事项
-/
def check_03b784ddc9c4_6 : Rule := ⟨.direct, "市公安机关交通管理部门", "建设全市统一的停车信息综合管理服务系统"⟩
theorem rule_03b784ddc9c4_6 (x : Record) :
    assess check_03b784ddc9c4_6 x = .missing ↔
      x.inScope check_03b784ddc9c4_6.office check_03b784ddc9c4_6.matter = .yes ∧
      allocation check_03b784ddc9c4_6 x = .yes ∧ x.performed check_03b784ddc9c4_6.office check_03b784ddc9c4_6.matter = .no :=
  missing_iff _ _
example : tests check_03b784ddc9c4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第五条（节选）　市、县（市、区）人民政府民政部门负责养老服务的统筹组织、督促指导和监督管理工作。
直接负责事项
-/
def check_b2f8fe3a0bd9_5 : Rule := ⟨.direct, "市、县（市、区）人民政府民政部门", "养老服务的统筹组织、督促指导和监督管理工作"⟩
theorem rule_b2f8fe3a0bd9_5 (x : Record) :
    assess check_b2f8fe3a0bd9_5 x = .missing ↔
      x.inScope check_b2f8fe3a0bd9_5.office check_b2f8fe3a0bd9_5.matter = .yes ∧
      allocation check_b2f8fe3a0bd9_5 x = .yes ∧ x.performed check_b2f8fe3a0bd9_5.office check_b2f8fe3a0bd9_5.matter = .no :=
  missing_iff _ _
example : tests check_b2f8fe3a0bd9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文节选
第四条（节选）　其他有关部门按照各自职责，采取措施做好反食品浪费工作。
职责分工事项
-/
def check_fed31ad9f2e7_4 : Rule := ⟨.allocated, "其他有关部门", "采取措施做好反食品浪费工作"⟩
theorem rule_fed31ad9f2e7_4 (x : Record) :
    assess check_fed31ad9f2e7_4 x = .missing ↔
      x.inScope check_fed31ad9f2e7_4.office check_fed31ad9f2e7_4.matter = .yes ∧
      allocation check_fed31ad9f2e7_4 x = .yes ∧ x.performed check_fed31ad9f2e7_4.office check_fed31ad9f2e7_4.matter = .no :=
  missing_iff _ _
example : tests check_fed31ad9f2e7_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第六条（节选）　其他有关部门按照各自职责，共同做好城乡规划的相关工作。
职责分工事项
-/
def check_28c886dec12c_6 : Rule := ⟨.allocated, "其他有关部门", "共同做好城乡规划的相关工作"⟩
theorem rule_28c886dec12c_6 (x : Record) :
    assess check_28c886dec12c_6 x = .missing ↔
      x.inScope check_28c886dec12c_6.office check_28c886dec12c_6.matter = .yes ∧
      allocation check_28c886dec12c_6 x = .yes ∧ x.performed check_28c886dec12c_6.office check_28c886dec12c_6.matter = .no :=
  missing_iff _ _
example : tests check_28c886dec12c_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第五十三条（节选）　市、县（市、区）人民政府负有安全生产监督管理职责的部门按照各自职责，做好有关行业、领域的生产安全事故应急救援工作。
职责分工事项
-/
def check_0919c8706069_53 : Rule := ⟨.allocated, "市、县（市、区）人民政府负有安全生产监督管理职责的部门", "做好有关行业、领域的生产安全事故应急救援工作"⟩
theorem rule_0919c8706069_53 (x : Record) :
    assess check_0919c8706069_53 x = .missing ↔
      x.inScope check_0919c8706069_53.office check_0919c8706069_53.matter = .yes ∧
      allocation check_0919c8706069_53 x = .yes ∧ x.performed check_0919c8706069_53.office check_0919c8706069_53.matter = .no :=
  missing_iff _ _
example : tests check_0919c8706069_53 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第六条（节选）　城市管理部门负责建筑材料、建筑垃圾、工程渣土运输处置、道路和城市家具保洁、户外广告施工扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_7cea6337b33b_6 : Rule := ⟨.direct, "城市管理部门", "建筑材料、建筑垃圾、工程渣土运输处置、道路和城市家具保洁、户外广告施工扬尘污染防治的监督管理工作"⟩
theorem rule_7cea6337b33b_6 (x : Record) :
    assess check_7cea6337b33b_6 x = .missing ↔
      x.inScope check_7cea6337b33b_6.office check_7cea6337b33b_6.matter = .yes ∧
      allocation check_7cea6337b33b_6 x = .yes ∧ x.performed check_7cea6337b33b_6.office check_7cea6337b33b_6.matter = .no :=
  missing_iff _ _
example : tests check_7cea6337b33b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第六条（节选）　发展改革、财政、自然资源和规划、生态环境、交通运输、水利、城市管理、气象等部门根据各自职责，协同做好排水管理相关工作。
职责分工事项
-/
def check_3f62efd9da1e_6 : Rule := ⟨.allocated, "发展改革、财政、自然资源和规划、生态环境、交通运输、水利、城市管理、气象等部门", "协同做好排水管理相关工作"⟩
theorem rule_3f62efd9da1e_6 (x : Record) :
    assess check_3f62efd9da1e_6 x = .missing ↔
      x.inScope check_3f62efd9da1e_6.office check_3f62efd9da1e_6.matter = .yes ∧
      allocation check_3f62efd9da1e_6 x = .yes ∧ x.performed check_3f62efd9da1e_6.office check_3f62efd9da1e_6.matter = .no :=
  missing_iff _ _
example : tests check_3f62efd9da1e_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第三十三条（节选）　排水主管部门、生态环境部门在各自的职责范围内做好污水处理提质增效工作。
职责分工事项
-/
def check_3f62efd9da1e_33 : Rule := ⟨.allocated, "排水主管部门、生态环境部门", "做好污水处理提质增效工作"⟩
theorem rule_3f62efd9da1e_33 (x : Record) :
    assess check_3f62efd9da1e_33 x = .missing ↔
      x.inScope check_3f62efd9da1e_33.office check_3f62efd9da1e_33.matter = .yes ∧
      allocation check_3f62efd9da1e_33 x = .yes ∧ x.performed check_3f62efd9da1e_33.office check_3f62efd9da1e_33.matter = .no :=
  missing_iff _ _
example : tests check_3f62efd9da1e_33 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第五条（节选）　市、县（市、区）人民政府旅游主管部门负责本行政区域内旅游业发展的指导、服务、协调和监督管理工作。
直接负责事项
-/
def check_823df23ae0bf_5 : Rule := ⟨.direct, "市、县（市、区）人民政府旅游主管部门", "本行政区域内旅游业发展的指导、服务、协调和监督管理工作"⟩
theorem rule_823df23ae0bf_5 (x : Record) :
    assess check_823df23ae0bf_5 x = .missing ↔
      x.inScope check_823df23ae0bf_5.office check_823df23ae0bf_5.matter = .yes ∧
      allocation check_823df23ae0bf_5 x = .yes ∧ x.performed check_823df23ae0bf_5.office check_823df23ae0bf_5.matter = .no :=
  missing_iff _ _
example : tests check_823df23ae0bf_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第五条（节选）　市海洋经济主管部门负责本市海洋经济促进工作。
直接负责事项
-/
def check_a50627bafb6b_5 : Rule := ⟨.direct, "市海洋经济主管部门", "本市海洋经济促进工作"⟩
theorem rule_a50627bafb6b_5 (x : Record) :
    assess check_a50627bafb6b_5 x = .missing ↔
      x.inScope check_a50627bafb6b_5.office check_a50627bafb6b_5.matter = .yes ∧
      allocation check_a50627bafb6b_5 x = .yes ∧ x.performed check_a50627bafb6b_5.office check_a50627bafb6b_5.matter = .no :=
  missing_iff _ _
example : tests check_a50627bafb6b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第六条（节选）　市、县（市、区）人民政府文化主管部门负责本行政区域内淮剧保护的组织、协调、监督、管理工作。
直接负责事项
-/
def check_d3e36e1a80fc_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文化主管部门", "本行政区域内淮剧保护的组织、协调、监督、管理工作"⟩
theorem rule_d3e36e1a80fc_6 (x : Record) :
    assess check_d3e36e1a80fc_6 x = .missing ↔
      x.inScope check_d3e36e1a80fc_6.office check_d3e36e1a80fc_6.matter = .yes ∧
      allocation check_d3e36e1a80fc_6 x = .yes ∧ x.performed check_d3e36e1a80fc_6.office check_d3e36e1a80fc_6.matter = .no :=
  missing_iff _ _
example : tests check_d3e36e1a80fc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第四条（节选）　市、县（市、区）人民政府特种设备安全监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_47ce0af61449_4 : Rule := ⟨.direct, "市、县（市、区）人民政府特种设备安全监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_47ce0af61449_4 (x : Record) :
    assess check_47ce0af61449_4 x = .missing ↔
      x.inScope check_47ce0af61449_4.office check_47ce0af61449_4.matter = .yes ∧
      allocation check_47ce0af61449_4 x = .yes ∧ x.performed check_47ce0af61449_4.office check_47ce0af61449_4.matter = .no :=
  missing_iff _ _
example : tests check_47ce0af61449_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第七条（节选）　生态环境部门负责本行政区域内畜禽养殖污染防治的统一监督管理。
直接负责事项
-/
def check_7429da386683_7 : Rule := ⟨.direct, "生态环境部门", "本行政区域内畜禽养殖污染防治的统一监督管理"⟩
theorem rule_7429da386683_7 (x : Record) :
    assess check_7429da386683_7 x = .missing ↔
      x.inScope check_7429da386683_7.office check_7429da386683_7.matter = .yes ∧
      allocation check_7429da386683_7 x = .yes ∧ x.performed check_7429da386683_7.office check_7429da386683_7.matter = .no :=
  missing_iff _ _
example : tests check_7429da386683_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第六条（节选）　发展和改革、教育、公安、财政、规划、城建等部门根据各自职责，做好革命遗址和纪念设施保护有关工作。
职责分工事项
-/
def check_5af94f86c7f5_6 : Rule := ⟨.allocated, "发展和改革、教育、公安、财政、规划、城建等部门", "做好革命遗址和纪念设施保护有关工作"⟩
theorem rule_5af94f86c7f5_6 (x : Record) :
    assess check_5af94f86c7f5_6 x = .missing ↔
      x.inScope check_5af94f86c7f5_6.office check_5af94f86c7f5_6.matter = .yes ∧
      allocation check_5af94f86c7f5_6 x = .yes ∧ x.performed check_5af94f86c7f5_6.office check_5af94f86c7f5_6.matter = .no :=
  missing_iff _ _
example : tests check_5af94f86c7f5_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第六条（节选）　市、县（市、区）人民政府供水主管部门负责本行政区域内饮用水供水监督管理工作。
直接负责事项
-/
def check_10e8fa9cbdc0_6 : Rule := ⟨.direct, "市、县（市、区）人民政府供水主管部门", "本行政区域内饮用水供水监督管理工作"⟩
theorem rule_10e8fa9cbdc0_6 (x : Record) :
    assess check_10e8fa9cbdc0_6 x = .missing ↔
      x.inScope check_10e8fa9cbdc0_6.office check_10e8fa9cbdc0_6.matter = .yes ∧
      allocation check_10e8fa9cbdc0_6 x = .yes ∧ x.performed check_10e8fa9cbdc0_6.office check_10e8fa9cbdc0_6.matter = .no :=
  missing_iff _ _
example : tests check_10e8fa9cbdc0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
