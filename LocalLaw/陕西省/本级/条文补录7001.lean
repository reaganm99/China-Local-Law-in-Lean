import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第十二条（节选）　所在机构合并、更名的，提请机关或者提请人应当提请常务委员会重新任免。
条件与规范方向核对
-/
def check_c57462ae784f_12 : Rule :=
  ⟨"所在机构合并、更名", .condition, "提请机关或者提请人", .duty, "提请常务委员会重新任免"⟩
theorem rule_c57462ae784f_12 (e : Evidence) :
    (review check_c57462ae784f_12 e = .missing ∨ review check_c57462ae784f_12 e = .prohibited) ↔
    conflict check_c57462ae784f_12 e := conflict_iff check_c57462ae784f_12 e
example : tests check_c57462ae784f_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第三十二条（节选）　常务委员会任命的国家机关工作人员，在受撤职、开除处分前，处理机关应当报常务委员会依法予以免职或者撤职。
事项发生阶段核对
-/
def check_c57462ae784f_32 : Rule :=
  ⟨"常务委员会任命的国家机关工作人员，在受撤职、开除处分", .before, "处理机关", .duty, "报常务委员会依法予以免职或者撤职"⟩
theorem rule_c57462ae784f_32 (e : Evidence) :
    (review check_c57462ae784f_32 e = .missing ∨ review check_c57462ae784f_32 e = .prohibited) ↔
    conflict check_c57462ae784f_32 e := conflict_iff check_c57462ae784f_32 e
example : tests check_c57462ae784f_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文节选
第十三条（节选）　省人民代表大会常务委员会会议审议重大事项时，有关国家机关负责人或者有关部门主要负责人应当到会说明情况，回答询问。
事项发生阶段核对
-/
def check_27f331869016_13 : Rule :=
  ⟨"省人民代表大会常务委员会会议审议重大事项", .during, "有关国家机关负责人或者有关部门主要负责人", .duty, "到会说明情况，回答询问"⟩
theorem rule_27f331869016_13 (e : Evidence) :
    (review check_27f331869016_13 e = .missing ∨ review check_27f331869016_13 e = .prohibited) ↔
    conflict check_27f331869016_13 e := conflict_iff check_27f331869016_13 e
example : tests check_27f331869016_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第四十七条（节选）　代表联名提出的质询案，在主席团决定交由受质询机关答复前，提案人可以撤回。
事项发生阶段核对
-/
def check_39dd36ea59f5_47 : Rule :=
  ⟨"代表联名提出的质询案，在主席团决定交由受质询机关答复", .before, "提案人", .option, "撤回"⟩
theorem rule_39dd36ea59f5_47 (e : Evidence) :
    (review check_39dd36ea59f5_47 e = .missing ∨ review check_39dd36ea59f5_47 e = .prohibited) ↔
    conflict check_39dd36ea59f5_47 e := conflict_iff check_39dd36ea59f5_47 e
example : tests check_39dd36ea59f5_47 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .permitted, .wrongPhase, .wrongPhase] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第五十三条（节选）　代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_39dd36ea59f5_53 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_39dd36ea59f5_53 (e : Evidence) :
    (review check_39dd36ea59f5_53 e = .missing ∨ review check_39dd36ea59f5_53 e = .prohibited) ↔
    conflict check_39dd36ea59f5_53 e := conflict_iff check_39dd36ea59f5_53 e
example : tests check_39dd36ea59f5_53 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第四十一条（节选）　当事人一方向人民法院起诉，请求对方当事人履行调解协议的，或者请求变更、撤销调解协议的，或者请求确认调解协议无效的，人民法院应当受理。
条件与规范方向核对
-/
def check_5f75d21c9deb_41 : Rule :=
  ⟨"当事人一方向人民法院起诉，请求对方当事人履行调解协议的，或者请求变更、撤销调解协议的，或者请求确认调解协议无效", .condition, "人民法院", .duty, "受理"⟩
theorem rule_5f75d21c9deb_41 (e : Evidence) :
    (review check_5f75d21c9deb_41 e = .missing ∨ review check_5f75d21c9deb_41 e = .prohibited) ↔
    conflict check_5f75d21c9deb_41 e := conflict_iff check_5f75d21c9deb_41 e
example : tests check_5f75d21c9deb_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第四十六条（节选）　县级司法行政部门及司法所受理对人民调解委员会、人民调解员调解工作的投诉，发现有违反法律、法规、规章和政策情形的，应当依法予以处理。
条件与规范方向核对
-/
def check_5f75d21c9deb_46 : Rule :=
  ⟨"县级司法行政部门及司法所受理对人民调解委员会、人民调解员调解工作的投诉，发现有违反法律、法规、规章和政策情形", .condition, "", .duty, "依法予以处理"⟩
theorem rule_5f75d21c9deb_46 (e : Evidence) :
    (review check_5f75d21c9deb_46 e = .missing ∨ review check_5f75d21c9deb_46 e = .prohibited) ↔
    conflict check_5f75d21c9deb_46 e := conflict_iff check_5f75d21c9deb_46 e
example : tests check_5f75d21c9deb_46 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第十二条（节选）　协议没有约定收益的，应当从转化成功获利之日起，连续三年从转化所得的年净收入中提取百分之十返还本单位。
条件与规范方向核对
-/
def check_5ca6a00e416d_12 : Rule :=
  ⟨"协议没有约定收益", .condition, "", .duty, "从转化成功获利之日起，连续三年从转化所得的年净收入中提取百分之十返还本单位"⟩
theorem rule_5ca6a00e416d_12 (e : Evidence) :
    (review check_5ca6a00e416d_12 e = .missing ∨ review check_5ca6a00e416d_12 e = .prohibited) ↔
    conflict check_5ca6a00e416d_12 e := conflict_iff check_5ca6a00e416d_12 e
example : tests check_5ca6a00e416d_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第四十三条（节选）　因特殊情况不能避开的，应当尽可能实施原址保护。
条件与规范方向核对
-/
def check_d3e0ed22b841_43 : Rule :=
  ⟨"因特殊情况不能避开", .condition, "", .duty, "尽可能实施原址保护"⟩
theorem rule_d3e0ed22b841_43 (e : Evidence) :
    (review check_d3e0ed22b841_43 e = .missing ∨ review check_d3e0ed22b841_43 e = .prohibited) ↔
    conflict check_d3e0ed22b841_43 e := conflict_iff check_d3e0ed22b841_43 e
example : tests check_d3e0ed22b841_43 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第三十八条（节选）　审计机关依照本条例规定对单位处十万元以上罚款，对个人处一万元以上罚款的，应当告知当事人有要求听证的权利。
条件与规范方向核对
-/
def check_17f1625481ff_38 : Rule :=
  ⟨"审计机关依照本条例规定对单位处十万元以上罚款，对个人处一万元以上罚款", .condition, "", .duty, "告知当事人有要求听证的权利"⟩
theorem rule_17f1625481ff_38 (e : Evidence) :
    (review check_17f1625481ff_38 e = .missing ∨ review check_17f1625481ff_38 e = .prohibited) ↔
    conflict check_17f1625481ff_38 e := conflict_iff check_17f1625481ff_38 e
example : tests check_17f1625481ff_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第五十八条（节选）　地方金融监督管理部门依照本条例规定对单位处二十万元以上罚款、对个人处五万元以上罚款，或者没收与罚款数额相当的违法所得的，应当告知当事人有要求举行听证的权利。
条件与规范方向核对
-/
def check_7c3dff007c0a_58 : Rule :=
  ⟨"地方金融监督管理部门依照本条例规定对单位处二十万元以上罚款、对个人处五万元以上罚款，或者没收与罚款数额相当的违法所得", .condition, "", .duty, "告知当事人有要求举行听证的权利"⟩
theorem rule_7c3dff007c0a_58 (e : Evidence) :
    (review check_7c3dff007c0a_58 e = .missing ∨ review check_7c3dff007c0a_58 e = .prohibited) ↔
    conflict check_7c3dff007c0a_58 e := conflict_iff check_7c3dff007c0a_58 e
example : tests check_7c3dff007c0a_58 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第十六条（节选）　地下管线工程开工前，建设单位应当委托具备相应资质的测绘单位进行放线，并办理规划验线手续，经所在地城乡规划主管部门确认无误后方可动工。
事项发生阶段核对
-/
def check_9243aba48f93_16 : Rule :=
  ⟨"地下管线工程开工", .before, "建设单位", .duty, "委托具备相应资质的测绘单位进行放线，并办理规划验线手续，经所在地城乡规划主管部门确认无误后方可动工"⟩
theorem rule_9243aba48f93_16 (e : Evidence) :
    (review check_9243aba48f93_16 e = .missing ∨ review check_9243aba48f93_16 e = .prohibited) ↔
    conflict check_9243aba48f93_16 e := conflict_iff check_9243aba48f93_16 e
example : tests check_9243aba48f93_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第四十一条（节选）　城市管理综合执法主管部门使用、截留、损毁、擅自处分扣押的物品，对当事人造成损失的，或者违法实行检查措施和执行措施，给公民人身或者财产造成损害、给法人或者其他组织造成损失的，应当依法予以赔偿。
条件与规范方向核对
-/
def check_472d861e4bd9_41 : Rule :=
  ⟨"城市管理综合执法主管部门使用、截留、损毁、擅自处分扣押的物品，对当事人造成损失的，或者违法实行检查措施和执行措施，给公民人身或者财产造成损害、给法人或者其他组织造成损失", .condition, "", .duty, "依法予以赔偿"⟩
theorem rule_472d861e4bd9_41 (e : Evidence) :
    (review check_472d861e4bd9_41 e = .missing ∨ review check_472d861e4bd9_41 e = .prohibited) ↔
    conflict check_472d861e4bd9_41 e := conflict_iff check_472d861e4bd9_41 e
example : tests check_472d861e4bd9_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第三十二条（节选）　确实无法避让的，相关单位在施工前应当会同城镇绿化主管部门或者镇人民政府确定保护措施。
条件与规范方向核对
-/
def check_71781dd3b785_32 : Rule :=
  ⟨"确实无法避让", .condition, "相关单位在施工前", .duty, "会同城镇绿化主管部门或者镇人民政府确定保护措施"⟩
theorem rule_71781dd3b785_32 (e : Evidence) :
    (review check_71781dd3b785_32 e = .missing ∨ review check_71781dd3b785_32 e = .prohibited) ↔
    conflict check_71781dd3b785_32 e := conflict_iff check_71781dd3b785_32 e
example : tests check_71781dd3b785_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第七十七条（节选）　依照本条例规定对单位处二十万元以上罚款、对个人处二万元以上罚款，或者没收与罚款数额相当的违法所得的，应当告知当事人有要求举行听证的权利。
条件与规范方向核对
-/
def check_81c10b79a073_77 : Rule :=
  ⟨"依照本条例规定对单位处二十万元以上罚款、对个人处二万元以上罚款，或者没收与罚款数额相当的违法所得", .condition, "", .duty, "告知当事人有要求举行听证的权利"⟩
theorem rule_81c10b79a073_77 (e : Evidence) :
    (review check_81c10b79a073_77 e = .missing ∨ review check_81c10b79a073_77 e = .prohibited) ↔
    conflict check_81c10b79a073_77 e := conflict_iff check_81c10b79a073_77 e
example : tests check_81c10b79a073_77 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第八条（节选）　户籍在本省的公民在本省行政区域外见义勇为且未受过表彰的，举荐人或者申报人可以向见义勇为人员户籍所在地的县（市、区）见义勇为工作机构举荐、申报。
条件与规范方向核对
-/
def check_4ca281ff9f8d_8 : Rule :=
  ⟨"户籍在本省的公民在本省行政区域外见义勇为且未受过表彰", .condition, "举荐人或者申报人", .option, "向见义勇为人员户籍所在地的县（市、区）见义勇为工作机构举荐、申报"⟩
theorem rule_4ca281ff9f8d_8 (e : Evidence) :
    (review check_4ca281ff9f8d_8 e = .missing ∨ review check_4ca281ff9f8d_8 e = .prohibited) ↔
    conflict check_4ca281ff9f8d_8 e := conflict_iff check_4ca281ff9f8d_8 e
example : tests check_4ca281ff9f8d_8 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第四十三条（节选）　常务委员会会议审议有关议案和报告时，本级人民政府及其有关部门、监察委员会、人民法院、人民检察院的负责人应当按照常务委员会办事机构的通知列席会议，听取审议意见，回答询问。
事项发生阶段核对
-/
def check_221747cf4789_43 : Rule :=
  ⟨"常务委员会会议审议有关议案和报告", .during, "本级人民政府及其有关部门、监察委员会、人民法院、人民检察院的负责人", .duty, "按照常务委员会办事机构的通知列席会议，听取审议意见，回答询问"⟩
theorem rule_221747cf4789_43 (e : Evidence) :
    (review check_221747cf4789_43 e = .missing ∨ review check_221747cf4789_43 e = .prohibited) ↔
    conflict check_221747cf4789_43 e := conflict_iff check_221747cf4789_43 e
example : tests check_221747cf4789_43 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第十三条（节选）　对以普通话作为工作语言的人员，尚未达到国家规定普通话等级标准的，应当进行培训。
条件与规范方向核对
-/
def check_c41f018e438d_13 : Rule :=
  ⟨"对以普通话作为工作语言的人员，尚未达到国家规定普通话等级标准", .condition, "", .duty, "进行培训"⟩
theorem rule_c41f018e438d_13 (e : Evidence) :
    (review check_c41f018e438d_13 e = .missing ∨ review check_c41f018e438d_13 e = .prohibited) ↔
    conflict check_c41f018e438d_13 e := conflict_iff check_c41f018e438d_13 e
example : tests check_c41f018e438d_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第五十九条（节选）　省自然资源行政主管部门根据授权对督察发现的设区的市、县（市、区）人民政府违反土地管理法律、法规，或者落实国家和本省有关土地管理、国土空间规划的重大决策不力的，可以下达督察意见书、督办函等，并视情节采取函告通报、警示约谈、移送处理等措施，督促整改。
条件与规范方向核对
-/
def check_1882bff3fd14_59 : Rule :=
  ⟨"省自然资源行政主管部门根据授权对督察发现的设区的市、县（市、区）人民政府违反土地管理法律、法规，或者落实国家和本省有关土地管理、国土空间规划的重大决策不力", .condition, "", .option, "下达督察意见书、督办函等，并视情节采取函告通报、警示约谈、移送处理等措施，督促整改"⟩
theorem rule_1882bff3fd14_59 (e : Evidence) :
    (review check_1882bff3fd14_59 e = .missing ∨ review check_1882bff3fd14_59 e = .prohibited) ↔
    conflict check_1882bff3fd14_59 e := conflict_iff check_1882bff3fd14_59 e
example : tests check_1882bff3fd14_59 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第九条（节选）　采取差额选举的，候选人人数应当比应选人数多一至二人。
条件与规范方向核对
-/
def check_2d59d7ef1b29_9 : Rule :=
  ⟨"采取差额选举", .condition, "候选人人数", .duty, "比应选人数多一至二人"⟩
theorem rule_2d59d7ef1b29_9 (e : Evidence) :
    (review check_2d59d7ef1b29_9 e = .missing ∨ review check_2d59d7ef1b29_9 e = .prohibited) ↔
    conflict check_2d59d7ef1b29_9 e := conflict_iff check_2d59d7ef1b29_9 e
example : tests check_2d59d7ef1b29_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第十九条（节选）　归侨、侨眷职工获准出境定居后，与其共同居住一年以上的直系亲属可以继续租用原居住的公房。
事项发生阶段核对
-/
def check_00cac4a9806e_19 : Rule :=
  ⟨"归侨、侨眷职工获准出境定居", .after, "与其共同居住一年以上的直系亲属", .option, "继续租用原居住的公房"⟩
theorem rule_00cac4a9806e_19 (e : Evidence) :
    (review check_00cac4a9806e_19 e = .missing ∨ review check_00cac4a9806e_19 e = .prohibited) ↔
    conflict check_00cac4a9806e_19 e := conflict_iff check_00cac4a9806e_19 e
example : tests check_00cac4a9806e_19 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第二十二条（节选）　新设、改设或者扩大可能影响防洪、供水、堤防安全、河势稳定的排污口的，审批时应当征求县级以上水行政主管部门或者国家有关流域管理机构的意见。
条件与规范方向核对
-/
def check_c8ac1cd755d4_22 : Rule :=
  ⟨"新设、改设或者扩大可能影响防洪、供水、堤防安全、河势稳定的排污口", .condition, "审批时", .duty, "征求县级以上水行政主管部门或者国家有关流域管理机构的意见"⟩
theorem rule_c8ac1cd755d4_22 (e : Evidence) :
    (review check_c8ac1cd755d4_22 e = .missing ∨ review check_c8ac1cd755d4_22 e = .prohibited) ↔
    conflict check_c8ac1cd755d4_22 e := conflict_iff check_c8ac1cd755d4_22 e
example : tests check_c8ac1cd755d4_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第三十七条（节选）　捐赠人匿名捐赠或者放弃接受捐赠票据的，接受捐赠的红十字会应当开具票据并做好相关记录。
条件与规范方向核对
-/
def check_16098ed68b90_37 : Rule :=
  ⟨"捐赠人匿名捐赠或者放弃接受捐赠票据", .condition, "接受捐赠的红十字会", .duty, "开具票据并做好相关记录"⟩
theorem rule_16098ed68b90_37 (e : Evidence) :
    (review check_16098ed68b90_37 e = .missing ∨ review check_16098ed68b90_37 e = .prohibited) ↔
    conflict check_16098ed68b90_37 e := conflict_iff check_16098ed68b90_37 e
example : tests check_16098ed68b90_37 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第十八条（节选）　有独立生活能力的成年子女或者其他亲属要求老年人给予其经济资助的，老年人有权拒绝。
条件与规范方向核对
-/
def check_d8db80da7842_18 : Rule :=
  ⟨"有独立生活能力的成年子女或者其他亲属要求老年人给予其经济资助", .condition, "老年人", .right, "拒绝"⟩
theorem rule_d8db80da7842_18 (e : Evidence) :
    (review check_d8db80da7842_18 e = .missing ∨ review check_d8db80da7842_18 e = .prohibited) ↔
    conflict check_d8db80da7842_18 e := conflict_iff check_d8db80da7842_18 e
example : tests check_d8db80da7842_18 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第四十四条（节选）　行人遇人行道有障碍无法正常通行而借用车行道通行时，车辆应当避让借道通行的行人。
事项发生阶段核对
-/
def check_d4eb0b0ee6bd_44 : Rule :=
  ⟨"行人遇人行道有障碍无法正常通行而借用车行道通行", .during, "车辆", .duty, "避让借道通行的行人"⟩
theorem rule_d4eb0b0ee6bd_44 (e : Evidence) :
    (review check_d4eb0b0ee6bd_44 e = .missing ∨ review check_d4eb0b0ee6bd_44 e = .prohibited) ↔
    conflict check_d4eb0b0ee6bd_44 e := conflict_iff check_d4eb0b0ee6bd_44 e
example : tests check_d4eb0b0ee6bd_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《陕西省实行宪法宣誓制度组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f5990c7d3c1a
原文节选
第十条（节选）　单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。
事项发生阶段核对
-/
def check_53526cf54b87_10 : Rule :=
  ⟨"单独宣誓", .during, "宣誓人", .duty, "左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词"⟩
theorem rule_53526cf54b87_10 (e : Evidence) :
    (review check_53526cf54b87_10 e = .missing ∨ review check_53526cf54b87_10 e = .prohibited) ↔
    conflict check_53526cf54b87_10 e := conflict_iff check_53526cf54b87_10 e
example : tests check_53526cf54b87_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第五十九条（节选）　违反本条例规定，实施就业歧视的，劳动者可以依法向人民法院提起诉讼。
条件与规范方向核对
-/
def check_561be661a124_59 : Rule :=
  ⟨"违反本条例规定，实施就业歧视", .condition, "劳动者", .option, "依法向人民法院提起诉讼"⟩
theorem rule_561be661a124_59 (e : Evidence) :
    (review check_561be661a124_59 e = .missing ∨ review check_561be661a124_59 e = .prohibited) ↔
    conflict check_561be661a124_59 e := conflict_iff check_561be661a124_59 e
example : tests check_561be661a124_59 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第十三条（节选）　具有限制民事行为能力的未成年人参加与其年龄、身心状况相适应的志愿服务活动的，志愿服务活动组织者应当征得其监护人同意或者由其监护人陪同。
条件与规范方向核对
-/
def check_9a8640773da2_13 : Rule :=
  ⟨"具有限制民事行为能力的未成年人参加与其年龄、身心状况相适应的志愿服务活动", .condition, "志愿服务活动组织者", .duty, "征得其监护人同意或者由其监护人陪同"⟩
theorem rule_9a8640773da2_13 (e : Evidence) :
    (review check_9a8640773da2_13 e = .missing ∨ review check_9a8640773da2_13 e = .prohibited) ↔
    conflict check_9a8640773da2_13 e := conflict_iff check_9a8640773da2_13 e
example : tests check_9a8640773da2_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第四十三条（节选）　依照本条例规定，对个人作出五千元以上、对单位作出二十万元以上罚款的，应当告知当事人有要求举行听证的权利。
条件与规范方向核对
-/
def check_66410aa3f088_43 : Rule :=
  ⟨"依照本条例规定，对个人作出五千元以上、对单位作出二十万元以上罚款", .condition, "", .duty, "告知当事人有要求举行听证的权利"⟩
theorem rule_66410aa3f088_43 (e : Evidence) :
    (review check_66410aa3f088_43 e = .missing ∨ review check_66410aa3f088_43 e = .prohibited) ↔
    conflict check_66410aa3f088_43 e := conflict_iff check_66410aa3f088_43 e
example : tests check_66410aa3f088_43 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第八十五条（节选）　依照《中华人民共和国旅游法》和本条例的规定，对个人作出五千元以上罚款，对单位作出十万元以上罚款的，应当告知当事人有要求举行听证的权利。
条件与规范方向核对
-/
def check_115f71d614de_85 : Rule :=
  ⟨"依照《中华人民共和国旅游法》和本条例的规定，对个人作出五千元以上罚款，对单位作出十万元以上罚款", .condition, "", .duty, "告知当事人有要求举行听证的权利"⟩
theorem rule_115f71d614de_85 (e : Evidence) :
    (review check_115f71d614de_85 e = .missing ∨ review check_115f71d614de_85 e = .prohibited) ↔
    conflict check_115f71d614de_85 e := conflict_iff check_115f71d614de_85 e
example : tests check_115f71d614de_85 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第十三条（节选）　已在户籍所在村或者在居住村进行选民登记后，不得再参加其他地方村民委员会的选举。
事项发生阶段核对
-/
def check_9aa1d2537adf_13 : Rule :=
  ⟨"已在户籍所在村或者在居住村进行选民登记", .after, "", .ban, "再参加其他地方村民委员会的选举"⟩
theorem rule_9aa1d2537adf_13 (e : Evidence) :
    (review check_9aa1d2537adf_13 e = .missing ∨ review check_9aa1d2537adf_13 e = .prohibited) ↔
    conflict check_9aa1d2537adf_13 e := conflict_iff check_9aa1d2537adf_13 e
example : tests check_9aa1d2537adf_13 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .prohibited] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第二十四条（节选）　水土保持方案经批准后，生产建设项目地点、位置、规模以及水土保持措施发生重大变化的，应当补充、修改水土保持方案，编制水土保持方案变更报告，报原审批部门批准。
条件与规范方向核对
-/
def check_882d21ad74e2_24 : Rule :=
  ⟨"水土保持方案经批准后，生产建设项目地点、位置、规模以及水土保持措施发生重大变化", .condition, "", .duty, "补充、修改水土保持方案，编制水土保持方案变更报告，报原审批部门批准"⟩
theorem rule_882d21ad74e2_24 (e : Evidence) :
    (review check_882d21ad74e2_24 e = .missing ∨ review check_882d21ad74e2_24 e = .prohibited) ↔
    conflict check_882d21ad74e2_24 e := conflict_iff check_882d21ad74e2_24 e
example : tests check_882d21ad74e2_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第二十七条（节选）　水土保持设施未经验收或者验收不合格的，生产建设项目不得投产使用。
条件与规范方向核对
-/
def check_882d21ad74e2_27 : Rule :=
  ⟨"水土保持设施未经验收或者验收不合格", .condition, "生产建设项目", .ban, "投产使用"⟩
theorem rule_882d21ad74e2_27 (e : Evidence) :
    (review check_882d21ad74e2_27 e = .missing ∨ review check_882d21ad74e2_27 e = .prohibited) ↔
    conflict check_882d21ad74e2_27 e := conflict_iff check_882d21ad74e2_27 e
example : tests check_882d21ad74e2_27 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第五十一条（节选）　交通运输主管部门依照本条例和水路交通管理有关法律、法规规定，对单位处以三万元以上罚款、对个人处以五千元以上罚款、没收较大数额违法所得、没收较大价值非法财物或者吊销许可证及资格证照的，应当告知当事人有要求听证的权利。
条件与规范方向核对
-/
def check_6a6d80b280cc_51 : Rule :=
  ⟨"交通运输主管部门依照本条例和水路交通管理有关法律、法规规定，对单位处以三万元以上罚款、对个人处以五千元以上罚款、没收较大数额违法所得、没收较大价值非法财物或者吊销许可证及资格证照", .condition, "", .duty, "告知当事人有要求听证的权利"⟩
theorem rule_6a6d80b280cc_51 (e : Evidence) :
    (review check_6a6d80b280cc_51 e = .missing ∨ review check_6a6d80b280cc_51 e = .prohibited) ↔
    conflict check_6a6d80b280cc_51 e := conflict_iff check_6a6d80b280cc_51 e
example : tests check_6a6d80b280cc_51 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第三十一条（节选）　依据本条例对单位处以十万元以上、对个人处以一万元以上罚款的，当事人有权要求举行听证。
条件与规范方向核对
-/
def check_5ad3c0fecc48_31 : Rule :=
  ⟨"依据本条例对单位处以十万元以上、对个人处以一万元以上罚款", .condition, "当事人", .right, "要求举行听证"⟩
theorem rule_5ad3c0fecc48_31 (e : Evidence) :
    (review check_5ad3c0fecc48_31 e = .missing ∨ review check_5ad3c0fecc48_31 e = .prohibited) ↔
    conflict check_5ad3c0fecc48_31 e := conflict_iff check_5ad3c0fecc48_31 e
example : tests check_5ad3c0fecc48_31 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第三十条（节选）　项目出资人和测绘单位对测绘成果质量有争议的，可以双方约定或者由省测绘地理信息主管部门指定依法设立的测绘成果质量监督检验机构进行鉴定。
条件与规范方向核对
-/
def check_089c427b2d2f_30 : Rule :=
  ⟨"项目出资人和测绘单位对测绘成果质量有争议", .condition, "", .option, "双方约定或者由省测绘地理信息主管部门指定依法设立的测绘成果质量监督检验机构进行鉴定"⟩
theorem rule_089c427b2d2f_30 (e : Evidence) :
    (review check_089c427b2d2f_30 e = .missing ∨ review check_089c427b2d2f_30 e = .prohibited) ↔
    conflict check_089c427b2d2f_30 e := conflict_iff check_089c427b2d2f_30 e
example : tests check_089c427b2d2f_30 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第十七条（节选）　经营者以商业广告、产品说明、实物样品或者通知、声明、店堂告示等公示方式，明示商品或者服务的质量、价格、售后责任等内容的，应当保证其提供的商品或者服务的质量、价格、售后责任等与明示内容一致。
条件与规范方向核对
-/
def check_79513a30ca8f_17 : Rule :=
  ⟨"经营者以商业广告、产品说明、实物样品或者通知、声明、店堂告示等公示方式，明示商品或者服务的质量、价格、售后责任等内容", .condition, "", .duty, "保证其提供的商品或者服务的质量、价格、售后责任等与明示内容一致"⟩
theorem rule_79513a30ca8f_17 (e : Evidence) :
    (review check_79513a30ca8f_17 e = .missing ∨ review check_79513a30ca8f_17 e = .prohibited) ↔
    conflict check_79513a30ca8f_17 e := conflict_iff check_79513a30ca8f_17 e
example : tests check_79513a30ca8f_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第二十七条（节选）　经营者以消费者购买商品或者接受服务为条件，以奖励、赠与等促销形式向消费者提供商品或者服务的，应当保证质量，不免除经营者对该奖品、赠品或者奖励、赠与的服务所承担的退货、更换、重作、修理以及其他责任。
条件与规范方向核对
-/
def check_79513a30ca8f_27 : Rule :=
  ⟨"经营者以消费者购买商品或者接受服务为条件，以奖励、赠与等促销形式向消费者提供商品或者服务", .condition, "", .duty, "保证质量，不免除经营者对该奖品、赠品或者奖励、赠与的服务所承担的退货、更换、重作、修理以及其他责任"⟩
theorem rule_79513a30ca8f_27 (e : Evidence) :
    (review check_79513a30ca8f_27 e = .missing ∨ review check_79513a30ca8f_27 e = .prohibited) ↔
    conflict check_79513a30ca8f_27 e := conflict_iff check_79513a30ca8f_27 e
example : tests check_79513a30ca8f_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第十五条（节选）　煤炭、石油、天然气开发建设项目的生态环境影响评价文件经批准后，建设项目的性质、规模、地点、采用的生产工艺或者防治污染、防止生态破坏的措施发生重大变动的，建设单位应当重新报批生态环境影响评价文件。
条件与规范方向核对
-/
def check_92a292533651_15 : Rule :=
  ⟨"煤炭、石油、天然气开发建设项目的生态环境影响评价文件经批准后，建设项目的性质、规模、地点、采用的生产工艺或者防治污染、防止生态破坏的措施发生重大变动", .condition, "建设单位", .duty, "重新报批生态环境影响评价文件"⟩
theorem rule_92a292533651_15 (e : Evidence) :
    (review check_92a292533651_15 e = .missing ∨ review check_92a292533651_15 e = .prohibited) ↔
    conflict check_92a292533651_15 e := conflict_iff check_92a292533651_15 e
example : tests check_92a292533651_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第四十五条（节选）　依照本条例规定，对单位处二十万元以上罚款的，应当告知当事人有要求举行听证的权利。
条件与规范方向核对
-/
def check_92a292533651_45 : Rule :=
  ⟨"依照本条例规定，对单位处二十万元以上罚款", .condition, "", .duty, "告知当事人有要求举行听证的权利"⟩
theorem rule_92a292533651_45 (e : Evidence) :
    (review check_92a292533651_45 e = .missing ∨ review check_92a292533651_45 e = .prohibited) ↔
    conflict check_92a292533651_45 e := conflict_iff check_92a292533651_45 e
example : tests check_92a292533651_45 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第六十四条（节选）　业主委员会或者物业管理委员会成员擅自作出决定，侵害业主、物业服务人、第三方利益的，应当承担相应的法律责任。
条件与规范方向核对
-/
def check_8fbd45f5ed53_64 : Rule :=
  ⟨"业主委员会或者物业管理委员会成员擅自作出决定，侵害业主、物业服务人、第三方利益", .condition, "", .duty, "承担相应的法律责任"⟩
theorem rule_8fbd45f5ed53_64 (e : Evidence) :
    (review check_8fbd45f5ed53_64 e = .missing ∨ review check_8fbd45f5ed53_64 e = .prohibited) ↔
    conflict check_8fbd45f5ed53_64 e := conflict_iff check_8fbd45f5ed53_64 e
example : tests check_8fbd45f5ed53_64 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第九十一条（节选）　未建立首期维修资金或者维修资金余额不足首期筹集金额百分之三十的，业主应当依照有关规定或者管理规约（临时管理规约），经业主共同作出决定，及时补建或者再次筹集维修资金。
条件与规范方向核对
-/
def check_8fbd45f5ed53_91 : Rule :=
  ⟨"未建立首期维修资金或者维修资金余额不足首期筹集金额百分之三十", .condition, "业主", .duty, "依照有关规定或者管理规约（临时管理规约），经业主共同作出决定，及时补建或者再次筹集维修资金"⟩
theorem rule_8fbd45f5ed53_91 (e : Evidence) :
    (review check_8fbd45f5ed53_91 e = .missing ∨ review check_8fbd45f5ed53_91 e = .prohibited) ↔
    conflict check_8fbd45f5ed53_91 e := conflict_iff check_8fbd45f5ed53_91 e
example : tests check_8fbd45f5ed53_91 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第九十二条（节选）　未建立维修资金或者已建立维修资金但续筹不足时，出现需要分摊维修费用的情形的，应当由维修涉及范围内共有或者共用关系的业主按照各自拥有房屋专有面积承担。
条件与规范方向核对
-/
def check_8fbd45f5ed53_92 : Rule :=
  ⟨"未建立维修资金或者已建立维修资金但续筹不足时，出现需要分摊维修费用的情形", .condition, "", .duty, "由维修涉及范围内共有或者共用关系的业主按照各自拥有房屋专有面积承担"⟩
theorem rule_8fbd45f5ed53_92 (e : Evidence) :
    (review check_8fbd45f5ed53_92 e = .missing ∨ review check_8fbd45f5ed53_92 e = .prohibited) ↔
    conflict check_8fbd45f5ed53_92 e := conflict_iff check_8fbd45f5ed53_92 e
example : tests check_8fbd45f5ed53_92 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第四十条（节选）　电力行政主管部门根据《中华人民共和国电力法》、国务院《电力设施保护条例》和本条例规定，对个人处以三千元以上，对单位处以三万元以上罚款的，应当告知当事人有要求举行听证的权利。
条件与规范方向核对
-/
def check_4fd6db380f87_40 : Rule :=
  ⟨"电力行政主管部门根据《中华人民共和国电力法》、国务院《电力设施保护条例》和本条例规定，对个人处以三千元以上，对单位处以三万元以上罚款", .condition, "", .duty, "告知当事人有要求举行听证的权利"⟩
theorem rule_4fd6db380f87_40 (e : Evidence) :
    (review check_4fd6db380f87_40 e = .missing ∨ review check_4fd6db380f87_40 e = .prohibited) ↔
    conflict check_4fd6db380f87_40 e := conflict_iff check_4fd6db380f87_40 e
example : tests check_4fd6db380f87_40 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第十二条（节选）　国有企业改制为股份合作企业的，国有资产可以由本企业职工出资购买；
条件与规范方向核对
-/
def check_10fc39ce3a38_12 : Rule :=
  ⟨"国有企业改制为股份合作企业", .condition, "国有资产", .option, "由本企业职工出资购买"⟩
theorem rule_10fc39ce3a38_12 (e : Evidence) :
    (review check_10fc39ce3a38_12 e = .missing ∨ review check_10fc39ce3a38_12 e = .prohibited) ↔
    conflict check_10fc39ce3a38_12 e := conflict_iff check_10fc39ce3a38_12 e
example : tests check_10fc39ce3a38_12 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第十七条（节选）　行政执法监督人员本人或者其近亲属与办理的监督事项有利害关系，或者有其他情形可能影响监督事项公正处理的，应当自行回避；
条件与规范方向核对
-/
def check_7a14496b584e_17 : Rule :=
  ⟨"行政执法监督人员本人或者其近亲属与办理的监督事项有利害关系，或者有其他情形可能影响监督事项公正处理", .condition, "", .duty, "自行回避"⟩
theorem rule_7a14496b584e_17 (e : Evidence) :
    (review check_7a14496b584e_17 e = .missing ∨ review check_7a14496b584e_17 e = .prohibited) ↔
    conflict check_7a14496b584e_17 e := conflict_iff check_7a14496b584e_17 e
example : tests check_7a14496b584e_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第三十八条（节选）　县级以上人民代表大会常务委员会审查和批准本级决算草案和决算报告时，本级人民政府有关部门负责人应当列席会议，听取审议意见，回答询问。
事项发生阶段核对
-/
def check_6fa6cdae210a_38 : Rule :=
  ⟨"县级以上人民代表大会常务委员会审查和批准本级决算草案和决算报告", .during, "本级人民政府有关部门负责人", .duty, "列席会议，听取审议意见，回答询问"⟩
theorem rule_6fa6cdae210a_38 (e : Evidence) :
    (review check_6fa6cdae210a_38 e = .missing ∨ review check_6fa6cdae210a_38 e = .prohibited) ↔
    conflict check_6fa6cdae210a_38 e := conflict_iff check_6fa6cdae210a_38 e
example : tests check_6fa6cdae210a_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第五十四条（节选）　县级以上人民代表大会常务委员会在备案审查中发现报备的文件超越法定权限，与有关法律、法规相抵触，与上级或者本级人民代表大会及其常务委员会作出的决议、决定相抵触的，预算、决算数据不真实、不准确、编制不完整的，应当依法予以撤销或者通知本级人民政府责成下一级人民政府或者有关部门进行修正。
条件与规范方向核对
-/
def check_6fa6cdae210a_54 : Rule :=
  ⟨"县级以上人民代表大会常务委员会在备案审查中发现报备的文件超越法定权限，与有关法律、法规相抵触，与上级或者本级人民代表大会及其常务委员会作出的决议、决定相抵触的，预算、决算数据不真实、不准确、编制不完整", .condition, "", .duty, "依法予以撤销或者通知本级人民政府责成下一级人民政府或者有关部门进行修正"⟩
theorem rule_6fa6cdae210a_54 (e : Evidence) :
    (review check_6fa6cdae210a_54 e = .missing ∨ review check_6fa6cdae210a_54 e = .prohibited) ↔
    conflict check_6fa6cdae210a_54 e := conflict_iff check_6fa6cdae210a_54 e
example : tests check_6fa6cdae210a_54 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第六十条（节选）　集贸市场、集中经营区的开办者或者食品柜台的出租者、展销会的举办者未履行本条例规定的义务，发生食品安全事故，使消费者合法权益受到损害的，应当承担连带责任。
条件与规范方向核对
-/
def check_24bcf4fbd2f5_60 : Rule :=
  ⟨"集贸市场、集中经营区的开办者或者食品柜台的出租者、展销会的举办者未履行本条例规定的义务，发生食品安全事故，使消费者合法权益受到损害", .condition, "", .duty, "承担连带责任"⟩
theorem rule_24bcf4fbd2f5_60 (e : Evidence) :
    (review check_24bcf4fbd2f5_60 e = .missing ∨ review check_24bcf4fbd2f5_60 e = .prohibited) ↔
    conflict check_24bcf4fbd2f5_60 e := conflict_iff check_24bcf4fbd2f5_60 e
example : tests check_24bcf4fbd2f5_60 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第四十条（节选）　依照本条例规定对单位处十万元以上罚款、对个人处一万元以上罚款，或者没收与罚款数额相当的违法所得的，应当告知当事人有要求举行听证的权利。
条件与规范方向核对
-/
def check_3dbf31db2e1d_40 : Rule :=
  ⟨"依照本条例规定对单位处十万元以上罚款、对个人处一万元以上罚款，或者没收与罚款数额相当的违法所得", .condition, "", .duty, "告知当事人有要求举行听证的权利"⟩
theorem rule_3dbf31db2e1d_40 (e : Evidence) :
    (review check_3dbf31db2e1d_40 e = .missing ∨ review check_3dbf31db2e1d_40 e = .prohibited) ↔
    conflict check_3dbf31db2e1d_40 e := conflict_iff check_3dbf31db2e1d_40 e
example : tests check_3dbf31db2e1d_40 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
