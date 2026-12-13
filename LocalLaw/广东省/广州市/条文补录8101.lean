import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第十三条（节选）　审议结果报告应当对主要的不同意见予以说明，
对字限定与同案行为核对
-/
def check_9fcdfb0695fa_13 : Rule :=
  ⟨"审议结果报告", false, .regarding, "主要的不同意见", "予以", "说明"⟩
theorem rule_9fcdfb0695fa_13 (e : Evidence) :
    review check_9fcdfb0695fa_13 e = .matched ↔ confirmed check_9fcdfb0695fa_13 e :=
  matched_iff check_9fcdfb0695fa_13 e
example : tests check_9fcdfb0695fa_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第十二条（节选）　符合国家有关低空飞行申请条件的单位或者个人，应当通过市级低空飞行综合管理服务平台提出飞行活动申请，
通过字限定与同案行为核对
-/
def check_565ba11932a5_12 : Rule :=
  ⟨"符合国家有关低空飞行申请条件的单位或者个人，", false, .channel, "市级低空飞行综合管理服务平台", "提出", "飞行活动申请"⟩
theorem rule_565ba11932a5_12 (e : Evidence) :
    review check_565ba11932a5_12 e = .matched ↔ confirmed check_565ba11932a5_12 e :=
  matched_iff check_565ba11932a5_12 e
example : tests check_565ba11932a5_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第四十条（节选）　行政执法主体应当对重大专项行政执法活动的法律风险和社会风险进行评估，
对字限定与同案行为核对
-/
def check_d6ee9170b8fc_40 : Rule :=
  ⟨"行政执法主体", false, .regarding, "重大专项行政执法活动的法律风险和社会风险", "进行", "评估"⟩
theorem rule_d6ee9170b8fc_40 (e : Evidence) :
    review check_d6ee9170b8fc_40 e = .matched ↔ confirmed check_d6ee9170b8fc_40 e :=
  matched_iff check_d6ee9170b8fc_40 e
example : tests check_d6ee9170b8fc_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第五条（节选）　镇人民政府和街道办事处应当将全民健身工作纳入基层公共服务体系建设，
将字限定与同案行为核对
-/
def check_f8e710213dd4_5 : Rule :=
  ⟨"镇人民政府和街道办事处", false, .object, "全民健身工作", "纳入", "基层公共服务体系建设"⟩
theorem rule_f8e710213dd4_5 (e : Evidence) :
    review check_f8e710213dd4_5 e = .matched ↔ confirmed check_f8e710213dd4_5 e :=
  matched_iff check_f8e710213dd4_5 e
example : tests check_f8e710213dd4_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第三十七条（节选）　公共图书馆应当为用户提供必要的数字服务空间和设施设备。
为字限定与同案行为核对
-/
def check_c0555304d246_37 : Rule :=
  ⟨"公共图书馆", false, .forParty, "用户", "提供", "必要的数字服务空间和设施设备"⟩
theorem rule_c0555304d246_37 (e : Evidence) :
    review check_c0555304d246_37 e = .matched ↔ confirmed check_c0555304d246_37 e :=
  matched_iff check_c0555304d246_37 e
example : tests check_c0555304d246_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第四十三条（节选）　南沙新区周边非本市的拟建或者在建项目影响南沙新区生态环境的，市人民政府应当向项目所在地的人民政府提出异议，
向字限定与同案行为核对
-/
def check_2779f59e98d6_43 : Rule :=
  ⟨"南沙新区周边非本市的拟建或者在建项目影响南沙新区生态环境的，市人民政府", false, .toward, "项目所在地的人民政府", "提出", "异议"⟩
theorem rule_2779f59e98d6_43 (e : Evidence) :
    review check_2779f59e98d6_43 e = .matched ↔ confirmed check_2779f59e98d6_43 e :=
  matched_iff check_2779f59e98d6_43 e
example : tests check_2779f59e98d6_43 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第二十五条（节选）　博物馆及其管理单位、文物行政主管部门和其他相关行政管理部门应当对博物馆专业技术人员申报专业技术资格给予支持。
对字限定与同案行为核对
-/
def check_a7d4bffbd845_25 : Rule :=
  ⟨"博物馆及其管理单位、文物行政主管部门和其他相关行政管理部门", false, .regarding, "博物馆专业技术人员申报专业技术资格", "给予", "支持"⟩
theorem rule_a7d4bffbd845_25 (e : Evidence) :
    review check_a7d4bffbd845_25 e = .matched ↔ confirmed check_a7d4bffbd845_25 e :=
  matched_iff check_a7d4bffbd845_25 e
example : tests check_a7d4bffbd845_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第三十七条（节选）　区人民政府可以对工业产业区块范围进行优化，
对字限定与同案行为核对
-/
def check_394abda6a156_37 : Rule :=
  ⟨"区人民政府", true, .regarding, "工业产业区块范围", "进行", "优化"⟩
theorem rule_394abda6a156_37 (e : Evidence) :
    review check_394abda6a156_37 e = .matched ↔ confirmed check_394abda6a156_37 e :=
  matched_iff check_394abda6a156_37 e
example : tests check_394abda6a156_37 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第七十一条（节选）　法制工作委员会可以对有关地方性法规具体问题的询问予以答复，
对字限定与同案行为核对
-/
def check_c864b564e634_71 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关地方性法规具体问题的询问", "予以", "答复"⟩
theorem rule_c864b564e634_71 (e : Evidence) :
    review check_c864b564e634_71 e = .matched ↔ confirmed check_c864b564e634_71 e :=
  matched_iff check_c864b564e634_71 e
example : tests check_c864b564e634_71 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第三十三条（节选）　本市城市轨道交通经营单位应当与相关城市轨道交通经营单位协商建立健全跨区域联动的乘客服务标准和各项工作协调机制，
与字限定与同案行为核对
-/
def check_bd6d64d17615_33 : Rule :=
  ⟨"本市城市轨道交通经营单位", false, .withParty, "相关城市轨道交通经营单位", "协商", "建立健全跨区域联动的乘客服务标准和各项工作协调机制"⟩
theorem rule_bd6d64d17615_33 (e : Evidence) :
    review check_bd6d64d17615_33 e = .matched ↔ confirmed check_bd6d64d17615_33 e :=
  matched_iff check_bd6d64d17615_33 e
example : tests check_bd6d64d17615_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第六条（节选）　各级妇女联合会可以向妇女儿童工作委员会和有关行政管理部门提出保障妇女权益的工作建议，
向字限定与同案行为核对
-/
def check_9b8b8c0ce158_6 : Rule :=
  ⟨"各级妇女联合会", true, .toward, "妇女儿童工作委员会和有关行政管理部门", "提出", "保障妇女权益的工作建议"⟩
theorem rule_9b8b8c0ce158_6 (e : Evidence) :
    review check_9b8b8c0ce158_6 e = .matched ↔ confirmed check_9b8b8c0ce158_6 e :=
  matched_iff check_9b8b8c0ce158_6 e
example : tests check_9b8b8c0ce158_6 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第十八条（节选）　快递末端网点应当在经营场所的显著位置公示邮政管理部门制发的备案回执、开办者的企业名称、所属快递品牌的专用标识。
在字限定与同案行为核对
-/
def check_66dcc5a3f5d9_18 : Rule :=
  ⟨"快递末端网点", false, .setting, "经营场所的显著位置", "公示", "邮政管理部门制发的备案回执、开办者的企业名称、所属快递品牌的专用标识"⟩
theorem rule_66dcc5a3f5d9_18 (e : Evidence) :
    review check_66dcc5a3f5d9_18 e = .matched ↔ confirmed check_66dcc5a3f5d9_18 e :=
  matched_iff check_66dcc5a3f5d9_18 e
example : tests check_66dcc5a3f5d9_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第十九条（节选）　烟草制品销售者应当在出售场所的显著位置设置吸烟有害健康和不向未成年人出售烟草制品的标志。
在字限定与同案行为核对
-/
def check_6da637f67460_19 : Rule :=
  ⟨"烟草制品销售者", false, .setting, "出售场所的显著位置", "设置", "吸烟有害健康和不向未成年人出售烟草制品的标志"⟩
theorem rule_6da637f67460_19 (e : Evidence) :
    review check_6da637f67460_19 e = .matched ↔ confirmed check_6da637f67460_19 e :=
  matched_iff check_6da637f67460_19 e
example : tests check_6da637f67460_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第十八条（节选）　市、区文物行政主管部门应当对不可移动文物的利用进行指导和定期检查监督，
对字限定与同案行为核对
-/
def check_e055e87aa3da_18 : Rule :=
  ⟨"市、区文物行政主管部门", false, .regarding, "不可移动文物的利用", "进行", "指导和定期检查监督"⟩
theorem rule_e055e87aa3da_18 (e : Evidence) :
    review check_e055e87aa3da_18 e = .matched ↔ confirmed check_e055e87aa3da_18 e :=
  matched_iff check_e055e87aa3da_18 e
example : tests check_e055e87aa3da_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第四十四条（节选）　旅行社组织旅游活动，应当与旅游者订立旅游合同，
与字限定与同案行为核对
-/
def check_f7b9a5611aae_44 : Rule :=
  ⟨"旅行社组织旅游活动，", false, .withParty, "旅游者", "订立", "旅游合同"⟩
theorem rule_f7b9a5611aae_44 (e : Evidence) :
    review check_f7b9a5611aae_44 e = .matched ↔ confirmed check_f7b9a5611aae_44 e :=
  matched_iff check_f7b9a5611aae_44 e
example : tests check_f7b9a5611aae_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第十九条（节选）　贫困或者家庭经济困难的残疾人购置或者更换辅助器具，可以向当地人民政府申请资助。
向字限定与同案行为核对
-/
def check_44d37c6babfb_19 : Rule :=
  ⟨"贫困或者家庭经济困难的残疾人购置或者更换辅助器具，", true, .toward, "当地人民政府", "申请", "资助"⟩
theorem rule_44d37c6babfb_19 (e : Evidence) :
    review check_44d37c6babfb_19 e = .matched ↔ confirmed check_44d37c6babfb_19 e :=
  matched_iff check_44d37c6babfb_19 e
example : tests check_44d37c6babfb_19 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第四十二条（节选）　排水行政主管部门应当对公共排水设施进行日常检查，
对字限定与同案行为核对
-/
def check_ec3525720597_42 : Rule :=
  ⟨"排水行政主管部门", false, .regarding, "公共排水设施", "进行", "日常检查"⟩
theorem rule_ec3525720597_42 (e : Evidence) :
    review check_ec3525720597_42 e = .matched ↔ confirmed check_ec3525720597_42 e :=
  matched_iff check_ec3525720597_42 e
example : tests check_ec3525720597_42 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第十八条（节选）　船舶、趸船的产权人或者经营管理人应当对船舶、趸船上依法设置的广告、横额、标语等宣传品和霓虹灯、招牌、电子显示牌、灯箱等户外设施进行日常维护保养，
对字限定与同案行为核对
-/
def check_d3b001ac09d2_18 : Rule :=
  ⟨"船舶、趸船的产权人或者经营管理人", false, .regarding, "船舶、趸船上依法设置的广告、横额、标语等宣传品和霓虹灯、招牌、电子显示牌、灯箱等户外设施", "进行", "日常维护保养"⟩
theorem rule_d3b001ac09d2_18 (e : Evidence) :
    review check_d3b001ac09d2_18 e = .matched ↔ confirmed check_d3b001ac09d2_18 e :=
  matched_iff check_d3b001ac09d2_18 e
example : tests check_d3b001ac09d2_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第六十七条（节选）　流溪河河道岸线保护与利用规划应当在本条例施行之日起一年内组织编制并公布。
在字限定与同案行为核对
-/
def check_d74ff28c1361_67 : Rule :=
  ⟨"流溪河河道岸线保护与利用规划", false, .setting, "本条例施行之日起一年内", "组织", "编制并公布"⟩
theorem rule_d74ff28c1361_67 (e : Evidence) :
    review check_d74ff28c1361_67 e = .matched ↔ confirmed check_d74ff28c1361_67 e :=
  matched_iff check_d74ff28c1361_67 e
example : tests check_d74ff28c1361_67 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第十七条（节选）　市住房建设行政管理部门应当将本条第一款规定的内容纳入其制定的前期物业服务合同、物业服务合同示范文本。
将字限定与同案行为核对
-/
def check_b0306e9adc9d_17 : Rule :=
  ⟨"市住房建设行政管理部门", false, .object, "本条第一款规定的内容", "纳入", "其制定的前期物业服务合同、物业服务合同示范文本"⟩
theorem rule_b0306e9adc9d_17 (e : Evidence) :
    review check_b0306e9adc9d_17 e = .matched ↔ confirmed check_b0306e9adc9d_17 e :=
  matched_iff check_b0306e9adc9d_17 e
example : tests check_b0306e9adc9d_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第五十条（节选）　市人民政府根据城市道路交通发展状况和发展导向，综合考虑交通出行合理需求，可以对电动自行车实行总量控制。
对字限定与同案行为核对
-/
def check_4d4de3aad202_50 : Rule :=
  ⟨"市人民政府根据城市道路交通发展状况和发展导向，综合考虑交通出行合理需求，", true, .regarding, "电动自行车", "实行", "总量控制"⟩
theorem rule_4d4de3aad202_50 (e : Evidence) :
    review check_4d4de3aad202_50 e = .matched ↔ confirmed check_4d4de3aad202_50 e :=
  matched_iff check_4d4de3aad202_50 e
example : tests check_4d4de3aad202_50 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第十条（节选）　物业服务人应当对物业服务区域内建设施工、装饰装修活动开展巡查，
对字限定与同案行为核对
-/
def check_a4f4e0273283_10 : Rule :=
  ⟨"物业服务人", false, .regarding, "物业服务区域内建设施工、装饰装修活动", "开展", "巡查"⟩
theorem rule_a4f4e0273283_10 (e : Evidence) :
    review check_a4f4e0273283_10 e = .matched ↔ confirmed check_a4f4e0273283_10 e :=
  matched_iff check_a4f4e0273283_10 e
example : tests check_a4f4e0273283_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第三十一条（节选）　监察机关应当对行政机关落实本条例第三章规定的预防措施的情况进行监督检查，
对字限定与同案行为核对
-/
def check_d5f65e098446_31 : Rule :=
  ⟨"监察机关", false, .regarding, "行政机关落实本条例第三章规定的预防措施的情况", "进行", "监督检查"⟩
theorem rule_d5f65e098446_31 (e : Evidence) :
    review check_d5f65e098446_31 e = .matched ↔ confirmed check_d5f65e098446_31 e :=
  matched_iff check_d5f65e098446_31 e
example : tests check_d5f65e098446_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第三十二条（节选）　履行国有资产出资人职责的部门应当对国有公司、企业落实本条例第三章规定的预防措施的情况进行监督检查，
对字限定与同案行为核对
-/
def check_d5f65e098446_32 : Rule :=
  ⟨"履行国有资产出资人职责的部门", false, .regarding, "国有公司、企业落实本条例第三章规定的预防措施的情况", "进行", "监督检查"⟩
theorem rule_d5f65e098446_32 (e : Evidence) :
    review check_d5f65e098446_32 e = .matched ↔ confirmed check_d5f65e098446_32 e :=
  matched_iff check_d5f65e098446_32 e
example : tests check_d5f65e098446_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
