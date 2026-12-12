import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第五条（节选）　公安、卫生、食品药品监管、工商行政管理、文化、新闻出版、城管、城乡建设、交通运输、环境保护、规划、土地、房管、水务、司法行政等部门按照各自职责负责学校安全相关工作。
职责分工事项
-/
def check_7833e3d77cd0_5 : Rule := ⟨.allocated, "公安、卫生、食品药品监管、工商行政管理、文化、新闻出版、城管、城乡建设、交通运输、环境保护、规划、土地、房管、水务、司法行政等部门", "负责学校安全相关工作"⟩
theorem rule_7833e3d77cd0_5 (x : Record) :
    assess check_7833e3d77cd0_5 x = .missing ↔
      x.inScope check_7833e3d77cd0_5.office check_7833e3d77cd0_5.matter = .yes ∧
      allocation check_7833e3d77cd0_5 x = .yes ∧ x.performed check_7833e3d77cd0_5.office check_7833e3d77cd0_5.matter = .no :=
  missing_iff _ _
example : tests check_7833e3d77cd0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第十条（节选）　城管部门负责学校周边市政道路的维护管理。
直接负责事项
-/
def check_7833e3d77cd0_10 : Rule := ⟨.direct, "城管部门", "学校周边市政道路的维护管理"⟩
theorem rule_7833e3d77cd0_10 (x : Record) :
    assess check_7833e3d77cd0_10 x = .missing ↔
      x.inScope check_7833e3d77cd0_10.office check_7833e3d77cd0_10.matter = .yes ∧
      allocation check_7833e3d77cd0_10 x = .yes ∧ x.performed check_7833e3d77cd0_10.office check_7833e3d77cd0_10.matter = .no :=
  missing_iff _ _
example : tests check_7833e3d77cd0_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第六条（节选）　市、区人力资源主管部门负责本行政区域内人力资源市场的统筹规划、综合服务和监督管理。
直接负责事项
-/
def check_c217686a9158_6 : Rule := ⟨.direct, "市、区人力资源主管部门", "本行政区域内人力资源市场的统筹规划、综合服务和监督管理"⟩
theorem rule_c217686a9158_6 (x : Record) :
    assess check_c217686a9158_6 x = .missing ↔
      x.inScope check_c217686a9158_6.office check_c217686a9158_6.matter = .yes ∧
      allocation check_c217686a9158_6 x = .yes ∧ x.performed check_c217686a9158_6.office check_c217686a9158_6.matter = .no :=
  missing_iff _ _
example : tests check_c217686a9158_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第三十六条（节选）　市人民代表大会常务委员会代表工作机构负责建议的督办工作。
直接负责事项
-/
def check_17f5b6d06518_36 : Rule := ⟨.direct, "市人民代表大会常务委员会代表工作机构", "建议的督办工作"⟩
theorem rule_17f5b6d06518_36 (x : Record) :
    assess check_17f5b6d06518_36 x = .missing ↔
      x.inScope check_17f5b6d06518_36.office check_17f5b6d06518_36.matter = .yes ∧
      allocation check_17f5b6d06518_36 x = .yes ∧ x.performed check_17f5b6d06518_36.office check_17f5b6d06518_36.matter = .no :=
  missing_iff _ _
example : tests check_17f5b6d06518_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第五条（节选）　公安机关负责住房租赁有关治安管理和人口管理工作。
直接负责事项
-/
def check_6d3113ccfabc_5 : Rule := ⟨.direct, "公安机关", "住房租赁有关治安管理和人口管理工作"⟩
theorem rule_6d3113ccfabc_5 (x : Record) :
    assess check_6d3113ccfabc_5 x = .missing ↔
      x.inScope check_6d3113ccfabc_5.office check_6d3113ccfabc_5.matter = .yes ∧
      allocation check_6d3113ccfabc_5 x = .yes ∧ x.performed check_6d3113ccfabc_5.office check_6d3113ccfabc_5.matter = .no :=
  missing_iff _ _
example : tests check_6d3113ccfabc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第五条（节选）　市、区水行政主管部门负责本行政区域内供水、用水管理和监督工作。
直接负责事项
-/
def check_91bbf04d9f30_5 : Rule := ⟨.direct, "市、区水行政主管部门", "本行政区域内供水、用水管理和监督工作"⟩
theorem rule_91bbf04d9f30_5 (x : Record) :
    assess check_91bbf04d9f30_5 x = .missing ↔
      x.inScope check_91bbf04d9f30_5.office check_91bbf04d9f30_5.matter = .yes ∧
      allocation check_91bbf04d9f30_5 x = .yes ∧ x.performed check_91bbf04d9f30_5.office check_91bbf04d9f30_5.matter = .no :=
  missing_iff _ _
example : tests check_91bbf04d9f30_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第五条（节选）　各级人民政府负责管理、指导、协调科技成果转化工作；
直接负责事项
-/
def check_ce65f8a77d3f_5 : Rule := ⟨.direct, "各级人民政府", "管理、指导、协调科技成果转化工作"⟩
theorem rule_ce65f8a77d3f_5 (x : Record) :
    assess check_ce65f8a77d3f_5 x = .missing ↔
      x.inScope check_ce65f8a77d3f_5.office check_ce65f8a77d3f_5.matter = .yes ∧
      allocation check_ce65f8a77d3f_5 x = .yes ∧ x.performed check_ce65f8a77d3f_5.office check_ce65f8a77d3f_5.matter = .no :=
  missing_iff _ _
example : tests check_ce65f8a77d3f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第五条（节选）　市、区人民政府革命老区建设工作主管部门负责组织协调本行政区域内革命老区的建设工作。
直接负责事项
-/
def check_c3fad2fc045b_5 : Rule := ⟨.direct, "市、区人民政府革命老区建设工作主管部门", "组织协调本行政区域内革命老区的建设工作"⟩
theorem rule_c3fad2fc045b_5 (x : Record) :
    assess check_c3fad2fc045b_5 x = .missing ↔
      x.inScope check_c3fad2fc045b_5.office check_c3fad2fc045b_5.matter = .yes ∧
      allocation check_c3fad2fc045b_5 x = .yes ∧ x.performed check_c3fad2fc045b_5.office check_c3fad2fc045b_5.matter = .no :=
  missing_iff _ _
example : tests check_c3fad2fc045b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第五条（节选）　其他有关部门按照各自职责，做好全民健身工作。
职责分工事项
-/
def check_bb68b8c52b37_5 : Rule := ⟨.allocated, "其他有关部门", "做好全民健身工作"⟩
theorem rule_bb68b8c52b37_5 (x : Record) :
    assess check_bb68b8c52b37_5 x = .missing ↔
      x.inScope check_bb68b8c52b37_5.office check_bb68b8c52b37_5.matter = .yes ∧
      allocation check_bb68b8c52b37_5 x = .yes ∧ x.performed check_bb68b8c52b37_5.office check_bb68b8c52b37_5.matter = .no :=
  missing_iff _ _
example : tests check_bb68b8c52b37_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236b2b51265e
原文节选
第三条（节选）　公共场所的上级主管部门负责督促所属单位实施本规定。
直接负责事项
-/
def check_b4bce7cf6378_3 : Rule := ⟨.direct, "公共场所的上级主管部门", "督促所属单位实施本规定"⟩
theorem rule_b4bce7cf6378_3 (x : Record) :
    assess check_b4bce7cf6378_3 x = .missing ↔
      x.inScope check_b4bce7cf6378_3.office check_b4bce7cf6378_3.matter = .yes ∧
      allocation check_b4bce7cf6378_3 x = .yes ∧ x.performed check_b4bce7cf6378_3.office check_b4bce7cf6378_3.matter = .no :=
  missing_iff _ _
example : tests check_b4bce7cf6378_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文节选
第三条（节选）　市、区人民政府农业机械化主管部门负责本行政区域农业机械化促进工作。
直接负责事项
-/
def check_e964c7842c5b_3 : Rule := ⟨.direct, "市、区人民政府农业机械化主管部门", "本行政区域农业机械化促进工作"⟩
theorem rule_e964c7842c5b_3 (x : Record) :
    assess check_e964c7842c5b_3 x = .missing ↔
      x.inScope check_e964c7842c5b_3.office check_e964c7842c5b_3.matter = .yes ∧
      allocation check_e964c7842c5b_3 x = .yes ∧ x.performed check_e964c7842c5b_3.office check_e964c7842c5b_3.matter = .no :=
  missing_iff _ _
example : tests check_e964c7842c5b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第五条（节选）　市历史文化风貌街区保护委员会负责对历史文化风貌街区和优秀历史建筑的保护工作进行协调和指导。
直接负责事项
-/
def check_a8199ea501d2_5 : Rule := ⟨.direct, "市历史文化风貌街区保护委员会", "对历史文化风貌街区和优秀历史建筑的保护工作进行协调和指导"⟩
theorem rule_a8199ea501d2_5 (x : Record) :
    assess check_a8199ea501d2_5 x = .missing ↔
      x.inScope check_a8199ea501d2_5.office check_a8199ea501d2_5.matter = .yes ∧
      allocation check_a8199ea501d2_5 x = .yes ∧ x.performed check_a8199ea501d2_5.office check_a8199ea501d2_5.matter = .no :=
  missing_iff _ _
example : tests check_a8199ea501d2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第六条（节选）　房屋主管部门负责本行政区域内优秀历史建筑的保护工作。
直接负责事项
-/
def check_a8199ea501d2_6 : Rule := ⟨.direct, "房屋主管部门", "本行政区域内优秀历史建筑的保护工作"⟩
theorem rule_a8199ea501d2_6 (x : Record) :
    assess check_a8199ea501d2_6 x = .missing ↔
      x.inScope check_a8199ea501d2_6.office check_a8199ea501d2_6.matter = .yes ∧
      allocation check_a8199ea501d2_6 x = .yes ∧ x.performed check_a8199ea501d2_6.office check_a8199ea501d2_6.matter = .no :=
  missing_iff _ _
example : tests check_a8199ea501d2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第七条（节选）　规划主管部门负责历史文化风貌街区和优秀历史建筑的规划管理工作。
直接负责事项
-/
def check_a8199ea501d2_7 : Rule := ⟨.direct, "规划主管部门", "历史文化风貌街区和优秀历史建筑的规划管理工作"⟩
theorem rule_a8199ea501d2_7 (x : Record) :
    assess check_a8199ea501d2_7 x = .missing ↔
      x.inScope check_a8199ea501d2_7.office check_a8199ea501d2_7.matter = .yes ∧
      allocation check_a8199ea501d2_7 x = .yes ∧ x.performed check_a8199ea501d2_7.office check_a8199ea501d2_7.matter = .no :=
  missing_iff _ _
example : tests check_a8199ea501d2_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第四条（节选）　政府其他有关管理部门按照各自职责，做好古树、名木和古树后续资源保护管理的相关工作。
职责分工事项
-/
def check_c600f3dcce7b_4 : Rule := ⟨.allocated, "政府其他有关管理部门", "做好古树、名木和古树后续资源保护管理的相关工作"⟩
theorem rule_c600f3dcce7b_4 (x : Record) :
    assess check_c600f3dcce7b_4 x = .missing ↔
      x.inScope check_c600f3dcce7b_4.office check_c600f3dcce7b_4.matter = .yes ∧
      allocation check_c600f3dcce7b_4 x = .yes ∧ x.performed check_c600f3dcce7b_4.office check_c600f3dcce7b_4.matter = .no :=
  missing_iff _ _
example : tests check_c600f3dcce7b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第二十五条（节选）　应急管理部门负责突发地质灾害应急救援的组织、协调、指导和监督工作。
直接负责事项
-/
def check_e1a445aef35f_25 : Rule := ⟨.direct, "应急管理部门", "突发地质灾害应急救援的组织、协调、指导和监督工作"⟩
theorem rule_e1a445aef35f_25 (x : Record) :
    assess check_e1a445aef35f_25 x = .missing ↔
      x.inScope check_e1a445aef35f_25.office check_e1a445aef35f_25.matter = .yes ∧
      allocation check_e1a445aef35f_25 x = .yes ∧ x.performed check_e1a445aef35f_25.office check_e1a445aef35f_25.matter = .no :=
  missing_iff _ _
example : tests check_e1a445aef35f_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第三条（节选）　市人民政府负责本市城乡规划的制定和实施。
直接负责事项
-/
def check_052e8e0f0cf3_3 : Rule := ⟨.direct, "市人民政府", "本市城乡规划的制定和实施"⟩
theorem rule_052e8e0f0cf3_3 (x : Record) :
    assess check_052e8e0f0cf3_3 x = .missing ↔
      x.inScope check_052e8e0f0cf3_3.office check_052e8e0f0cf3_3.matter = .yes ∧
      allocation check_052e8e0f0cf3_3 x = .yes ∧ x.performed check_052e8e0f0cf3_3.office check_052e8e0f0cf3_3.matter = .no :=
  missing_iff _ _
example : tests check_052e8e0f0cf3_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第五条（节选）　市城乡规划主管部门负责本市城乡规划管理工作。
直接负责事项
-/
def check_052e8e0f0cf3_5 : Rule := ⟨.direct, "市城乡规划主管部门", "本市城乡规划管理工作"⟩
theorem rule_052e8e0f0cf3_5 (x : Record) :
    assess check_052e8e0f0cf3_5 x = .missing ↔
      x.inScope check_052e8e0f0cf3_5.office check_052e8e0f0cf3_5.matter = .yes ∧
      allocation check_052e8e0f0cf3_5 x = .yes ∧ x.performed check_052e8e0f0cf3_5.office check_052e8e0f0cf3_5.matter = .no :=
  missing_iff _ _
example : tests check_052e8e0f0cf3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第四条（节选）　本市园林主管部门负责本市城市规划区内公园的行业管理、业务指导和监督检查。
直接负责事项
-/
def check_2312fd1bb6b7_4 : Rule := ⟨.direct, "本市园林主管部门", "本市城市规划区内公园的行业管理、业务指导和监督检查"⟩
theorem rule_2312fd1bb6b7_4 (x : Record) :
    assess check_2312fd1bb6b7_4 x = .missing ↔
      x.inScope check_2312fd1bb6b7_4.office check_2312fd1bb6b7_4.matter = .yes ∧
      allocation check_2312fd1bb6b7_4 x = .yes ∧ x.performed check_2312fd1bb6b7_4.office check_2312fd1bb6b7_4.matter = .no :=
  missing_iff _ _
example : tests check_2312fd1bb6b7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第五条（节选）　市城市更新主管部门负责统筹协调、指导监督全市城市更新工作。
直接负责事项
-/
def check_88e8154fb0b1_5 : Rule := ⟨.direct, "市城市更新主管部门", "统筹协调、指导监督全市城市更新工作"⟩
theorem rule_88e8154fb0b1_5 (x : Record) :
    assess check_88e8154fb0b1_5 x = .missing ↔
      x.inScope check_88e8154fb0b1_5.office check_88e8154fb0b1_5.matter = .yes ∧
      allocation check_88e8154fb0b1_5 x = .yes ∧ x.performed check_88e8154fb0b1_5.office check_88e8154fb0b1_5.matter = .no :=
  missing_iff _ _
example : tests check_88e8154fb0b1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第五十一条（节选）　财政、审计、国有资产监督管理等部门应当按照各自职责，对城市更新中的财政资金、国有资源、国有资产使用情况进行监督。
职责分工事项
-/
def check_88e8154fb0b1_51 : Rule := ⟨.allocated, "财政、审计、国有资产监督管理等部门", "对城市更新中的财政资金、国有资源、国有资产使用情况进行监督"⟩
theorem rule_88e8154fb0b1_51 (x : Record) :
    assess check_88e8154fb0b1_51 x = .missing ↔
      x.inScope check_88e8154fb0b1_51.office check_88e8154fb0b1_51.matter = .yes ∧
      allocation check_88e8154fb0b1_51 x = .yes ∧ x.performed check_88e8154fb0b1_51.office check_88e8154fb0b1_51.matter = .no :=
  missing_iff _ _
example : tests check_88e8154fb0b1_51 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第五条（节选）　发展改革、规划、建设、应急管理、公安、交通运输、水务、财政、园林和林业等部门按照各自职责，做好城市桥梁、隧道安全管理的相关工作。
职责分工事项
-/
def check_3bfa5491c2b0_5 : Rule := ⟨.allocated, "发展改革、规划、建设、应急管理、公安、交通运输、水务、财政、园林和林业等部门", "做好城市桥梁、隧道安全管理的相关工作"⟩
theorem rule_3bfa5491c2b0_5 (x : Record) :
    assess check_3bfa5491c2b0_5 x = .missing ↔
      x.inScope check_3bfa5491c2b0_5.office check_3bfa5491c2b0_5.matter = .yes ∧
      allocation check_3bfa5491c2b0_5 x = .yes ∧ x.performed check_3bfa5491c2b0_5.office check_3bfa5491c2b0_5.matter = .no :=
  missing_iff _ _
example : tests check_3bfa5491c2b0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第四条（节选）　城市管理执法部门负责对违反城市绿化建设和管理规定的行为进行查处。
直接负责事项
-/
def check_141d63126827_4 : Rule := ⟨.direct, "城市管理执法部门", "对违反城市绿化建设和管理规定的行为进行查处"⟩
theorem rule_141d63126827_4 (x : Record) :
    assess check_141d63126827_4 x = .missing ↔
      x.inScope check_141d63126827_4.office check_141d63126827_4.matter = .yes ∧
      allocation check_141d63126827_4 x = .yes ∧ x.performed check_141d63126827_4.office check_141d63126827_4.matter = .no :=
  missing_iff _ _
example : tests check_141d63126827_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第四条（节选）　政府有关职能部门按照各自职责依法做好城市节约用水工作。
职责分工事项
-/
def check_6282b8a740fe_4 : Rule := ⟨.allocated, "政府有关职能部门", "依法做好城市节约用水工作"⟩
theorem rule_6282b8a740fe_4 (x : Record) :
    assess check_6282b8a740fe_4 x = .missing ↔
      x.inScope check_6282b8a740fe_4.office check_6282b8a740fe_4.matter = .yes ∧
      allocation check_6282b8a740fe_4 x = .yes ∧ x.performed check_6282b8a740fe_4.office check_6282b8a740fe_4.matter = .no :=
  missing_iff _ _
example : tests check_6282b8a740fe_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第十二条（节选）　司法行政部门负责本级人民政府人民调解、行政调解、行政裁决和行政复议的综合协调和指导工作；
直接负责事项
-/
def check_a15f76180be2_12 : Rule := ⟨.direct, "司法行政部门", "本级人民政府人民调解、行政调解、行政裁决和行政复议的综合协调和指导工作"⟩
theorem rule_a15f76180be2_12 (x : Record) :
    assess check_a15f76180be2_12 x = .missing ↔
      x.inScope check_a15f76180be2_12.office check_a15f76180be2_12.matter = .yes ∧
      allocation check_a15f76180be2_12 x = .yes ∧ x.performed check_a15f76180be2_12.office check_a15f76180be2_12.matter = .no :=
  missing_iff _ _
example : tests check_a15f76180be2_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第八条（节选）　市、区人民政府有关部门应当在各自职责范围内对红十字会开展工作予以支持。
职责分工事项
-/
def check_40b5b63a820c_8 : Rule := ⟨.allocated, "市、区人民政府有关部门", "对红十字会开展工作予以支持"⟩
theorem rule_40b5b63a820c_8 (x : Record) :
    assess check_40b5b63a820c_8 x = .missing ↔
      x.inScope check_40b5b63a820c_8.office check_40b5b63a820c_8.matter = .yes ∧
      allocation check_40b5b63a820c_8 x = .yes ∧ x.performed check_40b5b63a820c_8.office check_40b5b63a820c_8.matter = .no :=
  missing_iff _ _
example : tests check_40b5b63a820c_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第五条（节选）　政府有关部门应当按照各自职责，做好道路交通安全的相关工作。
职责分工事项
-/
def check_d0d85bf6baa2_5 : Rule := ⟨.allocated, "政府有关部门", "做好道路交通安全的相关工作"⟩
theorem rule_d0d85bf6baa2_5 (x : Record) :
    assess check_d0d85bf6baa2_5 x = .missing ↔
      x.inScope check_d0d85bf6baa2_5.office check_d0d85bf6baa2_5.matter = .yes ∧
      allocation check_d0d85bf6baa2_5 x = .yes ∧ x.performed check_d0d85bf6baa2_5.office check_d0d85bf6baa2_5.matter = .no :=
  missing_iff _ _
example : tests check_d0d85bf6baa2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第五条（节选）　其他有关部门按各自职责做好保障少数民族合法权益的有关工作。
职责分工事项
-/
def check_99f506cd5744_5 : Rule := ⟨.allocated, "其他有关部门", "做好保障少数民族合法权益的有关工作"⟩
theorem rule_99f506cd5744_5 (x : Record) :
    assess check_99f506cd5744_5 x = .missing ↔
      x.inScope check_99f506cd5744_5.office check_99f506cd5744_5.matter = .yes ∧
      allocation check_99f506cd5744_5 x = .yes ∧ x.performed check_99f506cd5744_5.office check_99f506cd5744_5.matter = .no :=
  missing_iff _ _
example : tests check_99f506cd5744_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第五条（节选）　区城市管理主管部门负责辖区内的市容环境卫生管理工作；
直接负责事项
-/
def check_9ac0f760eb03_5 : Rule := ⟨.direct, "区城市管理主管部门", "辖区内的市容环境卫生管理工作"⟩
theorem rule_9ac0f760eb03_5 (x : Record) :
    assess check_9ac0f760eb03_5 x = .missing ↔
      x.inScope check_9ac0f760eb03_5.office check_9ac0f760eb03_5.matter = .yes ∧
      allocation check_9ac0f760eb03_5 x = .yes ∧ x.performed check_9ac0f760eb03_5.office check_9ac0f760eb03_5.matter = .no :=
  missing_iff _ _
example : tests check_9ac0f760eb03_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第五条（节选）　林业主管部门负责府澴河流域林地的管理和保护、湿地资源的监督管理。
直接负责事项
-/
def check_adeab8e113c9_5 : Rule := ⟨.direct, "林业主管部门", "府澴河流域林地的管理和保护、湿地资源的监督管理"⟩
theorem rule_adeab8e113c9_5 (x : Record) :
    assess check_adeab8e113c9_5 x = .missing ↔
      x.inScope check_adeab8e113c9_5.office check_adeab8e113c9_5.matter = .yes ∧
      allocation check_adeab8e113c9_5 x = .yes ∧ x.performed check_adeab8e113c9_5.office check_adeab8e113c9_5.matter = .no :=
  missing_iff _ _
example : tests check_adeab8e113c9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第四条（节选）　市建设主管部门负责全市建筑节能与新型墙体材料应用的监督管理。
直接负责事项
-/
def check_72b048b017f6_4 : Rule := ⟨.direct, "市建设主管部门", "全市建筑节能与新型墙体材料应用的监督管理"⟩
theorem rule_72b048b017f6_4 (x : Record) :
    assess check_72b048b017f6_4 x = .missing ↔
      x.inScope check_72b048b017f6_4.office check_72b048b017f6_4.matter = .yes ∧
      allocation check_72b048b017f6_4 x = .yes ∧ x.performed check_72b048b017f6_4.office check_72b048b017f6_4.matter = .no :=
  missing_iff _ _
example : tests check_72b048b017f6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第六条（节选）　其他有关部门在各自职责范围内，做好志愿服务相关工作。
职责分工事项
-/
def check_365b5dc7a592_6 : Rule := ⟨.allocated, "其他有关部门", "做好志愿服务相关工作"⟩
theorem rule_365b5dc7a592_6 (x : Record) :
    assess check_365b5dc7a592_6 x = .missing ↔
      x.inScope check_365b5dc7a592_6.office check_365b5dc7a592_6.matter = .yes ∧
      allocation check_365b5dc7a592_6 x = .yes ∧ x.performed check_365b5dc7a592_6.office check_365b5dc7a592_6.matter = .no :=
  missing_iff _ _
example : tests check_365b5dc7a592_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第四条（节选）　市房屋主管部门负责本市房屋安全的监督管理工作。
直接负责事项
-/
def check_de65460be91e_4 : Rule := ⟨.direct, "市房屋主管部门", "本市房屋安全的监督管理工作"⟩
theorem rule_de65460be91e_4 (x : Record) :
    assess check_de65460be91e_4 x = .missing ↔
      x.inScope check_de65460be91e_4.office check_de65460be91e_4.matter = .yes ∧
      allocation check_de65460be91e_4 x = .yes ∧ x.performed check_de65460be91e_4.office check_de65460be91e_4.matter = .no :=
  missing_iff _ _
example : tests check_de65460be91e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第五条（节选）　建设主管部门负责督促建设单位、施工企业落实施工区域周边房屋安全防护措施以及既有建筑幕墙安全维护、查处违规装饰装修行为等监督管理工作。
直接负责事项
-/
def check_de65460be91e_5 : Rule := ⟨.direct, "建设主管部门", "督促建设单位、施工企业落实施工区域周边房屋安全防护措施以及既有建筑幕墙安全维护、查处违规装饰装修行为等监督管理工作"⟩
theorem rule_de65460be91e_5 (x : Record) :
    assess check_de65460be91e_5 x = .missing ↔
      x.inScope check_de65460be91e_5.office check_de65460be91e_5.matter = .yes ∧
      allocation check_de65460be91e_5 x = .yes ∧ x.performed check_de65460be91e_5.office check_de65460be91e_5.matter = .no :=
  missing_iff _ _
example : tests check_de65460be91e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第七条（节选）　教育行政部门负责组织推进、监督管理幼儿园托育服务工作。
直接负责事项
-/
def check_a361da0f0272_7 : Rule := ⟨.direct, "教育行政部门", "组织推进、监督管理幼儿园托育服务工作"⟩
theorem rule_a361da0f0272_7 (x : Record) :
    assess check_a361da0f0272_7 x = .missing ↔
      x.inScope check_a361da0f0272_7.office check_a361da0f0272_7.matter = .yes ∧
      allocation check_a361da0f0272_7 x = .yes ∧ x.performed check_a361da0f0272_7.office check_a361da0f0272_7.matter = .no :=
  missing_iff _ _
example : tests check_a361da0f0272_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第三十八条（节选）　公安、生态环境、卫生健康、消防救援等部门应当按照各自职责，依法加强对托育服务场所、设施设备、装饰装修等安全、环保、卫生、消防等的监督检查。
职责分工事项
-/
def check_a361da0f0272_38 : Rule := ⟨.allocated, "公安、生态环境、卫生健康、消防救援等部门", "依法加强对托育服务场所、设施设备、装饰装修等安全、环保、卫生、消防等的监督检查"⟩
theorem rule_a361da0f0272_38 (x : Record) :
    assess check_a361da0f0272_38 x = .missing ↔
      x.inScope check_a361da0f0272_38.office check_a361da0f0272_38.matter = .yes ∧
      allocation check_a361da0f0272_38 x = .yes ∧ x.performed check_a361da0f0272_38.office check_a361da0f0272_38.matter = .no :=
  missing_iff _ _
example : tests check_a361da0f0272_38 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第四条（节选）　街道办事处、乡镇人民政府负责本辖区的控制吸烟工作。
直接负责事项
-/
def check_a55396d5dbd2_4 : Rule := ⟨.direct, "街道办事处、乡镇人民政府", "本辖区的控制吸烟工作"⟩
theorem rule_a55396d5dbd2_4 (x : Record) :
    assess check_a55396d5dbd2_4 x = .missing ↔
      x.inScope check_a55396d5dbd2_4.office check_a55396d5dbd2_4.matter = .yes ∧
      allocation check_a55396d5dbd2_4 x = .yes ∧ x.performed check_a55396d5dbd2_4.office check_a55396d5dbd2_4.matter = .no :=
  missing_iff _ _
example : tests check_a55396d5dbd2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第七条（节选）　自然资源和规划、城乡建设、房屋管理等部门在各自职责范围内做好控制和查处违法建设工作。
职责分工事项
-/
def check_382b34c31b66_7 : Rule := ⟨.allocated, "自然资源和规划、城乡建设、房屋管理等部门", "做好控制和查处违法建设工作"⟩
theorem rule_382b34c31b66_7 (x : Record) :
    assess check_382b34c31b66_7 x = .missing ↔
      x.inScope check_382b34c31b66_7.office check_382b34c31b66_7.matter = .yes ∧
      allocation check_382b34c31b66_7 x = .yes ∧ x.performed check_382b34c31b66_7.office check_382b34c31b66_7.matter = .no :=
  missing_iff _ _
example : tests check_382b34c31b66_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第六条（节选）　市、区人民政府有关部门应当按照各自职责做好科技创新中心建设相关工作。
职责分工事项
-/
def check_0a33ebb02b22_6 : Rule := ⟨.allocated, "市、区人民政府有关部门", "做好科技创新中心建设相关工作"⟩
theorem rule_0a33ebb02b22_6 (x : Record) :
    assess check_0a33ebb02b22_6 x = .missing ↔
      x.inScope check_0a33ebb02b22_6.office check_0a33ebb02b22_6.matter = .yes ∧
      allocation check_0a33ebb02b22_6 x = .yes ∧ x.performed check_0a33ebb02b22_6.office check_0a33ebb02b22_6.matter = .no :=
  missing_iff _ _
example : tests check_0a33ebb02b22_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第四条（节选）　政府其他有关部门按照各自职责做好政府投资项目的相关监督管理工作；
职责分工事项
-/
def check_d6ecd238b10b_4 : Rule := ⟨.allocated, "政府其他有关部门", "做好政府投资项目的相关监督管理工作"⟩
theorem rule_d6ecd238b10b_4 (x : Record) :
    assess check_d6ecd238b10b_4 x = .missing ↔
      x.inScope check_d6ecd238b10b_4.office check_d6ecd238b10b_4.matter = .yes ∧
      allocation check_d6ecd238b10b_4 x = .yes ∧ x.performed check_d6ecd238b10b_4.office check_d6ecd238b10b_4.matter = .no :=
  missing_iff _ _
example : tests check_d6ecd238b10b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第三条（节选）　市、区人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_11341d9b6433_3 : Rule := ⟨.direct, "市、区人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_11341d9b6433_3 (x : Record) :
    assess check_11341d9b6433_3 x = .missing ↔
      x.inScope check_11341d9b6433_3.office check_11341d9b6433_3.matter = .yes ∧
      allocation check_11341d9b6433_3 x = .yes ∧ x.performed check_11341d9b6433_3.office check_11341d9b6433_3.matter = .no :=
  missing_iff _ _
example : tests check_11341d9b6433_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第五条（节选）　公安机关交通管理部门负责智能网联汽车道路交通安全管理等工作。
直接负责事项
-/
def check_b436d893e56e_5 : Rule := ⟨.direct, "公安机关交通管理部门", "智能网联汽车道路交通安全管理等工作"⟩
theorem rule_b436d893e56e_5 (x : Record) :
    assess check_b436d893e56e_5 x = .missing ↔
      x.inScope check_b436d893e56e_5.office check_b436d893e56e_5.matter = .yes ∧
      allocation check_b436d893e56e_5 x = .yes ∧ x.performed check_b436d893e56e_5.office check_b436d893e56e_5.matter = .no :=
  missing_iff _ _
example : tests check_b436d893e56e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第五条（节选）　公安、交通运输、市场监督管理、商务、建设、城市管理等部门在各自职责范围内做好机动车和非道路移动机械排气污染防治相关工作。
职责分工事项
-/
def check_3e1c0df76e8c_5 : Rule := ⟨.allocated, "公安、交通运输、市场监督管理、商务、建设、城市管理等部门", "做好机动车和非道路移动机械排气污染防治相关工作"⟩
theorem rule_3e1c0df76e8c_5 (x : Record) :
    assess check_3e1c0df76e8c_5 x = .missing ↔
      x.inScope check_3e1c0df76e8c_5.office check_3e1c0df76e8c_5.matter = .yes ∧
      allocation check_3e1c0df76e8c_5 x = .yes ∧ x.performed check_3e1c0df76e8c_5.office check_3e1c0df76e8c_5.matter = .no :=
  missing_iff _ _
example : tests check_3e1c0df76e8c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第五条（节选）　市、区气象主管机构负责本行政区域内灾害性天气的监测、预报、预警以及人工影响天气等工作；
直接负责事项
-/
def check_319b0441d5e1_5 : Rule := ⟨.direct, "市、区气象主管机构", "本行政区域内灾害性天气的监测、预报、预警以及人工影响天气等工作"⟩
theorem rule_319b0441d5e1_5 (x : Record) :
    assess check_319b0441d5e1_5 x = .missing ↔
      x.inScope check_319b0441d5e1_5.office check_319b0441d5e1_5.matter = .yes ∧
      allocation check_319b0441d5e1_5 x = .yes ∧ x.performed check_319b0441d5e1_5.office check_319b0441d5e1_5.matter = .no :=
  missing_iff _ _
example : tests check_319b0441d5e1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第四条（节选）　国土资源、规划、建设、环保、农业、林业、园林等有关部门在各自职责范围内依法协同做好水土保持相关工作。
职责分工事项
-/
def check_e86d94a9dbed_4 : Rule := ⟨.allocated, "国土资源、规划、建设、环保、农业、林业、园林等有关部门", "依法协同做好水土保持相关工作"⟩
theorem rule_e86d94a9dbed_4 (x : Record) :
    assess check_e86d94a9dbed_4 x = .missing ↔
      x.inScope check_e86d94a9dbed_4.office check_e86d94a9dbed_4.matter = .yes ∧
      allocation check_e86d94a9dbed_4 x = .yes ∧ x.performed check_e86d94a9dbed_4.office check_e86d94a9dbed_4.matter = .no :=
  missing_iff _ _
example : tests check_e86d94a9dbed_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第三十一条（节选）　水行政主管部门负责地下水统一监督管理工作。
直接负责事项
-/
def check_41e768e84e07_31 : Rule := ⟨.direct, "水行政主管部门", "地下水统一监督管理工作"⟩
theorem rule_41e768e84e07_31 (x : Record) :
    assess check_41e768e84e07_31 x = .missing ↔
      x.inScope check_41e768e84e07_31.office check_41e768e84e07_31.matter = .yes ∧
      allocation check_41e768e84e07_31 x = .yes ∧ x.performed check_41e768e84e07_31.office check_41e768e84e07_31.matter = .no :=
  missing_iff _ _
example : tests check_41e768e84e07_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第六条（节选）　文化主管部门负责汉剧保护传承的组织、协调、宣传、监督等工作。
直接负责事项
-/
def check_2113465f2545_6 : Rule := ⟨.direct, "文化主管部门", "汉剧保护传承的组织、协调、宣传、监督等工作"⟩
theorem rule_2113465f2545_6 (x : Record) :
    assess check_2113465f2545_6 x = .missing ↔
      x.inScope check_2113465f2545_6.office check_2113465f2545_6.matter = .yes ∧
      allocation check_2113465f2545_6 x = .yes ∧ x.performed check_2113465f2545_6.office check_2113465f2545_6.matter = .no :=
  missing_iff _ _
example : tests check_2113465f2545_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第四条（节选）　市测绘主管部门负责本市行政区域内测绘工作的统一监督管理。
直接负责事项
-/
def check_b34aa2023799_4 : Rule := ⟨.direct, "市测绘主管部门", "本市行政区域内测绘工作的统一监督管理"⟩
theorem rule_b34aa2023799_4 (x : Record) :
    assess check_b34aa2023799_4 x = .missing ↔
      x.inScope check_b34aa2023799_4.office check_b34aa2023799_4.matter = .yes ∧
      allocation check_b34aa2023799_4 x = .yes ∧ x.performed check_b34aa2023799_4.office check_b34aa2023799_4.matter = .no :=
  missing_iff _ _
example : tests check_b34aa2023799_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第五条（节选）　发展改革、交通运输、财政、工商行政管理、物价、公安、国家安全、新闻出版、质监、城管、农业、林业、民防等有关部门按照各自职责，负责测绘管理的相关工作。
职责分工事项
-/
def check_b34aa2023799_5 : Rule := ⟨.allocated, "发展改革、交通运输、财政、工商行政管理、物价、公安、国家安全、新闻出版、质监、城管、农业、林业、民防等有关部门", "负责测绘管理的相关工作"⟩
theorem rule_b34aa2023799_5 (x : Record) :
    assess check_b34aa2023799_5 x = .missing ↔
      x.inScope check_b34aa2023799_5.office check_b34aa2023799_5.matter = .yes ∧
      allocation check_b34aa2023799_5 x = .yes ∧ x.performed check_b34aa2023799_5.office check_b34aa2023799_5.matter = .no :=
  missing_iff _ _
example : tests check_b34aa2023799_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第五条（节选）　区水行政主管部门负责辖区内湖泊的日常保护、管理、监督。
直接负责事项
-/
def check_5f86a9b1f830_5 : Rule := ⟨.direct, "区水行政主管部门", "辖区内湖泊的日常保护、管理、监督"⟩
theorem rule_5f86a9b1f830_5 (x : Record) :
    assess check_5f86a9b1f830_5 x = .missing ↔
      x.inScope check_5f86a9b1f830_5.office check_5f86a9b1f830_5.matter = .yes ∧
      allocation check_5f86a9b1f830_5 x = .yes ∧ x.performed check_5f86a9b1f830_5.office check_5f86a9b1f830_5.matter = .no :=
  missing_iff _ _
example : tests check_5f86a9b1f830_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第四条（节选）　市、区人民政府其他有关部门按照各自职责做好燃气管理相关工作。
职责分工事项
-/
def check_6d4f35d209c5_4 : Rule := ⟨.allocated, "市、区人民政府其他有关部门", "做好燃气管理相关工作"⟩
theorem rule_6d4f35d209c5_4 (x : Record) :
    assess check_6d4f35d209c5_4 x = .missing ↔
      x.inScope check_6d4f35d209c5_4.office check_6d4f35d209c5_4.matter = .yes ∧
      allocation check_6d4f35d209c5_4 x = .yes ∧ x.performed check_6d4f35d209c5_4.office check_6d4f35d209c5_4.matter = .no :=
  missing_iff _ _
example : tests check_6d4f35d209c5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第十一条（节选）　市、区疾病预防控制机构负责本辖区内有害生物密度监测和消杀技术指导工作。
直接负责事项
-/
def check_bdb807bda002_11 : Rule := ⟨.direct, "市、区疾病预防控制机构", "本辖区内有害生物密度监测和消杀技术指导工作"⟩
theorem rule_bdb807bda002_11 (x : Record) :
    assess check_bdb807bda002_11 x = .missing ↔
      x.inScope check_bdb807bda002_11.office check_bdb807bda002_11.matter = .yes ∧
      allocation check_bdb807bda002_11 x = .yes ∧ x.performed check_bdb807bda002_11.office check_bdb807bda002_11.matter = .no :=
  missing_iff _ _
example : tests check_bdb807bda002_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第五条（节选）　房屋主管部门负责物业管理活动监督管理。
直接负责事项
-/
def check_e20e554c4e88_5 : Rule := ⟨.direct, "房屋主管部门", "物业管理活动监督管理"⟩
theorem rule_e20e554c4e88_5 (x : Record) :
    assess check_e20e554c4e88_5 x = .missing ↔
      x.inScope check_e20e554c4e88_5.office check_e20e554c4e88_5.matter = .yes ∧
      allocation check_e20e554c4e88_5 x = .yes ∧ x.performed check_e20e554c4e88_5.office check_e20e554c4e88_5.matter = .no :=
  missing_iff _ _
example : tests check_e20e554c4e88_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文节选
第五条（节选）　发展改革、环境保护部门负责对本市涉磷工业企业开展的清洁生产审核进行监督管理。
直接负责事项
-/
def check_4ed78de65167_5 : Rule := ⟨.direct, "发展改革、环境保护部门", "对本市涉磷工业企业开展的清洁生产审核进行监督管理"⟩
theorem rule_4ed78de65167_5 (x : Record) :
    assess check_4ed78de65167_5 x = .missing ↔
      x.inScope check_4ed78de65167_5.office check_4ed78de65167_5.matter = .yes ∧
      allocation check_4ed78de65167_5 x = .yes ∧ x.performed check_4ed78de65167_5.office check_4ed78de65167_5.matter = .no :=
  missing_iff _ _
example : tests check_4ed78de65167_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第六条（节选）　市、区人民政府其他有关部门按照各自职责负责促进科技创新的相关工作。
职责分工事项
-/
def check_7255433f243b_6 : Rule := ⟨.allocated, "市、区人民政府其他有关部门", "负责促进科技创新的相关工作"⟩
theorem rule_7255433f243b_6 (x : Record) :
    assess check_7255433f243b_6 x = .missing ↔
      x.inScope check_7255433f243b_6.office check_7255433f243b_6.matter = .yes ∧
      allocation check_7255433f243b_6 x = .yes ∧ x.performed check_7255433f243b_6.office check_7255433f243b_6.matter = .no :=
  missing_iff _ _
example : tests check_7255433f243b_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第四条（节选）　发展和改革、民政、公安、司法行政、教育、财政、人力资源和社会保障、科技、工商行政管理等部门和街道办事处、乡（镇）人民政府在各自职责范围内做好精神卫生工作。
职责分工事项
-/
def check_61745e5b11f8_4 : Rule := ⟨.allocated, "发展和改革、民政、公安、司法行政、教育、财政、人力资源和社会保障、科技、工商行政管理等部门和街道办事处、乡（镇）人民政府", "做好精神卫生工作"⟩
theorem rule_61745e5b11f8_4 (x : Record) :
    assess check_61745e5b11f8_4 x = .missing ↔
      x.inScope check_61745e5b11f8_4.office check_61745e5b11f8_4.matter = .yes ∧
      allocation check_61745e5b11f8_4 x = .yes ∧ x.performed check_61745e5b11f8_4.office check_61745e5b11f8_4.matter = .no :=
  missing_iff _ _
example : tests check_61745e5b11f8_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文节选
第三条（节选）　农业行政主管部门负责蔬菜农药残留的监督管理工作；
直接负责事项
-/
def check_640f15fe7b1d_3 : Rule := ⟨.direct, "农业行政主管部门", "蔬菜农药残留的监督管理工作"⟩
theorem rule_640f15fe7b1d_3 (x : Record) :
    assess check_640f15fe7b1d_3 x = .missing ↔
      x.inScope check_640f15fe7b1d_3.office check_640f15fe7b1d_3.matter = .yes ∧
      allocation check_640f15fe7b1d_3 x = .yes ∧ x.performed check_640f15fe7b1d_3.office check_640f15fe7b1d_3.matter = .no :=
  missing_iff _ _
example : tests check_640f15fe7b1d_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第十一条（节选）　区人民政府负责统筹、协调区人民政府有关部门与街道办事处相关的行政执法工作。
直接负责事项
-/
def check_c6903295ebfb_11 : Rule := ⟨.direct, "区人民政府", "统筹、协调区人民政府有关部门与街道办事处相关的行政执法工作"⟩
theorem rule_c6903295ebfb_11 (x : Record) :
    assess check_c6903295ebfb_11 x = .missing ↔
      x.inScope check_c6903295ebfb_11.office check_c6903295ebfb_11.matter = .yes ∧
      allocation check_c6903295ebfb_11 x = .yes ∧ x.performed check_c6903295ebfb_11.office check_c6903295ebfb_11.matter = .no :=
  missing_iff _ _
example : tests check_c6903295ebfb_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第七条（节选）　市财政主管部门和市审计机关负责对轨道交通建设发展专项资金实施监管。
直接负责事项
-/
def check_172e9ad8f38b_7 : Rule := ⟨.direct, "市财政主管部门和市审计机关", "对轨道交通建设发展专项资金实施监管"⟩
theorem rule_172e9ad8f38b_7 (x : Record) :
    assess check_172e9ad8f38b_7 x = .missing ↔
      x.inScope check_172e9ad8f38b_7.office check_172e9ad8f38b_7.matter = .yes ∧
      allocation check_172e9ad8f38b_7 x = .yes ∧ x.performed check_172e9ad8f38b_7.office check_172e9ad8f38b_7.matter = .no :=
  missing_iff _ _
example : tests check_172e9ad8f38b_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第四十九条（节选）　市建设主管部门负责统筹轨道交通在建线路安全保护区的管理。
直接负责事项
-/
def check_172e9ad8f38b_49 : Rule := ⟨.direct, "市建设主管部门", "统筹轨道交通在建线路安全保护区的管理"⟩
theorem rule_172e9ad8f38b_49 (x : Record) :
    assess check_172e9ad8f38b_49 x = .missing ↔
      x.inScope check_172e9ad8f38b_49.office check_172e9ad8f38b_49.matter = .yes ∧
      allocation check_172e9ad8f38b_49 x = .yes ∧ x.performed check_172e9ad8f38b_49.office check_172e9ad8f38b_49.matter = .no :=
  missing_iff _ _
example : tests check_172e9ad8f38b_49 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第七条（节选）　市卫生主管部门负责本市遗体捐献的管理与监督工作。
直接负责事项
-/
def check_40e4c52f193b_7 : Rule := ⟨.direct, "市卫生主管部门", "本市遗体捐献的管理与监督工作"⟩
theorem rule_40e4c52f193b_7 (x : Record) :
    assess check_40e4c52f193b_7 x = .missing ↔
      x.inScope check_40e4c52f193b_7.office check_40e4c52f193b_7.matter = .yes ∧
      allocation check_40e4c52f193b_7 x = .yes ∧ x.performed check_40e4c52f193b_7.office check_40e4c52f193b_7.matter = .no :=
  missing_iff _ _
example : tests check_40e4c52f193b_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第四条（节选）　区卫生主管部门负责本行政区域内院前医疗急救工作。
直接负责事项
-/
def check_be3d90d59304_4 : Rule := ⟨.direct, "区卫生主管部门", "本行政区域内院前医疗急救工作"⟩
theorem rule_be3d90d59304_4 (x : Record) :
    assess check_be3d90d59304_4 x = .missing ↔
      x.inScope check_be3d90d59304_4.office check_be3d90d59304_4.matter = .yes ∧
      allocation check_be3d90d59304_4 x = .yes ∧ x.performed check_be3d90d59304_4.office check_be3d90d59304_4.matter = .no :=
  missing_iff _ _
example : tests check_be3d90d59304_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第五条（节选）　市、区文化主管部门负责本辖区非物质文化遗产的保护、传承、利用和发展的管理工作。
直接负责事项
-/
def check_4d444733aee1_5 : Rule := ⟨.direct, "市、区文化主管部门", "本辖区非物质文化遗产的保护、传承、利用和发展的管理工作"⟩
theorem rule_4d444733aee1_5 (x : Record) :
    assess check_4d444733aee1_5 x = .missing ↔
      x.inScope check_4d444733aee1_5.office check_4d444733aee1_5.matter = .yes ∧
      allocation check_4d444733aee1_5 x = .yes ∧ x.performed check_4d444733aee1_5.office check_4d444733aee1_5.matter = .no :=
  missing_iff _ _
example : tests check_4d444733aee1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第四条（节选）　市、区台湾事务办事机构负责做好台湾同胞投资的组织、指导、协调、管理和服务工作。
直接负责事项
-/
def check_22888001b60e_4 : Rule := ⟨.direct, "市、区台湾事务办事机构", "做好台湾同胞投资的组织、指导、协调、管理和服务工作"⟩
theorem rule_22888001b60e_4 (x : Record) :
    assess check_22888001b60e_4 x = .missing ↔
      x.inScope check_22888001b60e_4.office check_22888001b60e_4.matter = .yes ∧
      allocation check_22888001b60e_4 x = .yes ∧ x.performed check_22888001b60e_4.office check_22888001b60e_4.matter = .no :=
  missing_iff _ _
example : tests check_22888001b60e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
