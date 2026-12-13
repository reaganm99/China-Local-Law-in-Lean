import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第二十六条（节选）　因终止、解除劳动关系或者其他原因离开单位的人员，在离开单位前，应当将已经完成或者正在进行的与职务发明创造有关的实验材料、试验记录、样品样机以及其他不对外公开的技术资料，交还单位。
事项发生阶段核对
-/
def check_7a93a91a588b_26 : Rule :=
  ⟨"因终止、解除劳动关系或者其他原因离开单位的人员，在离开单位", .before, "", .duty, "将已经完成或者正在进行的与职务发明创造有关的实验材料、试验记录、样品样机以及其他不对外公开的技术资料，交还单位"⟩
theorem rule_7a93a91a588b_26 (e : Evidence) :
    (review check_7a93a91a588b_26 e = .missing ∨ review check_7a93a91a588b_26 e = .prohibited) ↔
    conflict check_7a93a91a588b_26 e := conflict_iff check_7a93a91a588b_26 e
example : tests check_7a93a91a588b_26 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第十六条（节选）　省人民代表大会常务委员会审查省人民政府关于省级财政决算，以及全省国民经济、社会发展计划和财政预算调整方案的报告前，财政经济委员会应当对报告进行初步审查，向常务委员会提出审查结果报告。
事项发生阶段核对
-/
def check_e2fabd448f96_16 : Rule :=
  ⟨"省人民代表大会常务委员会审查省人民政府关于省级财政决算，以及全省国民经济、社会发展计划和财政预算调整方案的报告", .before, "财政经济委员会", .duty, "对报告进行初步审查，向常务委员会提出审查结果报告"⟩
theorem rule_e2fabd448f96_16 (e : Evidence) :
    (review check_e2fabd448f96_16 e = .missing ∨ review check_e2fabd448f96_16 e = .prohibited) ↔
    conflict check_e2fabd448f96_16 e := conflict_iff check_e2fabd448f96_16 e
example : tests check_e2fabd448f96_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第八条（节选）　常务委员会举行会议前，常务委员会组成人员应当围绕即将审议的议案和报告开展调查研究，广泛听取人民群众意见，做好审议发言准备。
事项发生阶段核对
-/
def check_4ed353778875_8 : Rule :=
  ⟨"常务委员会举行会议", .before, "常务委员会组成人员", .duty, "围绕即将审议的议案和报告开展调查研究，广泛听取人民群众意见，做好审议发言准备"⟩
theorem rule_4ed353778875_8 (e : Evidence) :
    (review check_4ed353778875_8 e = .missing ∨ review check_4ed353778875_8 e = .prohibited) ↔
    conflict check_4ed353778875_8 e := conflict_iff check_4ed353778875_8 e
example : tests check_4ed353778875_8 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第六十四条（节选）　代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_294b2a91c307_64 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十分钟，第二次不超过五分钟"⟩
theorem rule_294b2a91c307_64 (e : Evidence) :
    (review check_294b2a91c307_64 e = .missing ∨ review check_294b2a91c307_64 e = .prohibited) ↔
    conflict check_294b2a91c307_64 e := conflict_iff check_294b2a91c307_64 e
example : tests check_294b2a91c307_64 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第三十条（节选）　违反本条例的规定，在企业民主管理活动中，企业妨碍、阻挠工会履行职责的，地方总工会有权要求其改正；
条件与规范方向核对
-/
def check_ae37a3ab3520_30 : Rule :=
  ⟨"违反本条例的规定，在企业民主管理活动中，企业妨碍、阻挠工会履行职责", .condition, "地方总工会", .right, "要求其改正"⟩
theorem rule_ae37a3ab3520_30 (e : Evidence) :
    (review check_ae37a3ab3520_30 e = .missing ∨ review check_ae37a3ab3520_30 e = .prohibited) ↔
    conflict check_ae37a3ab3520_30 e := conflict_iff check_ae37a3ab3520_30 e
example : tests check_ae37a3ab3520_30 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第七十二条（节选）　在依法制止、查处违法行为过程中，对拒绝接受超限超载检测、缴纳交通规费，超载车辆拒绝卸载、驳载，或者严重损坏公路拒绝赔偿的，必要时交通运输主管部门可以责令其暂停行驶，到指定的交通运输主管部门接受处理。
条件与规范方向核对
-/
def check_e1ae4f51926f_72 : Rule :=
  ⟨"在依法制止、查处违法行为过程中，对拒绝接受超限超载检测、缴纳交通规费，超载车辆拒绝卸载、驳载，或者严重损坏公路拒绝赔偿", .condition, "必要时交通运输主管部门", .option, "责令其暂停行驶，到指定的交通运输主管部门接受处理"⟩
theorem rule_e1ae4f51926f_72 (e : Evidence) :
    (review check_e1ae4f51926f_72 e = .missing ∨ review check_e1ae4f51926f_72 e = .prohibited) ↔
    conflict check_e1ae4f51926f_72 e := conflict_iff check_e1ae4f51926f_72 e
example : tests check_e1ae4f51926f_72 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第二十八条（节选）　对违法征地、占地，擅自扩大征地、占地范围，或者未按时足额支付补偿费的，承包户有权拒绝交地。
条件与规范方向核对
-/
def check_39d80c234802_28 : Rule :=
  ⟨"对违法征地、占地，擅自扩大征地、占地范围，或者未按时足额支付补偿费", .condition, "承包户", .right, "拒绝交地"⟩
theorem rule_39d80c234802_28 (e : Evidence) :
    (review check_39d80c234802_28 e = .missing ∨ review check_39d80c234802_28 e = .prohibited) ↔
    conflict check_39d80c234802_28 e := conflict_iff check_39d80c234802_28 e
example : tests check_39d80c234802_28 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第三十三条（节选）　因土地承包经营发生纠纷当事人直接向人民法院起诉的，当事人对农村土地承包仲裁委员会作出的仲裁裁决不服向人民法院起诉的，当事人申请人民法院执行生效的仲裁裁决的，人民法院应当受理。
条件与规范方向核对
-/
def check_39d80c234802_33 : Rule :=
  ⟨"因土地承包经营发生纠纷当事人直接向人民法院起诉的，当事人对农村土地承包仲裁委员会作出的仲裁裁决不服向人民法院起诉的，当事人申请人民法院执行生效的仲裁裁决", .condition, "人民法院", .duty, "受理"⟩
theorem rule_39d80c234802_33 (e : Evidence) :
    (review check_39d80c234802_33 e = .missing ∨ review check_39d80c234802_33 e = .prohibited) ↔
    conflict check_39d80c234802_33 e := conflict_iff check_39d80c234802_33 e
example : tests check_39d80c234802_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第五十五条（节选）　劳动者违反本条例规定，解除或者终止劳动合同时，未归还用人单位的财物、技术资料等，或者未根据用人单位规章制度、双方约定办理工作交接手续的，应当依法承担赔偿责任。
条件与规范方向核对
-/
def check_8878110c6bcf_55 : Rule :=
  ⟨"劳动者违反本条例规定，解除或者终止劳动合同时，未归还用人单位的财物、技术资料等，或者未根据用人单位规章制度、双方约定办理工作交接手续", .condition, "", .duty, "依法承担赔偿责任"⟩
theorem rule_8878110c6bcf_55 (e : Evidence) :
    (review check_8878110c6bcf_55 e = .missing ∨ review check_8878110c6bcf_55 e = .prohibited) ↔
    conflict check_8878110c6bcf_55 e := conflict_iff check_8878110c6bcf_55 e
example : tests check_8878110c6bcf_55 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第十三条（节选）　如果其任职机构名称变更的，原提请机关应当提请人大常委会任免其相应职务。
条件与规范方向核对
-/
def check_b945cfbd49e3_13 : Rule :=
  ⟨"如果其任职机构名称变更", .condition, "原提请机关", .duty, "提请人大常委会任免其相应职务"⟩
theorem rule_b945cfbd49e3_13 (e : Evidence) :
    (review check_b945cfbd49e3_13 e = .missing ∨ review check_b945cfbd49e3_13 e = .prohibited) ↔
    conflict check_b945cfbd49e3_13 e := conflict_iff check_b945cfbd49e3_13 e
example : tests check_b945cfbd49e3_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第六十五条（节选）　补选出缺的代表时，代表候选人的名额可以多于应选代表的名额，进行差额选举；
事项发生阶段核对
-/
def check_85a0262c198f_65 : Rule :=
  ⟨"补选出缺的代表", .during, "代表候选人的名额", .option, "多于应选代表的名额，进行差额选举"⟩
theorem rule_85a0262c198f_65 (e : Evidence) :
    (review check_85a0262c198f_65 e = .missing ∨ review check_85a0262c198f_65 e = .prohibited) ↔
    conflict check_85a0262c198f_65 e := conflict_iff check_85a0262c198f_65 e
example : tests check_85a0262c198f_65 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第六十条（节选）　农村集体经济组织成员大会、成员代表大会、理事会或者农村集体经济组织负责人作出的决定侵害农村集体经济组织女性成员合法权益的，受侵害的女性成员可以请求人民法院予以撤销。
条件与规范方向核对
-/
def check_d09616cdb5f5_60 : Rule :=
  ⟨"农村集体经济组织成员大会、成员代表大会、理事会或者农村集体经济组织负责人作出的决定侵害农村集体经济组织女性成员合法权益", .condition, "受侵害的女性成员", .option, "请求人民法院予以撤销"⟩
theorem rule_d09616cdb5f5_60 (e : Evidence) :
    (review check_d09616cdb5f5_60 e = .missing ∨ review check_d09616cdb5f5_60 e = .prohibited) ↔
    conflict check_d09616cdb5f5_60 e := conflict_iff check_d09616cdb5f5_60 e
example : tests check_d09616cdb5f5_60 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第七条（节选）　两个以上村合并成立村民委员会的，其成员组成应当兼顾合并前各村。
条件与规范方向核对
-/
def check_390bd60ff713_7 : Rule :=
  ⟨"两个以上村合并成立村民委员会", .condition, "其成员组成", .duty, "兼顾合并前各村"⟩
theorem rule_390bd60ff713_7 (e : Evidence) :
    (review check_390bd60ff713_7 e = .missing ∨ review check_390bd60ff713_7 e = .prohibited) ↔
    conflict check_390bd60ff713_7 e := conflict_iff check_390bd60ff713_7 e
example : tests check_390bd60ff713_7 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第二十九条（节选）　工程监理人员在进行工程施工监理时，监理工程师应当对监理工程实行全过程跟踪监理，对重要工序和关键部位实行旁站监理。
事项发生阶段核对
-/
def check_1c8035c2d78a_29 : Rule :=
  ⟨"工程监理人员在进行工程施工监理", .during, "监理工程师", .duty, "对监理工程实行全过程跟踪监理，对重要工序和关键部位实行旁站监理"⟩
theorem rule_1c8035c2d78a_29 (e : Evidence) :
    (review check_1c8035c2d78a_29 e = .missing ∨ review check_1c8035c2d78a_29 e = .prohibited) ↔
    conflict check_1c8035c2d78a_29 e := conflict_iff check_1c8035c2d78a_29 e
example : tests check_1c8035c2d78a_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第三十条（节选）　票数相等的，应当就票数相等的候选人进行再次投票，以得票多的当选。
条件与规范方向核对
-/
def check_64d5cea611c1_30 : Rule :=
  ⟨"票数相等", .condition, "", .duty, "就票数相等的候选人进行再次投票，以得票多的当选"⟩
theorem rule_64d5cea611c1_30 (e : Evidence) :
    (review check_64d5cea611c1_30 e = .missing ∨ review check_64d5cea611c1_30 e = .prohibited) ↔
    conflict check_64d5cea611c1_30 e := conflict_iff check_64d5cea611c1_30 e
example : tests check_64d5cea611c1_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第十四条（节选）　在山区、丘陵区采伐林木的，采伐方案中应当有水土保持措施；
条件与规范方向核对
-/
def check_b711265250c9_14 : Rule :=
  ⟨"在山区、丘陵区采伐林木", .condition, "采伐方案中", .duty, "有水土保持措施"⟩
theorem rule_b711265250c9_14 (e : Evidence) :
    (review check_b711265250c9_14 e = .missing ∨ review check_b711265250c9_14 e = .prohibited) ↔
    conflict check_b711265250c9_14 e := conflict_iff check_b711265250c9_14 e
example : tests check_b711265250c9_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第二十四条（节选）　业主委员会不能正常开展工作的，物业所在地的街道办事处（乡镇人民政府）应当组织召开业主大会临时会议对业主委员会进行调整。
条件与规范方向核对
-/
def check_4ba1afce5484_24 : Rule :=
  ⟨"业主委员会不能正常开展工作", .condition, "物业所在地的街道办事处（乡镇人民政府）", .duty, "组织召开业主大会临时会议对业主委员会进行调整"⟩
theorem rule_4ba1afce5484_24 (e : Evidence) :
    (review check_4ba1afce5484_24 e = .missing ∨ review check_4ba1afce5484_24 e = .prohibited) ↔
    conflict check_4ba1afce5484_24 e := conflict_iff check_4ba1afce5484_24 e
example : tests check_4ba1afce5484_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第二十七条（节选）　完成在用电梯现场检验工作，在上次检验合格有效期届满前不能出具检验报告的，负责检验的特种设备检验机构应当对检验报告发出之前该电梯能否继续使用提出书面意见。
条件与规范方向核对
-/
def check_0f7841316b79_27 : Rule :=
  ⟨"完成在用电梯现场检验工作，在上次检验合格有效期届满前不能出具检验报告", .condition, "负责检验的特种设备检验机构", .duty, "对检验报告发出之前该电梯能否继续使用提出书面意见"⟩
theorem rule_0f7841316b79_27 (e : Evidence) :
    (review check_0f7841316b79_27 e = .missing ∨ review check_0f7841316b79_27 e = .prohibited) ↔
    conflict check_0f7841316b79_27 e := conflict_iff check_0f7841316b79_27 e
example : tests check_0f7841316b79_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第十五条（节选）　有独立生活能力的成年子女要求老年人经济资助的，老年人有权拒绝。
条件与规范方向核对
-/
def check_a0eebf2a4b94_15 : Rule :=
  ⟨"有独立生活能力的成年子女要求老年人经济资助", .condition, "老年人", .right, "拒绝"⟩
theorem rule_a0eebf2a4b94_15 (e : Evidence) :
    (review check_a0eebf2a4b94_15 e = .missing ∨ review check_a0eebf2a4b94_15 e = .prohibited) ↔
    conflict check_a0eebf2a4b94_15 e := conflict_iff check_a0eebf2a4b94_15 e
example : tests check_a0eebf2a4b94_15 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第十六条（节选）　子女或者其他亲属以老年人的名义向有关部门、机构申请办理房屋产权、股权、土地承包经营权、土地使用权等权益的权属转移、变更登记，或者申请办理公证时，有关部门和机构应当核实老年人的真实意思，依法办理，并为老年人提供方便。
事项发生阶段核对
-/
def check_a0eebf2a4b94_16 : Rule :=
  ⟨"子女或者其他亲属以老年人的名义向有关部门、机构申请办理房屋产权、股权、土地承包经营权、土地使用权等权益的权属转移、变更登记，或者申请办理公证", .during, "有关部门和机构", .duty, "核实老年人的真实意思，依法办理，并为老年人提供方便"⟩
theorem rule_a0eebf2a4b94_16 (e : Evidence) :
    (review check_a0eebf2a4b94_16 e = .missing ∨ review check_a0eebf2a4b94_16 e = .prohibited) ↔
    conflict check_a0eebf2a4b94_16 e := conflict_iff check_a0eebf2a4b94_16 e
example : tests check_a0eebf2a4b94_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第四十五条（节选）　收集证据不符合法定程序或者形式，可能严重影响行政决定公正的，应当予以补正或者作出合理解释；
条件与规范方向核对
-/
def check_9058c6e11002_45 : Rule :=
  ⟨"收集证据不符合法定程序或者形式，可能严重影响行政决定公正", .condition, "", .duty, "予以补正或者作出合理解释"⟩
theorem rule_9058c6e11002_45 (e : Evidence) :
    (review check_9058c6e11002_45 e = .missing ∨ review check_9058c6e11002_45 e = .prohibited) ↔
    conflict check_9058c6e11002_45 e := conflict_iff check_9058c6e11002_45 e
example : tests check_9058c6e11002_45 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第三十一条（节选）　本条例实施前已经建成的大型电磁辐射设施，对周围环境造成污染的，应当采取有效防治措施。
条件与规范方向核对
-/
def check_b2882868ba6d_31 : Rule :=
  ⟨"本条例实施前已经建成的大型电磁辐射设施，对周围环境造成污染", .condition, "", .duty, "采取有效防治措施"⟩
theorem rule_b2882868ba6d_31 (e : Evidence) :
    (review check_b2882868ba6d_31 e = .missing ∨ review check_b2882868ba6d_31 e = .prohibited) ↔
    conflict check_b2882868ba6d_31 e := conflict_iff check_b2882868ba6d_31 e
example : tests check_b2882868ba6d_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第五十五条（节选）　国道、省道行车道标明允许通行的车型和最高、最低行驶速度的，机动车应当根据自身车型和行驶速度使用相应的行车道，重型、中型货车靠右通行。
条件与规范方向核对
-/
def check_ea992f929534_55 : Rule :=
  ⟨"国道、省道行车道标明允许通行的车型和最高、最低行驶速度", .condition, "机动车", .duty, "根据自身车型和行驶速度使用相应的行车道，重型、中型货车靠右通行"⟩
theorem rule_ea992f929534_55 (e : Evidence) :
    (review check_ea992f929534_55 e = .missing ∨ review check_ea992f929534_55 e = .prohibited) ↔
    conflict check_ea992f929534_55 e := conflict_iff check_ea992f929534_55 e
example : tests check_ea992f929534_55 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第三十条（节选）　当江河、湖泊的水情预报接近设计洪水位或者历史最高洪水位，水库水位接近设计洪水位或者防洪工程设施发生重大险情时，县级以上地方人民政府防汛指挥机构可以宣布进入紧急防汛期。
事项发生阶段核对
-/
def check_3744af96fb70_30 : Rule :=
  ⟨"当江河、湖泊的水情预报接近设计洪水位或者历史最高洪水位，水库水位接近设计洪水位或者防洪工程设施发生重大险情", .during, "县级以上地方人民政府防汛指挥机构", .option, "宣布进入紧急防汛期"⟩
theorem rule_3744af96fb70_30 (e : Evidence) :
    (review check_3744af96fb70_30 e = .missing ∨ review check_3744af96fb70_30 e = .prohibited) ↔
    conflict check_3744af96fb70_30 e := conflict_iff check_3744af96fb70_30 e
example : tests check_3744af96fb70_30 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

end LocalLaw.Supplement
