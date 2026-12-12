import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第三十一条（节选）　用人单位发布或者向人力资源服务机构提供的用人单位基本情况、招聘人数、招聘条件、工作内容、工作地点、用工形式、劳动报酬、福利待遇、社会保险、招聘程序等招聘信息，应当真实、合法，不得含有民族、种族、性别、宗教信仰等方面的歧视性内容。
同案履行及禁止核对
-/
def check_c2c209d22cd7_31 : Rule :=
  ⟨"用人单位发布或者向人力资源服务机构提供的用人单位基本情况、招聘人数、招聘条件、工作内容、工作地点、用工形式、劳动报酬、福利待遇、社会保险、招聘程序等招聘信息，应当", "真实、合法", "不得", "含有民族、种族、性别、宗教信仰等方面的歧视性内容", .mustNot⟩
theorem rule_c2c209d22cd7_31 (e : Evidence) :
    review check_c2c209d22cd7_31 e = .met ↔ complete check_c2c209d22cd7_31 e :=
  met_iff check_c2c209d22cd7_31 e
example : tests check_c2c209d22cd7_31 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第三十三条（节选）　人力资源服务机构接受用人单位委托招聘人员，应当要求用人单位提供招聘简章、营业执照或者有关部门批准设立的文件、经办人的身份证件、用人单位的委托证明，并对用人单位提供材料的真实性、合法性进行审查。
同案两步履行核对
-/
def check_c2c209d22cd7_33 : Rule :=
  ⟨"人力资源服务机构接受用人单位委托招聘人员，应当", "要求用人单位提供招聘简章、营业执照或者有关部门批准设立的文件、经办人的身份证件、用人单位的委托证明", "并", "对用人单位提供材料的真实性、合法性进行审查", .must⟩
theorem rule_c2c209d22cd7_33 (e : Evidence) :
    review check_c2c209d22cd7_33 e = .met ↔ complete check_c2c209d22cd7_33 e :=
  met_iff check_c2c209d22cd7_33 e
example : tests check_c2c209d22cd7_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第十五条（节选）　每个公民应当爱护树木花草，保护义务植树成果；
并列行动分别核对
-/
def check_2928b3afe208_15 : Rule :=
  ⟨"每个公民应当", "爱护树木花草", "", "保护义务植树成果", .must⟩
theorem rule_2928b3afe208_15 (e : Evidence) :
    review check_2928b3afe208_15 e = .met ↔ complete check_2928b3afe208_15 e :=
  met_iff check_2928b3afe208_15 e
example : tests check_2928b3afe208_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第五十八条（节选）　在陡坡、急弯、临水、临崖、村庄和人群聚集地路段应当设置必要的安全、防护设施和警示标志，保障行车安全。
并列行动分别核对
-/
def check_831da815302e_58 : Rule :=
  ⟨"在陡坡、急弯、临水、临崖、村庄和人群聚集地路段应当", "设置必要的安全、防护设施和警示标志", "", "保障行车安全", .must⟩
theorem rule_831da815302e_58 (e : Evidence) :
    review check_831da815302e_58 e = .met ↔ complete check_831da815302e_58 e :=
  met_iff check_831da815302e_58 e
example : tests check_831da815302e_58 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第六条（节选）　公民在行使出版自由的时候，必须遵守宪法和法律、法规，不得损害国家的、社会的、集体的利益和其他公民合法的自由和权利。
同案履行及禁止核对
-/
def check_246ea1019564_6 : Rule :=
  ⟨"公民在行使出版自由的时候，必须", "遵守宪法和法律、法规", "不得", "损害国家的、社会的、集体的利益和其他公民合法的自由和权利", .mustNot⟩
theorem rule_246ea1019564_6 (e : Evidence) :
    review check_246ea1019564_6 e = .met ↔ complete check_246ea1019564_6 e :=
  met_iff check_246ea1019564_6 e
example : tests check_246ea1019564_6 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第三十三条（节选）　出版物交易市场的经营管理者（以下简称市场经营管理者）应当查验场内经营者的出版物经营许可证，不得向未取得出版物经营许可证的单位和个人提供出版物发行的经营场所。
同案履行及禁止核对
-/
def check_246ea1019564_33 : Rule :=
  ⟨"出版物交易市场的经营管理者（以下简称市场经营管理者）应当", "查验场内经营者的出版物经营许可证", "不得", "向未取得出版物经营许可证的单位和个人提供出版物发行的经营场所", .mustNot⟩
theorem rule_246ea1019564_33 (e : Evidence) :
    review check_246ea1019564_33 e = .met ↔ complete check_246ea1019564_33 e :=
  met_iff check_246ea1019564_33 e
example : tests check_246ea1019564_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第十三条（节选）　代表提出建议、批评和意见应当使用代表建议、批评和意见专用纸，并亲笔签名。
同案两步履行核对
-/
def check_69e05ddb7c53_13 : Rule :=
  ⟨"代表提出建议、批评和意见应当", "使用代表建议、批评和意见专用纸", "并", "亲笔签名", .must⟩
theorem rule_69e05ddb7c53_13 (e : Evidence) :
    review check_69e05ddb7c53_13 e = .met ↔ complete check_69e05ddb7c53_13 e :=
  met_iff check_69e05ddb7c53_13 e
example : tests check_69e05ddb7c53_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第二十条（节选）　(五)驻在不设区的市、市辖区、县的不属于该所在地县级以下人民政府领导的企业事业单位的选民，应当在其单位所在地的选区登记，并参加所在地的县级的人民代表大会代表的选举。
同案两步履行核对
-/
def check_a29e12877af3_20 : Rule :=
  ⟨"(五)驻在不设区的市、市辖区、县的不属于该所在地县级以下人民政府领导的企业事业单位的选民，应当", "在其单位所在地的选区登记", "并", "参加所在地的县级的人民代表大会代表的选举", .must⟩
theorem rule_a29e12877af3_20 (e : Evidence) :
    review check_a29e12877af3_20 e = .met ↔ complete check_a29e12877af3_20 e :=
  met_iff check_a29e12877af3_20 e
example : tests check_a29e12877af3_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第三十五条（节选）　流动票箱应当有两名以上专人负责，并设有监票人。
同案两步履行核对
-/
def check_a29e12877af3_35 : Rule :=
  ⟨"流动票箱应当", "有两名以上专人负责", "并", "设有监票人", .must⟩
theorem rule_a29e12877af3_35 (e : Evidence) :
    review check_a29e12877af3_35 e = .met ↔ complete check_a29e12877af3_35 e :=
  met_iff check_a29e12877af3_35 e
example : tests check_a29e12877af3_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第二十二条（节选）　在学校内施工作业或者开展其他活动的单位和个人，应当遵守学校的安全制度，服从学校的安全管理。
并列行动分别核对
-/
def check_16bc05201aec_22 : Rule :=
  ⟨"在学校内施工作业或者开展其他活动的单位和个人，应当", "遵守学校的安全制度", "", "服从学校的安全管理", .must⟩
theorem rule_16bc05201aec_22 (e : Evidence) :
    review check_16bc05201aec_22 e = .met ↔ complete check_16bc05201aec_22 e :=
  met_iff check_16bc05201aec_22 e
example : tests check_16bc05201aec_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第六条（节选）　生产经营单位制定或者修改安全生产规章制度，应当听取工会的意见，并给予答复。
同案两步履行核对
-/
def check_3dc590c7f321_6 : Rule :=
  ⟨"生产经营单位制定或者修改安全生产规章制度，应当", "听取工会的意见", "并", "给予答复", .must⟩
theorem rule_3dc590c7f321_6 (e : Evidence) :
    review check_3dc590c7f321_6 e = .met ↔ complete check_3dc590c7f321_6 e :=
  met_iff check_3dc590c7f321_6 e
example : tests check_3dc590c7f321_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第二十二条（节选）　以宗教活动场所为主要游览内容的风景名胜区，其所在地的县级以上人民政府应当协调、处理宗教活动场所与园林、文物、旅游等方面的利益关系，维护宗教活动场所的合法权益。
并列行动分别核对
-/
def check_6d7e5fd787dc_22 : Rule :=
  ⟨"以宗教活动场所为主要游览内容的风景名胜区，其所在地的县级以上人民政府应当", "协调、处理宗教活动场所与园林、文物、旅游等方面的利益关系", "", "维护宗教活动场所的合法权益", .must⟩
theorem rule_6d7e5fd787dc_22 (e : Evidence) :
    review check_6d7e5fd787dc_22 e = .met ↔ complete check_6d7e5fd787dc_22 e :=
  met_iff check_6d7e5fd787dc_22 e
example : tests check_6d7e5fd787dc_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第八条（节选）　确有必要变更的，应当按照会计制度的规定变更，并将变更的原因、情况及对财务状况或者经营成果的影响在财务会计报告中说明；
同案两步履行核对
-/
def check_306f0468118d_8 : Rule :=
  ⟨"确有必要变更的，应当", "按照会计制度的规定变更", "并", "将变更的原因、情况及对财务状况或者经营成果的影响在财务会计报告中说明", .must⟩
theorem rule_306f0468118d_8 (e : Evidence) :
    review check_306f0468118d_8 e = .met ↔ complete check_306f0468118d_8 e :=
  met_iff check_306f0468118d_8 e
example : tests check_306f0468118d_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第二十四条（节选）　各级人民政府在财政预算内应当保障用于农业技术推广的资金，并随财政收入的增长逐年增加对农业技术推广的资金投入。
同案两步履行核对
-/
def check_87477599c5d5_24 : Rule :=
  ⟨"各级人民政府在财政预算内应当", "保障用于农业技术推广的资金", "并", "随财政收入的增长逐年增加对农业技术推广的资金投入", .must⟩
theorem rule_87477599c5d5_24 (e : Evidence) :
    review check_87477599c5d5_24 e = .met ↔ complete check_87477599c5d5_24 e :=
  met_iff check_87477599c5d5_24 e
example : tests check_87477599c5d5_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第八条（节选）　常务委员会在监督工作中应当保守国家秘密、商业秘密、工作秘密，保护个人隐私。
并列行动分别核对
-/
def check_269aa5382a83_8 : Rule :=
  ⟨"常务委员会在监督工作中应当", "保守国家秘密、商业秘密、工作秘密", "", "保护个人隐私", .must⟩
theorem rule_269aa5382a83_8 (e : Evidence) :
    review check_269aa5382a83_8 e = .met ↔ complete check_269aa5382a83_8 e :=
  met_iff check_269aa5382a83_8 e
example : tests check_269aa5382a83_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第十七条（节选）　企业名称、个体工商户名称应当使用规范汉字，不得使用汉语拼音、字母、阿拉伯数字。
同案履行及禁止核对
-/
def check_5347b250296c_17 : Rule :=
  ⟨"企业名称、个体工商户名称应当", "使用规范汉字", "不得", "使用汉语拼音、字母、阿拉伯数字", .mustNot⟩
theorem rule_5347b250296c_17 (e : Evidence) :
    review check_5347b250296c_17 e = .met ↔ complete check_5347b250296c_17 e :=
  met_iff check_5347b250296c_17 e
example : tests check_5347b250296c_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第九条（节选）　用于安置归侨的农场发展生产和安排生活的专项资金和物资，当地人民政府和财政、金融等部门应当及时拨给，不得拖欠、截留或者挪用。
同案履行及禁止核对
-/
def check_4fac66943432_9 : Rule :=
  ⟨"用于安置归侨的农场发展生产和安排生活的专项资金和物资，当地人民政府和财政、金融等部门应当", "及时拨给", "不得", "拖欠、截留或者挪用", .mustNot⟩
theorem rule_4fac66943432_9 (e : Evidence) :
    review check_4fac66943432_9 e = .met ↔ complete check_4fac66943432_9 e :=
  met_iff check_4fac66943432_9 e
example : tests check_4fac66943432_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第二十五条（节选）　有关部门对归侨、侨眷提出的申诉应当及时处理，并予以答复。
同案两步履行核对
-/
def check_4fac66943432_25 : Rule :=
  ⟨"有关部门对归侨、侨眷提出的申诉应当", "及时处理", "并", "予以答复", .must⟩
theorem rule_4fac66943432_25 (e : Evidence) :
    review check_4fac66943432_25 e = .met ↔ complete check_4fac66943432_25 e :=
  met_iff check_4fac66943432_25 e
example : tests check_4fac66943432_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第四十五条（节选）　电子招标投标交易平台应当允许公民、法人和其他组织免费注册登录和获取依法公开的招标投标信息，并为招标投标活动当事人、行政监督部门和监察机关按照各自职责和注册权限登录使用交易平台提供必要条件。
同案两步履行核对
-/
def check_db8c38cd5f79_45 : Rule :=
  ⟨"电子招标投标交易平台应当", "允许公民、法人和其他组织免费注册登录和获取依法公开的招标投标信息", "并", "为招标投标活动当事人、行政监督部门和监察机关按照各自职责和注册权限登录使用交易平台提供必要条件", .must⟩
theorem rule_db8c38cd5f79_45 (e : Evidence) :
    review check_db8c38cd5f79_45 e = .met ↔ complete check_db8c38cd5f79_45 e :=
  met_iff check_db8c38cd5f79_45 e
example : tests check_db8c38cd5f79_45 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第十四条（节选）　村（居）民委员会、赡养人所在单位或者基层老年人组织应当监督协议的履行，并在协议履行发生争议时进行调解。
同案两步履行核对
-/
def check_a0a3e8b3a550_14 : Rule :=
  ⟨"村（居）民委员会、赡养人所在单位或者基层老年人组织应当", "监督协议的履行", "并", "在协议履行发生争议时进行调解", .must⟩
theorem rule_a0a3e8b3a550_14 (e : Evidence) :
    review check_a0a3e8b3a550_14 e = .met ↔ complete check_a0a3e8b3a550_14 e :=
  met_iff check_a0a3e8b3a550_14 e
example : tests check_a0a3e8b3a550_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第三十三条（节选）　在汛期，水库和其他水工程设施的运行，必须严格执行经批准的度汛方案，服从有管辖权的人民政府防汛指挥机构的指挥调度和监督。
并列行动分别核对
-/
def check_b5d1a5ca8b9e_33 : Rule :=
  ⟨"在汛期，水库和其他水工程设施的运行，必须", "严格执行经批准的度汛方案", "", "服从有管辖权的人民政府防汛指挥机构的指挥调度和监督", .must⟩
theorem rule_b5d1a5ca8b9e_33 (e : Evidence) :
    review check_b5d1a5ca8b9e_33 e = .met ↔ complete check_b5d1a5ca8b9e_33 e :=
  met_iff check_b5d1a5ca8b9e_33 e
example : tests check_b5d1a5ca8b9e_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第三十条（节选）　运输家畜产品应当使用符合国家规定的运载工具，并具备家畜产品运输质量安全需要的温度等条件。
同案两步履行核对
-/
def check_8049c53ef6ec_30 : Rule :=
  ⟨"运输家畜产品应当", "使用符合国家规定的运载工具", "并", "具备家畜产品运输质量安全需要的温度等条件", .must⟩
theorem rule_8049c53ef6ec_30 (e : Evidence) :
    review check_8049c53ef6ec_30 e = .met ↔ complete check_8049c53ef6ec_30 e :=
  met_iff check_8049c53ef6ec_30 e
example : tests check_8049c53ef6ec_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第四十二条（节选）　县级以上人民政府农业农村主管部门在监督检查中发现家畜定点屠宰企业不再具备本条例规定条件的，应当责令停业整顿，并限期整改；
同案两步履行核对
-/
def check_8049c53ef6ec_42 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门在监督检查中发现家畜定点屠宰企业不再具备本条例规定条件的，应当", "责令停业整顿", "并", "限期整改", .must⟩
theorem rule_8049c53ef6ec_42 (e : Evidence) :
    review check_8049c53ef6ec_42 e = .met ↔ complete check_8049c53ef6ec_42 e :=
  met_iff check_8049c53ef6ec_42 e
example : tests check_8049c53ef6ec_42 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第四十条（节选）　依法设置的教育电视台应当按国家有关规定播放教育、教学节目，不得播放与教学内容无关的电影、电视剧和其他娱乐节目。
同案履行及禁止核对
-/
def check_3c7c0a43d31e_40 : Rule :=
  ⟨"依法设置的教育电视台应当", "按国家有关规定播放教育、教学节目", "不得", "播放与教学内容无关的电影、电视剧和其他娱乐节目", .mustNot⟩
theorem rule_3c7c0a43d31e_40 (e : Evidence) :
    review check_3c7c0a43d31e_40 e = .met ↔ complete check_3c7c0a43d31e_40 e :=
  met_iff check_3c7c0a43d31e_40 e
example : tests check_3c7c0a43d31e_40 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第十七条（节选）　从事工程造价咨询的单位，应当执行国家和地方发布的工程计价依据，并参考价格指数变动情况。
同案两步履行核对
-/
def check_8d837087e819_17 : Rule :=
  ⟨"从事工程造价咨询的单位，应当", "执行国家和地方发布的工程计价依据", "并", "参考价格指数变动情况", .must⟩
theorem rule_8d837087e819_17 (e : Evidence) :
    review check_8d837087e819_17 e = .met ↔ complete check_8d837087e819_17 e :=
  met_iff check_8d837087e819_17 e
example : tests check_8d837087e819_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第二十三条（节选）　制定区片综合地价应当综合考虑土地原用途、土地资源条件、土地产值、土地区位、土地供求关系、人口以及经济社会发展水平等因素，并至少每三年调整或者重新公布一次。
同案两步履行核对
-/
def check_d6a105acbdd2_23 : Rule :=
  ⟨"制定区片综合地价应当", "综合考虑土地原用途、土地资源条件、土地产值、土地区位、土地供求关系、人口以及经济社会发展水平等因素", "并", "至少每三年调整或者重新公布一次", .must⟩
theorem rule_d6a105acbdd2_23 (e : Evidence) :
    review check_d6a105acbdd2_23 e = .met ↔ complete check_d6a105acbdd2_23 e :=
  met_iff check_d6a105acbdd2_23 e
example : tests check_d6a105acbdd2_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第三十条（节选）　县级以上人民政府及其财政主管部门对有规定用途的政府非税收入应当专款专用，不得挪作他用。
同案履行及禁止核对
-/
def check_1034aad14dff_30 : Rule :=
  ⟨"县级以上人民政府及其财政主管部门对有规定用途的政府非税收入应当", "专款专用", "不得", "挪作他用", .mustNot⟩
theorem rule_1034aad14dff_30 (e : Evidence) :
    review check_1034aad14dff_30 e = .met ↔ complete check_1034aad14dff_30 e :=
  met_iff check_1034aad14dff_30 e
example : tests check_1034aad14dff_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第三条（节选）　基本建设、旅游发展和文物利用等活动必须遵守文物保护工作的方针，不得对文物造成损害。
同案履行及禁止核对
-/
def check_bd47c9e6c64a_3 : Rule :=
  ⟨"基本建设、旅游发展和文物利用等活动必须", "遵守文物保护工作的方针", "不得", "对文物造成损害", .mustNot⟩
theorem rule_bd47c9e6c64a_3 (e : Evidence) :
    review check_bd47c9e6c64a_3 e = .met ↔ complete check_bd47c9e6c64a_3 e :=
  met_iff check_bd47c9e6c64a_3 e
example : tests check_bd47c9e6c64a_3 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第二十一条（节选）　红色旅游景区、景点为旅游者提供展陈游览、景观游览、体验游览、游览解说等服务，应当传承和弘扬红色文化、红色精神，不得虚构历史、杜撰故事。
同案履行及禁止核对
-/
def check_eaf6eb99cbef_21 : Rule :=
  ⟨"红色旅游景区、景点为旅游者提供展陈游览、景观游览、体验游览、游览解说等服务，应当", "传承和弘扬红色文化、红色精神", "不得", "虚构历史、杜撰故事", .mustNot⟩
theorem rule_eaf6eb99cbef_21 (e : Evidence) :
    review check_eaf6eb99cbef_21 e = .met ↔ complete check_eaf6eb99cbef_21 e :=
  met_iff check_eaf6eb99cbef_21 e
example : tests check_eaf6eb99cbef_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第十二条（节选）　无障碍设施改造计划应当与国土空间规划相衔接，并明确改造比例、改造时限、鼓励措施等内容。
同案两步履行核对
-/
def check_5a223fca4f85_12 : Rule :=
  ⟨"无障碍设施改造计划应当", "与国土空间规划相衔接", "并", "明确改造比例、改造时限、鼓励措施等内容", .must⟩
theorem rule_5a223fca4f85_12 (e : Evidence) :
    review check_5a223fca4f85_12 e = .met ↔ complete check_5a223fca4f85_12 e :=
  met_iff check_5a223fca4f85_12 e
example : tests check_5a223fca4f85_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当尊重未成年人受教育的权利，保障适龄未成年人依法接受并完成义务教育。
并列行动分别核对
-/
def check_83579ad42747_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当", "尊重未成年人受教育的权利", "", "保障适龄未成年人依法接受并完成义务教育", .must⟩
theorem rule_83579ad42747_12 (e : Evidence) :
    review check_83579ad42747_12 e = .met ↔ complete check_83579ad42747_12 e :=
  met_iff check_83579ad42747_12 e
example : tests check_83579ad42747_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第三十一条（节选）　县级以上人民政府林业主管部门依照本条例规定行使职权，当事人应当协助、配合，不得拒绝、阻挠。
同案履行及禁止核对
-/
def check_061885a49bbc_31 : Rule :=
  ⟨"县级以上人民政府林业主管部门依照本条例规定行使职权，当事人应当", "协助、配合", "不得", "拒绝、阻挠", .mustNot⟩
theorem rule_061885a49bbc_31 (e : Evidence) :
    review check_061885a49bbc_31 e = .met ↔ complete check_061885a49bbc_31 e :=
  met_iff check_061885a49bbc_31 e
example : tests check_061885a49bbc_31 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第五十一条（节选）　有关部门对残疾人联合会提出的意见或者建议应当按照规定调查处理，并及时将处理情况书面告知残疾人联合会。
同案两步履行核对
-/
def check_2d81521eaaf1_51 : Rule :=
  ⟨"有关部门对残疾人联合会提出的意见或者建议应当", "按照规定调查处理", "并", "及时将处理情况书面告知残疾人联合会", .must⟩
theorem rule_2d81521eaaf1_51 (e : Evidence) :
    review check_2d81521eaaf1_51 e = .met ↔ complete check_2d81521eaaf1_51 e :=
  met_iff check_2d81521eaaf1_51 e
example : tests check_2d81521eaaf1_51 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第十一条（节选）　对划定为饮用水水源保护区或者具有重要生态功能的湖泊，县级以上人民政府应当建立市场化、多元化生态补偿机制，并在资金投入、基础设施建设等方面给予支持。
同案两步履行核对
-/
def check_9fd83f97aa05_11 : Rule :=
  ⟨"对划定为饮用水水源保护区或者具有重要生态功能的湖泊，县级以上人民政府应当", "建立市场化、多元化生态补偿机制", "并", "在资金投入、基础设施建设等方面给予支持", .must⟩
theorem rule_9fd83f97aa05_11 (e : Evidence) :
    review check_9fd83f97aa05_11 e = .met ↔ complete check_9fd83f97aa05_11 e :=
  met_iff check_9fd83f97aa05_11 e
example : tests check_9fd83f97aa05_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第五十条（节选）　在城市规划区清运建筑及房屋装修垃圾、工程渣土或者单位自行清运生活垃圾，应当向城市市容环境主管部门申报，并按规定的时间、线路清运、倾倒到指定的地点。
同案两步履行核对
-/
def check_d9d8aef24565_50 : Rule :=
  ⟨"在城市规划区清运建筑及房屋装修垃圾、工程渣土或者单位自行清运生活垃圾，应当", "向城市市容环境主管部门申报", "并", "按规定的时间、线路清运、倾倒到指定的地点", .must⟩
theorem rule_d9d8aef24565_50 (e : Evidence) :
    review check_d9d8aef24565_50 e = .met ↔ complete check_d9d8aef24565_50 e :=
  met_iff check_d9d8aef24565_50 e
example : tests check_d9d8aef24565_50 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第十五条（节选）　报刊、广播、电视等传播媒体应当开展多种形式的禁毒宣传，安排专门版面、时段免费刊登、播放禁毒公益广告。
并列行动分别核对
-/
def check_e7b1b9dea823_15 : Rule :=
  ⟨"报刊、广播、电视等传播媒体应当", "开展多种形式的禁毒宣传", "", "安排专门版面、时段免费刊登、播放禁毒公益广告", .must⟩
theorem rule_e7b1b9dea823_15 (e : Evidence) :
    review check_e7b1b9dea823_15 e = .met ↔ complete check_e7b1b9dea823_15 e :=
  met_iff check_e7b1b9dea823_15 e
example : tests check_e7b1b9dea823_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第四十一条（节选）　合并前必须进行资产评估，并编制资产负债表及财产清单。
同案两步履行核对
-/
def check_05dc7d1961b0_41 : Rule :=
  ⟨"合并前必须", "进行资产评估", "并", "编制资产负债表及财产清单", .must⟩
theorem rule_05dc7d1961b0_41 (e : Evidence) :
    review check_05dc7d1961b0_41 e = .met ↔ complete check_05dc7d1961b0_41 e :=
  met_iff check_05dc7d1961b0_41 e
example : tests check_05dc7d1961b0_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第九条（节选）　县级以上人民政府财政主管部门开展财政监督检查，应当组成检查组，并指定检查组组长。
同案两步履行核对
-/
def check_423aa4a7cf33_9 : Rule :=
  ⟨"县级以上人民政府财政主管部门开展财政监督检查，应当", "组成检查组", "并", "指定检查组组长", .must⟩
theorem rule_423aa4a7cf33_9 (e : Evidence) :
    review check_423aa4a7cf33_9 e = .met ↔ complete check_423aa4a7cf33_9 e :=
  met_iff check_423aa4a7cf33_9 e
example : tests check_423aa4a7cf33_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第十一条（节选）　机关、企事业单位、住宅小区物业管理单位等应当在适宜位置设置接收邮件场所，并为邮政企业、快递企业投递提供便利。
同案两步履行核对
-/
def check_16f0dc247c9c_11 : Rule :=
  ⟨"机关、企事业单位、住宅小区物业管理单位等应当", "在适宜位置设置接收邮件场所", "并", "为邮政企业、快递企业投递提供便利", .must⟩
theorem rule_16f0dc247c9c_11 (e : Evidence) :
    review check_16f0dc247c9c_11 e = .met ↔ complete check_16f0dc247c9c_11 e :=
  met_iff check_16f0dc247c9c_11 e
example : tests check_16f0dc247c9c_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第二十五条（节选）　集体合同期限届满的企业应当在合同期满前六十日内进行续订合同的协商，并按照本条例的规定做好集体合同的续签工作。
同案两步履行核对
-/
def check_a9f5c93d8fb4_25 : Rule :=
  ⟨"集体合同期限届满的企业应当", "在合同期满前六十日内进行续订合同的协商", "并", "按照本条例的规定做好集体合同的续签工作", .must⟩
theorem rule_a9f5c93d8fb4_25 (e : Evidence) :
    review check_a9f5c93d8fb4_25 e = .met ↔ complete check_a9f5c93d8fb4_25 e :=
  met_iff check_a9f5c93d8fb4_25 e
example : tests check_a9f5c93d8fb4_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第十二条（节选）　碘盐包装必须密封，并标明产地、厂名、含碘量、生产日期、有效期和使用说明。
同案两步履行核对
-/
def check_b01f28c022a5_12 : Rule :=
  ⟨"碘盐包装必须", "密封", "并", "标明产地、厂名、含碘量、生产日期、有效期和使用说明", .must⟩
theorem rule_b01f28c022a5_12 (e : Evidence) :
    review check_b01f28c022a5_12 e = .met ↔ complete check_b01f28c022a5_12 e :=
  met_iff check_b01f28c022a5_12 e
example : tests check_b01f28c022a5_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第十四条（节选）　碘盐与非碘盐必须分库或者分垛存放，并有明显标志。
同案两步履行核对
-/
def check_b01f28c022a5_14 : Rule :=
  ⟨"碘盐与非碘盐必须", "分库或者分垛存放", "并", "有明显标志", .must⟩
theorem rule_b01f28c022a5_14 (e : Evidence) :
    review check_b01f28c022a5_14 e = .met ↔ complete check_b01f28c022a5_14 e :=
  met_iff check_b01f28c022a5_14 e
example : tests check_b01f28c022a5_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第十九条（节选）　经营碘盐零售业务的单位和个人，应当从食盐定点批发企业进货，不得从未经批准的单位和个人购进碘盐。
同案履行及禁止核对
-/
def check_b01f28c022a5_19 : Rule :=
  ⟨"经营碘盐零售业务的单位和个人，应当", "从食盐定点批发企业进货", "不得", "从未经批准的单位和个人购进碘盐", .mustNot⟩
theorem rule_b01f28c022a5_19 (e : Evidence) :
    review check_b01f28c022a5_19 e = .met ↔ complete check_b01f28c022a5_19 e :=
  met_iff check_b01f28c022a5_19 e
example : tests check_b01f28c022a5_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
