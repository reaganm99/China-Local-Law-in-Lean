import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《鹰潭市大上清宫遗址保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9
原文节选
第三条（节选）　市人民政府发展改革、公安、民政、财政、审计、自然资源、住房和城乡建设、生态环境、农业农村、林业、应急管理、市场监督管理等部门按照各自职责做好大上清宫遗址保护相关工作。
职责分工事项
-/
def check_af2cd6381c2d_3 : Rule := ⟨.allocated, "市人民政府发展改革、公安、民政、财政、审计、自然资源、住房和城乡建设、生态环境、农业农村、林业、应急管理、市场监督管理等部门", "做好大上清宫遗址保护相关工作"⟩
theorem rule_af2cd6381c2d_3 (x : Record) :
    assess check_af2cd6381c2d_3 x = .missing ↔
      x.inScope check_af2cd6381c2d_3.office check_af2cd6381c2d_3.matter = .yes ∧
      allocation check_af2cd6381c2d_3 x = .yes ∧ x.performed check_af2cd6381c2d_3.office check_af2cd6381c2d_3.matter = .no :=
  missing_iff _ _
example : tests check_af2cd6381c2d_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文节选
第五条（节选）　住房和城乡建设主管部门负责房屋建筑、市政基础设施建设工地扬尘污染防治的监督管理。
直接负责事项
-/
def check_344396f4155e_5 : Rule := ⟨.direct, "住房和城乡建设主管部门", "房屋建筑、市政基础设施建设工地扬尘污染防治的监督管理"⟩
theorem rule_344396f4155e_5 (x : Record) :
    assess check_344396f4155e_5 x = .missing ↔
      x.inScope check_344396f4155e_5.office check_344396f4155e_5.matter = .yes ∧
      allocation check_344396f4155e_5 x = .yes ∧ x.performed check_344396f4155e_5.office check_344396f4155e_5.matter = .no :=
  missing_iff _ _
example : tests check_344396f4155e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第六条（节选）　市、区（市）人民政府智慧城市主管部门负责协调、指导和监督辖区内智慧城市建设、管理工作。
直接负责事项
-/
def check_bc6261e59dc5_6 : Rule := ⟨.direct, "市、区（市）人民政府智慧城市主管部门", "协调、指导和监督辖区内智慧城市建设、管理工作"⟩
theorem rule_bc6261e59dc5_6 (x : Record) :
    assess check_bc6261e59dc5_6 x = .missing ↔
      x.inScope check_bc6261e59dc5_6.office check_bc6261e59dc5_6.matter = .yes ∧
      allocation check_bc6261e59dc5_6 x = .yes ∧ x.performed check_bc6261e59dc5_6.office check_bc6261e59dc5_6.matter = .no :=
  missing_iff _ _
example : tests check_bc6261e59dc5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第五条（节选）　住房和城乡建设部门负责海绵城市规划建设管理的统筹协调、技术指导、督促推进等工作。
直接负责事项
-/
def check_d0f5bd8db979_5 : Rule := ⟨.direct, "住房和城乡建设部门", "海绵城市规划建设管理的统筹协调、技术指导、督促推进等工作"⟩
theorem rule_d0f5bd8db979_5 (x : Record) :
    assess check_d0f5bd8db979_5 x = .missing ↔
      x.inScope check_d0f5bd8db979_5.office check_d0f5bd8db979_5.matter = .yes ∧
      allocation check_d0f5bd8db979_5 x = .yes ∧ x.performed check_d0f5bd8db979_5.office check_d0f5bd8db979_5.matter = .no :=
  missing_iff _ _
example : tests check_d0f5bd8db979_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第八条（节选）　市人民代表大会常务委员会法制工作机构负责编制立法规划项目库和拟订年度立法计划。
直接负责事项
-/
def check_ac889c8e4b5b_8 : Rule := ⟨.direct, "市人民代表大会常务委员会法制工作机构", "编制立法规划项目库和拟订年度立法计划"⟩
theorem rule_ac889c8e4b5b_8 (x : Record) :
    assess check_ac889c8e4b5b_8 x = .missing ↔
      x.inScope check_ac889c8e4b5b_8.office check_ac889c8e4b5b_8.matter = .yes ∧
      allocation check_ac889c8e4b5b_8 x = .yes ∧ x.performed check_ac889c8e4b5b_8.office check_ac889c8e4b5b_8.matter = .no :=
  missing_iff _ _
example : tests check_ac889c8e4b5b_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
