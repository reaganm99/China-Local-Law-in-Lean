import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第六十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规之间对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，由常务委员会裁决。
决定审批主体
-/
def check_f9df89fcc933_64 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规之间对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，", "常务委员会", .decide, "裁决", false, false⟩
theorem rule_f9df89fcc933_64 (e : Evidence) :
    review check_f9df89fcc933_64 e = .missing ↔ gap check_f9df89fcc933_64 e :=
  gap_iff check_f9df89fcc933_64 e
example : tests check_f9df89fcc933_64 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第八条（节选）　中小企业发展专项资金的使用管理办法，由市人民政府财政部门和中小企业工作部门另行制定。
制定编制主体
-/
def check_0463d0d9bf6c_8 : Rule := ⟨"中小企业发展专项资金的使用管理办法，", "市人民政府财政部门和中小企业工作部门", .prepare, "制定", false, true⟩
theorem rule_0463d0d9bf6c_8 (e : Evidence) :
    review check_0463d0d9bf6c_8 e = .missing ↔ gap check_0463d0d9bf6c_8 e :=
  gap_iff check_0463d0d9bf6c_8 e
example : tests check_0463d0d9bf6c_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第五条（节选）　城乡规划委员会的组成形式、议事规则、议事范围等由市人民政府另行制定。
制定编制主体
-/
def check_57c46b0142f8_5 : Rule := ⟨"城乡规划委员会的组成形式、议事规则、议事范围等", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_57c46b0142f8_5 (e : Evidence) :
    review check_57c46b0142f8_5 e = .missing ↔ gap check_57c46b0142f8_5 e :=
  gap_iff check_57c46b0142f8_5 e
example : tests check_57c46b0142f8_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第十二条（节选）　其他镇（乡）规划区内的控制性详细规划由镇（乡）人民政府组织编制，
组织实施主体
-/
def check_57c46b0142f8_12 : Rule := ⟨"其他镇（乡）规划区内的控制性详细规划", "镇（乡）人民政府", .organize, "组织编制", false, false⟩
theorem rule_57c46b0142f8_12 (e : Evidence) :
    review check_57c46b0142f8_12 e = .missing ↔ gap check_57c46b0142f8_12 e :=
  gap_iff check_57c46b0142f8_12 e
example : tests check_57c46b0142f8_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第二十五条（节选）　因征收等特殊原因导致无法正常供热，影响用户基本生活的，由用户所在县（市）区人民政府组织有关部门、供热单位研究解决用热需求。
组织实施主体
-/
def check_320040013689_25 : Rule := ⟨"因征收等特殊原因导致无法正常供热，影响用户基本生活的，", "用户所在县（市）区人民政府", .organize, "组织有关部门、供热单位研究解决用热需求", false, false⟩
theorem rule_320040013689_25 (e : Evidence) :
    review check_320040013689_25 e = .missing ↔ gap check_320040013689_25 e :=
  gap_iff check_320040013689_25 e
example : tests check_320040013689_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第三十一条（节选）　凡需要废渣、残土填垫的单位，须到市容和环境卫生行政主管部门办理审批手续，由市容和环境卫生行政主管部门安排填垫。
办理管理主体
-/
def check_04c0d6be4552_31 : Rule := ⟨"凡需要废渣、残土填垫的单位，须到市容和环境卫生行政主管部门办理审批手续，", "市容和环境卫生行政主管部门", .administer, "安排填垫", false, false⟩
theorem rule_04c0d6be4552_31 (e : Evidence) :
    review check_04c0d6be4552_31 e = .missing ↔ gap check_04c0d6be4552_31 e :=
  gap_iff check_04c0d6be4552_31 e
example : tests check_04c0d6be4552_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第二十三条（节选）　其他的由街道办事处负责；
办理管理主体
-/
def check_b6151985deb4_23 : Rule := ⟨"其他的", "街道办事处", .administer, "负责", false, false⟩
theorem rule_b6151985deb4_23 (e : Evidence) :
    review check_b6151985deb4_23 e = .missing ↔ gap check_b6151985deb4_23 e :=
  gap_iff check_b6151985deb4_23 e
example : tests check_b6151985deb4_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第十九条（节选）　具体管理办法由市人民政府另行制定。
制定编制主体
-/
def check_2b88db53c693_19 : Rule := ⟨"具体管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_2b88db53c693_19 (e : Evidence) :
    review check_2b88db53c693_19 e = .missing ↔ gap check_2b88db53c693_19 e :=
  gap_iff check_2b88db53c693_19 e
example : tests check_2b88db53c693_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文节选
第六条（节选）　市辖区未设水行政主管部门的，其水土保持工作由市水行政主管部门负责。
办理管理主体
-/
def check_bb56fd22be1f_6 : Rule := ⟨"市辖区未设水行政主管部门的，其水土保持工作", "市水行政主管部门", .administer, "负责", false, false⟩
theorem rule_bb56fd22be1f_6 (e : Evidence) :
    review check_bb56fd22be1f_6 e = .missing ↔ gap check_bb56fd22be1f_6 e :=
  gap_iff check_bb56fd22be1f_6 e
example : tests check_bb56fd22be1f_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第二十六条（节选）　物业管理委员会组建的具体办法，由市住房和城乡建设行政主管部门另行制定。
制定编制主体
-/
def check_88c5a80c8c16_26 : Rule := ⟨"物业管理委员会组建的具体办法，", "市住房和城乡建设行政主管部门", .prepare, "制定", false, true⟩
theorem rule_88c5a80c8c16_26 (e : Evidence) :
    review check_88c5a80c8c16_26 e = .missing ↔ gap check_88c5a80c8c16_26 e :=
  gap_iff check_88c5a80c8c16_26 e
example : tests check_88c5a80c8c16_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第四十一条（节选）　专项维修资金管理的具体办法，由市住房和城乡建设行政主管部门另行制定。
制定编制主体
-/
def check_88c5a80c8c16_41 : Rule := ⟨"专项维修资金管理的具体办法，", "市住房和城乡建设行政主管部门", .prepare, "制定", false, true⟩
theorem rule_88c5a80c8c16_41 (e : Evidence) :
    review check_88c5a80c8c16_41 e = .missing ↔ gap check_88c5a80c8c16_41 e :=
  gap_iff check_88c5a80c8c16_41 e
example : tests check_88c5a80c8c16_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第十一条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_6b4fdfd03549_11 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_6b4fdfd03549_11 (e : Evidence) :
    review check_6b4fdfd03549_11 e = .missing ↔ gap check_6b4fdfd03549_11 e :=
  gap_iff check_6b4fdfd03549_11 e
example : tests check_6b4fdfd03549_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第六条（节选）　在勘查、开发、保护矿产资源和防治地质灾害、矿山安全生产及科学技术研究等方面成绩显著的单位和个人，由市、县（市）区人民政府给予奖励。
办理管理主体
-/
def check_4e0bb8463de4_6 : Rule := ⟨"在勘查、开发、保护矿产资源和防治地质灾害、矿山安全生产及科学技术研究等方面成绩显著的单位和个人，", "市、县（市）区人民政府", .administer, "给予奖励", false, false⟩
theorem rule_4e0bb8463de4_6 (e : Evidence) :
    review check_4e0bb8463de4_6 e = .missing ↔ gap check_4e0bb8463de4_6 e :=
  gap_iff check_4e0bb8463de4_6 e
example : tests check_4e0bb8463de4_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第十九条（节选）　责任人灭失的，由矿山所在地县级人民政府组织恢复治理。
组织实施主体
-/
def check_4e0bb8463de4_19 : Rule := ⟨"责任人灭失的，", "矿山所在地县级人民政府", .organize, "组织恢复治理", false, false⟩
theorem rule_4e0bb8463de4_19 (e : Evidence) :
    review check_4e0bb8463de4_19 e = .missing ↔ gap check_4e0bb8463de4_19 e :=
  gap_iff check_4e0bb8463de4_19 e
example : tests check_4e0bb8463de4_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第二十八条（节选）　在采矿过程中发生矿界争议的，由矿产资源行政主管部门协调解决。
组织实施主体
-/
def check_4e0bb8463de4_28 : Rule := ⟨"在采矿过程中发生矿界争议的，", "矿产资源行政主管部门", .organize, "协调解决", false, false⟩
theorem rule_4e0bb8463de4_28 (e : Evidence) :
    review check_4e0bb8463de4_28 e = .missing ↔ gap check_4e0bb8463de4_28 e :=
  gap_iff check_4e0bb8463de4_28 e
example : tests check_4e0bb8463de4_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第二十二条（节选）　鼓励企业参与行业标准、国家标准、国际标准的制定，对在行业标准、国家标准、国际标准制定中起主导作用的企业，由市、县（市）区人民政府给予奖励，
办理管理主体
-/
def check_fa3276c16b72_22 : Rule := ⟨"鼓励企业参与行业标准、国家标准、国际标准的制定，对在行业标准、国家标准、国际标准制定中起主导作用的企业，", "市、县（市）区人民政府", .administer, "给予奖励", false, false⟩
theorem rule_fa3276c16b72_22 (e : Evidence) :
    review check_fa3276c16b72_22 e = .missing ↔ gap check_fa3276c16b72_22 e :=
  gap_iff check_fa3276c16b72_22 e
example : tests check_fa3276c16b72_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
