import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第九条（节选）　管委会应当根据国家有关规定，制定符合保税区实际的产业促进政策，
依明示要求办理
-/
def check_4b01f9299330_9 : Rule := ⟨"管委会", .instruction, "根据国家有关规定", "制定符合保税区实际的产业促进政策"⟩
theorem rule_4b01f9299330_9 (e : Evidence) :
    review check_4b01f9299330_9 e = .missing ↔ gap check_4b01f9299330_9 e :=
  gap_iff check_4b01f9299330_9 e
example : tests check_4b01f9299330_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第十条（节选）　本市应当根据城市发展实际，完善金融发展空间布局，
根据实际情况办理
-/
def check_69e62f032dd4_10 : Rule := ⟨"本市", .circumstance, "根据城市发展实际", "完善金融发展空间布局"⟩
theorem rule_69e62f032dd4_10 (e : Evidence) :
    review check_69e62f032dd4_10 e = .missing ↔ gap check_69e62f032dd4_10 e :=
  gap_iff check_69e62f032dd4_10 e
example : tests check_69e62f032dd4_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第三十二条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_36c6976a8d08_32 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_36c6976a8d08_32 (e : Evidence) :
    review check_36c6976a8d08_32 e = .missing ↔ gap check_36c6976a8d08_32 e :=
  gap_iff check_36c6976a8d08_32 e
example : tests check_36c6976a8d08_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第二十三条（节选）　城市标志性建筑、主次干道沿线建筑、景观河道、商业街区、大型广场等，应当按照城市景观照明专项规划，设置城市景观照明设施。
依明示要求办理
-/
def check_9298c057eda6_23 : Rule := ⟨"城市标志性建筑、主次干道沿线建筑、景观河道、商业街区、大型广场等，", .instruction, "按照城市景观照明专项规划", "设置城市景观照明设施"⟩
theorem rule_9298c057eda6_23 (e : Evidence) :
    review check_9298c057eda6_23 e = .missing ↔ gap check_9298c057eda6_23 e :=
  gap_iff check_9298c057eda6_23 e
example : tests check_9298c057eda6_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第四十一条（节选）　市应急管理、交通运输等部门应当按照各自职责，加强航运安全监管体制机制建设，
依明示要求办理
-/
def check_701ef0267459_41 : Rule := ⟨"市应急管理、交通运输等部门", .instruction, "按照各自职责", "加强航运安全监管体制机制建设"⟩
theorem rule_701ef0267459_41 (e : Evidence) :
    review check_701ef0267459_41 e = .missing ↔ gap check_701ef0267459_41 e :=
  gap_iff check_701ef0267459_41 e
example : tests check_701ef0267459_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第十二条（节选）　公墓应当按照价格公开的原则，合理确定墓位价格，
依明示要求办理
-/
def check_e2dbbb55ca39_12 : Rule := ⟨"公墓", .instruction, "按照价格公开的原则", "合理确定墓位价格"⟩
theorem rule_e2dbbb55ca39_12 (e : Evidence) :
    review check_e2dbbb55ca39_12 e = .missing ↔ gap check_e2dbbb55ca39_12 e :=
  gap_iff check_e2dbbb55ca39_12 e
example : tests check_e2dbbb55ca39_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第十七条（节选）　市及区（市）县人民政府应当根据水土保持规划，采取封育保护、自然修复和植树种草等措施，
依明示要求办理
-/
def check_fe93f5db987d_17 : Rule := ⟨"市及区（市）县人民政府", .instruction, "根据水土保持规划", "采取封育保护、自然修复和植树种草等措施"⟩
theorem rule_fe93f5db987d_17 (e : Evidence) :
    review check_fe93f5db987d_17 e = .missing ↔ gap check_fe93f5db987d_17 e :=
  gap_iff check_fe93f5db987d_17 e
example : tests check_fe93f5db987d_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第十八条（节选）　施工单位应当按照建设工程施工现场消防安全技术规范的要求，明确施工现场消防安全责任人和消防安全管理人员，
依明示要求办理
-/
def check_f8dcfaf8042b_18 : Rule := ⟨"施工单位", .instruction, "按照建设工程施工现场消防安全技术规范的要求", "明确施工现场消防安全责任人和消防安全管理人员"⟩
theorem rule_f8dcfaf8042b_18 (e : Evidence) :
    review check_f8dcfaf8042b_18 e = .missing ↔ gap check_f8dcfaf8042b_18 e :=
  gap_iff check_f8dcfaf8042b_18 e
example : tests check_f8dcfaf8042b_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第二十六条（节选）　行政机关、法律法规授权的具有管理公共事务职能的组织以及群团组织应当依据法律、法规和国家有关规定，建立本行业、本领域信用评价机制，
依明示要求办理
-/
def check_d15e3820234d_26 : Rule := ⟨"行政机关、法律法规授权的具有管理公共事务职能的组织以及群团组织", .instruction, "依据法律、法规和国家有关规定", "建立本行业、本领域信用评价机制"⟩
theorem rule_d15e3820234d_26 (e : Evidence) :
    review check_d15e3820234d_26 e = .missing ↔ gap check_d15e3820234d_26 e :=
  gap_iff check_d15e3820234d_26 e
example : tests check_d15e3820234d_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第十五条（节选）　轨道交通建设和运营单位应当按照环保标准，采取降噪、减震、防尘措施，
依明示要求办理
-/
def check_146540e08c10_15 : Rule := ⟨"轨道交通建设和运营单位", .instruction, "按照环保标准", "采取降噪、减震、防尘措施"⟩
theorem rule_146540e08c10_15 (e : Evidence) :
    review check_146540e08c10_15 e = .missing ↔ gap check_146540e08c10_15 e :=
  gap_iff check_146540e08c10_15 e
example : tests check_146540e08c10_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第十六条（节选）　轨道交通建设应当根据无障碍设施建设的相关规定，配套建设无障碍设施，
依明示要求办理
-/
def check_146540e08c10_16 : Rule := ⟨"轨道交通建设", .instruction, "根据无障碍设施建设的相关规定", "配套建设无障碍设施"⟩
theorem rule_146540e08c10_16 (e : Evidence) :
    review check_146540e08c10_16 e = .missing ↔ gap check_146540e08c10_16 e :=
  gap_iff check_146540e08c10_16 e
example : tests check_146540e08c10_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第十七条（节选）　轨道交通建设应当根据轨道交通运营功能配置规范，配置安全运营设施和服务设施，
依明示要求办理
-/
def check_146540e08c10_17 : Rule := ⟨"轨道交通建设", .instruction, "根据轨道交通运营功能配置规范", "配置安全运营设施和服务设施"⟩
theorem rule_146540e08c10_17 (e : Evidence) :
    review check_146540e08c10_17 e = .missing ↔ gap check_146540e08c10_17 e :=
  gap_iff check_146540e08c10_17 e
example : tests check_146540e08c10_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第八条（节选）　编制城市、镇的控制性详细规划，应当依据有关国家规定，合理设置邮政业设施。
依明示要求办理
-/
def check_282d85aeb833_8 : Rule := ⟨"编制城市、镇的控制性详细规划，", .instruction, "依据有关国家规定", "合理设置邮政业设施"⟩
theorem rule_282d85aeb833_8 (e : Evidence) :
    review check_282d85aeb833_8 e = .missing ↔ gap check_282d85aeb833_8 e :=
  gap_iff check_282d85aeb833_8 e
example : tests check_282d85aeb833_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
