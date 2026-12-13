import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第七十二条（节选）　主席团成员和代表团团长或者团长委托的副团长在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_98c09cfc92aa_72 : Rule :=
  ⟨"主席团成员和代表团团长或者团长委托的副团长在主席团每次会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_98c09cfc92aa_72 (e : Evidence) :
    (review check_98c09cfc92aa_72 e = .missing ∨ review check_98c09cfc92aa_72 e = .prohibited) ↔
    conflict check_98c09cfc92aa_72 e := conflict_iff check_98c09cfc92aa_72 e
example : tests check_98c09cfc92aa_72 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第二十七条（节选）　经营者改正其价格违法行为，经审查属实的，政府价格主管部门应当予以停止公告。
条件与规范方向核对
-/
def check_8eee5ecba6a4_27 : Rule :=
  ⟨"经营者改正其价格违法行为，经审查属实", .condition, "政府价格主管部门", .duty, "予以停止公告"⟩
theorem rule_8eee5ecba6a4_27 (e : Evidence) :
    (review check_8eee5ecba6a4_27 e = .missing ∨ review check_8eee5ecba6a4_27 e = .prohibited) ↔
    conflict check_8eee5ecba6a4_27 e := conflict_iff check_8eee5ecba6a4_27 e
example : tests check_8eee5ecba6a4_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第二十三条（节选）　工资集体协商期间因不可抗力导致协商无法继续进行的，协商可以中止，待不可抗力情形消除后继续协商,中止期间不计入工资集体协商期限。
条件与规范方向核对
-/
def check_4b1ba96c0783_23 : Rule :=
  ⟨"工资集体协商期间因不可抗力导致协商无法继续进行", .condition, "协商", .option, "中止，待不可抗力情形消除后继续协商,中止期间不计入工资集体协商期限"⟩
theorem rule_4b1ba96c0783_23 (e : Evidence) :
    (review check_4b1ba96c0783_23 e = .missing ∨ review check_4b1ba96c0783_23 e = .prohibited) ↔
    conflict check_4b1ba96c0783_23 e := conflict_iff check_4b1ba96c0783_23 e
example : tests check_4b1ba96c0783_23 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第二十一条（节选）　未按照土地使用权出让合同或者划拨决定书确定的期限、条件将土地交付给市场主体，致使项目不具备动工开发条件的，应当依法承担相应法律责任。
条件与规范方向核对
-/
def check_dfdc5c01499e_21 : Rule :=
  ⟨"未按照土地使用权出让合同或者划拨决定书确定的期限、条件将土地交付给市场主体，致使项目不具备动工开发条件", .condition, "", .duty, "依法承担相应法律责任"⟩
theorem rule_dfdc5c01499e_21 (e : Evidence) :
    (review check_dfdc5c01499e_21 e = .missing ∨ review check_dfdc5c01499e_21 e = .prohibited) ↔
    conflict check_dfdc5c01499e_21 e := conflict_iff check_dfdc5c01499e_21 e
example : tests check_dfdc5c01499e_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第十三条（节选）　属于有偿服务的，收费应当合理。
条件与规范方向核对
-/
def check_ab3ae86e2ad9_13 : Rule :=
  ⟨"属于有偿服务", .condition, "收费", .duty, "合理"⟩
theorem rule_ab3ae86e2ad9_13 (e : Evidence) :
    (review check_ab3ae86e2ad9_13 e = .missing ∨ review check_ab3ae86e2ad9_13 e = .prohibited) ↔
    conflict check_ab3ae86e2ad9_13 e := conflict_iff check_ab3ae86e2ad9_13 e
example : tests check_ab3ae86e2ad9_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第二十二条（节选）　供电企业违反本条例第十二条第一款和第三款，在中止供电前未通知用户或者未按程序中止供电，或者未在规定时间以内向用户恢复供电，给用户造成经济损失的，应当依法承担赔偿责任。
条件与规范方向核对
-/
def check_2774958a63df_22 : Rule :=
  ⟨"供电企业违反本条例第十二条第一款和第三款，在中止供电前未通知用户或者未按程序中止供电，或者未在规定时间以内向用户恢复供电，给用户造成经济损失", .condition, "", .duty, "依法承担赔偿责任"⟩
theorem rule_2774958a63df_22 (e : Evidence) :
    (review check_2774958a63df_22 e = .missing ∨ review check_2774958a63df_22 e = .prohibited) ↔
    conflict check_2774958a63df_22 e := conflict_iff check_2774958a63df_22 e
example : tests check_2774958a63df_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第二十一条（节选）　司法鉴定机构其他人员有干预司法鉴定活动情形，造成严重后果的，司法鉴定人或者司法鉴定机构可以直接向司法行政部门报告。
条件与规范方向核对
-/
def check_7c4598d5db53_21 : Rule :=
  ⟨"司法鉴定机构其他人员有干预司法鉴定活动情形，造成严重后果", .condition, "司法鉴定人或者司法鉴定机构", .option, "直接向司法行政部门报告"⟩
theorem rule_7c4598d5db53_21 (e : Evidence) :
    (review check_7c4598d5db53_21 e = .missing ∨ review check_7c4598d5db53_21 e = .prohibited) ↔
    conflict check_7c4598d5db53_21 e := conflict_iff check_7c4598d5db53_21 e
example : tests check_7c4598d5db53_21 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第五十一条（节选）　农村村民经批准易地使用宅基地新建住宅的，原宅基地应当退还村民委员会或者农村集体经济组织；
条件与规范方向核对
-/
def check_8fb18be3bb51_51 : Rule :=
  ⟨"农村村民经批准易地使用宅基地新建住宅", .condition, "原宅基地", .duty, "退还村民委员会或者农村集体经济组织"⟩
theorem rule_8fb18be3bb51_51 (e : Evidence) :
    (review check_8fb18be3bb51_51 e = .missing ∨ review check_8fb18be3bb51_51 e = .prohibited) ↔
    conflict check_8fb18be3bb51_51 e := conflict_iff check_8fb18be3bb51_51 e
example : tests check_8fb18be3bb51_51 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第二十七条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
事项发生阶段核对
-/
def check_4b702b7d787b_27 : Rule :=
  ⟨"如遇票数相等不能确定当选人", .during, "", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_4b702b7d787b_27 (e : Evidence) :
    (review check_4b702b7d787b_27 e = .missing ∨ review check_4b702b7d787b_27 e = .prohibited) ↔
    conflict check_4b702b7d787b_27 e := conflict_iff check_4b702b7d787b_27 e
example : tests check_4b702b7d787b_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第十九条（节选）　入湖河流发生或者可能发生水污染事故时，责任者必须迅速采取防治措施并立即报告当地生态环境主管部门。
事项发生阶段核对
-/
def check_af61c35e1ea6_19 : Rule :=
  ⟨"入湖河流发生或者可能发生水污染事故", .during, "责任者", .duty, "迅速采取防治措施并立即报告当地生态环境主管部门"⟩
theorem rule_af61c35e1ea6_19 (e : Evidence) :
    (review check_af61c35e1ea6_19 e = .missing ∨ review check_af61c35e1ea6_19 e = .prohibited) ↔
    conflict check_af61c35e1ea6_19 e := conflict_iff check_af61c35e1ea6_19 e
example : tests check_af61c35e1ea6_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第十条（节选）　申请举行集会、游行、示威要求解决具体问题的，主管机关可以通知有关机关或者单位同集会、游行、示威负责人协商解决问题，并可将申请举行的时间推迟5日。
条件与规范方向核对
-/
def check_e270f298d61e_10 : Rule :=
  ⟨"申请举行集会、游行、示威要求解决具体问题", .condition, "主管机关", .option, "通知有关机关或者单位同集会、游行、示威负责人协商解决问题，并可将申请举行的时间推迟5日"⟩
theorem rule_e270f298d61e_10 (e : Evidence) :
    (review check_e270f298d61e_10 e = .missing ∨ review check_e270f298d61e_10 e = .prohibited) ↔
    conflict check_e270f298d61e_10 e := conflict_iff check_e270f298d61e_10 e
example : tests check_e270f298d61e_10 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第二十三条（节选）　特许经营协议期限届满时，特许经营权授权主体应当按照本条例第十五条、第十六条的规定重新选择特许经营者。
事项发生阶段核对
-/
def check_68dfe638cb55_23 : Rule :=
  ⟨"特许经营协议期限届满", .during, "特许经营权授权主体", .duty, "按照本条例第十五条、第十六条的规定重新选择特许经营者"⟩
theorem rule_68dfe638cb55_23 (e : Evidence) :
    (review check_68dfe638cb55_23 e = .missing ∨ review check_68dfe638cb55_23 e = .prohibited) ↔
    conflict check_68dfe638cb55_23 e := conflict_iff check_68dfe638cb55_23 e
example : tests check_68dfe638cb55_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第三十条（节选）　特许经营者因经营管理不善，财务状况严重恶化，危及市政公用事业运行的，特许经营权授权主体可以依法采取临时接管等措施督促其履行义务。
条件与规范方向核对
-/
def check_68dfe638cb55_30 : Rule :=
  ⟨"特许经营者因经营管理不善，财务状况严重恶化，危及市政公用事业运行", .condition, "特许经营权授权主体", .option, "依法采取临时接管等措施督促其履行义务"⟩
theorem rule_68dfe638cb55_30 (e : Evidence) :
    (review check_68dfe638cb55_30 e = .missing ∨ review check_68dfe638cb55_30 e = .prohibited) ↔
    conflict check_68dfe638cb55_30 e := conflict_iff check_68dfe638cb55_30 e
example : tests check_68dfe638cb55_30 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第四十二条（节选）　工程建设中需要采用的新技术、新工艺、新材料、新设备，不符合现行工程建设强制性标准的，采用单位应当组织专题技术论证，依法报该标准的行政主管部门审定后方可采用。
条件与规范方向核对
-/
def check_314e16b7b217_42 : Rule :=
  ⟨"工程建设中需要采用的新技术、新工艺、新材料、新设备，不符合现行工程建设强制性标准", .condition, "采用单位", .duty, "组织专题技术论证，依法报该标准的行政主管部门审定后方可采用"⟩
theorem rule_314e16b7b217_42 (e : Evidence) :
    (review check_314e16b7b217_42 e = .missing ∨ review check_314e16b7b217_42 e = .prohibited) ↔
    conflict check_314e16b7b217_42 e := conflict_iff check_314e16b7b217_42 e
example : tests check_314e16b7b217_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第二十六条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
事项发生阶段核对
-/
def check_62ffca8ef43f_26 : Rule :=
  ⟨"如遇票数相等不能确定当选人", .during, "", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_62ffca8ef43f_26 (e : Evidence) :
    (review check_62ffca8ef43f_26 e = .missing ∨ review check_62ffca8ef43f_26 e = .prohibited) ↔
    conflict check_62ffca8ef43f_26 e := conflict_iff check_62ffca8ef43f_26 e
example : tests check_62ffca8ef43f_26 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第十八条（节选）　具有特殊保护价值，但面积较小、不具备建立湿地自然保护区或者湿地公园条件的，可以由所在地县级人民政府建立湿地保护小区，并报市州人民政府林业行政主管部门备案。
条件与规范方向核对
-/
def check_e9596a42e5c3_18 : Rule :=
  ⟨"具有特殊保护价值，但面积较小、不具备建立湿地自然保护区或者湿地公园条件", .condition, "", .option, "由所在地县级人民政府建立湿地保护小区，并报市州人民政府林业行政主管部门备案"⟩
theorem rule_e9596a42e5c3_18 (e : Evidence) :
    (review check_e9596a42e5c3_18 e = .missing ∨ review check_e9596a42e5c3_18 e = .prohibited) ↔
    conflict check_e9596a42e5c3_18 e := conflict_iff check_e9596a42e5c3_18 e
example : tests check_e9596a42e5c3_18 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第五十三条（节选）　查验不合格的，建设单位应当在物业所在地县级人民政府住房和城乡建设主管部门，以及街道办事处或者乡镇人民政府的监督下进行整改，直至查验合格。
条件与规范方向核对
-/
def check_6294190bf7d2_53 : Rule :=
  ⟨"查验不合格", .condition, "建设单位", .duty, "在物业所在地县级人民政府住房和城乡建设主管部门，以及街道办事处或者乡镇人民政府的监督下进行整改，直至查验合格"⟩
theorem rule_6294190bf7d2_53 (e : Evidence) :
    (review check_6294190bf7d2_53 e = .missing ∨ review check_6294190bf7d2_53 e = .prohibited) ↔
    conflict check_6294190bf7d2_53 e := conflict_iff check_6294190bf7d2_53 e
example : tests check_6294190bf7d2_53 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第十八条（节选）　下一级人民政府需要动用上一级人民政府储备粮的，应当向上一级人民政府申请，经批准后实施。
条件与规范方向核对
-/
def check_4955515a8833_18 : Rule :=
  ⟨"下一级人民政府需要动用上一级人民政府储备粮", .condition, "", .duty, "向上一级人民政府申请，经批准后实施"⟩
theorem rule_4955515a8833_18 (e : Evidence) :
    (review check_4955515a8833_18 e = .missing ∨ review check_4955515a8833_18 e = .prohibited) ↔
    conflict check_4955515a8833_18 e := conflict_iff check_4955515a8833_18 e
example : tests check_4955515a8833_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《贵州省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a53a2ec840502
原文节选
第九条（节选）　单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。
事项发生阶段核对
-/
def check_35c3f41f8056_9 : Rule :=
  ⟨"单独宣誓", .during, "宣誓人", .duty, "左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词"⟩
theorem rule_35c3f41f8056_9 (e : Evidence) :
    (review check_35c3f41f8056_9 e = .missing ∨ review check_35c3f41f8056_9 e = .prohibited) ↔
    conflict check_35c3f41f8056_9 e := conflict_iff check_35c3f41f8056_9 e
example : tests check_35c3f41f8056_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第十四条（节选）　有负担能力的子女要求老年人抚养、照料孙子女、外孙子女的，老年人可以拒绝。
条件与规范方向核对
-/
def check_cf0eaed83d48_14 : Rule :=
  ⟨"有负担能力的子女要求老年人抚养、照料孙子女、外孙子女", .condition, "老年人", .option, "拒绝"⟩
theorem rule_cf0eaed83d48_14 (e : Evidence) :
    (review check_cf0eaed83d48_14 e = .missing ∨ review check_cf0eaed83d48_14 e = .prohibited) ↔
    conflict check_cf0eaed83d48_14 e := conflict_iff check_cf0eaed83d48_14 e
example : tests check_cf0eaed83d48_14 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第四十五条（节选）　已建成的高等级公路，未建有道路交通安全管理场所、设施的，应当完善。
条件与规范方向核对
-/
def check_38af5d638033_45 : Rule :=
  ⟨"已建成的高等级公路，未建有道路交通安全管理场所、设施", .condition, "", .duty, "完善"⟩
theorem rule_38af5d638033_45 (e : Evidence) :
    (review check_38af5d638033_45 e = .missing ∨ review check_38af5d638033_45 e = .prohibited) ↔
    conflict check_38af5d638033_45 e := conflict_iff check_38af5d638033_45 e
example : tests check_38af5d638033_45 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第二十条（节选）　入驻已经完成区域环境影响评价工作的高新技术产业开发区和高新技术产业基地的高新技术产业发展项目和高新技术企业，符合总体规划要求的，其环境影响评价工作应当简化。
条件与规范方向核对
-/
def check_bb0aaecca007_20 : Rule :=
  ⟨"入驻已经完成区域环境影响评价工作的高新技术产业开发区和高新技术产业基地的高新技术产业发展项目和高新技术企业，符合总体规划要求", .condition, "其环境影响评价工作", .duty, "简化"⟩
theorem rule_bb0aaecca007_20 (e : Evidence) :
    (review check_bb0aaecca007_20 e = .missing ∨ review check_bb0aaecca007_20 e = .prohibited) ↔
    conflict check_bb0aaecca007_20 e := conflict_iff check_bb0aaecca007_20 e
example : tests check_bb0aaecca007_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第三十三条（节选）　在高速公路桥梁跨越的河道上下游各五百米范围内依法进行疏浚作业的，应当符合高速公路桥梁安全要求，经高速公路管理机构确认安全方可作业。
条件与规范方向核对
-/
def check_286b61528f3a_33 : Rule :=
  ⟨"在高速公路桥梁跨越的河道上下游各五百米范围内依法进行疏浚作业", .condition, "", .duty, "符合高速公路桥梁安全要求，经高速公路管理机构确认安全方可作业"⟩
theorem rule_286b61528f3a_33 (e : Evidence) :
    (review check_286b61528f3a_33 e = .missing ∨ review check_286b61528f3a_33 e = .prohibited) ↔
    conflict check_286b61528f3a_33 e := conflict_iff check_286b61528f3a_33 e
example : tests check_286b61528f3a_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第五十二条（节选）　造成高速公路及其附属设施损坏，拒不接受高速公路管理机构现场调查的，高速公路管理机构可以扣押车辆、工具。
条件与规范方向核对
-/
def check_286b61528f3a_52 : Rule :=
  ⟨"造成高速公路及其附属设施损坏，拒不接受高速公路管理机构现场调查", .condition, "高速公路管理机构", .option, "扣押车辆、工具"⟩
theorem rule_286b61528f3a_52 (e : Evidence) :
    (review check_286b61528f3a_52 e = .missing ∨ review check_286b61528f3a_52 e = .prohibited) ↔
    conflict check_286b61528f3a_52 e := conflict_iff check_286b61528f3a_52 e
example : tests check_286b61528f3a_52 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
