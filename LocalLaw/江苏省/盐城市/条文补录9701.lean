import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第二十二条（节选）　提起诉讼的社会组织不得通过诉讼牟取经济利益。
禁止事项正反记录核对
-/
def check_d2944538e56a_22 : Rule :=
  ⟨"提起诉讼的社会组织", .ban, "通过诉讼牟取经济利益"⟩
theorem rule_d2944538e56a_22 (e : Evidence) :
    (review check_d2944538e56a_22 e = present check_d2944538e56a_22.mode ↔ eligible check_d2944538e56a_22 e ∧
      e.confirms check_d2944538e56a_22.conduct = .yes ∧ e.refutes check_d2944538e56a_22.conduct = .no) ∧
    (review check_d2944538e56a_22 e = absent check_d2944538e56a_22.mode ↔ eligible check_d2944538e56a_22 e ∧
      e.confirms check_d2944538e56a_22.conduct = .no ∧ e.refutes check_d2944538e56a_22.conduct = .yes) ∧
    (review check_d2944538e56a_22 e = .conflict ↔ eligible check_d2944538e56a_22 e ∧
      e.confirms check_d2944538e56a_22.conduct = .yes ∧ e.refutes check_d2944538e56a_22.conduct = .yes) :=
  outcomes check_d2944538e56a_22 e
example : tests check_d2944538e56a_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第七条（节选）　立法应当从本市实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利和义务、国家机关的权力和责任。
应为事项正反记录核对
-/
def check_3cc0e546483a_7 : Rule :=
  ⟨"立法", .duty, "从本市实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利和义务、国家机关的权力和责任"⟩
theorem rule_3cc0e546483a_7 (e : Evidence) :
    (review check_3cc0e546483a_7 e = present check_3cc0e546483a_7.mode ↔ eligible check_3cc0e546483a_7 e ∧
      e.confirms check_3cc0e546483a_7.conduct = .yes ∧ e.refutes check_3cc0e546483a_7.conduct = .no) ∧
    (review check_3cc0e546483a_7 e = absent check_3cc0e546483a_7.mode ↔ eligible check_3cc0e546483a_7 e ∧
      e.confirms check_3cc0e546483a_7.conduct = .no ∧ e.refutes check_3cc0e546483a_7.conduct = .yes) ∧
    (review check_3cc0e546483a_7 e = .conflict ↔ eligible check_3cc0e546483a_7 e ∧
      e.confirms check_3cc0e546483a_7.conduct = .yes ∧ e.refutes check_3cc0e546483a_7.conduct = .yes) :=
  outcomes check_3cc0e546483a_7 e
example : tests check_3cc0e546483a_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第八条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持依法治国与以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_3cc0e546483a_8 : Rule :=
  ⟨"立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国与以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_3cc0e546483a_8 (e : Evidence) :
    (review check_3cc0e546483a_8 e = present check_3cc0e546483a_8.mode ↔ eligible check_3cc0e546483a_8 e ∧
      e.confirms check_3cc0e546483a_8.conduct = .yes ∧ e.refutes check_3cc0e546483a_8.conduct = .no) ∧
    (review check_3cc0e546483a_8 e = absent check_3cc0e546483a_8.mode ↔ eligible check_3cc0e546483a_8 e ∧
      e.confirms check_3cc0e546483a_8.conduct = .no ∧ e.refutes check_3cc0e546483a_8.conduct = .yes) ∧
    (review check_3cc0e546483a_8 e = .conflict ↔ eligible check_3cc0e546483a_8 e ∧
      e.confirms check_3cc0e546483a_8.conduct = .yes ∧ e.refutes check_3cc0e546483a_8.conduct = .yes) :=
  outcomes check_3cc0e546483a_8 e
example : tests check_3cc0e546483a_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第十八条（节选）　凡列入立法计划的项目，负责起草的机关应当成立有起草机关负责人、从事实际工作的人员和有关专家参加的起草小组。
应为事项正反记录核对
-/
def check_3cc0e546483a_18 : Rule :=
  ⟨"凡列入立法计划的项目，负责起草的机关", .duty, "成立有起草机关负责人、从事实际工作的人员和有关专家参加的起草小组"⟩
theorem rule_3cc0e546483a_18 (e : Evidence) :
    (review check_3cc0e546483a_18 e = present check_3cc0e546483a_18.mode ↔ eligible check_3cc0e546483a_18 e ∧
      e.confirms check_3cc0e546483a_18.conduct = .yes ∧ e.refutes check_3cc0e546483a_18.conduct = .no) ∧
    (review check_3cc0e546483a_18 e = absent check_3cc0e546483a_18.mode ↔ eligible check_3cc0e546483a_18 e ∧
      e.confirms check_3cc0e546483a_18.conduct = .no ∧ e.refutes check_3cc0e546483a_18.conduct = .yes) ∧
    (review check_3cc0e546483a_18 e = .conflict ↔ eligible check_3cc0e546483a_18 e ∧
      e.confirms check_3cc0e546483a_18.conduct = .yes ∧ e.refutes check_3cc0e546483a_18.conduct = .yes) :=
  outcomes check_3cc0e546483a_18 e
example : tests check_3cc0e546483a_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第四条（节选）　扬尘污染防治应当坚持政府主导、业主负责、部门监管、公众参与、防治结合、综合治理的原则。
应为事项正反记录核对
-/
def check_7cea6337b33b_4 : Rule :=
  ⟨"扬尘污染防治", .duty, "坚持政府主导、业主负责、部门监管、公众参与、防治结合、综合治理的原则"⟩
theorem rule_7cea6337b33b_4 (e : Evidence) :
    (review check_7cea6337b33b_4 e = present check_7cea6337b33b_4.mode ↔ eligible check_7cea6337b33b_4 e ∧
      e.confirms check_7cea6337b33b_4.conduct = .yes ∧ e.refutes check_7cea6337b33b_4.conduct = .no) ∧
    (review check_7cea6337b33b_4 e = absent check_7cea6337b33b_4.mode ↔ eligible check_7cea6337b33b_4 e ∧
      e.confirms check_7cea6337b33b_4.conduct = .no ∧ e.refutes check_7cea6337b33b_4.conduct = .yes) ∧
    (review check_7cea6337b33b_4 e = .conflict ↔ eligible check_7cea6337b33b_4 e ∧
      e.confirms check_7cea6337b33b_4.conduct = .yes ∧ e.refutes check_7cea6337b33b_4.conduct = .yes) :=
  outcomes check_7cea6337b33b_4 e
example : tests check_7cea6337b33b_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第十七条（节选）　排水设施的建设资金可以通过政府投资、市场融资、社会投资等方式筹措。
可选事项正反记录核对
-/
def check_3f62efd9da1e_17 : Rule :=
  ⟨"排水设施的建设资金", .choice, "通过政府投资、市场融资、社会投资等方式筹措"⟩
theorem rule_3f62efd9da1e_17 (e : Evidence) :
    (review check_3f62efd9da1e_17 e = present check_3f62efd9da1e_17.mode ↔ eligible check_3f62efd9da1e_17 e ∧
      e.confirms check_3f62efd9da1e_17.conduct = .yes ∧ e.refutes check_3f62efd9da1e_17.conduct = .no) ∧
    (review check_3f62efd9da1e_17 e = absent check_3f62efd9da1e_17.mode ↔ eligible check_3f62efd9da1e_17 e ∧
      e.confirms check_3f62efd9da1e_17.conduct = .no ∧ e.refutes check_3f62efd9da1e_17.conduct = .yes) ∧
    (review check_3f62efd9da1e_17 e = .conflict ↔ eligible check_3f62efd9da1e_17 e ∧
      e.confirms check_3f62efd9da1e_17.conduct = .yes ∧ e.refutes check_3f62efd9da1e_17.conduct = .yes) :=
  outcomes check_3f62efd9da1e_17 e
example : tests check_3f62efd9da1e_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第六条（节选）　盲人协会、聋人协会、肢残人协会、智力残疾人及亲友协会、精神残疾人及亲友协会等专门协会应当发挥组织和协调作用，代表、联系、团结、服务本类别残疾人，帮助本类别残疾人解决实际困难。
应为事项正反记录核对
-/
def check_2b8fd40a3316_6 : Rule :=
  ⟨"盲人协会、聋人协会、肢残人协会、智力残疾人及亲友协会、精神残疾人及亲友协会等专门协会", .duty, "发挥组织和协调作用，代表、联系、团结、服务本类别残疾人，帮助本类别残疾人解决实际困难"⟩
theorem rule_2b8fd40a3316_6 (e : Evidence) :
    (review check_2b8fd40a3316_6 e = present check_2b8fd40a3316_6.mode ↔ eligible check_2b8fd40a3316_6 e ∧
      e.confirms check_2b8fd40a3316_6.conduct = .yes ∧ e.refutes check_2b8fd40a3316_6.conduct = .no) ∧
    (review check_2b8fd40a3316_6 e = absent check_2b8fd40a3316_6.mode ↔ eligible check_2b8fd40a3316_6 e ∧
      e.confirms check_2b8fd40a3316_6.conduct = .no ∧ e.refutes check_2b8fd40a3316_6.conduct = .yes) ∧
    (review check_2b8fd40a3316_6 e = .conflict ↔ eligible check_2b8fd40a3316_6 e ∧
      e.confirms check_2b8fd40a3316_6.conduct = .yes ∧ e.refutes check_2b8fd40a3316_6.conduct = .yes) :=
  outcomes check_2b8fd40a3316_6 e
example : tests check_2b8fd40a3316_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第十五条（节选）　新安装的电梯，建设单位应当在电梯机房内安装空气调节器。
应为事项正反记录核对
-/
def check_47ce0af61449_15 : Rule :=
  ⟨"新安装的电梯，建设单位", .duty, "在电梯机房内安装空气调节器"⟩
theorem rule_47ce0af61449_15 (e : Evidence) :
    (review check_47ce0af61449_15 e = present check_47ce0af61449_15.mode ↔ eligible check_47ce0af61449_15 e ∧
      e.confirms check_47ce0af61449_15.conduct = .yes ∧ e.refutes check_47ce0af61449_15.conduct = .no) ∧
    (review check_47ce0af61449_15 e = absent check_47ce0af61449_15.mode ↔ eligible check_47ce0af61449_15 e ∧
      e.confirms check_47ce0af61449_15.conduct = .no ∧ e.refutes check_47ce0af61449_15.conduct = .yes) ∧
    (review check_47ce0af61449_15 e = .conflict ↔ eligible check_47ce0af61449_15 e ∧
      e.confirms check_47ce0af61449_15.conduct = .yes ∧ e.refutes check_47ce0af61449_15.conduct = .yes) :=
  outcomes check_47ce0af61449_15 e
example : tests check_47ce0af61449_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第十六条（节选）　新安装的乘客电梯，建设单位应当安装具有安全管理运行参数采集和网络远程传输等功能的智能化装置，按照规定开放统一接口。
应为事项正反记录核对
-/
def check_47ce0af61449_16 : Rule :=
  ⟨"新安装的乘客电梯，建设单位", .duty, "安装具有安全管理运行参数采集和网络远程传输等功能的智能化装置，按照规定开放统一接口"⟩
theorem rule_47ce0af61449_16 (e : Evidence) :
    (review check_47ce0af61449_16 e = present check_47ce0af61449_16.mode ↔ eligible check_47ce0af61449_16 e ∧
      e.confirms check_47ce0af61449_16.conduct = .yes ∧ e.refutes check_47ce0af61449_16.conduct = .no) ∧
    (review check_47ce0af61449_16 e = absent check_47ce0af61449_16.mode ↔ eligible check_47ce0af61449_16 e ∧
      e.confirms check_47ce0af61449_16.conduct = .no ∧ e.refutes check_47ce0af61449_16.conduct = .yes) ∧
    (review check_47ce0af61449_16 e = .conflict ↔ eligible check_47ce0af61449_16 e ∧
      e.confirms check_47ce0af61449_16.conduct = .yes ∧ e.refutes check_47ce0af61449_16.conduct = .yes) :=
  outcomes check_47ce0af61449_16 e
example : tests check_47ce0af61449_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第三十七条（节选）　在供水单位从事水质净化、水质检测、水泵运行、设施维修等工作的人员，应当经体检和专业培训，持证上岗。
应为事项正反记录核对
-/
def check_10e8fa9cbdc0_37 : Rule :=
  ⟨"在供水单位从事水质净化、水质检测、水泵运行、设施维修等工作的人员，", .duty, "经体检和专业培训，持证上岗"⟩
theorem rule_10e8fa9cbdc0_37 (e : Evidence) :
    (review check_10e8fa9cbdc0_37 e = present check_10e8fa9cbdc0_37.mode ↔ eligible check_10e8fa9cbdc0_37 e ∧
      e.confirms check_10e8fa9cbdc0_37.conduct = .yes ∧ e.refutes check_10e8fa9cbdc0_37.conduct = .no) ∧
    (review check_10e8fa9cbdc0_37 e = absent check_10e8fa9cbdc0_37.mode ↔ eligible check_10e8fa9cbdc0_37 e ∧
      e.confirms check_10e8fa9cbdc0_37.conduct = .no ∧ e.refutes check_10e8fa9cbdc0_37.conduct = .yes) ∧
    (review check_10e8fa9cbdc0_37 e = .conflict ↔ eligible check_10e8fa9cbdc0_37 e ∧
      e.confirms check_10e8fa9cbdc0_37.conduct = .yes ∧ e.refutes check_10e8fa9cbdc0_37.conduct = .yes) :=
  outcomes check_10e8fa9cbdc0_37 e
example : tests check_10e8fa9cbdc0_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
