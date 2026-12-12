import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第三十四条（节选）　市、县（区）人力资源社会保障、民政、商务等部门应当加强对养老和家政服务从业人员的职业技能标准化培训。
加强工作
-/
def check_0e62bd00764a_34 : Rule := ⟨"市、县（区）人力资源社会保障、民政、商务等部门", .strengthen, "对养老和家政服务从业人员的职业技能标准化培训"⟩
theorem rule_0e62bd00764a_34 (e : Evidence) :
    review check_0e62bd00764a_34 e = .missing ↔ gap check_0e62bd00764a_34 e :=
  gap_iff check_0e62bd00764a_34 e
example : tests check_0e62bd00764a_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第四十条（节选）　市、县（区）发展改革、民政、市场监管等部门应当加强养老服务信用评价体系建设，
加强工作
-/
def check_0e62bd00764a_40 : Rule := ⟨"市、县（区）发展改革、民政、市场监管等部门", .strengthen, "养老服务信用评价体系建设"⟩
theorem rule_0e62bd00764a_40 (e : Evidence) :
    review check_0e62bd00764a_40 e = .missing ↔ gap check_0e62bd00764a_40 e :=
  gap_iff check_0e62bd00764a_40 e
example : tests check_0e62bd00764a_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第二十一条（节选）　市、县（区）人民政府应当组织对古茶树资源保护专项规划的实施情况进行检查、监督和评估，
组织活动
-/
def check_c20b556d0919_21 : Rule := ⟨"市、县（区）人民政府", .organize, "对古茶树资源保护专项规划的实施情况进行检查、监督和评估"⟩
theorem rule_c20b556d0919_21 (e : Evidence) :
    review check_c20b556d0919_21 e = .missing ↔ gap check_c20b556d0919_21 e :=
  gap_iff check_c20b556d0919_21 e
example : tests check_c20b556d0919_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《普洱市思茅城区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815
原文节选
第三条（节选）　市、区人民政府应当加强对思茅城区河道管理工作的领导，
加强工作
-/
def check_c0f3b68a7826_3 : Rule := ⟨"市、区人民政府", .strengthen, "对思茅城区河道管理工作的领导"⟩
theorem rule_c0f3b68a7826_3 (e : Evidence) :
    review check_c0f3b68a7826_3 e = .missing ↔ gap check_c0f3b68a7826_3 e :=
  gap_iff check_c0f3b68a7826_3 e
example : tests check_c0f3b68a7826_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第二十六条（节选）　保护管理机构、澜沧县人民政府应当加强教育引导，
加强工作
-/
def check_a29d372d04ca_26 : Rule := ⟨"保护管理机构、澜沧县人民政府", .strengthen, "教育引导"⟩
theorem rule_a29d372d04ca_26 (e : Evidence) :
    review check_a29d372d04ca_26 e = .missing ↔ gap check_a29d372d04ca_26 e :=
  gap_iff check_a29d372d04ca_26 e
example : tests check_a29d372d04ca_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第二十二条（节选）　市、县（区）人民政府应当加强对河道采砂规划执行情况的监督。
加强工作
-/
def check_4f12ed2a15e7_22 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对河道采砂规划执行情况的监督"⟩
theorem rule_4f12ed2a15e7_22 (e : Evidence) :
    review check_4f12ed2a15e7_22 e = .missing ↔ gap check_4f12ed2a15e7_22 e :=
  gap_iff check_4f12ed2a15e7_22 e
example : tests check_4f12ed2a15e7_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文节选
第十一条（节选）　市、县（区）人民政府应当加强对茶马古道物质文化遗产的监测和抢救修缮。
加强工作
-/
def check_a6f9c0e63912_11 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对茶马古道物质文化遗产的监测和抢救修缮"⟩
theorem rule_a6f9c0e63912_11 (e : Evidence) :
    review check_a6f9c0e63912_11 e = .missing ↔ gap check_a6f9c0e63912_11 e :=
  gap_iff check_a6f9c0e63912_11 e
example : tests check_a6f9c0e63912_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
