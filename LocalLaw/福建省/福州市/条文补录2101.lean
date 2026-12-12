import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第十七条（节选）　企业职工有权依法成立工会组织，开展工会活动，维护职工合法权益。
行使条件与完整事项
-/
def check_de36b2fe3259_17 : Rule := ⟨.right, none, some "企业职工", .none, "依法成立工会组织，开展工会活动，维护职工合法权益"⟩
theorem rule_de36b2fe3259_17 (e : Evidence) :
    review check_de36b2fe3259_17 e = .entitled ↔ established check_de36b2fe3259_17 e :=
  established_iff check_de36b2fe3259_17 e
example : tests check_de36b2fe3259_17 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文节选
第二十八条（节选）　学校可以本着自愿原则，根据其条件和实际情况，对非因学校责任受到伤害的学生提供经济补偿等帮助。
许可条件与完整事项
-/
def check_0db562e02bfe_28 : Rule := ⟨.may, none, some "学校", .none, "本着自愿原则，根据其条件和实际情况，对非因学校责任受到伤害的学生提供经济补偿等帮助"⟩
theorem rule_0db562e02bfe_28 (e : Evidence) :
    review check_0db562e02bfe_28 e = .allowed ↔ established check_0db562e02bfe_28 e :=
  established_iff check_0db562e02bfe_28 e
example : tests check_0db562e02bfe_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第六十六条（节选）　常务委员会可以根据需要，组织对相关法规开展执法检查，了解法规的执行情况，提出完善法规的意见。
许可条件与完整事项
-/
def check_9a18f0e06cd7_66 : Rule := ⟨.may, none, some "常务委员会", .none, "根据需要，组织对相关法规开展执法检查，了解法规的执行情况，提出完善法规的意见"⟩
theorem rule_9a18f0e06cd7_66 (e : Evidence) :
    review check_9a18f0e06cd7_66 e = .allowed ↔ established check_9a18f0e06cd7_66 e :=
  established_iff check_9a18f0e06cd7_66 e
example : tests check_9a18f0e06cd7_66 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第七条（节选）　代理市长的人选不是副市长的，可以根据主任会议的提名，决定任命为副市长后，决定其代理市长的职务；
许可条件与完整事项
-/
def check_06b594e3f5ab_7 : Rule := ⟨.may, some "代理市长的人选不是副市长的", none, .none, "根据主任会议的提名，决定任命为副市长后，决定其代理市长的职务"⟩
theorem rule_06b594e3f5ab_7 (e : Evidence) :
    review check_06b594e3f5ab_7 e = .allowed ↔ established check_06b594e3f5ab_7 e :=
  established_iff check_06b594e3f5ab_7 e
example : tests check_06b594e3f5ab_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第十八条（节选）　市人大常委会会议审议撤职案时，被提出撤销职务的人员有权提出申辩意见。
行使条件与完整事项
-/
def check_06b594e3f5ab_18 : Rule := ⟨.right, some "市人大常委会会议审议撤职案时", some "被提出撤销职务的人员", .none, "提出申辩意见"⟩
theorem rule_06b594e3f5ab_18 (e : Evidence) :
    review check_06b594e3f5ab_18 e = .entitled ↔ established check_06b594e3f5ab_18 e :=
  established_iff check_06b594e3f5ab_18 e
example : tests check_06b594e3f5ab_18 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第二十七条（节选）　市人大常委会可以通过视察、听取工作汇报、执法检查、询问、质询和特定问题调查等方式，了解所任命的国家机关工作人员履行职务的情况，进行法律监督和工作监督。
许可条件与方式
-/
def check_06b594e3f5ab_27 : Rule := ⟨.may, none, some "市人大常委会", .method "通过视察、听取工作汇报、执法检查、询问、质询和特定问题调查等方式", "了解所任命的国家机关工作人员履行职务的情况，进行法律监督和工作监督"⟩
theorem rule_06b594e3f5ab_27 (e : Evidence) :
    review check_06b594e3f5ab_27 e = .allowed ↔ established check_06b594e3f5ab_27 e :=
  established_iff check_06b594e3f5ab_27 e
example : tests check_06b594e3f5ab_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第二十四条（节选）　大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_89354d4785b3_24 : Rule := ⟨.may, none, some "大会全体会议", .none, "设旁听席"⟩
theorem rule_89354d4785b3_24 (e : Evidence) :
    review check_89354d4785b3_24 e = .allowed ↔ established check_89354d4785b3_24 e :=
  established_iff check_89354d4785b3_24 e
example : tests check_89354d4785b3_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第二十七条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_89354d4785b3_27 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_89354d4785b3_27 (e : Evidence) :
    review check_89354d4785b3_27 e = .allowed ↔ established check_89354d4785b3_27 e :=
  established_iff check_89354d4785b3_27 e
example : tests check_89354d4785b3_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第十二条（节选）　台湾同胞在福州市县、乡两级人民代表大会代表选举期间在市内的，可以凭本人身份证件在原籍地或原居住地或现居住地进行选民登记，参加选举。
许可条件与完整事项
-/
def check_5c8eb3e0c3f6_12 : Rule := ⟨.may, some "台湾同胞在福州市县、乡两级人民代表大会代表选举期间在市内的", none, .none, "凭本人身份证件在原籍地或原居住地或现居住地进行选民登记，参加选举"⟩
theorem rule_5c8eb3e0c3f6_12 (e : Evidence) :
    review check_5c8eb3e0c3f6_12 e = .allowed ↔ established check_5c8eb3e0c3f6_12 e :=
  established_iff check_5c8eb3e0c3f6_12 e
example : tests check_5c8eb3e0c3f6_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第十三条（节选）　台湾同胞投资企业可以依照国务院《社会团体登记管理条例》及其他有关规定在福州市成立台湾同胞投资企业协会，其合法权益和活动受法律保护。
许可条件与完整事项
-/
def check_5c8eb3e0c3f6_13 : Rule := ⟨.may, none, some "台湾同胞投资企业", .none, "依照国务院《社会团体登记管理条例》及其他有关规定在福州市成立台湾同胞投资企业协会，其合法权益和活动受法律保护"⟩
theorem rule_5c8eb3e0c3f6_13 (e : Evidence) :
    review check_5c8eb3e0c3f6_13 e = .allowed ↔ established check_5c8eb3e0c3f6_13 e :=
  established_iff check_5c8eb3e0c3f6_13 e
example : tests check_5c8eb3e0c3f6_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第十五条（节选）　公办学校经主管的教育行政部门批准，可以参与举办民办学校。
许可条件与完整事项
-/
def check_03b79c1e8901_15 : Rule := ⟨.may, some "公办学校经主管的教育行政部门批准", none, .none, "参与举办民办学校"⟩
theorem rule_03b79c1e8901_15 (e : Evidence) :
    review check_03b79c1e8901_15 e = .allowed ↔ established check_03b79c1e8901_15 e :=
  established_iff check_03b79c1e8901_15 e
example : tests check_03b79c1e8901_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第二十三条（节选）　未实行物业管理的，可以由所在地镇人民政府（街道办事处）负责；
许可条件与完整事项
-/
def check_29311054c9b5_23 : Rule := ⟨.may, some "未实行物业管理的", none, .none, "由所在地镇人民政府（街道办事处）负责"⟩
theorem rule_29311054c9b5_23 (e : Evidence) :
    review check_29311054c9b5_23 e = .allowed ↔ established check_29311054c9b5_23 e :=
  established_iff check_29311054c9b5_23 e
example : tests check_29311054c9b5_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第十四条（节选）　市人民政府可以在寿山石资源所在地规划建设寿山石雕文化生态保护区，开发寿山石雕文化旅游资源，支持寿山石雕产业与乡村振兴、文化旅游融合发展。
许可条件与完整事项
-/
def check_23bec4089733_14 : Rule := ⟨.may, none, some "市人民政府", .none, "在寿山石资源所在地规划建设寿山石雕文化生态保护区，开发寿山石雕文化旅游资源，支持寿山石雕产业与乡村振兴、文化旅游融合发展"⟩
theorem rule_23bec4089733_14 (e : Evidence) :
    review check_23bec4089733_14 e = .allowed ↔ established check_23bec4089733_14 e :=
  established_iff check_23bec4089733_14 e
example : tests check_23bec4089733_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第二十八条（节选）　市、县（市、区）精神文明建设指导机构可以组织志愿者开展文明行为监督活动，协助做好文明行为宣传、教育、监督和不文明行为制止、纠正等工作。
许可条件与完整事项
-/
def check_f90cb62a7e56_28 : Rule := ⟨.may, none, some "市、县（市、区）精神文明建设指导机构", .none, "组织志愿者开展文明行为监督活动，协助做好文明行为宣传、教育、监督和不文明行为制止、纠正等工作"⟩
theorem rule_f90cb62a7e56_28 (e : Evidence) :
    review check_f90cb62a7e56_28 e = .allowed ↔ established check_f90cb62a7e56_28 e :=
  established_iff check_f90cb62a7e56_28 e
example : tests check_f90cb62a7e56_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第二十四条（节选）　市、县（市、区）人民政府可以根据需要设置专题博物馆（展示馆、陈列室等），展现海上丝绸之路重大历史事件和福州海丝特色文化。
许可条件与完整事项
-/
def check_04200050cec4_24 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "根据需要设置专题博物馆（展示馆、陈列室等），展现海上丝绸之路重大历史事件和福州海丝特色文化"⟩
theorem rule_04200050cec4_24 (e : Evidence) :
    review check_04200050cec4_24 e = .allowed ↔ established check_04200050cec4_24 e :=
  established_iff check_04200050cec4_24 e
example : tests check_04200050cec4_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第四十六条（节选）　市容环境卫生行政主管部门可以向社会公开聘请社会监督员，参与生活垃圾分类监督工作。
许可条件与完整事项
-/
def check_f7489d76a3d3_46 : Rule := ⟨.may, none, some "市容环境卫生行政主管部门", .none, "向社会公开聘请社会监督员，参与生活垃圾分类监督工作"⟩
theorem rule_f7489d76a3d3_46 (e : Evidence) :
    review check_f7489d76a3d3_46 e = .allowed ↔ established check_f7489d76a3d3_46 e :=
  established_iff check_f7489d76a3d3_46 e
example : tests check_f7489d76a3d3_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第十六条（节选）　私营企业工会有权参与职工因工伤亡、职业中毒、职业伤害等事故的调查和提出处理建议。
行使条件与完整事项
-/
def check_5fb2c26f7de6_16 : Rule := ⟨.right, none, some "私营企业工会", .none, "参与职工因工伤亡、职业中毒、职业伤害等事故的调查和提出处理建议"⟩
theorem rule_5fb2c26f7de6_16 (e : Evidence) :
    review check_5fb2c26f7de6_16 e = .entitled ↔ established check_5fb2c26f7de6_16 e :=
  established_iff check_5fb2c26f7de6_16 e
example : tests check_5fb2c26f7de6_16 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第十九条（节选）　县（市、区）人民政府可以设立科学技术奖，报市科学技术行政部门备案。
许可条件与完整事项
-/
def check_22c06a0b0122_19 : Rule := ⟨.may, none, some "县（市、区）人民政府", .none, "设立科学技术奖，报市科学技术行政部门备案"⟩
theorem rule_22c06a0b0122_19 (e : Evidence) :
    review check_22c06a0b0122_19 e = .allowed ↔ established check_22c06a0b0122_19 e :=
  established_iff check_22c06a0b0122_19 e
example : tests check_22c06a0b0122_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第三十六条（节选）　开发区内的企业事业单位的职工有权依法建立工会组织，开展工会活动，维护职工的合法权益。
行使条件与完整事项
-/
def check_de5e858c9b1f_36 : Rule := ⟨.right, none, some "开发区内的企业事业单位的职工", .none, "依法建立工会组织，开展工会活动，维护职工的合法权益"⟩
theorem rule_de5e858c9b1f_36 (e : Evidence) :
    review check_de5e858c9b1f_36 e = .entitled ↔ established check_de5e858c9b1f_36 e :=
  established_iff check_de5e858c9b1f_36 e
example : tests check_de5e858c9b1f_36 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第十九条（节选）　本市各级人民政府以及相关部门可以通过购买服务、项目合作等方式，引导社会力量参与老年教育活动。
许可条件与方式
-/
def check_d7bf4fdee09a_19 : Rule := ⟨.may, none, some "本市各级人民政府以及相关部门", .method "通过购买服务、项目合作等方式", "引导社会力量参与老年教育活动"⟩
theorem rule_d7bf4fdee09a_19 (e : Evidence) :
    review check_d7bf4fdee09a_19 e = .allowed ↔ established check_d7bf4fdee09a_19 e :=
  established_iff check_d7bf4fdee09a_19 e
example : tests check_d7bf4fdee09a_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第十六条（节选）　市工业和信息化、文化和旅游行政主管部门可以征集、收购软木画精品，交由市博物馆、市非物质文化遗产展示馆等公共文化场所收藏、展示。
许可条件与完整事项
-/
def check_458bcebead27_16 : Rule := ⟨.may, none, some "市工业和信息化、文化和旅游行政主管部门", .none, "征集、收购软木画精品，交由市博物馆、市非物质文化遗产展示馆等公共文化场所收藏、展示"⟩
theorem rule_458bcebead27_16 (e : Evidence) :
    review check_458bcebead27_16 e = .allowed ↔ established check_458bcebead27_16 e :=
  established_iff check_458bcebead27_16 e
example : tests check_458bcebead27_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第七条（节选）　市质量技术监督行政主管部门会同有关部门可以制定食用农产品种植、养殖的生产技术规范和产地环境安全标准，并组织实施。
许可条件与完整事项
-/
def check_f6bc89bb9f93_7 : Rule := ⟨.may, none, some "市质量技术监督行政主管部门会同有关部门", .none, "制定食用农产品种植、养殖的生产技术规范和产地环境安全标准，并组织实施"⟩
theorem rule_f6bc89bb9f93_7 (e : Evidence) :
    review check_f6bc89bb9f93_7 e = .allowed ↔ established check_f6bc89bb9f93_7 e :=
  established_iff check_f6bc89bb9f93_7 e
example : tests check_f6bc89bb9f93_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第十五条（节选）　经国家有关部门批准，可以在开发区设立金融机构。
许可条件与完整事项
-/
def check_30687452a989_15 : Rule := ⟨.may, some "经国家有关部门批准", none, .none, "在开发区设立金融机构"⟩
theorem rule_30687452a989_15 (e : Evidence) :
    review check_30687452a989_15 e = .allowed ↔ established check_30687452a989_15 e :=
  established_iff check_30687452a989_15 e
example : tests check_30687452a989_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第三十四条（节选）　经海关批准，开发区可以设立保税仓库、保税工厂和保税生产资料市场。
许可条件与完整事项
-/
def check_30687452a989_34 : Rule := ⟨.may, some "经海关批准", some "开发区", .none, "设立保税仓库、保税工厂和保税生产资料市场"⟩
theorem rule_30687452a989_34 (e : Evidence) :
    review check_30687452a989_34 e = .allowed ↔ established check_30687452a989_34 e :=
  established_iff check_30687452a989_34 e
example : tests check_30687452a989_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
