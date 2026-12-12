import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第五条（节选）　教育、自然资源和规划、住房城乡建设主管部门按照各自职责，共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作。
职责分工事项
-/
def check_ac034c418a84_5 : Rule := ⟨.allocated, "教育、自然资源和规划、住房城乡建设主管部门", "共同做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作"⟩
theorem rule_ac034c418a84_5 (x : Record) :
    assess check_ac034c418a84_5 x = .missing ↔
      x.inScope check_ac034c418a84_5.office check_ac034c418a84_5.matter = .yes ∧
      allocation check_ac034c418a84_5 x = .yes ∧ x.performed check_ac034c418a84_5.office check_ac034c418a84_5.matter = .no :=
  missing_iff _ _
example : tests check_ac034c418a84_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第十九条（节选）　市人民政府负责市区范围内普通高中建设计划的组织实施。
直接负责事项
-/
def check_ac034c418a84_19 : Rule := ⟨.direct, "市人民政府", "市区范围内普通高中建设计划的组织实施"⟩
theorem rule_ac034c418a84_19 (x : Record) :
    assess check_ac034c418a84_19 x = .missing ↔
      x.inScope check_ac034c418a84_19.office check_ac034c418a84_19.matter = .yes ∧
      allocation check_ac034c418a84_19 x = .yes ∧ x.performed check_ac034c418a84_19.office check_ac034c418a84_19.matter = .no :=
  missing_iff _ _
example : tests check_ac034c418a84_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第五条（节选）　市、县（市、区）文化和旅游主管部门负责本行政区域内全域旅游的行业指导、综合协调、监督管理和公共服务等工作。
直接负责事项
-/
def check_0c77b42616b3_5 : Rule := ⟨.direct, "市、县（市、区）文化和旅游主管部门", "本行政区域内全域旅游的行业指导、综合协调、监督管理和公共服务等工作"⟩
theorem rule_0c77b42616b3_5 (x : Record) :
    assess check_0c77b42616b3_5 x = .missing ↔
      x.inScope check_0c77b42616b3_5.office check_0c77b42616b3_5.matter = .yes ∧
      allocation check_0c77b42616b3_5 x = .yes ∧ x.performed check_0c77b42616b3_5.office check_0c77b42616b3_5.matter = .no :=
  missing_iff _ _
example : tests check_0c77b42616b3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第五条（节选）　市、县（市、区）公园主管部门负责本行政区域内公园的管理工作。
直接负责事项
-/
def check_d5c8356ed507_5 : Rule := ⟨.direct, "市、县（市、区）公园主管部门", "本行政区域内公园的管理工作"⟩
theorem rule_d5c8356ed507_5 (x : Record) :
    assess check_d5c8356ed507_5 x = .missing ↔
      x.inScope check_d5c8356ed507_5.office check_d5c8356ed507_5.matter = .yes ∧
      allocation check_d5c8356ed507_5 x = .yes ∧ x.performed check_d5c8356ed507_5.office check_d5c8356ed507_5.matter = .no :=
  missing_iff _ _
example : tests check_d5c8356ed507_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第五条（节选）　市、相关县（市）、区自然资源和规划部门负责组织协调本行政区域内的北山生态环境保护监督管理工作。
直接负责事项
-/
def check_1083206f7556_5 : Rule := ⟨.direct, "市、相关县（市）、区自然资源和规划部门", "组织协调本行政区域内的北山生态环境保护监督管理工作"⟩
theorem rule_1083206f7556_5 (x : Record) :
    assess check_1083206f7556_5 x = .missing ↔
      x.inScope check_1083206f7556_5.office check_1083206f7556_5.matter = .yes ∧
      allocation check_1083206f7556_5 x = .yes ∧ x.performed check_1083206f7556_5.office check_1083206f7556_5.matter = .no :=
  missing_iff _ _
example : tests check_1083206f7556_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第五条（节选）　市场监督管理部门负责怀药制品相关生产经营活动、质量安全的监督管理和知识产权保护等工作。
直接负责事项
-/
def check_5e700f32e097_5 : Rule := ⟨.direct, "市场监督管理部门", "怀药制品相关生产经营活动、质量安全的监督管理和知识产权保护等工作"⟩
theorem rule_5e700f32e097_5 (x : Record) :
    assess check_5e700f32e097_5 x = .missing ↔
      x.inScope check_5e700f32e097_5.office check_5e700f32e097_5.matter = .yes ∧
      allocation check_5e700f32e097_5 x = .yes ∧ x.performed check_5e700f32e097_5.office check_5e700f32e097_5.matter = .no :=
  missing_iff _ _
example : tests check_5e700f32e097_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第五条（节选）　市、县（市）自然资源和规划主管部门负责本行政区域内国土空间规划管理工作。
直接负责事项
-/
def check_ad3f4c51018f_5 : Rule := ⟨.direct, "市、县（市）自然资源和规划主管部门", "本行政区域内国土空间规划管理工作"⟩
theorem rule_ad3f4c51018f_5 (x : Record) :
    assess check_ad3f4c51018f_5 x = .missing ↔
      x.inScope check_ad3f4c51018f_5.office check_ad3f4c51018f_5.matter = .yes ∧
      allocation check_ad3f4c51018f_5 x = .yes ∧ x.performed check_ad3f4c51018f_5.office check_ad3f4c51018f_5.matter = .no :=
  missing_iff _ _
example : tests check_ad3f4c51018f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第六条（节选）　市、县（市）人民政府国土空间规划委员会负责审议国土空间规划成果和重要建设项目选址、规划设计方案等事项。
直接负责事项
-/
def check_ad3f4c51018f_6 : Rule := ⟨.direct, "市、县（市）人民政府国土空间规划委员会", "审议国土空间规划成果和重要建设项目选址、规划设计方案等事项"⟩
theorem rule_ad3f4c51018f_6 (x : Record) :
    assess check_ad3f4c51018f_6 x = .missing ↔
      x.inScope check_ad3f4c51018f_6.office check_ad3f4c51018f_6.matter = .yes ∧
      allocation check_ad3f4c51018f_6 x = .yes ∧ x.performed check_ad3f4c51018f_6.office check_ad3f4c51018f_6.matter = .no :=
  missing_iff _ _
example : tests check_ad3f4c51018f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第十七条（节选）　有关工作机构在各自职责范围内督促立法规划、立法计划的落实。
职责分工事项
-/
def check_2171a2ca3155_17 : Rule := ⟨.allocated, "有关工作机构", "督促立法规划、立法计划的落实"⟩
theorem rule_2171a2ca3155_17 (x : Record) :
    assess check_2171a2ca3155_17 x = .missing ↔
      x.inScope check_2171a2ca3155_17.office check_2171a2ca3155_17.matter = .yes ∧
      allocation check_2171a2ca3155_17 x = .yes ∧ x.performed check_2171a2ca3155_17.office check_2171a2ca3155_17.matter = .no :=
  missing_iff _ _
example : tests check_2171a2ca3155_17 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第五条（节选）　市、县（市）、区城乡社区治理主管部门负责本行政区域内城乡社区治理的统筹协调、综合指导和监督检查等工作。
直接负责事项
-/
def check_0adaa575d7d1_5 : Rule := ⟨.direct, "市、县（市）、区城乡社区治理主管部门", "本行政区域内城乡社区治理的统筹协调、综合指导和监督检查等工作"⟩
theorem rule_0adaa575d7d1_5 (x : Record) :
    assess check_0adaa575d7d1_5 x = .missing ↔
      x.inScope check_0adaa575d7d1_5.office check_0adaa575d7d1_5.matter = .yes ∧
      allocation check_0adaa575d7d1_5 x = .yes ∧ x.performed check_0adaa575d7d1_5.office check_0adaa575d7d1_5.matter = .no :=
  missing_iff _ _
example : tests check_0adaa575d7d1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第五条（节选）　市、县（市、区）市容环境卫生行政主管部门负责本行政区域的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_207f9aafe634_5 : Rule := ⟨.direct, "市、县（市、区）市容环境卫生行政主管部门", "本行政区域的城市市容和环境卫生管理工作"⟩
theorem rule_207f9aafe634_5 (x : Record) :
    assess check_207f9aafe634_5 x = .missing ↔
      x.inScope check_207f9aafe634_5.office check_207f9aafe634_5.matter = .yes ∧
      allocation check_207f9aafe634_5 x = .yes ∧ x.performed check_207f9aafe634_5.office check_207f9aafe634_5.matter = .no :=
  missing_iff _ _
example : tests check_207f9aafe634_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第九条（节选）　市、县（市、区）市容环境卫生行政主管部门负责城市市容和环境卫生责任制的组织实施。
直接负责事项
-/
def check_207f9aafe634_9 : Rule := ⟨.direct, "市、县（市、区）市容环境卫生行政主管部门", "城市市容和环境卫生责任制的组织实施"⟩
theorem rule_207f9aafe634_9 (x : Record) :
    assess check_207f9aafe634_9 x = .missing ↔
      x.inScope check_207f9aafe634_9.office check_207f9aafe634_9.matter = .yes ∧
      allocation check_207f9aafe634_9 x = .yes ∧ x.performed check_207f9aafe634_9.office check_207f9aafe634_9.matter = .no :=
  missing_iff _ _
example : tests check_207f9aafe634_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第四条（节选）　市城市绿化行政主管部门负责本市的城市绿化工作。
直接负责事项
-/
def check_49d37d16ddd2_4 : Rule := ⟨.direct, "市城市绿化行政主管部门", "本市的城市绿化工作"⟩
theorem rule_49d37d16ddd2_4 (x : Record) :
    assess check_49d37d16ddd2_4 x = .missing ↔
      x.inScope check_49d37d16ddd2_4.office check_49d37d16ddd2_4.matter = .yes ∧
      allocation check_49d37d16ddd2_4 x = .yes ∧ x.performed check_49d37d16ddd2_4.office check_49d37d16ddd2_4.matter = .no :=
  missing_iff _ _
example : tests check_49d37d16ddd2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第五条（节选）　市、沿河县（区）水行政主管部门负责大沙河保护管理区内的河道监督管理。
直接负责事项
-/
def check_dbc64dfbe1ad_5 : Rule := ⟨.direct, "市、沿河县（区）水行政主管部门", "大沙河保护管理区内的河道监督管理"⟩
theorem rule_dbc64dfbe1ad_5 (x : Record) :
    assess check_dbc64dfbe1ad_5 x = .missing ↔
      x.inScope check_dbc64dfbe1ad_5.office check_dbc64dfbe1ad_5.matter = .yes ∧
      allocation check_dbc64dfbe1ad_5 x = .yes ∧ x.performed check_dbc64dfbe1ad_5.office check_dbc64dfbe1ad_5.matter = .no :=
  missing_iff _ _
example : tests check_dbc64dfbe1ad_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第六条（节选）　市、县（市）、区人民政府文化和旅游主管部门负责本行政区域内太极拳保护和发展的监督管理工作。
直接负责事项
-/
def check_39c6edf11b33_6 : Rule := ⟨.direct, "市、县（市）、区人民政府文化和旅游主管部门", "本行政区域内太极拳保护和发展的监督管理工作"⟩
theorem rule_39c6edf11b33_6 (x : Record) :
    assess check_39c6edf11b33_6 x = .missing ↔
      x.inScope check_39c6edf11b33_6.office check_39c6edf11b33_6.matter = .yes ∧
      allocation check_39c6edf11b33_6 x = .yes ∧ x.performed check_39c6edf11b33_6.office check_39c6edf11b33_6.matter = .no :=
  missing_iff _ _
example : tests check_39c6edf11b33_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第六条（节选）　市、县（市、区）环境卫生主管部门负责生活垃圾分类管理工作的组织、协调、指导和监督。
直接负责事项
-/
def check_a155eacb85eb_6 : Rule := ⟨.direct, "市、县（市、区）环境卫生主管部门", "生活垃圾分类管理工作的组织、协调、指导和监督"⟩
theorem rule_a155eacb85eb_6 (x : Record) :
    assess check_a155eacb85eb_6 x = .missing ↔
      x.inScope check_a155eacb85eb_6.office check_a155eacb85eb_6.matter = .yes ∧
      allocation check_a155eacb85eb_6 x = .yes ∧ x.performed check_a155eacb85eb_6.office check_a155eacb85eb_6.matter = .no :=
  missing_iff _ _
example : tests check_a155eacb85eb_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
