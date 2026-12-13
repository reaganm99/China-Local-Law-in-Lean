import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第十二条（节选）　专利权作价出资占企业注册资本的比例由出资各方协商约定，但涉及国有资产的，应当按照国家有关国有资产管理的规定办理。
条件与规范方向核对
-/
def check_d78400280e99_12 : Rule :=
  ⟨"专利权作价出资占企业注册资本的比例由出资各方协商约定，但涉及国有资产", .condition, "", .duty, "按照国家有关国有资产管理的规定办理"⟩
theorem rule_d78400280e99_12 (e : Evidence) :
    (review check_d78400280e99_12 e = .missing ∨ review check_d78400280e99_12 e = .prohibited) ↔
    conflict check_d78400280e99_12 e := conflict_iff check_d78400280e99_12 e
example : tests check_d78400280e99_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第六十三条（节选）　用人单位不履行劳动合同、聘用合同或者引进协议，或者未按约定履行义务，损害人才权益的，应当承担相应的法律责任。
条件与规范方向核对
-/
def check_fd0676113048_63 : Rule :=
  ⟨"用人单位不履行劳动合同、聘用合同或者引进协议，或者未按约定履行义务，损害人才权益", .condition, "", .duty, "承担相应的法律责任"⟩
theorem rule_fd0676113048_63 (e : Evidence) :
    (review check_fd0676113048_63 e = .missing ∨ review check_fd0676113048_63 e = .prohibited) ↔
    conflict check_fd0676113048_63 e := conflict_iff check_fd0676113048_63 e
example : tests check_fd0676113048_63 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第二十四条（节选）　新一届市人民政府领导人员依法选举产生后，市长应当在两个月之内提请市人大常委会任命新一届市人民政府秘书长、局长、委员会主任等政府组成人员。
事项发生阶段核对
-/
def check_ca8334b4bb06_24 : Rule :=
  ⟨"新一届市人民政府领导人员依法选举产生", .after, "市长", .duty, "在两个月之内提请市人大常委会任命新一届市人民政府秘书长、局长、委员会主任等政府组成人员"⟩
theorem rule_ca8334b4bb06_24 (e : Evidence) :
    (review check_ca8334b4bb06_24 e = .missing ∨ review check_ca8334b4bb06_24 e = .prohibited) ↔
    conflict check_ca8334b4bb06_24 e := conflict_iff check_ca8334b4bb06_24 e
example : tests check_ca8334b4bb06_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第七十条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_ba56b5dabdff_70 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_ba56b5dabdff_70 (e : Evidence) :
    (review check_ba56b5dabdff_70 e = .missing ∨ review check_ba56b5dabdff_70 e = .prohibited) ↔
    conflict check_ba56b5dabdff_70 e := conflict_iff check_ba56b5dabdff_70 e
example : tests check_ba56b5dabdff_70 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第十一条（节选）　老年人依法立遗嘱处分自己的财产或者与他人签定遗赠扶养协议的，子女及他人不得干涉。
条件与规范方向核对
-/
def check_80470668d3a0_11 : Rule :=
  ⟨"老年人依法立遗嘱处分自己的财产或者与他人签定遗赠扶养协议", .condition, "子女及他人", .ban, "干涉"⟩
theorem rule_80470668d3a0_11 (e : Evidence) :
    (review check_80470668d3a0_11 e = .missing ∨ review check_80470668d3a0_11 e = .prohibited) ↔
    conflict check_80470668d3a0_11 e := conflict_iff check_80470668d3a0_11 e
example : tests check_80470668d3a0_11 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第五十一条（节选）　向代表大会和常务委员会提出的法规案，在列入会议议程前，提案人有权撤回。
事项发生阶段核对
-/
def check_3808b0159140_51 : Rule :=
  ⟨"向代表大会和常务委员会提出的法规案，在列入会议议程", .before, "提案人", .right, "撤回"⟩
theorem rule_3808b0159140_51 (e : Evidence) :
    (review check_3808b0159140_51 e = .missing ∨ review check_3808b0159140_51 e = .prohibited) ↔
    conflict check_3808b0159140_51 e := conflict_iff check_3808b0159140_51 e
example : tests check_3808b0159140_51 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .exercised, .wrongPhase, .wrongPhase] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第四十八条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_f7ea3c4dc2b8_48 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_f7ea3c4dc2b8_48 (e : Evidence) :
    (review check_f7ea3c4dc2b8_48 e = .missing ∨ review check_f7ea3c4dc2b8_48 e = .prohibited) ↔
    conflict check_f7ea3c4dc2b8_48 e := conflict_iff check_f7ea3c4dc2b8_48 e
example : tests check_f7ea3c4dc2b8_48 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第四十四条（节选）　违反本条例第七条规定，房地产交易当事人隐瞒真实情况，提供虚假材料或者以欺诈手段申请房地产交易，造成他人损害的，应当承担赔偿责任。
条件与规范方向核对
-/
def check_264a0976f5e9_44 : Rule :=
  ⟨"违反本条例第七条规定，房地产交易当事人隐瞒真实情况，提供虚假材料或者以欺诈手段申请房地产交易，造成他人损害", .condition, "", .duty, "承担赔偿责任"⟩
theorem rule_264a0976f5e9_44 (e : Evidence) :
    (review check_264a0976f5e9_44 e = .missing ∨ review check_264a0976f5e9_44 e = .prohibited) ↔
    conflict check_264a0976f5e9_44 e := conflict_iff check_264a0976f5e9_44 e
example : tests check_264a0976f5e9_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第十二条（节选）　违反本条例规定，实施危害房屋结构安全行为拒不整改的，房屋安全主管部门应当将其违法信息纳入本市公共信用信息服务平台。
条件与规范方向核对
-/
def check_f9676546c285_12 : Rule :=
  ⟨"违反本条例规定，实施危害房屋结构安全行为拒不整改", .condition, "房屋安全主管部门", .duty, "将其违法信息纳入本市公共信用信息服务平台"⟩
theorem rule_f9676546c285_12 (e : Evidence) :
    (review check_f9676546c285_12 e = .missing ∨ review check_f9676546c285_12 e = .prohibited) ↔
    conflict check_f9676546c285_12 e := conflict_iff check_f9676546c285_12 e
example : tests check_f9676546c285_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第四十四条（节选）　企业和个人或者其他组织投资的城市照明设施需要纳入城市公共照明网络的，应当符合城市照明专项规划及城市照明设施设计标准、技术规范，提供必要的维护运行条件和完整的竣工验收资料，方可办理移交手续。
条件与规范方向核对
-/
def check_232aed0c9b24_44 : Rule :=
  ⟨"企业和个人或者其他组织投资的城市照明设施需要纳入城市公共照明网络", .condition, "", .duty, "符合城市照明专项规划及城市照明设施设计标准、技术规范，提供必要的维护运行条件和完整的竣工验收资料，方可办理移交手续"⟩
theorem rule_232aed0c9b24_44 (e : Evidence) :
    (review check_232aed0c9b24_44 e = .missing ∨ review check_232aed0c9b24_44 e = .prohibited) ↔
    conflict check_232aed0c9b24_44 e := conflict_iff check_232aed0c9b24_44 e
example : tests check_232aed0c9b24_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第十三条（节选）　向档案馆捐赠档案的，档案馆应当向捐赠者颁发证书，给予奖励。
条件与规范方向核对
-/
def check_7edb59493f97_13 : Rule :=
  ⟨"向档案馆捐赠档案", .condition, "档案馆", .duty, "向捐赠者颁发证书，给予奖励"⟩
theorem rule_7edb59493f97_13 (e : Evidence) :
    (review check_7edb59493f97_13 e = .missing ∨ review check_7edb59493f97_13 e = .prohibited) ↔
    conflict check_7edb59493f97_13 e := conflict_iff check_7edb59493f97_13 e
example : tests check_7edb59493f97_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第三十六条（节选）　精神障碍患者在家康复的，其监护人和家庭成员应当创造有利于康复的家庭环境，在生活等方面给予必要的照顾，增强其生活自理和社会适应能力。
条件与规范方向核对
-/
def check_8107e6000256_36 : Rule :=
  ⟨"精神障碍患者在家康复", .condition, "其监护人和家庭成员", .duty, "创造有利于康复的家庭环境，在生活等方面给予必要的照顾，增强其生活自理和社会适应能力"⟩
theorem rule_8107e6000256_36 (e : Evidence) :
    (review check_8107e6000256_36 e = .missing ∨ review check_8107e6000256_36 e = .prohibited) ↔
    conflict check_8107e6000256_36 e := conflict_iff check_8107e6000256_36 e
example : tests check_8107e6000256_36 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第三十七条（节选）　因地质条件或者其他特殊情况，轨道交通建设单位、运营单位需要调整安全保护区范围的，应当经市城乡规划主管部门审定。
条件与规范方向核对
-/
def check_2ed894ca30c5_37 : Rule :=
  ⟨"因地质条件或者其他特殊情况，轨道交通建设单位、运营单位需要调整安全保护区范围", .condition, "", .duty, "经市城乡规划主管部门审定"⟩
theorem rule_2ed894ca30c5_37 (e : Evidence) :
    (review check_2ed894ca30c5_37 e = .missing ∨ review check_2ed894ca30c5_37 e = .prohibited) ↔
    conflict check_2ed894ca30c5_37 e := conflict_iff check_2ed894ca30c5_37 e
example : tests check_2ed894ca30c5_37 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第十四条（节选）　有关高新区的重大决策事项，涉及高新区内组织和个人利益的，决策机关应当举行听证。
条件与规范方向核对
-/
def check_4604e8b75234_14 : Rule :=
  ⟨"有关高新区的重大决策事项，涉及高新区内组织和个人利益", .condition, "决策机关", .duty, "举行听证"⟩
theorem rule_4604e8b75234_14 (e : Evidence) :
    (review check_4604e8b75234_14 e = .missing ∨ review check_4604e8b75234_14 e = .prohibited) ↔
    conflict check_4604e8b75234_14 e := conflict_iff check_4604e8b75234_14 e
example : tests check_4604e8b75234_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
