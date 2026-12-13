import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第十五条（节选）　对市人大常委会重大事项决议、决定的执行情况或者审议意见研究处理的情况，市人大常委会应当组织或者委托相关专门委员会或工作机构进行跟踪检查。
应为事项正反记录核对
-/
def check_65b9e3a65d68_15 : Rule :=
  ⟨"对市人大常委会重大事项决议、决定的执行情况或者审议意见研究处理的情况，市人大常委会", .duty, "组织或者委托相关专门委员会或工作机构进行跟踪检查"⟩
theorem rule_65b9e3a65d68_15 (e : Evidence) :
    (review check_65b9e3a65d68_15 e = present check_65b9e3a65d68_15.mode ↔ eligible check_65b9e3a65d68_15 e ∧
      e.confirms check_65b9e3a65d68_15.conduct = .yes ∧ e.refutes check_65b9e3a65d68_15.conduct = .no) ∧
    (review check_65b9e3a65d68_15 e = absent check_65b9e3a65d68_15.mode ↔ eligible check_65b9e3a65d68_15 e ∧
      e.confirms check_65b9e3a65d68_15.conduct = .no ∧ e.refutes check_65b9e3a65d68_15.conduct = .yes) ∧
    (review check_65b9e3a65d68_15 e = .conflict ↔ eligible check_65b9e3a65d68_15 e ∧
      e.confirms check_65b9e3a65d68_15.conduct = .yes ∧ e.refutes check_65b9e3a65d68_15.conduct = .yes) :=
  outcomes check_65b9e3a65d68_15 e
example : tests check_65b9e3a65d68_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第四条（节选）　对依法不承担植树义务而自愿参加义务植树的，应当给予鼓励和支持。
应为事项正反记录核对
-/
def check_dee6175aa738_4 : Rule :=
  ⟨"对依法不承担植树义务而自愿参加义务植树的，", .duty, "给予鼓励和支持"⟩
theorem rule_dee6175aa738_4 (e : Evidence) :
    (review check_dee6175aa738_4 e = present check_dee6175aa738_4.mode ↔ eligible check_dee6175aa738_4 e ∧
      e.confirms check_dee6175aa738_4.conduct = .yes ∧ e.refutes check_dee6175aa738_4.conduct = .no) ∧
    (review check_dee6175aa738_4 e = absent check_dee6175aa738_4.mode ↔ eligible check_dee6175aa738_4 e ∧
      e.confirms check_dee6175aa738_4.conduct = .no ∧ e.refutes check_dee6175aa738_4.conduct = .yes) ∧
    (review check_dee6175aa738_4 e = .conflict ↔ eligible check_dee6175aa738_4 e ∧
      e.confirms check_dee6175aa738_4.conduct = .yes ∧ e.refutes check_dee6175aa738_4.conduct = .yes) :=
  outcomes check_dee6175aa738_4 e
example : tests check_dee6175aa738_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第十条（节选）　编制公园规划方案应当符合国家相关技术规范的要求，并综合考虑防灾避险、地下空间开发利用、传统文化特色、古树名木和文物古迹保护、生态环境、中水使用等多种功能的需要。
应为事项正反记录核对
-/
def check_136b1c01fea5_10 : Rule :=
  ⟨"编制公园规划方案", .duty, "符合国家相关技术规范的要求，并综合考虑防灾避险、地下空间开发利用、传统文化特色、古树名木和文物古迹保护、生态环境、中水使用等多种功能的需要"⟩
theorem rule_136b1c01fea5_10 (e : Evidence) :
    (review check_136b1c01fea5_10 e = present check_136b1c01fea5_10.mode ↔ eligible check_136b1c01fea5_10 e ∧
      e.confirms check_136b1c01fea5_10.conduct = .yes ∧ e.refutes check_136b1c01fea5_10.conduct = .no) ∧
    (review check_136b1c01fea5_10 e = absent check_136b1c01fea5_10.mode ↔ eligible check_136b1c01fea5_10 e ∧
      e.confirms check_136b1c01fea5_10.conduct = .no ∧ e.refutes check_136b1c01fea5_10.conduct = .yes) ∧
    (review check_136b1c01fea5_10 e = .conflict ↔ eligible check_136b1c01fea5_10 e ∧
      e.confirms check_136b1c01fea5_10.conduct = .yes ∧ e.refutes check_136b1c01fea5_10.conduct = .yes) :=
  outcomes check_136b1c01fea5_10 e
example : tests check_136b1c01fea5_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第十三条（节选）　经许可养犬的个人和单位应当交纳服务费。
应为事项正反记录核对
-/
def check_16373920787c_13 : Rule :=
  ⟨"经许可养犬的个人和单位", .duty, "交纳服务费"⟩
theorem rule_16373920787c_13 (e : Evidence) :
    (review check_16373920787c_13 e = present check_16373920787c_13.mode ↔ eligible check_16373920787c_13 e ∧
      e.confirms check_16373920787c_13.conduct = .yes ∧ e.refutes check_16373920787c_13.conduct = .no) ∧
    (review check_16373920787c_13 e = absent check_16373920787c_13.mode ↔ eligible check_16373920787c_13 e ∧
      e.confirms check_16373920787c_13.conduct = .no ∧ e.refutes check_16373920787c_13.conduct = .yes) ∧
    (review check_16373920787c_13 e = .conflict ↔ eligible check_16373920787c_13 e ∧
      e.confirms check_16373920787c_13.conduct = .yes ∧ e.refutes check_16373920787c_13.conduct = .yes) :=
  outcomes check_16373920787c_13 e
example : tests check_16373920787c_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第三十八条（节选）　建设单位或者个人应当在建设工程竣工验收后六个月内依法向城建档案资料管理部门报送齐全、准确的建设工程竣工档案。
应为事项正反记录核对
-/
def check_1b8f1ea5abd0_38 : Rule :=
  ⟨"建设单位或者个人", .duty, "在建设工程竣工验收后六个月内依法向城建档案资料管理部门报送齐全、准确的建设工程竣工档案"⟩
theorem rule_1b8f1ea5abd0_38 (e : Evidence) :
    (review check_1b8f1ea5abd0_38 e = present check_1b8f1ea5abd0_38.mode ↔ eligible check_1b8f1ea5abd0_38 e ∧
      e.confirms check_1b8f1ea5abd0_38.conduct = .yes ∧ e.refutes check_1b8f1ea5abd0_38.conduct = .no) ∧
    (review check_1b8f1ea5abd0_38 e = absent check_1b8f1ea5abd0_38.mode ↔ eligible check_1b8f1ea5abd0_38 e ∧
      e.confirms check_1b8f1ea5abd0_38.conduct = .no ∧ e.refutes check_1b8f1ea5abd0_38.conduct = .yes) ∧
    (review check_1b8f1ea5abd0_38 e = .conflict ↔ eligible check_1b8f1ea5abd0_38 e ∧
      e.confirms check_1b8f1ea5abd0_38.conduct = .yes ∧ e.refutes check_1b8f1ea5abd0_38.conduct = .yes) :=
  outcomes check_1b8f1ea5abd0_38 e
example : tests check_1b8f1ea5abd0_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第二十四条（节选）　凡需要使用城市供水的单位和个人，应当同城市供水企业签订供用水合同，明确双方的权利和义务。
应为事项正反记录核对
-/
def check_148f56f02fb0_24 : Rule :=
  ⟨"凡需要使用城市供水的单位和个人，", .duty, "同城市供水企业签订供用水合同，明确双方的权利和义务"⟩
theorem rule_148f56f02fb0_24 (e : Evidence) :
    (review check_148f56f02fb0_24 e = present check_148f56f02fb0_24.mode ↔ eligible check_148f56f02fb0_24 e ∧
      e.confirms check_148f56f02fb0_24.conduct = .yes ∧ e.refutes check_148f56f02fb0_24.conduct = .no) ∧
    (review check_148f56f02fb0_24 e = absent check_148f56f02fb0_24.mode ↔ eligible check_148f56f02fb0_24 e ∧
      e.confirms check_148f56f02fb0_24.conduct = .no ∧ e.refutes check_148f56f02fb0_24.conduct = .yes) ∧
    (review check_148f56f02fb0_24 e = .conflict ↔ eligible check_148f56f02fb0_24 e ∧
      e.confirms check_148f56f02fb0_24.conduct = .yes ∧ e.refutes check_148f56f02fb0_24.conduct = .yes) :=
  outcomes check_148f56f02fb0_24 e
example : tests check_148f56f02fb0_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第二十九条（节选）　新建、改建城市供水设施应当逐户安装注册水表，实行一户一个注册水表。
应为事项正反记录核对
-/
def check_148f56f02fb0_29 : Rule :=
  ⟨"新建、改建城市供水设施", .duty, "逐户安装注册水表，实行一户一个注册水表"⟩
theorem rule_148f56f02fb0_29 (e : Evidence) :
    (review check_148f56f02fb0_29 e = present check_148f56f02fb0_29.mode ↔ eligible check_148f56f02fb0_29 e ∧
      e.confirms check_148f56f02fb0_29.conduct = .yes ∧ e.refutes check_148f56f02fb0_29.conduct = .no) ∧
    (review check_148f56f02fb0_29 e = absent check_148f56f02fb0_29.mode ↔ eligible check_148f56f02fb0_29 e ∧
      e.confirms check_148f56f02fb0_29.conduct = .no ∧ e.refutes check_148f56f02fb0_29.conduct = .yes) ∧
    (review check_148f56f02fb0_29 e = .conflict ↔ eligible check_148f56f02fb0_29 e ∧
      e.confirms check_148f56f02fb0_29.conduct = .yes ∧ e.refutes check_148f56f02fb0_29.conduct = .yes) :=
  outcomes check_148f56f02fb0_29 e
example : tests check_148f56f02fb0_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第四十九条（节选）　新建再生水利用设施应当与主体工程同时设计、同时施工、同时验收交付使用。
应为事项正反记录核对
-/
def check_148f56f02fb0_49 : Rule :=
  ⟨"新建再生水利用设施", .duty, "与主体工程同时设计、同时施工、同时验收交付使用"⟩
theorem rule_148f56f02fb0_49 (e : Evidence) :
    (review check_148f56f02fb0_49 e = present check_148f56f02fb0_49.mode ↔ eligible check_148f56f02fb0_49 e ∧
      e.confirms check_148f56f02fb0_49.conduct = .yes ∧ e.refutes check_148f56f02fb0_49.conduct = .no) ∧
    (review check_148f56f02fb0_49 e = absent check_148f56f02fb0_49.mode ↔ eligible check_148f56f02fb0_49 e ∧
      e.confirms check_148f56f02fb0_49.conduct = .no ∧ e.refutes check_148f56f02fb0_49.conduct = .yes) ∧
    (review check_148f56f02fb0_49 e = .conflict ↔ eligible check_148f56f02fb0_49 e ∧
      e.confirms check_148f56f02fb0_49.conduct = .yes ∧ e.refutes check_148f56f02fb0_49.conduct = .yes) :=
  outcomes check_148f56f02fb0_49 e
example : tests check_148f56f02fb0_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第六条（节选）　城市新建、扩建、改建工程建设项目应当有一定比例的绿化用地，工程建设项目的绿地面积占建设用地面积的比例由市人民政府按照不低于国家、自治区规定的标准确定。
应为事项正反记录核对
-/
def check_9a474c6cf8a8_6 : Rule :=
  ⟨"城市新建、扩建、改建工程建设项目", .duty, "有一定比例的绿化用地，工程建设项目的绿地面积占建设用地面积的比例由市人民政府按照不低于国家、自治区规定的标准确定"⟩
theorem rule_9a474c6cf8a8_6 (e : Evidence) :
    (review check_9a474c6cf8a8_6 e = present check_9a474c6cf8a8_6.mode ↔ eligible check_9a474c6cf8a8_6 e ∧
      e.confirms check_9a474c6cf8a8_6.conduct = .yes ∧ e.refutes check_9a474c6cf8a8_6.conduct = .no) ∧
    (review check_9a474c6cf8a8_6 e = absent check_9a474c6cf8a8_6.mode ↔ eligible check_9a474c6cf8a8_6 e ∧
      e.confirms check_9a474c6cf8a8_6.conduct = .no ∧ e.refutes check_9a474c6cf8a8_6.conduct = .yes) ∧
    (review check_9a474c6cf8a8_6 e = .conflict ↔ eligible check_9a474c6cf8a8_6 e ∧
      e.confirms check_9a474c6cf8a8_6.conduct = .yes ∧ e.refutes check_9a474c6cf8a8_6.conduct = .yes) :=
  outcomes check_9a474c6cf8a8_6 e
example : tests check_9a474c6cf8a8_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第十条（节选）　经纪机构应当将房屋租赁信息定期上报房产管理部门。
应为事项正反记录核对
-/
def check_a5bef903a226_10 : Rule :=
  ⟨"经纪机构", .duty, "将房屋租赁信息定期上报房产管理部门"⟩
theorem rule_a5bef903a226_10 (e : Evidence) :
    (review check_a5bef903a226_10 e = present check_a5bef903a226_10.mode ↔ eligible check_a5bef903a226_10 e ∧
      e.confirms check_a5bef903a226_10.conduct = .yes ∧ e.refutes check_a5bef903a226_10.conduct = .no) ∧
    (review check_a5bef903a226_10 e = absent check_a5bef903a226_10.mode ↔ eligible check_a5bef903a226_10 e ∧
      e.confirms check_a5bef903a226_10.conduct = .no ∧ e.refutes check_a5bef903a226_10.conduct = .yes) ∧
    (review check_a5bef903a226_10 e = .conflict ↔ eligible check_a5bef903a226_10 e ∧
      e.confirms check_a5bef903a226_10.conduct = .yes ∧ e.refutes check_a5bef903a226_10.conduct = .yes) :=
  outcomes check_a5bef903a226_10 e
example : tests check_a5bef903a226_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第十七条（节选）　经纪机构不得居间代理本条例第十二条规定的房屋的租赁。
禁止事项正反记录核对
-/
def check_a5bef903a226_17 : Rule :=
  ⟨"经纪机构", .ban, "居间代理本条例第十二条规定的房屋的租赁"⟩
theorem rule_a5bef903a226_17 (e : Evidence) :
    (review check_a5bef903a226_17 e = present check_a5bef903a226_17.mode ↔ eligible check_a5bef903a226_17 e ∧
      e.confirms check_a5bef903a226_17.conduct = .yes ∧ e.refutes check_a5bef903a226_17.conduct = .no) ∧
    (review check_a5bef903a226_17 e = absent check_a5bef903a226_17.mode ↔ eligible check_a5bef903a226_17 e ∧
      e.confirms check_a5bef903a226_17.conduct = .no ∧ e.refutes check_a5bef903a226_17.conduct = .yes) ∧
    (review check_a5bef903a226_17 e = .conflict ↔ eligible check_a5bef903a226_17 e ∧
      e.confirms check_a5bef903a226_17.conduct = .yes ∧ e.refutes check_a5bef903a226_17.conduct = .yes) :=
  outcomes check_a5bef903a226_17 e
example : tests check_a5bef903a226_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第十二条（节选）　物业买受人在与建设单位签订物业买卖合同时，应当对遵守临时管理规约予以书面承诺。
应为事项正反记录核对
-/
def check_c722dd296872_12 : Rule :=
  ⟨"物业买受人在与建设单位签订物业买卖合同时，", .duty, "对遵守临时管理规约予以书面承诺"⟩
theorem rule_c722dd296872_12 (e : Evidence) :
    (review check_c722dd296872_12 e = present check_c722dd296872_12.mode ↔ eligible check_c722dd296872_12 e ∧
      e.confirms check_c722dd296872_12.conduct = .yes ∧ e.refutes check_c722dd296872_12.conduct = .no) ∧
    (review check_c722dd296872_12 e = absent check_c722dd296872_12.mode ↔ eligible check_c722dd296872_12 e ∧
      e.confirms check_c722dd296872_12.conduct = .no ∧ e.refutes check_c722dd296872_12.conduct = .yes) ∧
    (review check_c722dd296872_12 e = .conflict ↔ eligible check_c722dd296872_12 e ∧
      e.confirms check_c722dd296872_12.conduct = .yes ∧ e.refutes check_c722dd296872_12.conduct = .yes) :=
  outcomes check_c722dd296872_12 e
example : tests check_c722dd296872_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第四十八条（节选）　物业管理区域内供水、供电、供气、供热、通信、有线电视等单位应当向最终用户收取相关费用。
应为事项正反记录核对
-/
def check_c722dd296872_48 : Rule :=
  ⟨"物业管理区域内供水、供电、供气、供热、通信、有线电视等单位", .duty, "向最终用户收取相关费用"⟩
theorem rule_c722dd296872_48 (e : Evidence) :
    (review check_c722dd296872_48 e = present check_c722dd296872_48.mode ↔ eligible check_c722dd296872_48 e ∧
      e.confirms check_c722dd296872_48.conduct = .yes ∧ e.refutes check_c722dd296872_48.conduct = .no) ∧
    (review check_c722dd296872_48 e = absent check_c722dd296872_48.mode ↔ eligible check_c722dd296872_48 e ∧
      e.confirms check_c722dd296872_48.conduct = .no ∧ e.refutes check_c722dd296872_48.conduct = .yes) ∧
    (review check_c722dd296872_48 e = .conflict ↔ eligible check_c722dd296872_48 e ∧
      e.confirms check_c722dd296872_48.conduct = .yes ∧ e.refutes check_c722dd296872_48.conduct = .yes) :=
  outcomes check_c722dd296872_48 e
example : tests check_c722dd296872_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位应当把志愿服务纳入精神文明建设，鼓励、支持和尊重青年志愿服务活动，维护青年志愿者及其组织的合法权益。
应为事项正反记录核对
-/
def check_c05034812ede_8 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位", .duty, "把志愿服务纳入精神文明建设，鼓励、支持和尊重青年志愿服务活动，维护青年志愿者及其组织的合法权益"⟩
theorem rule_c05034812ede_8 (e : Evidence) :
    (review check_c05034812ede_8 e = present check_c05034812ede_8.mode ↔ eligible check_c05034812ede_8 e ∧
      e.confirms check_c05034812ede_8.conduct = .yes ∧ e.refutes check_c05034812ede_8.conduct = .no) ∧
    (review check_c05034812ede_8 e = absent check_c05034812ede_8.mode ↔ eligible check_c05034812ede_8 e ∧
      e.confirms check_c05034812ede_8.conduct = .no ∧ e.refutes check_c05034812ede_8.conduct = .yes) ∧
    (review check_c05034812ede_8 e = .conflict ↔ eligible check_c05034812ede_8 e ∧
      e.confirms check_c05034812ede_8.conduct = .yes ∧ e.refutes check_c05034812ede_8.conduct = .yes) :=
  outcomes check_c05034812ede_8 e
example : tests check_c05034812ede_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第十三条（节选）　青年志愿者组织在组织志愿服务活动时，应当进行安全教育，提供必要的安全保障，根据青年志愿者从事志愿服务活动的需要，为参加志愿服务的青年志愿者提供必要的经费和相应的人身保险等。
应为事项正反记录核对
-/
def check_c05034812ede_13 : Rule :=
  ⟨"青年志愿者组织在组织志愿服务活动时，", .duty, "进行安全教育，提供必要的安全保障，根据青年志愿者从事志愿服务活动的需要，为参加志愿服务的青年志愿者提供必要的经费和相应的人身保险等"⟩
theorem rule_c05034812ede_13 (e : Evidence) :
    (review check_c05034812ede_13 e = present check_c05034812ede_13.mode ↔ eligible check_c05034812ede_13 e ∧
      e.confirms check_c05034812ede_13.conduct = .yes ∧ e.refutes check_c05034812ede_13.conduct = .no) ∧
    (review check_c05034812ede_13 e = absent check_c05034812ede_13.mode ↔ eligible check_c05034812ede_13 e ∧
      e.confirms check_c05034812ede_13.conduct = .no ∧ e.refutes check_c05034812ede_13.conduct = .yes) ∧
    (review check_c05034812ede_13 e = .conflict ↔ eligible check_c05034812ede_13 e ∧
      e.confirms check_c05034812ede_13.conduct = .yes ∧ e.refutes check_c05034812ede_13.conduct = .yes) :=
  outcomes check_c05034812ede_13 e
example : tests check_c05034812ede_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第二十三条（节选）　从事餐厨垃圾经营性收集、运输、处置服务的企业应当每月向市餐厨垃圾主管部门书面报送所收集、运输、处置餐厨垃圾的来源、种类、数量以及加工产品的种类、数量、流向等情况。
应为事项正反记录核对
-/
def check_9ae426393193_23 : Rule :=
  ⟨"从事餐厨垃圾经营性收集、运输、处置服务的企业", .duty, "每月向市餐厨垃圾主管部门书面报送所收集、运输、处置餐厨垃圾的来源、种类、数量以及加工产品的种类、数量、流向等情况"⟩
theorem rule_9ae426393193_23 (e : Evidence) :
    (review check_9ae426393193_23 e = present check_9ae426393193_23.mode ↔ eligible check_9ae426393193_23 e ∧
      e.confirms check_9ae426393193_23.conduct = .yes ∧ e.refutes check_9ae426393193_23.conduct = .no) ∧
    (review check_9ae426393193_23 e = absent check_9ae426393193_23.mode ↔ eligible check_9ae426393193_23 e ∧
      e.confirms check_9ae426393193_23.conduct = .no ∧ e.refutes check_9ae426393193_23.conduct = .yes) ∧
    (review check_9ae426393193_23 e = .conflict ↔ eligible check_9ae426393193_23 e ∧
      e.confirms check_9ae426393193_23.conduct = .yes ∧ e.refutes check_9ae426393193_23.conduct = .yes) :=
  outcomes check_9ae426393193_23 e
example : tests check_9ae426393193_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
