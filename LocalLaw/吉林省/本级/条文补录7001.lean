import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第八条（节选）　大会闭会期间提出辞职的，由省人民代表大会常务委员会决定是否接受辞职，决定接受辞职的，应当报省人民代表大会下次会议备案。
条件与规范方向核对
-/
def check_3f7a809d3a08_8 : Rule :=
  ⟨"大会闭会期间提出辞职的，由省人民代表大会常务委员会决定是否接受辞职，决定接受辞职", .condition, "", .duty, "报省人民代表大会下次会议备案"⟩
theorem rule_3f7a809d3a08_8 (e : Evidence) :
    (review check_3f7a809d3a08_8 e = .missing ∨ review check_3f7a809d3a08_8 e = .prohibited) ↔
    conflict check_3f7a809d3a08_8 e := conflict_iff check_3f7a809d3a08_8 e
example : tests check_3f7a809d3a08_8 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第三十九条（节选）　省人民代表大会换届后，省长应当在两个月之内提请省人大常委会任命新一届省人民政府秘书长、厅长、委员会主任等政府组成人员。
事项发生阶段核对
-/
def check_9dd387639822_39 : Rule :=
  ⟨"省人民代表大会换届", .after, "省长", .duty, "在两个月之内提请省人大常委会任命新一届省人民政府秘书长、厅长、委员会主任等政府组成人员"⟩
theorem rule_9dd387639822_39 (e : Evidence) :
    (review check_9dd387639822_39 e = .missing ∨ review check_9dd387639822_39 e = .prohibited) ↔
    conflict check_9dd387639822_39 e := conflict_iff check_9dd387639822_39 e
example : tests check_9dd387639822_39 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第六十六条（节选）　代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十五分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_d63fdf5fb53d_66 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十五分钟，第二次不超过五分钟"⟩
theorem rule_d63fdf5fb53d_66 (e : Evidence) :
    (review check_d63fdf5fb53d_66 e = .missing ∨ review check_d63fdf5fb53d_66 e = .prohibited) ↔
    conflict check_d63fdf5fb53d_66 e := conflict_iff check_d63fdf5fb53d_66 e
example : tests check_d63fdf5fb53d_66 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第六十七条（节选）　省人民代表大会主席团成员和代表团推选的代表在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_d63fdf5fb53d_67 : Rule :=
  ⟨"省人民代表大会主席团成员和代表团推选的代表在主席团每次会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_d63fdf5fb53d_67 (e : Evidence) :
    (review check_d63fdf5fb53d_67 e = .missing ∨ review check_d63fdf5fb53d_67 e = .prohibited) ↔
    conflict check_d63fdf5fb53d_67 e := conflict_iff check_d63fdf5fb53d_67 e
example : tests check_d63fdf5fb53d_67 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第四十二条（节选）　有过错的部门赔偿的经济损失系由个人过错造成的，责任者应当赔偿部分或者全部经济损失。
条件与规范方向核对
-/
def check_4d9ebb1a4ac5_42 : Rule :=
  ⟨"有过错的部门赔偿的经济损失系由个人过错造成", .condition, "责任者", .duty, "赔偿部分或者全部经济损失"⟩
theorem rule_4d9ebb1a4ac5_42 (e : Evidence) :
    (review check_4d9ebb1a4ac5_42 e = .missing ∨ review check_4d9ebb1a4ac5_42 e = .prohibited) ↔
    conflict check_4d9ebb1a4ac5_42 e := conflict_iff check_4d9ebb1a4ac5_42 e
example : tests check_4d9ebb1a4ac5_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第三十六条（节选）　非法查封、扣押、冻结、没收集体资产，造成损失的，应当赔偿损失。
条件与规范方向核对
-/
def check_4837add5bd72_36 : Rule :=
  ⟨"非法查封、扣押、冻结、没收集体资产，造成损失", .condition, "", .duty, "赔偿损失"⟩
theorem rule_4837add5bd72_36 (e : Evidence) :
    (review check_4837add5bd72_36 e = .missing ∨ review check_4837add5bd72_36 e = .prohibited) ↔
    conflict check_4837add5bd72_36 e := conflict_iff check_4837add5bd72_36 e
example : tests check_4837add5bd72_36 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第四十九条（节选）　用人单位招用与其他用人单位尚未解除或者终止劳动合同的劳动者，给其他用人单位造成损失的，应当承担连带赔偿责任。
条件与规范方向核对
-/
def check_3d8c3a79e706_49 : Rule :=
  ⟨"用人单位招用与其他用人单位尚未解除或者终止劳动合同的劳动者，给其他用人单位造成损失", .condition, "", .duty, "承担连带赔偿责任"⟩
theorem rule_3d8c3a79e706_49 (e : Evidence) :
    (review check_3d8c3a79e706_49 e = .missing ∨ review check_3d8c3a79e706_49 e = .prohibited) ↔
    conflict check_3d8c3a79e706_49 e := conflict_iff check_3d8c3a79e706_49 e
example : tests check_3d8c3a79e706_49 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第五十三条（节选）　本条例施行前已建立劳动关系，尚未订立书面劳动合同的，应当自本条例施行之日起一个月内订立。
条件与规范方向核对
-/
def check_3d8c3a79e706_53 : Rule :=
  ⟨"本条例施行前已建立劳动关系，尚未订立书面劳动合同", .condition, "", .duty, "自本条例施行之日起一个月内订立"⟩
theorem rule_3d8c3a79e706_53 (e : Evidence) :
    (review check_3d8c3a79e706_53 e = .missing ∨ review check_3d8c3a79e706_53 e = .prohibited) ↔
    conflict check_3d8c3a79e706_53 e := conflict_iff check_3d8c3a79e706_53 e
example : tests check_3d8c3a79e706_53 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文节选
第十一条（节选）　人大常委会审议重大事项议案或者报告时，提案人或者有关机关、机构负责人应当到会作出说明，回答询问、听取意见。
事项发生阶段核对
-/
def check_f34db8474072_11 : Rule :=
  ⟨"人大常委会审议重大事项议案或者报告", .during, "提案人或者有关机关、机构负责人", .duty, "到会作出说明，回答询问、听取意见"⟩
theorem rule_f34db8474072_11 (e : Evidence) :
    (review check_f34db8474072_11 e = .missing ∨ review check_f34db8474072_11 e = .prohibited) ↔
    conflict check_f34db8474072_11 e := conflict_iff check_f34db8474072_11 e
example : tests check_f34db8474072_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第五十九条（节选）　违反土地管理法律、法规规定，自然资源主管部门依法以土地复垦费倍数处以罚款的，土地复垦费的数额应当综合考虑损毁前的土地类型、实际损毁面积、损毁程度、复垦标准、复垦用途和完成复垦任务所需的工程量等因素确定。
条件与规范方向核对
-/
def check_818527fe48c0_59 : Rule :=
  ⟨"违反土地管理法律、法规规定，自然资源主管部门依法以土地复垦费倍数处以罚款", .condition, "土地复垦费的数额", .duty, "综合考虑损毁前的土地类型、实际损毁面积、损毁程度、复垦标准、复垦用途和完成复垦任务所需的工程量等因素确定"⟩
theorem rule_818527fe48c0_59 (e : Evidence) :
    (review check_818527fe48c0_59 e = .missing ∨ review check_818527fe48c0_59 e = .prohibited) ↔
    conflict check_818527fe48c0_59 e := conflict_iff check_818527fe48c0_59 e
example : tests check_818527fe48c0_59 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第九条（节选）　每一轮地方志书编修工作完成后，负责地方志工作的机构应当按照省地方志编纂总体方案启动新一轮地方志书的编修工作。
事项发生阶段核对
-/
def check_c89f8631037f_9 : Rule :=
  ⟨"每一轮地方志书编修工作完成", .after, "负责地方志工作的机构", .duty, "按照省地方志编纂总体方案启动新一轮地方志书的编修工作"⟩
theorem rule_c89f8631037f_9 (e : Evidence) :
    (review check_c89f8631037f_9 e = .missing ∨ review check_c89f8631037f_9 e = .prohibited) ↔
    conflict check_c89f8631037f_9 e := conflict_iff check_c89f8631037f_9 e
example : tests check_c89f8631037f_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第二十八条（节选）　地质灾害治理工程未经验收或者验收不合格的，相关工程不得投入生产或者使用。
条件与规范方向核对
-/
def check_2d8205710ad5_28 : Rule :=
  ⟨"地质灾害治理工程未经验收或者验收不合格", .condition, "相关工程", .ban, "投入生产或者使用"⟩
theorem rule_2d8205710ad5_28 (e : Evidence) :
    (review check_2d8205710ad5_28 e = .missing ∨ review check_2d8205710ad5_28 e = .prohibited) ↔
    conflict check_2d8205710ad5_28 e := conflict_iff check_2d8205710ad5_28 e
example : tests check_2d8205710ad5_28 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第五十三条（节选）　在乡、村庄规划区内集体土地上进行乡镇企业、乡村公共设施、公益事业建设的，建设单位或者个人应当向镇、乡人民政府提出申请，经镇、乡人民政府审查同意后报市、县人民政府城乡规划主管部门核发乡村建设规划许可证。
条件与规范方向核对
-/
def check_65f2c8c814b3_53 : Rule :=
  ⟨"在乡、村庄规划区内集体土地上进行乡镇企业、乡村公共设施、公益事业建设", .condition, "建设单位或者个人", .duty, "向镇、乡人民政府提出申请，经镇、乡人民政府审查同意后报市、县人民政府城乡规划主管部门核发乡村建设规划许可证"⟩
theorem rule_65f2c8c814b3_53 (e : Evidence) :
    (review check_65f2c8c814b3_53 e = .missing ∨ review check_65f2c8c814b3_53 e = .prohibited) ↔
    conflict check_65f2c8c814b3_53 e := conflict_iff check_65f2c8c814b3_53 e
example : tests check_65f2c8c814b3_53 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第七十二条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_65f2c8c814b3_72 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_65f2c8c814b3_72 (e : Evidence) :
    (review check_65f2c8c814b3_72 e = .missing ∨ review check_65f2c8c814b3_72 e = .prohibited) ↔
    conflict check_65f2c8c814b3_72 e := conflict_iff check_65f2c8c814b3_72 e
example : tests check_65f2c8c814b3_72 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第三十六条（节选）　利用公共场地举办大型活动的，组织者应当与环境卫生作业单位协商保洁事项，及时清理场地。
条件与规范方向核对
-/
def check_fc175734a1ee_36 : Rule :=
  ⟨"利用公共场地举办大型活动", .condition, "组织者", .duty, "与环境卫生作业单位协商保洁事项，及时清理场地"⟩
theorem rule_fc175734a1ee_36 (e : Evidence) :
    (review check_fc175734a1ee_36 e = .missing ∨ review check_fc175734a1ee_36 e = .prohibited) ↔
    conflict check_fc175734a1ee_36 e := conflict_iff check_fc175734a1ee_36 e
example : tests check_fc175734a1ee_36 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第三十条（节选）　违反本条例第十二条规定，非法侵占归侨、侨眷在国内私有房屋的，有关主管部门应当责令其退还；
条件与规范方向核对
-/
def check_76896c41a232_30 : Rule :=
  ⟨"违反本条例第十二条规定，非法侵占归侨、侨眷在国内私有房屋", .condition, "有关主管部门", .duty, "责令其退还"⟩
theorem rule_76896c41a232_30 (e : Evidence) :
    (review check_76896c41a232_30 e = .missing ∨ review check_76896c41a232_30 e = .prohibited) ↔
    conflict check_76896c41a232_30 e := conflict_iff check_76896c41a232_30 e
example : tests check_76896c41a232_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第三十五条（节选）　自留山划定后，其使用者必须在当地政府规定的期限内完成植树造林任务。
事项发生阶段核对
-/
def check_686679d1da66_35 : Rule :=
  ⟨"自留山划定", .after, "其使用者", .duty, "在当地政府规定的期限内完成植树造林任务"⟩
theorem rule_686679d1da66_35 (e : Evidence) :
    (review check_686679d1da66_35 e = .missing ∨ review check_686679d1da66_35 e = .prohibited) ↔
    conflict check_686679d1da66_35 e := conflict_iff check_686679d1da66_35 e
example : tests check_686679d1da66_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第四十五条（节选）　对未持有木材运输证件运输木材的，木材检查站有权制止。
条件与规范方向核对
-/
def check_686679d1da66_45 : Rule :=
  ⟨"对未持有木材运输证件运输木材", .condition, "木材检查站", .right, "制止"⟩
theorem rule_686679d1da66_45 (e : Evidence) :
    (review check_686679d1da66_45 e = .missing ∨ review check_686679d1da66_45 e = .prohibited) ↔
    conflict check_686679d1da66_45 e := conflict_iff check_686679d1da66_45 e
example : tests check_686679d1da66_45 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第十七条（节选）　对进入施工现场的建筑节能材料、产品、设备进行查验，不符合施工图设计文件要求的，不得使用。
条件与规范方向核对
-/
def check_c31abd5f85ef_17 : Rule :=
  ⟨"对进入施工现场的建筑节能材料、产品、设备进行查验，不符合施工图设计文件要求", .condition, "", .ban, "使用"⟩
theorem rule_c31abd5f85ef_17 (e : Evidence) :
    (review check_c31abd5f85ef_17 e = .missing ∨ review check_c31abd5f85ef_17 e = .prohibited) ↔
    conflict check_c31abd5f85ef_17 e := conflict_iff check_c31abd5f85ef_17 e
example : tests check_c31abd5f85ef_17 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第十二条（节选）　沿河城市在编制城市建设总体规划时，其城市河道治理保护专业规划应当由县级以上人民政府水行政主管部门依据流域、防洪和河道治理保护规划组织编制，并报上级人民政府水行政主管部门审查同意后方可纳入城市建设总体规划。
事项发生阶段核对
-/
def check_01dab53e3469_12 : Rule :=
  ⟨"沿河城市在编制城市建设总体规划", .during, "其城市河道治理保护专业规划", .duty, "由县级以上人民政府水行政主管部门依据流域、防洪和河道治理保护规划组织编制，并报上级人民政府水行政主管部门审查同意后方可纳入城市建设总体规划"⟩
theorem rule_01dab53e3469_12 (e : Evidence) :
    (review check_01dab53e3469_12 e = .missing ∨ review check_01dab53e3469_12 e = .prohibited) ↔
    conflict check_01dab53e3469_12 e := conflict_iff check_01dab53e3469_12 e
example : tests check_01dab53e3469_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第十二条（节选）　消费者在购买、使用商品或者接受服务时，人格尊严、民族风俗习惯应当受到尊重。
事项发生阶段核对
-/
def check_e9cd50e8c94a_12 : Rule :=
  ⟨"消费者在购买、使用商品或者接受服务", .during, "人格尊严、民族风俗习惯", .duty, "受到尊重"⟩
theorem rule_e9cd50e8c94a_12 (e : Evidence) :
    (review check_e9cd50e8c94a_12 e = .missing ∨ review check_e9cd50e8c94a_12 e = .prohibited) ↔
    conflict check_e9cd50e8c94a_12 e := conflict_iff check_e9cd50e8c94a_12 e
example : tests check_e9cd50e8c94a_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第四十九条（节选）　违反本条例第二十九条规定，在鱼、虾、蟹、贝的产卵场、索饵场、越冬场、洄游通道以及养殖水体等渔业水域直接引用水，未设置网、栅等保护设施，给他人造成损失的，引水单位应当依法予以赔偿。
条件与规范方向核对
-/
def check_cd30c5ab4628_49 : Rule :=
  ⟨"违反本条例第二十九条规定，在鱼、虾、蟹、贝的产卵场、索饵场、越冬场、洄游通道以及养殖水体等渔业水域直接引用水，未设置网、栅等保护设施，给他人造成损失", .condition, "引水单位", .duty, "依法予以赔偿"⟩
theorem rule_cd30c5ab4628_49 (e : Evidence) :
    (review check_cd30c5ab4628_49 e = .missing ∨ review check_cd30c5ab4628_49 e = .prohibited) ↔
    conflict check_cd30c5ab4628_49 e := conflict_iff check_cd30c5ab4628_49 e
example : tests check_cd30c5ab4628_49 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第三十五条（节选）　业主拒绝支付物业费，或者不交存专项维修资金，以及实施其他损害业主共同权益行为的，业主大会可以在业主大会议事规则和管理规约中对其共同管理权的行使作出限制性规定。
条件与规范方向核对
-/
def check_98bb4f2a7df6_35 : Rule :=
  ⟨"业主拒绝支付物业费，或者不交存专项维修资金，以及实施其他损害业主共同权益行为", .condition, "业主大会", .option, "在业主大会议事规则和管理规约中对其共同管理权的行使作出限制性规定"⟩
theorem rule_98bb4f2a7df6_35 (e : Evidence) :
    (review check_98bb4f2a7df6_35 e = .missing ∨ review check_98bb4f2a7df6_35 e = .prohibited) ↔
    conflict check_98bb4f2a7df6_35 e := conflict_iff check_98bb4f2a7df6_35 e
example : tests check_98bb4f2a7df6_35 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第三十二条（节选）　捐赠人匿名或者放弃接受捐赠票据的，红十字会应当做好相关记录以备查验。
条件与规范方向核对
-/
def check_bdbe34b4f9a2_32 : Rule :=
  ⟨"捐赠人匿名或者放弃接受捐赠票据", .condition, "红十字会", .duty, "做好相关记录以备查验"⟩
theorem rule_bdbe34b4f9a2_32 (e : Evidence) :
    (review check_bdbe34b4f9a2_32 e = .missing ∨ review check_bdbe34b4f9a2_32 e = .prohibited) ↔
    conflict check_bdbe34b4f9a2_32 e := conflict_iff check_bdbe34b4f9a2_32 e
example : tests check_bdbe34b4f9a2_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第三十五条（节选）　受益人未按照协议使用资助的款物或者有其他严重违反协议情形的，红十字会有权要求其改正；
条件与规范方向核对
-/
def check_bdbe34b4f9a2_35 : Rule :=
  ⟨"受益人未按照协议使用资助的款物或者有其他严重违反协议情形", .condition, "红十字会", .right, "要求其改正"⟩
theorem rule_bdbe34b4f9a2_35 (e : Evidence) :
    (review check_bdbe34b4f9a2_35 e = .missing ∨ review check_bdbe34b4f9a2_35 e = .prohibited) ↔
    conflict check_bdbe34b4f9a2_35 e := conflict_iff check_bdbe34b4f9a2_35 e
example : tests check_bdbe34b4f9a2_35 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第十六条（节选）　有独立生活能力的成年子女或者其他亲属要求老年人给予经济资助的，老年人有权拒绝。
条件与规范方向核对
-/
def check_d20e77ef9e0b_16 : Rule :=
  ⟨"有独立生活能力的成年子女或者其他亲属要求老年人给予经济资助", .condition, "老年人", .right, "拒绝"⟩
theorem rule_d20e77ef9e0b_16 (e : Evidence) :
    (review check_d20e77ef9e0b_16 e = .missing ∨ review check_d20e77ef9e0b_16 e = .prohibited) ↔
    conflict check_d20e77ef9e0b_16 e := conflict_iff check_d20e77ef9e0b_16 e
example : tests check_d20e77ef9e0b_16 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第五十条（节选）　违反本条例第三十二条第二项至四项规定，导致艾滋病传播流行，给他人人身、财产造成损害的，应当依法承担民事责任。
条件与规范方向核对
-/
def check_5bf8b144e547_50 : Rule :=
  ⟨"违反本条例第三十二条第二项至四项规定，导致艾滋病传播流行，给他人人身、财产造成损害", .condition, "", .duty, "依法承担民事责任"⟩
theorem rule_5bf8b144e547_50 (e : Evidence) :
    (review check_5bf8b144e547_50 e = .missing ∨ review check_5bf8b144e547_50 e = .prohibited) ↔
    conflict check_5bf8b144e547_50 e := conflict_iff check_5bf8b144e547_50 e
example : tests check_5bf8b144e547_50 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第十一条（节选）　环境影响报告书（表）经批准后，项目规模、工艺或者地址等发生重大变化的，应当重新编制辐射项目环境影响报告书（表），报有审批权的环境保护行政主管部门审批。
条件与规范方向核对
-/
def check_480a04fad682_11 : Rule :=
  ⟨"环境影响报告书（表）经批准后，项目规模、工艺或者地址等发生重大变化", .condition, "", .duty, "重新编制辐射项目环境影响报告书（表），报有审批权的环境保护行政主管部门审批"⟩
theorem rule_480a04fad682_11 (e : Evidence) :
    (review check_480a04fad682_11 e = .missing ∨ review check_480a04fad682_11 e = .prohibited) ↔
    conflict check_480a04fad682_11 e := conflict_iff check_480a04fad682_11 e
example : tests check_480a04fad682_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第二十八条（节选）　客运站经营者设立分站的，应当按照国家规定的客运站开业条件和申请程序向分站所在地交通运输主管部门提出申请，取得经营许可后方可经营。
条件与规范方向核对
-/
def check_116a26f32e0c_28 : Rule :=
  ⟨"客运站经营者设立分站", .condition, "", .duty, "按照国家规定的客运站开业条件和申请程序向分站所在地交通运输主管部门提出申请，取得经营许可后方可经营"⟩
theorem rule_116a26f32e0c_28 (e : Evidence) :
    (review check_116a26f32e0c_28 e = .missing ∨ review check_116a26f32e0c_28 e = .prohibited) ↔
    conflict check_116a26f32e0c_28 e := conflict_iff check_116a26f32e0c_28 e
example : tests check_116a26f32e0c_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第十二条（节选）　未完成更新、造林任务或改变林地用途的，发包单位有权收回。
条件与规范方向核对
-/
def check_97747815740f_12 : Rule :=
  ⟨"未完成更新、造林任务或改变林地用途", .condition, "发包单位", .right, "收回"⟩
theorem rule_97747815740f_12 (e : Evidence) :
    (review check_97747815740f_12 e = .missing ∨ review check_97747815740f_12 e = .prohibited) ↔
    conflict check_97747815740f_12 e := conflict_iff check_97747815740f_12 e
example : tests check_97747815740f_12 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第二十六条（节选）　对森林、林木和林地权属不清或有争议的，一律不得流转。
条件与规范方向核对
-/
def check_97747815740f_26 : Rule :=
  ⟨"对森林、林木和林地权属不清或有争议", .condition, "一律", .ban, "流转"⟩
theorem rule_97747815740f_26 (e : Evidence) :
    (review check_97747815740f_26 e = .missing ∨ review check_97747815740f_26 e = .prohibited) ↔
    conflict check_97747815740f_26 e := conflict_iff check_97747815740f_26 e
example : tests check_97747815740f_26 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第二十条（节选）　经各级人民代表大会批准的预算，执行中由于上级人民政府增加专项转移支付而引起的预算收支变化，不属于法定预算调整情形的，各级人民政府应当向本级人民代表大会或者常务委员会报告。
条件与规范方向核对
-/
def check_18f635aab24a_20 : Rule :=
  ⟨"经各级人民代表大会批准的预算，执行中由于上级人民政府增加专项转移支付而引起的预算收支变化，不属于法定预算调整情形", .condition, "各级人民政府", .duty, "向本级人民代表大会或者常务委员会报告"⟩
theorem rule_18f635aab24a_20 (e : Evidence) :
    (review check_18f635aab24a_20 e = .missing ∨ review check_18f635aab24a_20 e = .prohibited) ↔
    conflict check_18f635aab24a_20 e := conflict_iff check_18f635aab24a_20 e
example : tests check_18f635aab24a_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第四十二条（节选）　违反本条例第十六条第二款规定，载货车辆拒绝接受检测强行通过的，省人民政府交通运输主管部门可以扣留车辆。
条件与规范方向核对
-/
def check_b7611b55c640_42 : Rule :=
  ⟨"违反本条例第十六条第二款规定，载货车辆拒绝接受检测强行通过", .condition, "省人民政府交通运输主管部门", .option, "扣留车辆"⟩
theorem rule_b7611b55c640_42 (e : Evidence) :
    (review check_b7611b55c640_42 e = .missing ∨ review check_b7611b55c640_42 e = .prohibited) ↔
    conflict check_b7611b55c640_42 e := conflict_iff check_b7611b55c640_42 e
example : tests check_b7611b55c640_42 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
