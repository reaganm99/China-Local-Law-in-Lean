import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第五条（节选）　市绿化主管部门负责中心城区的绿化工作。
直接负责事项
-/
def check_e36e2f459f74_5 : Rule := ⟨.direct, "市绿化主管部门", "中心城区的绿化工作"⟩
theorem rule_e36e2f459f74_5 (x : Record) :
    assess check_e36e2f459f74_5 x = .missing ↔
      x.inScope check_e36e2f459f74_5.office check_e36e2f459f74_5.matter = .yes ∧
      allocation check_e36e2f459f74_5 x = .yes ∧ x.performed check_e36e2f459f74_5.office check_e36e2f459f74_5.matter = .no :=
  missing_iff _ _
example : tests check_e36e2f459f74_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第六条（节选）　市、县（区）文化广电体育旅游部门负责指导、管理与监督传统村落的文物、非物质文化遗产保护和旅游发展等工作。
直接负责事项
-/
def check_7e4f1afb9755_6 : Rule := ⟨.direct, "市、县（区）文化广电体育旅游部门", "指导、管理与监督传统村落的文物、非物质文化遗产保护和旅游发展等工作"⟩
theorem rule_7e4f1afb9755_6 (x : Record) :
    assess check_7e4f1afb9755_6 x = .missing ↔
      x.inScope check_7e4f1afb9755_6.office check_7e4f1afb9755_6.matter = .yes ∧
      allocation check_7e4f1afb9755_6 x = .yes ∧ x.performed check_7e4f1afb9755_6.office check_7e4f1afb9755_6.matter = .no :=
  missing_iff _ _
example : tests check_7e4f1afb9755_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第六条（节选）　城市管理部门负责统筹协调停车场的监督管理工作。
直接负责事项
-/
def check_4110ab6fce75_6 : Rule := ⟨.direct, "城市管理部门", "统筹协调停车场的监督管理工作"⟩
theorem rule_4110ab6fce75_6 (x : Record) :
    assess check_4110ab6fce75_6 x = .missing ↔
      x.inScope check_4110ab6fce75_6.office check_4110ab6fce75_6.matter = .yes ∧
      allocation check_4110ab6fce75_6 x = .yes ∧ x.performed check_4110ab6fce75_6.office check_4110ab6fce75_6.matter = .no :=
  missing_iff _ _
example : tests check_4110ab6fce75_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第四条（节选）　市、县（区）人民政府负责组织领导、统筹协调农贸市场的监督管理工作。
直接负责事项
-/
def check_9e8259f8f749_4 : Rule := ⟨.direct, "市、县（区）人民政府", "组织领导、统筹协调农贸市场的监督管理工作"⟩
theorem rule_9e8259f8f749_4 (x : Record) :
    assess check_9e8259f8f749_4 x = .missing ↔
      x.inScope check_9e8259f8f749_4.office check_9e8259f8f749_4.matter = .yes ∧
      allocation check_9e8259f8f749_4 x = .yes ∧ x.performed check_9e8259f8f749_4.office check_9e8259f8f749_4.matter = .no :=
  missing_iff _ _
example : tests check_9e8259f8f749_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第六条（节选）　市、县（区）人民政府国土资源主管部门负责本行政区域内坭兴陶土资源勘查、开采和利用的监督管理工作。
直接负责事项
-/
def check_5dae1cc927b7_6 : Rule := ⟨.direct, "市、县（区）人民政府国土资源主管部门", "本行政区域内坭兴陶土资源勘查、开采和利用的监督管理工作"⟩
theorem rule_5dae1cc927b7_6 (x : Record) :
    assess check_5dae1cc927b7_6 x = .missing ↔
      x.inScope check_5dae1cc927b7_6.office check_5dae1cc927b7_6.matter = .yes ∧
      allocation check_5dae1cc927b7_6 x = .yes ∧ x.performed check_5dae1cc927b7_6.office check_5dae1cc927b7_6.matter = .no :=
  missing_iff _ _
example : tests check_5dae1cc927b7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文节选
第四条（节选）　农业农村主管部门负责组织实施犬只免疫、犬只疫病监测等工作。
直接负责事项
-/
def check_ac45902f3a66_4 : Rule := ⟨.direct, "农业农村主管部门", "组织实施犬只免疫、犬只疫病监测等工作"⟩
theorem rule_ac45902f3a66_4 (x : Record) :
    assess check_ac45902f3a66_4 x = .missing ↔
      x.inScope check_ac45902f3a66_4.office check_ac45902f3a66_4.matter = .yes ∧
      allocation check_ac45902f3a66_4 x = .yes ∧ x.performed check_ac45902f3a66_4.office check_ac45902f3a66_4.matter = .no :=
  missing_iff _ _
example : tests check_ac45902f3a66_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第五条（节选）　市容和环境卫生行政主管部门负责本行政区域内城市市容和环境卫生管理工作。
直接负责事项
-/
def check_b837ab368e97_5 : Rule := ⟨.direct, "市容和环境卫生行政主管部门", "本行政区域内城市市容和环境卫生管理工作"⟩
theorem rule_b837ab368e97_5 (x : Record) :
    assess check_b837ab368e97_5 x = .missing ↔
      x.inScope check_b837ab368e97_5.office check_b837ab368e97_5.matter = .yes ∧
      allocation check_b837ab368e97_5 x = .yes ∧ x.performed check_b837ab368e97_5.office check_b837ab368e97_5.matter = .no :=
  missing_iff _ _
example : tests check_b837ab368e97_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第六十三条（节选）　常务委员会法制工作机构负责本市地方性法规的印制、汇编和译本的审定工作。
直接负责事项
-/
def check_43791976b6d3_63 : Rule := ⟨.direct, "常务委员会法制工作机构", "本市地方性法规的印制、汇编和译本的审定工作"⟩
theorem rule_43791976b6d3_63 (x : Record) :
    assess check_43791976b6d3_63 x = .missing ↔
      x.inScope check_43791976b6d3_63.office check_43791976b6d3_63.matter = .yes ∧
      allocation check_43791976b6d3_63 x = .yes ∧ x.performed check_43791976b6d3_63.office check_43791976b6d3_63.matter = .no :=
  missing_iff _ _
example : tests check_43791976b6d3_63 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第四条（节选）　市、县（区）绩效管理工作机构负责本行政区域内绩效管理工作的具体实施和日常管理。
直接负责事项
-/
def check_92d9d18e5196_4 : Rule := ⟨.direct, "市、县（区）绩效管理工作机构", "本行政区域内绩效管理工作的具体实施和日常管理"⟩
theorem rule_92d9d18e5196_4 (x : Record) :
    assess check_92d9d18e5196_4 x = .missing ↔
      x.inScope check_92d9d18e5196_4.office check_92d9d18e5196_4.matter = .yes ∧
      allocation check_92d9d18e5196_4 x = .yes ∧ x.performed check_92d9d18e5196_4.office check_92d9d18e5196_4.matter = .no :=
  missing_iff _ _
example : tests check_92d9d18e5196_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第六条（节选）　市水行政主管部门负责对青年水闸东西干渠的管理利用进行统一监督管理。
直接负责事项
-/
def check_47ceeebc13d5_6 : Rule := ⟨.direct, "市水行政主管部门", "对青年水闸东西干渠的管理利用进行统一监督管理"⟩
theorem rule_47ceeebc13d5_6 (x : Record) :
    assess check_47ceeebc13d5_6 x = .missing ↔
      x.inScope check_47ceeebc13d5_6.office check_47ceeebc13d5_6.matter = .yes ∧
      allocation check_47ceeebc13d5_6 x = .yes ∧ x.performed check_47ceeebc13d5_6.office check_47ceeebc13d5_6.matter = .no :=
  missing_iff _ _
example : tests check_47ceeebc13d5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
