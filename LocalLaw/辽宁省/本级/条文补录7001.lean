import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第十六条（节选）　新的一届省人民政府领导人员依法选举产生后，省长应当在两个月内提请常务委员会任命省人民政府秘书长、厅长、委员会（办公室）主任等政府组成人员。
事项发生阶段核对
-/
def check_8b1f4985a375_16 : Rule :=
  ⟨"新的一届省人民政府领导人员依法选举产生", .after, "省长", .duty, "在两个月内提请常务委员会任命省人民政府秘书长、厅长、委员会（办公室）主任等政府组成人员"⟩
theorem rule_8b1f4985a375_16 (e : Evidence) :
    (review check_8b1f4985a375_16 e = .missing ∨ review check_8b1f4985a375_16 e = .prohibited) ↔
    conflict check_8b1f4985a375_16 e := conflict_iff check_8b1f4985a375_16 e
example : tests check_8b1f4985a375_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第六十二条（节选）　代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_43e1d2b81e64_62 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十分钟，第二次不超过五分钟"⟩
theorem rule_43e1d2b81e64_62 (e : Evidence) :
    (review check_43e1d2b81e64_62 e = .missing ∨ review check_43e1d2b81e64_62 e = .prohibited) ↔
    conflict check_43e1d2b81e64_62 e := conflict_iff check_43e1d2b81e64_62 e
example : tests check_43e1d2b81e64_62 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第六十三条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_43e1d2b81e64_63 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_43e1d2b81e64_63 (e : Evidence) :
    (review check_43e1d2b81e64_63 e = .missing ∨ review check_43e1d2b81e64_63 e = .prohibited) ↔
    conflict check_43e1d2b81e64_63 e := conflict_iff check_43e1d2b81e64_63 e
example : tests check_43e1d2b81e64_63 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第十二条（节选）　承包人在承包期内死亡的，其法定继承人可以继续承包，履行原合同约定的权利和义务；
条件与规范方向核对
-/
def check_77494c24e603_12 : Rule :=
  ⟨"承包人在承包期内死亡", .condition, "其法定继承人", .option, "继续承包，履行原合同约定的权利和义务"⟩
theorem rule_77494c24e603_12 (e : Evidence) :
    (review check_77494c24e603_12 e = .missing ∨ review check_77494c24e603_12 e = .prohibited) ↔
    conflict check_77494c24e603_12 e := conflict_iff check_77494c24e603_12 e
example : tests check_77494c24e603_12 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《辽宁省国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f9f6ea7ab1
原文节选
第十一条（节选）　单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。
事项发生阶段核对
-/
def check_9c526e742e3f_11 : Rule :=
  ⟨"单独宣誓", .during, "宣誓人", .duty, "左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词"⟩
theorem rule_9c526e742e3f_11 (e : Evidence) :
    (review check_9c526e742e3f_11 e = .missing ∨ review check_9c526e742e3f_11 e = .prohibited) ↔
    conflict check_9c526e742e3f_11 e := conflict_iff check_9c526e742e3f_11 e
example : tests check_9c526e742e3f_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第十二条（节选）　从事矿产资源开发、地质灾害的防治以及工程建设项目需要配套建设地质环境保护工程的，配套工程的设计、施工和验收应当与主体工程的设计、施工和验收同时进行。
条件与规范方向核对
-/
def check_cf5fb2bd5728_12 : Rule :=
  ⟨"从事矿产资源开发、地质灾害的防治以及工程建设项目需要配套建设地质环境保护工程", .condition, "配套工程的设计、施工和验收", .duty, "与主体工程的设计、施工和验收同时进行"⟩
theorem rule_cf5fb2bd5728_12 (e : Evidence) :
    (review check_cf5fb2bd5728_12 e = .missing ∨ review check_cf5fb2bd5728_12 e = .prohibited) ↔
    conflict check_cf5fb2bd5728_12 e := conflict_iff check_cf5fb2bd5728_12 e
example : tests check_cf5fb2bd5728_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第十五条（节选）　水源保护区及准保护区已建成的道路，出现不符合经审批的环境影响评价文件的情形的，建设单位应当组织环境影响后评价；
条件与规范方向核对
-/
def check_0d76753d5ac8_15 : Rule :=
  ⟨"水源保护区及准保护区已建成的道路，出现不符合经审批的环境影响评价文件的情形", .condition, "建设单位", .duty, "组织环境影响后评价"⟩
theorem rule_0d76753d5ac8_15 (e : Evidence) :
    (review check_0d76753d5ac8_15 e = .missing ∨ review check_0d76753d5ac8_15 e = .prohibited) ↔
    conflict check_0d76753d5ac8_15 e := conflict_iff check_0d76753d5ac8_15 e
example : tests check_0d76753d5ac8_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第三条（节选）　《土地承包法》实施前已经预留的机动地，超过本集体经济组织耕地总面积5%的，应当将超过部分的土地分包给按照规定统一组织承包时具有土地承包经营权的农户；
条件与规范方向核对
-/
def check_06a8b8388e5b_3 : Rule :=
  ⟨"《土地承包法》实施前已经预留的机动地，超过本集体经济组织耕地总面积5%", .condition, "", .duty, "将超过部分的土地分包给按照规定统一组织承包时具有土地承包经营权的农户"⟩
theorem rule_06a8b8388e5b_3 (e : Evidence) :
    (review check_06a8b8388e5b_3 e = .missing ∨ review check_06a8b8388e5b_3 e = .prohibited) ↔
    conflict check_06a8b8388e5b_3 e := conflict_iff check_06a8b8388e5b_3 e
example : tests check_06a8b8388e5b_3 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第四十二条（节选）　常务委员会听取和审议执法检查报告时，法律、法规或者相关法律制度实施主管机关的负责人应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_2f9819b82902_42 : Rule :=
  ⟨"常务委员会听取和审议执法检查报告", .during, "法律、法规或者相关法律制度实施主管机关的负责人", .duty, "到会听取意见，回答询问"⟩
theorem rule_2f9819b82902_42 (e : Evidence) :
    (review check_2f9819b82902_42 e = .missing ∨ review check_2f9819b82902_42 e = .prohibited) ↔
    conflict check_2f9819b82902_42 e := conflict_iff check_2f9819b82902_42 e
example : tests check_2f9819b82902_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第五十三条（节选）　科学技术工作者为企业、事业单位及其他组织和个人提供技术产生经济效益时，受益者应当从新增效益的税后留利中，提取一定比例，奖励提供技术的科学技术工作者。
事项发生阶段核对
-/
def check_6624395082bc_53 : Rule :=
  ⟨"科学技术工作者为企业、事业单位及其他组织和个人提供技术产生经济效益", .during, "受益者", .duty, "从新增效益的税后留利中，提取一定比例，奖励提供技术的科学技术工作者"⟩
theorem rule_6624395082bc_53 (e : Evidence) :
    (review check_6624395082bc_53 e = .missing ∨ review check_6624395082bc_53 e = .prohibited) ↔
    conflict check_6624395082bc_53 e := conflict_iff check_6624395082bc_53 e
example : tests check_6624395082bc_53 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第四十六条（节选）　造成人身、财产损失的，旅游者应当依法承担相应责任。
条件与规范方向核对
-/
def check_590508e1bd80_46 : Rule :=
  ⟨"造成人身、财产损失", .condition, "旅游者", .duty, "依法承担相应责任"⟩
theorem rule_590508e1bd80_46 (e : Evidence) :
    (review check_590508e1bd80_46 e = .missing ∨ review check_590508e1bd80_46 e = .prohibited) ↔
    conflict check_590508e1bd80_46 e := conflict_iff check_590508e1bd80_46 e
example : tests check_590508e1bd80_46 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第五十三条（节选）　旅行社租用客运车辆、船舶的道路、水运经营者擅自终止行程、变更线路、降低标准或者弃置旅游者的，由组团的旅行社向旅游者先行承担责任后，可以向该道路、水运经营者追偿。
事项发生阶段核对
-/
def check_590508e1bd80_53 : Rule :=
  ⟨"旅行社租用客运车辆、船舶的道路、水运经营者擅自终止行程、变更线路、降低标准或者弃置旅游者的，由组团的旅行社向旅游者先行承担责任", .after, "", .option, "向该道路、水运经营者追偿"⟩
theorem rule_590508e1bd80_53 (e : Evidence) :
    (review check_590508e1bd80_53 e = .missing ∨ review check_590508e1bd80_53 e = .prohibited) ↔
    conflict check_590508e1bd80_53 e := conflict_iff check_590508e1bd80_53 e
example : tests check_590508e1bd80_53 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第十六条（节选）　在林区采伐林木的，采伐方案中应当有水土保持措施。
条件与规范方向核对
-/
def check_f7223c0aa50d_16 : Rule :=
  ⟨"在林区采伐林木", .condition, "采伐方案中", .duty, "有水土保持措施"⟩
theorem rule_f7223c0aa50d_16 (e : Evidence) :
    (review check_f7223c0aa50d_16 e = .missing ∨ review check_f7223c0aa50d_16 e = .prohibited) ↔
    conflict check_f7223c0aa50d_16 e := conflict_iff check_f7223c0aa50d_16 e
example : tests check_f7223c0aa50d_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第七条（节选）　估价人员与案件存在利害关系，可能影响公正估价的，必须回避。
条件与规范方向核对
-/
def check_a171c15d6162_7 : Rule :=
  ⟨"估价人员与案件存在利害关系，可能影响公正估价", .condition, "", .duty, "回避"⟩
theorem rule_a171c15d6162_7 (e : Evidence) :
    (review check_a171c15d6162_7 e = .missing ∨ review check_a171c15d6162_7 e = .prohibited) ↔
    conflict check_a171c15d6162_7 e := conflict_iff check_a171c15d6162_7 e
example : tests check_a171c15d6162_7 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第十条（节选）　建设施工前，必须将有关部门批准的文件、设计图纸、环境影响报告书报送市以上渔港监督机构，经渔港监督机构审核同意并发布航行通告后方可施工。
事项发生阶段核对
-/
def check_6749f98a0a72_10 : Rule :=
  ⟨"建设施工", .before, "", .duty, "将有关部门批准的文件、设计图纸、环境影响报告书报送市以上渔港监督机构，经渔港监督机构审核同意并发布航行通告后方可施工"⟩
theorem rule_6749f98a0a72_10 (e : Evidence) :
    (review check_6749f98a0a72_10 e = .missing ∨ review check_6749f98a0a72_10 e = .prohibited) ↔
    conflict check_6749f98a0a72_10 e := conflict_iff check_6749f98a0a72_10 e
example : tests check_6749f98a0a72_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第二十五条（节选）　已经取得爱国卫生荣誉称号，卫生质量下降，达不到爱国卫生荣誉称号标准的，授予机关应当取消其荣誉称号。
条件与规范方向核对
-/
def check_e67428e3329d_25 : Rule :=
  ⟨"已经取得爱国卫生荣誉称号，卫生质量下降，达不到爱国卫生荣誉称号标准", .condition, "授予机关", .duty, "取消其荣誉称号"⟩
theorem rule_e67428e3329d_25 (e : Evidence) :
    (review check_e67428e3329d_25 e = .missing ∨ review check_e67428e3329d_25 e = .prohibited) ↔
    conflict check_e67428e3329d_25 e := conflict_iff check_e67428e3329d_25 e
example : tests check_e67428e3329d_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第三十三条（节选）　科学技术工作者合法权益受到侵害时，科协可以依法为其提供必要的支持和帮助。
事项发生阶段核对
-/
def check_a273af02f0cb_33 : Rule :=
  ⟨"科学技术工作者合法权益受到侵害", .during, "科协", .option, "依法为其提供必要的支持和帮助"⟩
theorem rule_a273af02f0cb_33 (e : Evidence) :
    (review check_a273af02f0cb_33 e = .missing ∨ review check_a273af02f0cb_33 e = .prohibited) ↔
    conflict check_a273af02f0cb_33 e := conflict_iff check_a273af02f0cb_33 e
example : tests check_a273af02f0cb_33 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第四十条（节选）　对于以财政性资金或者国有资本为主资助的探索性强、风险性高的科技创新项目，原始记录证明承担项目的单位和科学技术人员已经履行了勤勉尽责义务仍不能完成的，经立项主管部门会同财政或者国有资产监督管理部门组织专家论证后，可以允许该项目结题，不影响相关单位和个人再次申请利用财政性资金或者国有资本设立的科技项目。
事项发生阶段核对
-/
def check_7cb127f765c1_40 : Rule :=
  ⟨"对于以财政性资金或者国有资本为主资助的探索性强、风险性高的科技创新项目，原始记录证明承担项目的单位和科学技术人员已经履行了勤勉尽责义务仍不能完成的，经立项主管部门会同财政或者国有资产监督管理部门组织专家论证", .after, "", .option, "允许该项目结题，不影响相关单位和个人再次申请利用财政性资金或者国有资本设立的科技项目"⟩
theorem rule_7cb127f765c1_40 (e : Evidence) :
    (review check_7cb127f765c1_40 e = .missing ∨ review check_7cb127f765c1_40 e = .prohibited) ↔
    conflict check_7cb127f765c1_40 e := conflict_iff check_7cb127f765c1_40 e
example : tests check_7cb127f765c1_40 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第十六条（节选）　补选县级和乡级人民代表大会代表时，原选区应当重新核对选民名单，对选民变动情况进行补正，在选举日的十日前予以公布。
事项发生阶段核对
-/
def check_9fd599223f74_16 : Rule :=
  ⟨"补选县级和乡级人民代表大会代表", .during, "原选区", .duty, "重新核对选民名单，对选民变动情况进行补正，在选举日的十日前予以公布"⟩
theorem rule_9fd599223f74_16 (e : Evidence) :
    (review check_9fd599223f74_16 e = .missing ∨ review check_9fd599223f74_16 e = .prohibited) ↔
    conflict check_9fd599223f74_16 e := conflict_iff check_9fd599223f74_16 e
example : tests check_9fd599223f74_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
