import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第五十六条（节选）　省人民政府在南沙对符合国土空间规划的海域实行用海管理制度创新，海域使用权人围填海造地竣工验收后，可以凭海域使用权不动产权证书等材料向不动产登记机构申请办理国有建设用地使用权不动产登记。
事项发生阶段核对
-/
def check_c761efce7b55_56 : Rule :=
  ⟨"省人民政府在南沙对符合国土空间规划的海域实行用海管理制度创新，海域使用权人围填海造地竣工验收", .after, "", .option, "凭海域使用权不动产权证书等材料向不动产登记机构申请办理国有建设用地使用权不动产登记"⟩
theorem rule_c761efce7b55_56 (e : Evidence) :
    (review check_c761efce7b55_56 e = .missing ∨ review check_c761efce7b55_56 e = .prohibited) ↔
    conflict check_c761efce7b55_56 e := conflict_iff check_c761efce7b55_56 e
example : tests check_c761efce7b55_56 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第三十四条（节选）　常务委员会会议审议议案和有关报告时，有关机关负责人或者负责人员应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_b244498400a5_34 : Rule :=
  ⟨"常务委员会会议审议议案和有关报告", .during, "有关机关负责人或者负责人员", .duty, "到会听取意见，回答询问"⟩
theorem rule_b244498400a5_34 (e : Evidence) :
    (review check_b244498400a5_34 e = .missing ∨ review check_b244498400a5_34 e = .prohibited) ↔
    conflict check_b244498400a5_34 e := conflict_iff check_b244498400a5_34 e
example : tests check_b244498400a5_34 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第十二条（节选）　轨道交通车站与周边建（构）筑物存在连通需求的，轨道交通建设应当在保障运营安全的基础上预留必要的连通条件。
条件与规范方向核对
-/
def check_aa3c24ee55fb_12 : Rule :=
  ⟨"轨道交通车站与周边建（构）筑物存在连通需求", .condition, "轨道交通建设", .duty, "在保障运营安全的基础上预留必要的连通条件"⟩
theorem rule_aa3c24ee55fb_12 (e : Evidence) :
    (review check_aa3c24ee55fb_12 e = .missing ∨ review check_aa3c24ee55fb_12 e = .prohibited) ↔
    conflict check_aa3c24ee55fb_12 e := conflict_iff check_aa3c24ee55fb_12 e
example : tests check_aa3c24ee55fb_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第二十七条（节选）　改变用途和报废的，依法办理变更或者报废手续，手续办妥前，任何单位和个人不得占用。
事项发生阶段核对
-/
def check_98c9515980b5_27 : Rule :=
  ⟨"改变用途和报废的，依法办理变更或者报废手续，手续办妥", .before, "任何单位和个人", .ban, "占用"⟩
theorem rule_98c9515980b5_27 (e : Evidence) :
    (review check_98c9515980b5_27 e = .missing ∨ review check_98c9515980b5_27 e = .prohibited) ↔
    conflict check_98c9515980b5_27 e := conflict_iff check_98c9515980b5_27 e
example : tests check_98c9515980b5_27 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .prohibited, .wrongPhase, .wrongPhase] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第三十八条（节选）　因同一事由引发十人以上集体投诉的，投诉人可以推选出五名以下代表进行投诉，并向人力资源社会保障行政部门提交投诉人签名或者盖章的推选书。
条件与规范方向核对
-/
def check_65bb8addd3c0_38 : Rule :=
  ⟨"因同一事由引发十人以上集体投诉", .condition, "投诉人", .option, "推选出五名以下代表进行投诉，并向人力资源社会保障行政部门提交投诉人签名或者盖章的推选书"⟩
theorem rule_65bb8addd3c0_38 (e : Evidence) :
    (review check_65bb8addd3c0_38 e = .missing ∨ review check_65bb8addd3c0_38 e = .prohibited) ↔
    conflict check_65bb8addd3c0_38 e := conflict_iff check_65bb8addd3c0_38 e
example : tests check_65bb8addd3c0_38 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第十四条（节选）　本级人民代表大会换届后，省长、市长、县长、区长应当在两个月内提请新一届人民代表大会常务委员会任命人民政府组成人员。
事项发生阶段核对
-/
def check_a81b6e60a31f_14 : Rule :=
  ⟨"本级人民代表大会换届", .after, "省长、市长、县长、区长", .duty, "在两个月内提请新一届人民代表大会常务委员会任命人民政府组成人员"⟩
theorem rule_a81b6e60a31f_14 (e : Evidence) :
    (review check_a81b6e60a31f_14 e = .missing ∨ review check_a81b6e60a31f_14 e = .prohibited) ↔
    conflict check_a81b6e60a31f_14 e := conflict_iff check_a81b6e60a31f_14 e
example : tests check_a81b6e60a31f_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第二十八条（节选）　经沟通，制定机关不同意修改、废止或者没有书面提出明确处理计划和时限的，有关的专门委员会、常务委员会工作机构应当依法向制定机关提出书面审查意见。
条件与规范方向核对
-/
def check_b392c501fc4c_28 : Rule :=
  ⟨"经沟通，制定机关不同意修改、废止或者没有书面提出明确处理计划和时限", .condition, "有关的专门委员会、常务委员会工作机构", .duty, "依法向制定机关提出书面审查意见"⟩
theorem rule_b392c501fc4c_28 (e : Evidence) :
    (review check_b392c501fc4c_28 e = .missing ∨ review check_b392c501fc4c_28 e = .prohibited) ↔
    conflict check_b392c501fc4c_28 e := conflict_iff check_b392c501fc4c_28 e
example : tests check_b392c501fc4c_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第四十一条（节选）　银行违反本条例第三十三条第二款支付商品房预售款和房地产交易登记机构违反本条例第三十条第一款规定同意使用商品房预售款的，上一级主管部门应当责令其改正和追回流失款项；
条件与规范方向核对
-/
def check_104061040fa4_41 : Rule :=
  ⟨"银行违反本条例第三十三条第二款支付商品房预售款和房地产交易登记机构违反本条例第三十条第一款规定同意使用商品房预售款", .condition, "上一级主管部门", .duty, "责令其改正和追回流失款项"⟩
theorem rule_104061040fa4_41 (e : Evidence) :
    (review check_104061040fa4_41 e = .missing ∨ review check_104061040fa4_41 e = .prohibited) ↔
    conflict check_104061040fa4_41 e := conflict_iff check_104061040fa4_41 e
example : tests check_104061040fa4_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第九条（节选）　勘察、设计、监理等与工程有关的服务，需要提前进行招标的，其招标事项可以在项目报审批、核准前单独申请审批、核准。
条件与规范方向核对
-/
def check_5a53884468f0_9 : Rule :=
  ⟨"勘察、设计、监理等与工程有关的服务，需要提前进行招标", .condition, "其招标事项", .option, "在项目报审批、核准前单独申请审批、核准"⟩
theorem rule_5a53884468f0_9 (e : Evidence) :
    (review check_5a53884468f0_9 e = .missing ∨ review check_5a53884468f0_9 e = .prohibited) ↔
    conflict check_5a53884468f0_9 e := conflict_iff check_5a53884468f0_9 e
example : tests check_5a53884468f0_9 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第十五条（节选）　矿山企业实行承包经营的，双方签订的承包合同必须按国家有关安全生产的规定订明责任条款；
条件与规范方向核对
-/
def check_0450a1482a92_15 : Rule :=
  ⟨"矿山企业实行承包经营", .condition, "双方签订的承包合同", .duty, "按国家有关安全生产的规定订明责任条款"⟩
theorem rule_0450a1482a92_15 (e : Evidence) :
    (review check_0450a1482a92_15 e = .missing ∨ review check_0450a1482a92_15 e = .prohibited) ↔
    conflict check_0450a1482a92_15 e := conflict_iff check_0450a1482a92_15 e
example : tests check_0450a1482a92_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广东省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a7e7c5b209bb
原文节选
第九条（节选）　单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。
事项发生阶段核对
-/
def check_d806900a1916_9 : Rule :=
  ⟨"单独宣誓", .during, "宣誓人", .duty, "左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词"⟩
theorem rule_d806900a1916_9 (e : Evidence) :
    (review check_d806900a1916_9 e = .missing ∨ review check_d806900a1916_9 e = .prohibited) ↔
    conflict check_d806900a1916_9 e := conflict_iff check_d806900a1916_9 e
example : tests check_d806900a1916_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第二十九条（节选）　一级至四级伤残职工户籍从单位所在地迁回原籍的，其伤残津贴可以由社会保险经办机构按照标准每半年发放一次。
条件与规范方向核对
-/
def check_bc79c915c2e6_29 : Rule :=
  ⟨"一级至四级伤残职工户籍从单位所在地迁回原籍", .condition, "其伤残津贴", .option, "由社会保险经办机构按照标准每半年发放一次"⟩
theorem rule_bc79c915c2e6_29 (e : Evidence) :
    (review check_bc79c915c2e6_29 e = .missing ∨ review check_bc79c915c2e6_29 e = .prohibited) ↔
    conflict check_bc79c915c2e6_29 e := conflict_iff check_bc79c915c2e6_29 e
example : tests check_bc79c915c2e6_29 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第三十七条（节选）　建设单位（业主）未按照合同约定拨付或者结清工程款，致使施工单位拖欠劳动者工资的，人力资源社会保障部门可以责令建设单位（业主）先行垫付劳动者工资，先行垫付的工资数额以未结清的工程款为限。
条件与规范方向核对
-/
def check_f9550d03b971_37 : Rule :=
  ⟨"建设单位（业主）未按照合同约定拨付或者结清工程款，致使施工单位拖欠劳动者工资", .condition, "人力资源社会保障部门", .option, "责令建设单位（业主）先行垫付劳动者工资，先行垫付的工资数额以未结清的工程款为限"⟩
theorem rule_f9550d03b971_37 (e : Evidence) :
    (review check_f9550d03b971_37 e = .missing ∨ review check_f9550d03b971_37 e = .prohibited) ↔
    conflict check_f9550d03b971_37 e := conflict_iff check_f9550d03b971_37 e
example : tests check_f9550d03b971_37 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第十条（节选）　华侨农场的归侨（含子女）职工，在农村的配偶要求到农场落户团聚的，应当批准。
条件与规范方向核对
-/
def check_a17c065ff8c9_10 : Rule :=
  ⟨"华侨农场的归侨（含子女）职工，在农村的配偶要求到农场落户团聚", .condition, "", .duty, "批准"⟩
theorem rule_a17c065ff8c9_10 (e : Evidence) :
    (review check_a17c065ff8c9_10 e = .missing ∨ review check_a17c065ff8c9_10 e = .prohibited) ↔
    conflict check_a17c065ff8c9_10 e := conflict_iff check_a17c065ff8c9_10 e
example : tests check_a17c065ff8c9_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第四十二条（节选）　罢免未获通过的，一年内不得以同一事实和理由再次提出罢免要求或者罢免建议。
条件与规范方向核对
-/
def check_d7af62f10d57_42 : Rule :=
  ⟨"罢免未获通过", .condition, "一年内", .ban, "以同一事实和理由再次提出罢免要求或者罢免建议"⟩
theorem rule_d7af62f10d57_42 (e : Evidence) :
    (review check_d7af62f10d57_42 e = .missing ∨ review check_d7af62f10d57_42 e = .prohibited) ↔
    conflict check_d7af62f10d57_42 e := conflict_iff check_d7af62f10d57_42 e
example : tests check_d7af62f10d57_42 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第二十八条（节选）　销售者无法提供水产品产地证明、购货凭证或者合格证明文件的，集中交易市场开办者应当进行抽样检验或者快速检测；
条件与规范方向核对
-/
def check_60ca16bfb4cf_28 : Rule :=
  ⟨"销售者无法提供水产品产地证明、购货凭证或者合格证明文件", .condition, "集中交易市场开办者", .duty, "进行抽样检验或者快速检测"⟩
theorem rule_60ca16bfb4cf_28 (e : Evidence) :
    (review check_60ca16bfb4cf_28 e = .missing ∨ review check_60ca16bfb4cf_28 e = .prohibited) ↔
    conflict check_60ca16bfb4cf_28 e := conflict_iff check_60ca16bfb4cf_28 e
example : tests check_60ca16bfb4cf_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第十七条（节选）　经批准开发利用河口滩涂的项目，自批准之日起两年内未能开工建设，又未经原批准机关同意延期的，应当重新办理审批手续后方可开工。
条件与规范方向核对
-/
def check_1097b28602ee_17 : Rule :=
  ⟨"经批准开发利用河口滩涂的项目，自批准之日起两年内未能开工建设，又未经原批准机关同意延期", .condition, "", .duty, "重新办理审批手续后方可开工"⟩
theorem rule_1097b28602ee_17 (e : Evidence) :
    (review check_1097b28602ee_17 e = .missing ∨ review check_1097b28602ee_17 e = .prohibited) ↔
    conflict check_1097b28602ee_17 e := conflict_iff check_1097b28602ee_17 e
example : tests check_1097b28602ee_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第四十六条（节选）　受援人凭法律援助机构提供的有效文件申请办理公证、司法鉴定的，公证机构、司法鉴定机构受理后应当减收或者免收公证费用、司法鉴定费用。
条件与规范方向核对
-/
def check_722b769ff7dd_46 : Rule :=
  ⟨"受援人凭法律援助机构提供的有效文件申请办理公证、司法鉴定", .condition, "公证机构、司法鉴定机构受理后", .duty, "减收或者免收公证费用、司法鉴定费用"⟩
theorem rule_722b769ff7dd_46 (e : Evidence) :
    (review check_722b769ff7dd_46 e = .missing ∨ review check_722b769ff7dd_46 e = .prohibited) ↔
    conflict check_722b769ff7dd_46 e := conflict_iff check_722b769ff7dd_46 e
example : tests check_722b769ff7dd_46 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第八条（节选）　本条例实施前已经建立两个以上相对独立的平面坐标系统的，应当由所在地地级以上市人民政府测绘行政主管部门会同有关部门确定选用一个相对独立的平面坐标系统，报省人民政府测绘行政主管部门批准。
条件与规范方向核对
-/
def check_ba3a17fc959b_8 : Rule :=
  ⟨"本条例实施前已经建立两个以上相对独立的平面坐标系统", .condition, "", .duty, "由所在地地级以上市人民政府测绘行政主管部门会同有关部门确定选用一个相对独立的平面坐标系统，报省人民政府测绘行政主管部门批准"⟩
theorem rule_ba3a17fc959b_8 (e : Evidence) :
    (review check_ba3a17fc959b_8 e = .missing ∨ review check_ba3a17fc959b_8 e = .prohibited) ↔
    conflict check_ba3a17fc959b_8 e := conflict_iff check_ba3a17fc959b_8 e
example : tests check_ba3a17fc959b_8 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第四十八条（节选）　上级人民政府设立现场指挥部的，下级人民政府设立的现场指挥部应当并入上级现场指挥部。
条件与规范方向核对
-/
def check_200647ffa78f_48 : Rule :=
  ⟨"上级人民政府设立现场指挥部", .condition, "下级人民政府设立的现场指挥部", .duty, "并入上级现场指挥部"⟩
theorem rule_200647ffa78f_48 (e : Evidence) :
    (review check_200647ffa78f_48 e = .missing ∨ review check_200647ffa78f_48 e = .prohibited) ↔
    conflict check_200647ffa78f_48 e := conflict_iff check_200647ffa78f_48 e
example : tests check_200647ffa78f_48 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第二十八条（节选）　捐赠人匿名或者放弃接受捐赠票据的，红十字会应当做好相关记录。
条件与规范方向核对
-/
def check_fc2036c8f60a_28 : Rule :=
  ⟨"捐赠人匿名或者放弃接受捐赠票据", .condition, "红十字会", .duty, "做好相关记录"⟩
theorem rule_fc2036c8f60a_28 (e : Evidence) :
    (review check_fc2036c8f60a_28 e = .missing ∨ review check_fc2036c8f60a_28 e = .prohibited) ↔
    conflict check_fc2036c8f60a_28 e := conflict_iff check_fc2036c8f60a_28 e
example : tests check_fc2036c8f60a_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第二十二条（节选）　职工退休的，其股份可以转为优先股或者由企业购回。
条件与规范方向核对
-/
def check_6cddcc966663_22 : Rule :=
  ⟨"职工退休", .condition, "其股份", .option, "转为优先股或者由企业购回"⟩
theorem rule_6cddcc966663_22 (e : Evidence) :
    (review check_6cddcc966663_22 e = .missing ∨ review check_6cddcc966663_22 e = .prohibited) ↔
    conflict check_6cddcc966663_22 e := conflict_iff check_6cddcc966663_22 e
example : tests check_6cddcc966663_22 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第四十条（节选）　当事人对登记管理机关作出的不准予筹备、不准予登记，或者对撤销登记的决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件与规范方向核对
-/
def check_1ed78d4841c5_40 : Rule :=
  ⟨"当事人对登记管理机关作出的不准予筹备、不准予登记，或者对撤销登记的决定不服", .condition, "", .option, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_1ed78d4841c5_40 (e : Evidence) :
    (review check_1ed78d4841c5_40 e = .missing ∨ review check_1ed78d4841c5_40 e = .prohibited) ↔
    conflict check_1ed78d4841c5_40 e := conflict_iff check_1ed78d4841c5_40 e
example : tests check_1ed78d4841c5_40 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第十九条（节选）　实施行政执法时不出示证件的，行政相对人有权拒绝。
条件与规范方向核对
-/
def check_c63a87e21e80_19 : Rule :=
  ⟨"实施行政执法时不出示证件", .condition, "行政相对人", .right, "拒绝"⟩
theorem rule_c63a87e21e80_19 (e : Evidence) :
    (review check_c63a87e21e80_19 e = .missing ∨ review check_c63a87e21e80_19 e = .prohibited) ↔
    conflict check_c63a87e21e80_19 e := conflict_iff check_c63a87e21e80_19 e
example : tests check_c63a87e21e80_19 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
