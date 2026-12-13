import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第四十一条（节选）　因终止、解除劳动关系或者其他原因离开单位的人员，在离开单位前，应当将已经完成或者正在进行的与职务发明创造有关的实验材料、试验记录、样品样机以及其他不对外公开的技术资料，交还单位。
事项发生阶段核对
-/
def check_a0df11f840b3_41 : Rule :=
  ⟨"因终止、解除劳动关系或者其他原因离开单位的人员，在离开单位", .before, "", .duty, "将已经完成或者正在进行的与职务发明创造有关的实验材料、试验记录、样品样机以及其他不对外公开的技术资料，交还单位"⟩
theorem rule_a0df11f840b3_41 (e : Evidence) :
    (review check_a0df11f840b3_41 e = .missing ∨ review check_a0df11f840b3_41 e = .prohibited) ↔
    conflict check_a0df11f840b3_41 e := conflict_iff check_a0df11f840b3_41 e
example : tests check_a0df11f840b3_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第五十四条（节选）　法律、法规规定以工程合同价款作为罚款基数的，工程合同价款可以根据违法行为直接涉及或者可能影响的分项工程、分部工程、单位工程或者标段工程范围确定。
条件与规范方向核对
-/
def check_27bf1934bd0d_54 : Rule :=
  ⟨"法律、法规规定以工程合同价款作为罚款基数", .condition, "工程合同价款", .option, "根据违法行为直接涉及或者可能影响的分项工程、分部工程、单位工程或者标段工程范围确定"⟩
theorem rule_27bf1934bd0d_54 (e : Evidence) :
    (review check_27bf1934bd0d_54 e = .missing ∨ review check_27bf1934bd0d_54 e = .prohibited) ↔
    conflict check_27bf1934bd0d_54 e := conflict_iff check_27bf1934bd0d_54 e
example : tests check_27bf1934bd0d_54 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第十七条（节选）　常务委员会会议审议议案时，提议案机关的负责人或者提案人应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_5b9d75f7c1e4_17 : Rule :=
  ⟨"常务委员会会议审议议案", .during, "提议案机关的负责人或者提案人", .duty, "到会听取意见，回答询问"⟩
theorem rule_5b9d75f7c1e4_17 (e : Evidence) :
    (review check_5b9d75f7c1e4_17 e = .missing ∨ review check_5b9d75f7c1e4_17 e = .prohibited) ↔
    conflict check_5b9d75f7c1e4_17 e := conflict_iff check_5b9d75f7c1e4_17 e
example : tests check_5b9d75f7c1e4_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第六十三条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言的，每次会议每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_c00bf9c04d49_63 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言", .condition, "每次会议每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_c00bf9c04d49_63 (e : Evidence) :
    (review check_c00bf9c04d49_63 e = .missing ∨ review check_c00bf9c04d49_63 e = .prohibited) ↔
    conflict check_c00bf9c04d49_63 e := conflict_iff check_c00bf9c04d49_63 e
example : tests check_c00bf9c04d49_63 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第三十一条（节选）　因窃电造成供电企业供电设施损坏的，或者导致他人人身、财产权益受到侵害的，窃电者应当停止侵害，依法承担赔偿责任。
条件与规范方向核对
-/
def check_d0bce740ef96_31 : Rule :=
  ⟨"因窃电造成供电企业供电设施损坏的，或者导致他人人身、财产权益受到侵害", .condition, "窃电者", .duty, "停止侵害，依法承担赔偿责任"⟩
theorem rule_d0bce740ef96_31 (e : Evidence) :
    (review check_d0bce740ef96_31 e = .missing ∨ review check_d0bce740ef96_31 e = .prohibited) ↔
    conflict check_d0bce740ef96_31 e := conflict_iff check_d0bce740ef96_31 e
example : tests check_d0bce740ef96_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第四十一条（节选）　国家安全机关依法调查间谍行为时，邮政、货运、快递、仓储等有关单位和电信业务经营者、互联网服务提供者及其工作人员应当提供与反间谍工作有关的文件、数据、资料、物品以及技术等必要的支持和协助。
事项发生阶段核对
-/
def check_a2d805f53855_41 : Rule :=
  ⟨"国家安全机关依法调查间谍行为", .during, "邮政、货运、快递、仓储等有关单位和电信业务经营者、互联网服务提供者及其工作人员", .duty, "提供与反间谍工作有关的文件、数据、资料、物品以及技术等必要的支持和协助"⟩
theorem rule_a2d805f53855_41 (e : Evidence) :
    (review check_a2d805f53855_41 e = .missing ∨ review check_a2d805f53855_41 e = .prohibited) ↔
    conflict check_a2d805f53855_41 e := conflict_iff check_a2d805f53855_41 e
example : tests check_a2d805f53855_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第二十九条（节选）　各政党、各人民团体和选民十人以上联名提名的代表候选人的人数符合差额比例时，都应当列入正式代表候选人名单。
事项发生阶段核对
-/
def check_a29e12877af3_29 : Rule :=
  ⟨"各政党、各人民团体和选民十人以上联名提名的代表候选人的人数符合差额比例", .during, "都", .duty, "列入正式代表候选人名单"⟩
theorem rule_a29e12877af3_29 (e : Evidence) :
    (review check_a29e12877af3_29 e = .missing ∨ review check_a29e12877af3_29 e = .prohibited) ↔
    conflict check_a29e12877af3_29 e := conflict_iff check_a29e12877af3_29 e
example : tests check_a29e12877af3_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文节选
第十一条（节选）　常务委员会会议审议重大事项时，提请机关的负责人或者提案人应当到会说明情况，回答询问。
事项发生阶段核对
-/
def check_fb2e093ab1c9_11 : Rule :=
  ⟨"常务委员会会议审议重大事项", .during, "提请机关的负责人或者提案人", .duty, "到会说明情况，回答询问"⟩
theorem rule_fb2e093ab1c9_11 (e : Evidence) :
    (review check_fb2e093ab1c9_11 e = .missing ∨ review check_fb2e093ab1c9_11 e = .prohibited) ↔
    conflict check_fb2e093ab1c9_11 e := conflict_iff check_fb2e093ab1c9_11 e
example : tests check_fb2e093ab1c9_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第二十四条（节选）　配套的地质灾害治理工程未经验收或者经验收不合格的，主体工程不得投入生产或者使用。
条件与规范方向核对
-/
def check_7ae6630cecfb_24 : Rule :=
  ⟨"配套的地质灾害治理工程未经验收或者经验收不合格", .condition, "主体工程", .ban, "投入生产或者使用"⟩
theorem rule_7ae6630cecfb_24 (e : Evidence) :
    (review check_7ae6630cecfb_24 e = .missing ∨ review check_7ae6630cecfb_24 e = .prohibited) ↔
    conflict check_7ae6630cecfb_24 e := conflict_iff check_7ae6630cecfb_24 e
example : tests check_7ae6630cecfb_24 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第二十五条（节选）　地质灾害易发区内的村（居）民建房，需要就地质灾害预防等事项向县级人民政府地质灾害防治、住房和城乡建设等部门进行技术咨询的，有关部门应当为其建房提供技术咨询服务。
条件与规范方向核对
-/
def check_7ae6630cecfb_25 : Rule :=
  ⟨"地质灾害易发区内的村（居）民建房，需要就地质灾害预防等事项向县级人民政府地质灾害防治、住房和城乡建设等部门进行技术咨询", .condition, "有关部门", .duty, "为其建房提供技术咨询服务"⟩
theorem rule_7ae6630cecfb_25 (e : Evidence) :
    (review check_7ae6630cecfb_25 e = .missing ∨ review check_7ae6630cecfb_25 e = .prohibited) ↔
    conflict check_7ae6630cecfb_25 e := conflict_iff check_7ae6630cecfb_25 e
example : tests check_7ae6630cecfb_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第四十二条（节选）　避让搬迁的村（居）民签订搬迁安置协议，得到安置后，不得返迁。
事项发生阶段核对
-/
def check_7ae6630cecfb_42 : Rule :=
  ⟨"避让搬迁的村（居）民签订搬迁安置协议，得到安置", .after, "", .ban, "返迁"⟩
theorem rule_7ae6630cecfb_42 (e : Evidence) :
    (review check_7ae6630cecfb_42 e = .missing ∨ review check_7ae6630cecfb_42 e = .prohibited) ↔
    conflict check_7ae6630cecfb_42 e := conflict_iff check_7ae6630cecfb_42 e
example : tests check_7ae6630cecfb_42 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .prohibited] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第四十条（节选）　《中华人民共和国城镇国有土地使用权出让和转让暂行条例》施行后，转让、出租、抵押土地使用权未办理权属登记的，自本条例施行之日起三个月内必须按本条例规定办理权属登记，补办有关手续。
条件与规范方向核对
-/
def check_0a05f7f7fd9a_40 : Rule :=
  ⟨"《中华人民共和国城镇国有土地使用权出让和转让暂行条例》施行后，转让、出租、抵押土地使用权未办理权属登记", .condition, "自本条例施行之日起三个月内", .duty, "按本条例规定办理权属登记，补办有关手续"⟩
theorem rule_0a05f7f7fd9a_40 (e : Evidence) :
    (review check_0a05f7f7fd9a_40 e = .missing ∨ review check_0a05f7f7fd9a_40 e = .prohibited) ↔
    conflict check_0a05f7f7fd9a_40 e := conflict_iff check_0a05f7f7fd9a_40 e
example : tests check_0a05f7f7fd9a_40 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第三十二条（节选）　当江河、湖泊的水情将要超过保证水位或者安全流量，水库水位接近设计洪水位或者防洪工程设施发生重大险情时，有关县级以上人民政府防汛指挥机构可以宣布进入紧急防汛期。
事项发生阶段核对
-/
def check_b5d1a5ca8b9e_32 : Rule :=
  ⟨"当江河、湖泊的水情将要超过保证水位或者安全流量，水库水位接近设计洪水位或者防洪工程设施发生重大险情", .during, "有关县级以上人民政府防汛指挥机构", .option, "宣布进入紧急防汛期"⟩
theorem rule_b5d1a5ca8b9e_32 (e : Evidence) :
    (review check_b5d1a5ca8b9e_32 e = .missing ∨ review check_b5d1a5ca8b9e_32 e = .prohibited) ↔
    conflict check_b5d1a5ca8b9e_32 e := conflict_iff check_b5d1a5ca8b9e_32 e
example : tests check_b5d1a5ca8b9e_32 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

/- 《江西省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920aa7502e2472
原文节选
第十条（节选）　单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。
事项发生阶段核对
-/
def check_0244fceb1a24_10 : Rule :=
  ⟨"单独宣誓", .during, "宣誓人", .duty, "左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词"⟩
theorem rule_0244fceb1a24_10 (e : Evidence) :
    (review check_0244fceb1a24_10 e = .missing ∨ review check_0244fceb1a24_10 e = .prohibited) ↔
    conflict check_0244fceb1a24_10 e := conflict_iff check_0244fceb1a24_10 e
example : tests check_0244fceb1a24_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第二十九条（节选）　发布虚假广告，欺骗或者误导消费者，使消费者合法权益受到损害的，消费者有权依照《中华人民共和国广告法》第三十八条的规定要求赔偿；
条件与规范方向核对
-/
def check_c1007b3c4dc5_29 : Rule :=
  ⟨"发布虚假广告，欺骗或者误导消费者，使消费者合法权益受到损害", .condition, "消费者", .right, "依照《中华人民共和国广告法》第三十八条的规定要求赔偿"⟩
theorem rule_c1007b3c4dc5_29 (e : Evidence) :
    (review check_c1007b3c4dc5_29 e = .missing ∨ review check_c1007b3c4dc5_29 e = .prohibited) ↔
    conflict check_c1007b3c4dc5_29 e := conflict_iff check_c1007b3c4dc5_29 e
example : tests check_c1007b3c4dc5_29 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第十八条（节选）　对违法设立政府非税收入项目、扩大执收范围、提高执收标准、改变执收期限以及违法使用票据执收政府非税收入的，缴款人有权拒绝缴纳并向有关监督管理部门举报。
条件与规范方向核对
-/
def check_1034aad14dff_18 : Rule :=
  ⟨"对违法设立政府非税收入项目、扩大执收范围、提高执收标准、改变执收期限以及违法使用票据执收政府非税收入", .condition, "缴款人", .right, "拒绝缴纳并向有关监督管理部门举报"⟩
theorem rule_1034aad14dff_18 (e : Evidence) :
    (review check_1034aad14dff_18 e = .missing ∨ review check_1034aad14dff_18 e = .prohibited) ↔
    conflict check_1034aad14dff_18 e := conflict_iff check_1034aad14dff_18 e
example : tests check_1034aad14dff_18 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第二条（节选）　两个以上自然村联合设立村民委员会的，其成员分布应当考虑村落状况。
条件与规范方向核对
-/
def check_996a48c15d98_2 : Rule :=
  ⟨"两个以上自然村联合设立村民委员会", .condition, "其成员分布", .duty, "考虑村落状况"⟩
theorem rule_996a48c15d98_2 (e : Evidence) :
    (review check_996a48c15d98_2 e = .missing ∨ review check_996a48c15d98_2 e = .prohibited) ↔
    conflict check_996a48c15d98_2 e := conflict_iff check_996a48c15d98_2 e
example : tests check_996a48c15d98_2 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第十三条（节选）　已在户籍所在村或者居住村登记参加选举的，不得再参加其他村的村民委员会选举。
条件与规范方向核对
-/
def check_996a48c15d98_13 : Rule :=
  ⟨"已在户籍所在村或者居住村登记参加选举", .condition, "", .ban, "再参加其他村的村民委员会选举"⟩
theorem rule_996a48c15d98_13 (e : Evidence) :
    (review check_996a48c15d98_13 e = .missing ∨ review check_996a48c15d98_13 e = .prohibited) ↔
    conflict check_996a48c15d98_13 e := conflict_iff check_996a48c15d98_13 e
example : tests check_996a48c15d98_13 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第五十条（节选）　有关单位需要补建过船设施，改建或者拆除碍航建筑物，清除航道淤积，恢复通航条件的，有关人民政府应当予以政策支持。
条件与规范方向核对
-/
def check_44737141bb83_50 : Rule :=
  ⟨"有关单位需要补建过船设施，改建或者拆除碍航建筑物，清除航道淤积，恢复通航条件", .condition, "有关人民政府", .duty, "予以政策支持"⟩
theorem rule_44737141bb83_50 (e : Evidence) :
    (review check_44737141bb83_50 e = .missing ∨ review check_44737141bb83_50 e = .prohibited) ↔
    conflict check_44737141bb83_50 e := conflict_iff check_44737141bb83_50 e
example : tests check_44737141bb83_50 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第四十六条（节选）　开发利用湖泊资源，造成环境污染和自然资源破坏的，开发利用者应当承担整治恢复责任。
条件与规范方向核对
-/
def check_9fd83f97aa05_46 : Rule :=
  ⟨"开发利用湖泊资源，造成环境污染和自然资源破坏", .condition, "开发利用者", .duty, "承担整治恢复责任"⟩
theorem rule_9fd83f97aa05_46 (e : Evidence) :
    (review check_9fd83f97aa05_46 e = .missing ∨ review check_9fd83f97aa05_46 e = .prohibited) ↔
    conflict check_9fd83f97aa05_46 e := conflict_iff check_9fd83f97aa05_46 e
example : tests check_9fd83f97aa05_46 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第七十九条（节选）　本条例施行前已实施物业管理且符合本条例关于召开业主大会、选举业主委员会条件的物业管理区域，尚未组织召开业主大会、选举产生业主委员会的，应当在本条例施行后六个月内组织召开业主大会、选举产生业主委员会。
条件与规范方向核对
-/
def check_6f620ce6e5e2_79 : Rule :=
  ⟨"本条例施行前已实施物业管理且符合本条例关于召开业主大会、选举业主委员会条件的物业管理区域，尚未组织召开业主大会、选举产生业主委员会", .condition, "", .duty, "在本条例施行后六个月内组织召开业主大会、选举产生业主委员会"⟩
theorem rule_6f620ce6e5e2_79 (e : Evidence) :
    (review check_6f620ce6e5e2_79 e = .missing ∨ review check_6f620ce6e5e2_79 e = .prohibited) ↔
    conflict check_6f620ce6e5e2_79 e := conflict_iff check_6f620ce6e5e2_79 e
example : tests check_6f620ce6e5e2_79 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第四十二条（节选）　常务委员会分组会议或者联组会议审议法规案时，提案人应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_797d3d25c0f4_42 : Rule :=
  ⟨"常务委员会分组会议或者联组会议审议法规案", .during, "提案人", .duty, "到会听取意见，回答询问"⟩
theorem rule_797d3d25c0f4_42 (e : Evidence) :
    (review check_797d3d25c0f4_42 e = .missing ∨ review check_797d3d25c0f4_42 e = .prohibited) ↔
    conflict check_797d3d25c0f4_42 e := conflict_iff check_797d3d25c0f4_42 e
example : tests check_797d3d25c0f4_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第三十七条（节选）　在考核鉴定过程中，参加考核鉴定的人员有违反考场纪律行为的，考评人员可以视情节轻重，给予警告、中止考核鉴定或者宣布成绩无效，并将处理结果填写在考场记录上。
条件与规范方向核对
-/
def check_1ca409835cf5_37 : Rule :=
  ⟨"在考核鉴定过程中，参加考核鉴定的人员有违反考场纪律行为", .condition, "考评人员", .option, "视情节轻重，给予警告、中止考核鉴定或者宣布成绩无效，并将处理结果填写在考场记录上"⟩
theorem rule_1ca409835cf5_37 (e : Evidence) :
    (review check_1ca409835cf5_37 e = .missing ∨ review check_1ca409835cf5_37 e = .prohibited) ↔
    conflict check_1ca409835cf5_37 e := conflict_iff check_1ca409835cf5_37 e
example : tests check_1ca409835cf5_37 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第三十条（节选）　原有企业实行股份合作制改组时，国有资产可以由职工出资购买或者实行有偿租赁，企业向发租方缴纳约定租金。
事项发生阶段核对
-/
def check_05dc7d1961b0_30 : Rule :=
  ⟨"原有企业实行股份合作制改组", .during, "国有资产", .option, "由职工出资购买或者实行有偿租赁，企业向发租方缴纳约定租金"⟩
theorem rule_05dc7d1961b0_30 (e : Evidence) :
    (review check_05dc7d1961b0_30 e = .missing ∨ review check_05dc7d1961b0_30 e = .prohibited) ↔
    conflict check_05dc7d1961b0_30 e := conflict_iff check_05dc7d1961b0_30 e
example : tests check_05dc7d1961b0_30 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第八十一条（节选）　发生较大及以上道路运输安全事故的，在事故责任认定前，道路运输经营者应当停止事故车辆运营。
事项发生阶段核对
-/
def check_27675f8628bd_81 : Rule :=
  ⟨"发生较大及以上道路运输安全事故的，在事故责任认定", .before, "道路运输经营者", .duty, "停止事故车辆运营"⟩
theorem rule_27675f8628bd_81 (e : Evidence) :
    (review check_27675f8628bd_81 e = .missing ∨ review check_27675f8628bd_81 e = .prohibited) ↔
    conflict check_27675f8628bd_81 e := conflict_iff check_27675f8628bd_81 e
example : tests check_27675f8628bd_81 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第十九条（节选）　遗体捐献完成后，省红十字会应当向捐献执行人出具遗体捐献证明，颁发荣誉证书；
事项发生阶段核对
-/
def check_81daaf1c6ef2_19 : Rule :=
  ⟨"遗体捐献完成", .after, "省红十字会", .duty, "向捐献执行人出具遗体捐献证明，颁发荣誉证书"⟩
theorem rule_81daaf1c6ef2_19 (e : Evidence) :
    (review check_81daaf1c6ef2_19 e = .missing ∨ review check_81daaf1c6ef2_19 e = .prohibited) ↔
    conflict check_81daaf1c6ef2_19 e := conflict_iff check_81daaf1c6ef2_19 e
example : tests check_81daaf1c6ef2_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第三十三条（节选）　因签订和履行集体合同发生争议时，双方在协调处理过程中应当维护企业正常的生产经营和工作秩序。
事项发生阶段核对
-/
def check_a9f5c93d8fb4_33 : Rule :=
  ⟨"因签订和履行集体合同发生争议", .during, "双方在协调处理过程中", .duty, "维护企业正常的生产经营和工作秩序"⟩
theorem rule_a9f5c93d8fb4_33 (e : Evidence) :
    (review check_a9f5c93d8fb4_33 e = .missing ∨ review check_a9f5c93d8fb4_33 e = .prohibited) ↔
    conflict check_a9f5c93d8fb4_33 e := conflict_iff check_a9f5c93d8fb4_33 e
example : tests check_a9f5c93d8fb4_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第五十三条（节选）　县级以上人民代表大会常务委员会听取和审议审计工作报告、专项审计工作报告及审计查出问题整改情况报告时，本级人民政府审计机关和有关被审计单位负责人应当到会听取审议意见，接受询问。
事项发生阶段核对
-/
def check_3bed69c150c6_53 : Rule :=
  ⟨"县级以上人民代表大会常务委员会听取和审议审计工作报告、专项审计工作报告及审计查出问题整改情况报告", .during, "本级人民政府审计机关和有关被审计单位负责人", .duty, "到会听取审议意见，接受询问"⟩
theorem rule_3bed69c150c6_53 (e : Evidence) :
    (review check_3bed69c150c6_53 e = .missing ∨ review check_3bed69c150c6_53 e = .prohibited) ↔
    conflict check_3bed69c150c6_53 e := conflict_iff check_3bed69c150c6_53 e
example : tests check_3bed69c150c6_53 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
