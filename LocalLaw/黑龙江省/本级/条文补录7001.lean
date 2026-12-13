import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第十二条（节选）　对未能提供专利证书或者专利许可合同的，举办者应当拒绝其以专利产品、专利技术的名义进场参展。
条件与规范方向核对
-/
def check_5798946539f6_12 : Rule :=
  ⟨"对未能提供专利证书或者专利许可合同", .condition, "举办者", .duty, "拒绝其以专利产品、专利技术的名义进场参展"⟩
theorem rule_5798946539f6_12 (e : Evidence) :
    (review check_5798946539f6_12 e = .missing ∨ review check_5798946539f6_12 e = .prohibited) ↔
    conflict check_5798946539f6_12 e := conflict_iff check_5798946539f6_12 e
example : tests check_5798946539f6_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第三十五条（节选）　起草的法规草案涉及两个以上部门权限的，提案人在提请审议前应当做好协调工作。
条件与规范方向核对
-/
def check_56ec4f7d4708_35 : Rule :=
  ⟨"起草的法规草案涉及两个以上部门权限", .condition, "提案人在提请审议前", .duty, "做好协调工作"⟩
theorem rule_56ec4f7d4708_35 (e : Evidence) :
    (review check_56ec4f7d4708_35 e = .missing ∨ review check_56ec4f7d4708_35 e = .prohibited) ↔
    conflict check_56ec4f7d4708_35 e := conflict_iff check_56ec4f7d4708_35 e
example : tests check_56ec4f7d4708_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第六十三条（节选）　代表在大会全体会议、代表团全体会议、分组会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_812790524f39_63 : Rule :=
  ⟨"代表在大会全体会议、代表团全体会议、分组会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十分钟，第二次不超过五分钟"⟩
theorem rule_812790524f39_63 (e : Evidence) :
    (review check_812790524f39_63 e = .missing ∨ review check_812790524f39_63 e = .prohibited) ↔
    conflict check_812790524f39_63 e := conflict_iff check_812790524f39_63 e
example : tests check_812790524f39_63 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第六十四条（节选）　主席团成员、代表团团长或者代表团推选的代表在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_812790524f39_64 : Rule :=
  ⟨"主席团成员、代表团团长或者代表团推选的代表在主席团每次会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_812790524f39_64 (e : Evidence) :
    (review check_812790524f39_64 e = .missing ∨ review check_812790524f39_64 e = .prohibited) ↔
    conflict check_812790524f39_64 e := conflict_iff check_812790524f39_64 e
example : tests check_812790524f39_64 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第十九条（节选）　职工代表不履行或者不能履行代表义务时，原选区可以罢免或者取消其代表资格，并及时补选。
事项发生阶段核对
-/
def check_6093593b1cdf_19 : Rule :=
  ⟨"职工代表不履行或者不能履行代表义务", .during, "原选区", .option, "罢免或者取消其代表资格，并及时补选"⟩
theorem rule_6093593b1cdf_19 (e : Evidence) :
    (review check_6093593b1cdf_19 e = .missing ∨ review check_6093593b1cdf_19 e = .prohibited) ↔
    conflict check_6093593b1cdf_19 e := conflict_iff check_6093593b1cdf_19 e
example : tests check_6093593b1cdf_19 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第四十三条（节选）　县级以上人民政府及其派出机构和有关部门与市场主体关于承诺给予土地政策的书面协议，符合签订时的法律法规，且市场主体已经按照协议履行全部义务，但根据现行法律法规规章、政策无法按照协议提供原土地的，应当通过补偿损失或者双方依法签订协议认可的方式予以解决。
条件与规范方向核对
-/
def check_d525f3e32ae3_43 : Rule :=
  ⟨"县级以上人民政府及其派出机构和有关部门与市场主体关于承诺给予土地政策的书面协议，符合签订时的法律法规，且市场主体已经按照协议履行全部义务，但根据现行法律法规规章、政策无法按照协议提供原土地", .condition, "", .duty, "通过补偿损失或者双方依法签订协议认可的方式予以解决"⟩
theorem rule_d525f3e32ae3_43 (e : Evidence) :
    (review check_d525f3e32ae3_43 e = .missing ∨ review check_d525f3e32ae3_43 e = .prohibited) ↔
    conflict check_d525f3e32ae3_43 e := conflict_iff check_d525f3e32ae3_43 e
example : tests check_d525f3e32ae3_43 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第十一条（节选）　用电计量装置安装后，应当经供电企业验收合格并加封，方可投入使用。
事项发生阶段核对
-/
def check_ad98c66443ab_11 : Rule :=
  ⟨"用电计量装置安装", .after, "", .duty, "经供电企业验收合格并加封，方可投入使用"⟩
theorem rule_ad98c66443ab_11 (e : Evidence) :
    (review check_ad98c66443ab_11 e = .missing ∨ review check_ad98c66443ab_11 e = .prohibited) ↔
    conflict check_ad98c66443ab_11 e := conflict_iff check_ad98c66443ab_11 e
example : tests check_ad98c66443ab_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第四十七条（节选）　因窃电原因造成供电企业财产损失或者导致他人人身、财产损害的，窃电行为人应当停止侵害、恢复原状，赔偿损失。
条件与规范方向核对
-/
def check_ad98c66443ab_47 : Rule :=
  ⟨"因窃电原因造成供电企业财产损失或者导致他人人身、财产损害", .condition, "窃电行为人", .duty, "停止侵害、恢复原状，赔偿损失"⟩
theorem rule_ad98c66443ab_47 (e : Evidence) :
    (review check_ad98c66443ab_47 e = .missing ∨ review check_ad98c66443ab_47 e = .prohibited) ↔
    conflict check_ad98c66443ab_47 e := conflict_iff check_ad98c66443ab_47 e
example : tests check_ad98c66443ab_47 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第十五条（节选）　人大常委会审议重大事项时，提请机关的负责人应当到会说明情况，回答询问。
事项发生阶段核对
-/
def check_bfd7338bf585_15 : Rule :=
  ⟨"人大常委会审议重大事项", .during, "提请机关的负责人", .duty, "到会说明情况，回答询问"⟩
theorem rule_bfd7338bf585_15 (e : Evidence) :
    (review check_bfd7338bf585_15 e = .missing ∨ review check_bfd7338bf585_15 e = .prohibited) ↔
    conflict check_bfd7338bf585_15 e := conflict_iff check_bfd7338bf585_15 e
example : tests check_bfd7338bf585_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《黑龙江省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01661e32434f01f6
原文节选
第九条（节选）　单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词；
事项发生阶段核对
-/
def check_eeac87be37d4_9 : Rule :=
  ⟨"单独宣誓", .during, "宣誓人", .duty, "左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词"⟩
theorem rule_eeac87be37d4_9 (e : Evidence) :
    (review check_eeac87be37d4_9 e = .missing ∨ review check_eeac87be37d4_9 e = .prohibited) ↔
    conflict check_eeac87be37d4_9 e := conflict_iff check_eeac87be37d4_9 e
example : tests check_eeac87be37d4_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第五十六条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_2f5df1a2147b_56 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_2f5df1a2147b_56 (e : Evidence) :
    (review check_2f5df1a2147b_56 e = .missing ∨ review check_2f5df1a2147b_56 e = .prohibited) ↔
    conflict check_2f5df1a2147b_56 e := conflict_iff check_2f5df1a2147b_56 e
example : tests check_2f5df1a2147b_56 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第二十三条（节选）　道路两侧的建筑物前，应当按照城市容貌标准的要求，选用透景、半透景的围墙、栅栏或者绿篱、花坛（池）、草坪作为分界，并保持整洁、美观；
事项发生阶段核对
-/
def check_0de4efdd2590_23 : Rule :=
  ⟨"道路两侧的建筑物", .before, "", .duty, "按照城市容貌标准的要求，选用透景、半透景的围墙、栅栏或者绿篱、花坛（池）、草坪作为分界，并保持整洁、美观"⟩
theorem rule_0de4efdd2590_23 (e : Evidence) :
    (review check_0de4efdd2590_23 e = .missing ∨ review check_0de4efdd2590_23 e = .prohibited) ↔
    conflict check_0de4efdd2590_23 e := conflict_iff check_0de4efdd2590_23 e
example : tests check_0de4efdd2590_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第三十四条（节选）　丧偶、离异的中老年妇女要求再婚的，任何人不得干涉。
条件与规范方向核对
-/
def check_2e9ac0e0265f_34 : Rule :=
  ⟨"丧偶、离异的中老年妇女要求再婚", .condition, "任何人", .ban, "干涉"⟩
theorem rule_2e9ac0e0265f_34 (e : Evidence) :
    (review check_2e9ac0e0265f_34 e = .missing ∨ review check_2e9ac0e0265f_34 e = .prohibited) ↔
    conflict check_2e9ac0e0265f_34 e := conflict_iff check_2e9ac0e0265f_34 e
example : tests check_2e9ac0e0265f_34 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第十六条（节选）　确需建设的，建设单位应当就建设项目对防洪可能产生的影响做出评价，编制洪水影响评价报告和水土保持方案大纲，提出防御洪水措施。
条件与规范方向核对
-/
def check_d2e42380659c_16 : Rule :=
  ⟨"确需建设", .condition, "建设单位", .duty, "就建设项目对防洪可能产生的影响做出评价，编制洪水影响评价报告和水土保持方案大纲，提出防御洪水措施"⟩
theorem rule_d2e42380659c_16 (e : Evidence) :
    (review check_d2e42380659c_16 e = .missing ∨ review check_d2e42380659c_16 e = .prohibited) ↔
    conflict check_d2e42380659c_16 e := conflict_iff check_d2e42380659c_16 e
example : tests check_d2e42380659c_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第二十九条（节选）　住宅建设工程项目在保修范围和保修期限内发生质量缺陷的，由建设单位先行承担保修责任，建设单位在承担保修责任后，可以向造成质量缺陷的责任方追偿。
事项发生阶段核对
-/
def check_751d72f078e2_29 : Rule :=
  ⟨"住宅建设工程项目在保修范围和保修期限内发生质量缺陷的，由建设单位先行承担保修责任，建设单位在承担保修责任", .after, "", .option, "向造成质量缺陷的责任方追偿"⟩
theorem rule_751d72f078e2_29 (e : Evidence) :
    (review check_751d72f078e2_29 e = .missing ∨ review check_751d72f078e2_29 e = .prohibited) ↔
    conflict check_751d72f078e2_29 e := conflict_iff check_751d72f078e2_29 e
example : tests check_751d72f078e2_29 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第七十八条（节选）　本条例公布后，县级以上人民政府应当明确各项规定的牵头部门和责任部门，细化工作措施，推动落实平等对待、培育扶持、创新支持、金融服务、权益保护、法治保障等促进民营经济发展壮大的政策措施。
事项发生阶段核对
-/
def check_ed5cd00fb3b2_78 : Rule :=
  ⟨"本条例公布", .after, "县级以上人民政府", .duty, "明确各项规定的牵头部门和责任部门，细化工作措施，推动落实平等对待、培育扶持、创新支持、金融服务、权益保护、法治保障等促进民营经济发展壮大的政策措施"⟩
theorem rule_ed5cd00fb3b2_78 (e : Evidence) :
    (review check_ed5cd00fb3b2_78 e = .missing ∨ review check_ed5cd00fb3b2_78 e = .prohibited) ↔
    conflict check_ed5cd00fb3b2_78 e := conflict_iff check_ed5cd00fb3b2_78 e
example : tests check_ed5cd00fb3b2_78 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第四十四条（节选）　受援人凭法律援助机构提供的有效文书申请办理公证、司法鉴定的，公证机构、司法鉴定机构受理后应当减收或者免收公证费、鉴定费。
条件与规范方向核对
-/
def check_f3f7af0b30d0_44 : Rule :=
  ⟨"受援人凭法律援助机构提供的有效文书申请办理公证、司法鉴定", .condition, "公证机构、司法鉴定机构受理后", .duty, "减收或者免收公证费、鉴定费"⟩
theorem rule_f3f7af0b30d0_44 (e : Evidence) :
    (review check_f3f7af0b30d0_44 e = .missing ∨ review check_f3f7af0b30d0_44 e = .prohibited) ↔
    conflict check_f3f7af0b30d0_44 e := conflict_iff check_f3f7af0b30d0_44 e
example : tests check_f3f7af0b30d0_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第十五条（节选）　经营者以广告、产品说明、实物样品或者通知、声明、店堂告示等方式，明示商品或者服务的质量、价格、售后责任等内容的，应当保证其提供的商品或者服务的质量、价格、售后责任等与明示内容一致。
条件与规范方向核对
-/
def check_5f56872ff003_15 : Rule :=
  ⟨"经营者以广告、产品说明、实物样品或者通知、声明、店堂告示等方式，明示商品或者服务的质量、价格、售后责任等内容", .condition, "", .duty, "保证其提供的商品或者服务的质量、价格、售后责任等与明示内容一致"⟩
theorem rule_5f56872ff003_15 (e : Evidence) :
    (review check_5f56872ff003_15 e = .missing ∨ review check_5f56872ff003_15 e = .prohibited) ↔
    conflict check_5f56872ff003_15 e := conflict_iff check_5f56872ff003_15 e
example : tests check_5f56872ff003_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第十二条（节选）　违反本条例，擅自生产、经营清真食品的，县级以上民族事务行政主管部门可以建议市场监督管理部门依法处理。
条件与规范方向核对
-/
def check_08b29f66ad82_12 : Rule :=
  ⟨"违反本条例，擅自生产、经营清真食品", .condition, "县级以上民族事务行政主管部门", .option, "建议市场监督管理部门依法处理"⟩
theorem rule_08b29f66ad82_12 (e : Evidence) :
    (review check_08b29f66ad82_12 e = .missing ∨ review check_08b29f66ad82_12 e = .prohibited) ↔
    conflict check_08b29f66ad82_12 e := conflict_iff check_08b29f66ad82_12 e
example : tests check_08b29f66ad82_12 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第二十九条（节选）　在电力设施保护区及其周边从事生产经营活动，可能造成电力设施危及他人人身安全的，生产经营者应当设立并维护安全警示标志。
条件与规范方向核对
-/
def check_6609f2a8cf6b_29 : Rule :=
  ⟨"在电力设施保护区及其周边从事生产经营活动，可能造成电力设施危及他人人身安全", .condition, "生产经营者", .duty, "设立并维护安全警示标志"⟩
theorem rule_6609f2a8cf6b_29 (e : Evidence) :
    (review check_6609f2a8cf6b_29 e = .missing ∨ review check_6609f2a8cf6b_29 e = .prohibited) ↔
    conflict check_6609f2a8cf6b_29 e := conflict_iff check_6609f2a8cf6b_29 e
example : tests check_6609f2a8cf6b_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第三十七条（节选）　在接到电梯制造、维护保养以及特种设备检验机构等单位的报告后，负责特种设备安全监督管理的部门应当采取必要的措施及时予以处理。
事项发生阶段核对
-/
def check_d706d33accc0_37 : Rule :=
  ⟨"在接到电梯制造、维护保养以及特种设备检验机构等单位的报告", .after, "负责特种设备安全监督管理的部门", .duty, "采取必要的措施及时予以处理"⟩
theorem rule_d706d33accc0_37 (e : Evidence) :
    (review check_d706d33accc0_37 e = .missing ∨ review check_d706d33accc0_37 e = .prohibited) ↔
    conflict check_d706d33accc0_37 e := conflict_iff check_d706d33accc0_37 e
example : tests check_d706d33accc0_37 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第二十一条（节选）　种猪、晚阉猪和奶公牛犊产品出厂（场）时，畜禽定点屠宰厂（场）应当加盖专用检验标志。
事项发生阶段核对
-/
def check_3ad135230c5a_21 : Rule :=
  ⟨"种猪、晚阉猪和奶公牛犊产品出厂（场）", .during, "畜禽定点屠宰厂（场）", .duty, "加盖专用检验标志"⟩
theorem rule_3ad135230c5a_21 (e : Evidence) :
    (review check_3ad135230c5a_21 e = .missing ∨ review check_3ad135230c5a_21 e = .prohibited) ↔
    conflict check_3ad135230c5a_21 e := conflict_iff check_3ad135230c5a_21 e
example : tests check_3ad135230c5a_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第十六条（节选）　特殊情况下，由于控制水源或者大量引水造成突然断流、减流或者加大流量影响通航的，建设单位应当事先报告航务管理机构，并采取相应的工程措施，防止造成航行事故。
条件与规范方向核对
-/
def check_05babb19b552_16 : Rule :=
  ⟨"特殊情况下，由于控制水源或者大量引水造成突然断流、减流或者加大流量影响通航", .condition, "建设单位", .duty, "事先报告航务管理机构，并采取相应的工程措施，防止造成航行事故"⟩
theorem rule_05babb19b552_16 (e : Evidence) :
    (review check_05babb19b552_16 e = .missing ∨ review check_05babb19b552_16 e = .prohibited) ↔
    conflict check_05babb19b552_16 e := conflict_iff check_05babb19b552_16 e
example : tests check_05babb19b552_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第七十一条（节选）　行人遇有障碍无法正常通行借用车行道时，车辆应当避让。
事项发生阶段核对
-/
def check_d3f68cd1e21b_71 : Rule :=
  ⟨"行人遇有障碍无法正常通行借用车行道", .during, "车辆", .duty, "避让"⟩
theorem rule_d3f68cd1e21b_71 (e : Evidence) :
    (review check_d3f68cd1e21b_71 e = .missing ∨ review check_d3f68cd1e21b_71 e = .prohibited) ↔
    conflict check_d3f68cd1e21b_71 e := conflict_iff check_d3f68cd1e21b_71 e
example : tests check_d3f68cd1e21b_71 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第七十三条（节选）　因施工半幅封闭道路时，机动车应当按照指示标志驶入对向车道；
事项发生阶段核对
-/
def check_d3f68cd1e21b_73 : Rule :=
  ⟨"因施工半幅封闭道路", .during, "机动车", .duty, "按照指示标志驶入对向车道"⟩
theorem rule_d3f68cd1e21b_73 (e : Evidence) :
    (review check_d3f68cd1e21b_73 e = .missing ∨ review check_d3f68cd1e21b_73 e = .prohibited) ↔
    conflict check_d3f68cd1e21b_73 e := conflict_iff check_d3f68cd1e21b_73 e
example : tests check_d3f68cd1e21b_73 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第四十八条（节选）　人力资源和社会保障行政部门工作人员违反本条例规定，不履行法定职责的，应当依法给予行政处分。
条件与规范方向核对
-/
def check_13379cd1c1cf_48 : Rule :=
  ⟨"人力资源和社会保障行政部门工作人员违反本条例规定，不履行法定职责", .condition, "", .duty, "依法给予行政处分"⟩
theorem rule_13379cd1c1cf_48 (e : Evidence) :
    (review check_13379cd1c1cf_48 e = .missing ∨ review check_13379cd1c1cf_48 e = .prohibited) ↔
    conflict check_13379cd1c1cf_48 e := conflict_iff check_13379cd1c1cf_48 e
example : tests check_13379cd1c1cf_48 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第四十八条（节选）　在餐饮服务场所以外举办群体性聚餐活动的，举办者、承办者和群体性聚餐专业加工服务者应当保证食品安全，依法对聚餐活动的食品安全负责。
条件与规范方向核对
-/
def check_0060519ef94d_48 : Rule :=
  ⟨"在餐饮服务场所以外举办群体性聚餐活动", .condition, "举办者、承办者和群体性聚餐专业加工服务者", .duty, "保证食品安全，依法对聚餐活动的食品安全负责"⟩
theorem rule_0060519ef94d_48 (e : Evidence) :
    (review check_0060519ef94d_48 e = .missing ∨ review check_0060519ef94d_48 e = .prohibited) ↔
    conflict check_0060519ef94d_48 e := conflict_iff check_0060519ef94d_48 e
example : tests check_0060519ef94d_48 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
