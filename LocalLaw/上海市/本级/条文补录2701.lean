import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第十五条（节选）　市中医药管理等部门应当通过组织中医药专家团队赴社区服务、设立专科专病联盟、在基层建立名中医工作室等方式，加大中医药优质资源服务基层的力度。
明示途径核对
-/
def check_081afdb5775d_15 : Rule := ⟨"市中医药管理等部门", .means, "通过", "组织中医药专家团队赴社区服务、设立专科专病联盟、在基层建立名中医工作室等方式", "加大中医药优质资源服务基层的力度"⟩
theorem rule_081afdb5775d_15 (e : Evidence) :
    review check_081afdb5775d_15 e = .met ↔ fulfilled check_081afdb5775d_15 e :=
  met_iff check_081afdb5775d_15 e
example : tests check_081afdb5775d_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第十八条（节选）　区和乡镇人民政府应当结合资源优势和产业特色，促进农业与旅游、文化、健康养老、体育、新能源等产业相结合的乡村现代产业发展。
结合情形核对
-/
def check_94f4eb59eabd_18 : Rule := ⟨"区和乡镇人民政府", .circumstance, "结合", "资源优势和产业特色", "促进农业与旅游、文化、健康养老、体育、新能源等产业相结合的乡村现代产业发展"⟩
theorem rule_94f4eb59eabd_18 (e : Evidence) :
    review check_94f4eb59eabd_18 e = .met ↔ fulfilled check_94f4eb59eabd_18 e :=
  met_iff check_94f4eb59eabd_18 e
example : tests check_94f4eb59eabd_18 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第二十六条（节选）　市、相关区人民政府应当根据农业资源禀赋和产业基础，打造特色果蔬、农旅融合、现代畜禽养殖、高端设施农业、无人农场等现代绿色农业产业片区，
遵照依据核对
-/
def check_94f4eb59eabd_26 : Rule := ⟨"市、相关区人民政府", .source, "根据", "农业资源禀赋和产业基础", "打造特色果蔬、农旅融合、现代畜禽养殖、高端设施农业、无人农场等现代绿色农业产业片区"⟩
theorem rule_94f4eb59eabd_26 (e : Evidence) :
    review check_94f4eb59eabd_26 e = .met ↔ fulfilled check_94f4eb59eabd_26 e :=
  met_iff check_94f4eb59eabd_26 e
example : tests check_94f4eb59eabd_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第十四条（节选）　销售者应当根据产品特点采取必要的保管措施，
遵照依据核对
-/
def check_2515c7d45b79_14 : Rule := ⟨"销售者", .source, "根据", "产品特点", "采取必要的保管措施"⟩
theorem rule_2515c7d45b79_14 (e : Evidence) :
    review check_2515c7d45b79_14 e = .met ↔ fulfilled check_2515c7d45b79_14 e :=
  met_iff check_2515c7d45b79_14 e
example : tests check_2515c7d45b79_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第二十一条（节选）　应当采取宪法宣誓、颁发任命书等形式，增强被选举和任命的国家工作人员的宪法意识、责任意识和公仆意识；
明示途径核对
-/
def check_e21a86e8a194_21 : Rule := ⟨"", .means, "采取", "宪法宣誓、颁发任命书等形式", "增强被选举和任命的国家工作人员的宪法意识、责任意识和公仆意识"⟩
theorem rule_e21a86e8a194_21 (e : Evidence) :
    review check_e21a86e8a194_21 e = .met ↔ fulfilled check_e21a86e8a194_21 e :=
  met_iff check_e21a86e8a194_21 e
example : tests check_e21a86e8a194_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第二十条（节选）　向常务委员会提出议案，必须采用书面形式，写明议题、理由和具体方案。
明示途径核对
-/
def check_38835c5162f5_20 : Rule := ⟨"向常务委员会提出议案，", .means, "采用", "书面形式", "写明议题、理由和具体方案"⟩
theorem rule_38835c5162f5_20 (e : Evidence) :
    review check_38835c5162f5_20 e = .met ↔ fulfilled check_38835c5162f5_20 e :=
  met_iff check_38835c5162f5_20 e
example : tests check_38835c5162f5_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第十条（节选）　涉及个人诉求以及依法应当通过诉讼、仲裁、行政复议等法定途径解决的事项不宜作为人民建议提出。
明示途径核对
-/
def check_0235666387e4_10 : Rule := ⟨"涉及个人诉求以及依法", .means, "通过", "诉讼、仲裁、行政复议等法定途径", "解决的事项不宜作为人民建议提出"⟩
theorem rule_0235666387e4_10 (e : Evidence) :
    review check_0235666387e4_10 e = .met ↔ fulfilled check_0235666387e4_10 e :=
  met_iff check_0235666387e4_10 e
example : tests check_0235666387e4_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第十八条（节选）　市、区人民代表大会常务委员会应当通过听取和审议专项工作报告、组织执法检查、开展询问和质询等方式，加强对本规定执行情况和本市人民建议征集工作开展情况的监督。
明示途径核对
-/
def check_0235666387e4_18 : Rule := ⟨"市、区人民代表大会常务委员会", .means, "通过", "听取和审议专项工作报告、组织执法检查、开展询问和质询等方式", "加强对本规定执行情况和本市人民建议征集工作开展情况的监督"⟩
theorem rule_0235666387e4_18 (e : Evidence) :
    review check_0235666387e4_18 e = .met ↔ fulfilled check_0235666387e4_18 e :=
  met_iff check_0235666387e4_18 e
example : tests check_0235666387e4_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第五条（节选）　市、区人民政府及其有关部门应当结合实际，充分运用现行法律制度及国家政策资源，
结合情形核对
-/
def check_9f983cac7d49_5 : Rule := ⟨"市、区人民政府及其有关部门", .circumstance, "结合", "实际", "充分运用现行法律制度及国家政策资源"⟩
theorem rule_9f983cac7d49_5 (e : Evidence) :
    review check_9f983cac7d49_5 e = .met ↔ fulfilled check_9f983cac7d49_5 e :=
  met_iff check_9f983cac7d49_5 e
example : tests check_9f983cac7d49_5 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第三十四条（节选）　市体育、市场监管等部门应当通过完善相关标准、优化服务保障、加强资金扶持等方式，培育上海体育赛事品牌。
明示途径核对
-/
def check_5ebc768aea75_34 : Rule := ⟨"市体育、市场监管等部门", .means, "通过", "完善相关标准、优化服务保障、加强资金扶持等方式", "培育上海体育赛事品牌"⟩
theorem rule_5ebc768aea75_34 (e : Evidence) :
    review check_5ebc768aea75_34 e = .met ↔ fulfilled check_5ebc768aea75_34 e :=
  met_iff check_5ebc768aea75_34 e
example : tests check_5ebc768aea75_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第四十七条（节选）　规划资源、住房城乡建设管理部门应当按照规定，将配套建设的体育设施纳入规划设计方案、施工图纸审查和竣工验收备案。
遵照依据核对
-/
def check_5ebc768aea75_47 : Rule := ⟨"规划资源、住房城乡建设管理部门", .source, "按照", "规定", "将配套建设的体育设施纳入规划设计方案、施工图纸审查和竣工验收备案"⟩
theorem rule_5ebc768aea75_47 (e : Evidence) :
    review check_5ebc768aea75_47 e = .met ↔ fulfilled check_5ebc768aea75_47 e :=
  met_iff check_5ebc768aea75_47 e
example : tests check_5ebc768aea75_47 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第二十五条（节选）　原水供水企业、公共供水企业、自建设施对外供水企业和供水设施权属单位应当按照规定的供水水压标准，保持不间断供水，
遵照依据核对
-/
def check_40a5d7374c2c_25 : Rule := ⟨"原水供水企业、公共供水企业、自建设施对外供水企业和供水设施权属单位", .source, "按照", "规定的供水水压标准", "保持不间断供水"⟩
theorem rule_40a5d7374c2c_25 (e : Evidence) :
    review check_40a5d7374c2c_25 e = .met ↔ fulfilled check_40a5d7374c2c_25 e :=
  met_iff check_40a5d7374c2c_25 e
example : tests check_40a5d7374c2c_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第二十二条（节选）　电力用户应当按照法律、法规规定和合同约定，采用抄表付费、预购电、预存电费、分期结算等方式，
遵照依据核对
-/
def check_bcdf40d25b74_22 : Rule := ⟨"电力用户", .source, "按照", "法律、法规规定和合同约定", "采用抄表付费、预购电、预存电费、分期结算等方式"⟩
theorem rule_bcdf40d25b74_22 (e : Evidence) :
    review check_bcdf40d25b74_22 e = .met ↔ fulfilled check_bcdf40d25b74_22 e :=
  met_iff check_bcdf40d25b74_22 e
example : tests check_bcdf40d25b74_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第六十八条（节选）　市、区人民代表大会常务委员会应当通过听取和审议专项工作报告、开展执法检查、询问等方式，对同级人民政府、人民法院、人民检察院履行多元化解矛盾纠纷工作职责情况进行监督，
明示途径核对
-/
def check_6fc2556db1f8_68 : Rule := ⟨"市、区人民代表大会常务委员会", .means, "通过", "听取和审议专项工作报告、开展执法检查、询问等方式", "对同级人民政府、人民法院、人民检察院履行多元化解矛盾纠纷工作职责情况进行监督"⟩
theorem rule_6fc2556db1f8_68 (e : Evidence) :
    review check_6fc2556db1f8_68 e = .met ↔ fulfilled check_6fc2556db1f8_68 e :=
  met_iff check_6fc2556db1f8_68 e
example : tests check_6fc2556db1f8_68 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第八条（节选）　镇（乡）人民政府应当通过资源统筹等方式帮助家庭农场解决烘干晾晒、贮藏保鲜、农机服务以及相关设施、设备的保障和更新等问题。
明示途径核对
-/
def check_b4a32d80851a_8 : Rule := ⟨"镇（乡）人民政府", .means, "通过", "资源统筹等方式", "帮助家庭农场解决烘干晾晒、贮藏保鲜、农机服务以及相关设施、设备的保障和更新等问题"⟩
theorem rule_b4a32d80851a_8 (e : Evidence) :
    review check_b4a32d80851a_8 e = .met ↔ fulfilled check_b4a32d80851a_8 e :=
  met_iff check_b4a32d80851a_8 e
example : tests check_b4a32d80851a_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第七十八条（节选）　市、区人民代表大会常务委员会应当通过听取和审议专项工作报告、开展执法检查、询问等方式，对同级人民政府的公共卫生应急管理工作进行监督，
明示途径核对
-/
def check_ebc060a6c84f_78 : Rule := ⟨"市、区人民代表大会常务委员会", .means, "通过", "听取和审议专项工作报告、开展执法检查、询问等方式", "对同级人民政府的公共卫生应急管理工作进行监督"⟩
theorem rule_ebc060a6c84f_78 (e : Evidence) :
    review check_ebc060a6c84f_78 e = .met ↔ fulfilled check_ebc060a6c84f_78 e :=
  met_iff check_ebc060a6c84f_78 e
example : tests check_ebc060a6c84f_78 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第四十六条（节选）　图书馆、文化馆、博物馆（纪念馆）、美术馆、科技馆等公共文化设施的管理单位应当通过信息化、数字化、智能化等技术手段，加强公共文化数字产品内容原创研发，
明示途径核对
-/
def check_59b5edb871ff_46 : Rule := ⟨"图书馆、文化馆、博物馆（纪念馆）、美术馆、科技馆等公共文化设施的管理单位", .means, "通过", "信息化、数字化、智能化等技术手段", "加强公共文化数字产品内容原创研发"⟩
theorem rule_59b5edb871ff_46 (e : Evidence) :
    review check_59b5edb871ff_46 e = .met ↔ fulfilled check_59b5edb871ff_46 e :=
  met_iff check_59b5edb871ff_46 e
example : tests check_59b5edb871ff_46 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第四条（节选）　市和区人民政府应当按照城乡一体化的要求，对公共汽车和电车客运在资金投入、规划用地、设施建设、场站维护、道路通行等方面给予扶持，
遵照依据核对
-/
def check_af824487afce_4 : Rule := ⟨"市和区人民政府", .source, "按照", "城乡一体化的要求", "对公共汽车和电车客运在资金投入、规划用地、设施建设、场站维护、道路通行等方面给予扶持"⟩
theorem rule_af824487afce_4 (e : Evidence) :
    review check_af824487afce_4 e = .met ↔ fulfilled check_af824487afce_4 e :=
  met_iff check_af824487afce_4 e
example : tests check_af824487afce_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第三十六条（节选）　线路站点应当按照方便乘客、站距合理的原则设置。
遵照依据核对
-/
def check_af824487afce_36 : Rule := ⟨"线路站点", .source, "按照", "方便乘客、站距合理的原则", "设置"⟩
theorem rule_af824487afce_36 (e : Evidence) :
    review check_af824487afce_36 e = .met ↔ fulfilled check_af824487afce_36 e :=
  met_iff check_af824487afce_36 e
example : tests check_af824487afce_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第十一条（节选）　专用公路规划应当与省道规划、县道（含乡道、村道）规划相协调。
协调关系核对
-/
def check_a738fb39af4d_11 : Rule := ⟨"专用公路规划", .relation, "与", "省道规划、县道（含乡道、村道）规划", "相协调"⟩
theorem rule_a738fb39af4d_11 (e : Evidence) :
    review check_a738fb39af4d_11 e = .met ↔ fulfilled check_a738fb39af4d_11 e :=
  met_iff check_a738fb39af4d_11 e
example : tests check_a738fb39af4d_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第五十四条（节选）　农村公路的技术条件应当与国家和本市对农村客运、物流发展的要求相匹配。
匹配关系核对
-/
def check_a738fb39af4d_54 : Rule := ⟨"农村公路的技术条件", .relation, "与", "国家和本市对农村客运、物流发展的要求", "相匹配"⟩
theorem rule_a738fb39af4d_54 (e : Evidence) :
    review check_a738fb39af4d_54 e = .met ↔ fulfilled check_a738fb39af4d_54 e :=
  met_iff check_a738fb39af4d_54 e
example : tests check_a738fb39af4d_54 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第二十四条（节选）　犬吠影响他人正常生活的，养犬人应当采取措施予以制止。
明示途径核对
-/
def check_bd4abe27c286_24 : Rule := ⟨"犬吠影响他人正常生活的，养犬人", .means, "采取", "措施", "予以制止"⟩
theorem rule_bd4abe27c286_24 (e : Evidence) :
    review check_bd4abe27c286_24 e = .met ↔ fulfilled check_bd4abe27c286_24 e :=
  met_iff check_bd4abe27c286_24 e
example : tests check_bd4abe27c286_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第三十九条（节选）　从事经营性犬只寄养、美容等活动的，经营者应当采取措施，防止犬只扰民、破坏环境卫生。
明示途径核对
-/
def check_bd4abe27c286_39 : Rule := ⟨"从事经营性犬只寄养、美容等活动的，经营者", .means, "采取", "措施", "防止犬只扰民、破坏环境卫生"⟩
theorem rule_bd4abe27c286_39 (e : Evidence) :
    review check_bd4abe27c286_39 e = .met ↔ fulfilled check_bd4abe27c286_39 e :=
  met_iff check_bd4abe27c286_39 e
example : tests check_bd4abe27c286_39 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第三十三条（节选）　养老机构在提供服务的过程中，应当按照国家有关标准，对老年人进行服务安全风险评估，
遵照依据核对
-/
def check_47edc0560861_33 : Rule := ⟨"养老机构在提供服务的过程中，", .source, "按照", "国家有关标准", "对老年人进行服务安全风险评估"⟩
theorem rule_47edc0560861_33 (e : Evidence) :
    review check_47edc0560861_33 e = .met ↔ fulfilled check_47edc0560861_33 e :=
  met_iff check_47edc0560861_33 e
example : tests check_47edc0560861_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第五十九条（节选）　市高级人民法院、市人民检察院应当根据需要制定支持浦东新区法规司法适用的规范性文件，
遵照依据核对
-/
def check_46784262d050_59 : Rule := ⟨"市高级人民法院、市人民检察院", .source, "根据", "需要", "制定支持浦东新区法规司法适用的规范性文件"⟩
theorem rule_46784262d050_59 (e : Evidence) :
    review check_46784262d050_59 e = .met ↔ fulfilled check_46784262d050_59 e :=
  met_iff check_46784262d050_59 e
example : tests check_46784262d050_59 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第八十六条（节选）　市人民政府及其工作部门、市高级及中级人民法院、市人民检察院及其分院，应当根据地方性法规实施情况向市人民代表大会常务委员会提出清理法规的建议。
遵照依据核对
-/
def check_46784262d050_86 : Rule := ⟨"市人民政府及其工作部门、市高级及中级人民法院、市人民检察院及其分院，", .source, "根据", "地方性法规", "实施情况向市人民代表大会常务委员会提出清理法规的建议"⟩
theorem rule_46784262d050_86 (e : Evidence) :
    review check_46784262d050_86 e = .met ↔ fulfilled check_46784262d050_86 e :=
  met_iff check_46784262d050_86 e
example : tests check_46784262d050_86 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第七条（节选）　华侨在本市依法成立的社会团体，应当依照法律、法规和章程开展活动，
遵照依据核对
-/
def check_16b1c498444e_7 : Rule := ⟨"华侨在本市依法成立的社会团体，", .source, "依照", "法律、法规和章程", "开展活动"⟩
theorem rule_16b1c498444e_7 (e : Evidence) :
    review check_16b1c498444e_7 e = .met ↔ fulfilled check_16b1c498444e_7 e :=
  met_iff check_16b1c498444e_7 e
example : tests check_16b1c498444e_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第十三条（节选）　纳入备案管理的经营者应当根据市行业主管部门的规定，将业务处理系统与协同监管服务平台进行对接。
遵照依据核对
-/
def check_99fe222c87bb_13 : Rule := ⟨"纳入备案管理的经营者", .source, "根据", "市行业主管部门的规定", "将业务处理系统与协同监管服务平台进行对接"⟩
theorem rule_99fe222c87bb_13 (e : Evidence) :
    review check_99fe222c87bb_13 e = .met ↔ fulfilled check_99fe222c87bb_13 e :=
  met_iff check_99fe222c87bb_13 e
example : tests check_99fe222c87bb_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第十一条（节选）　历史文化名镇保护规划应当与国土空间规划相协调，
协调关系核对
-/
def check_7bb476508a3b_11 : Rule := ⟨"历史文化名镇保护规划", .relation, "与", "国土空间规划", "相协调"⟩
theorem rule_7bb476508a3b_11 (e : Evidence) :
    review check_7bb476508a3b_11 e = .met ↔ fulfilled check_7bb476508a3b_11 e :=
  met_iff check_7bb476508a3b_11 e
example : tests check_7bb476508a3b_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第三十四条（节选）　设置的外部设施还应当与建筑立面相协调。
协调关系核对
-/
def check_2fb566997ab1_34 : Rule := ⟨"设置的外部设施还", .relation, "与", "建筑立面", "相协调"⟩
theorem rule_2fb566997ab1_34 (e : Evidence) :
    review check_2fb566997ab1_34 e = .met ↔ fulfilled check_2fb566997ab1_34 e :=
  met_iff check_2fb566997ab1_34 e
example : tests check_2fb566997ab1_34 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第三十二条（节选）　市交通、发展改革、住房城乡建设管理、经济信息化等部门和各区人民政府应当按照科学合理、适度超前的原则，布局建设充电桩、加氢站、港口岸电等配套基础设施。
遵照依据核对
-/
def check_0805a830aefd_32 : Rule := ⟨"市交通、发展改革、住房城乡建设管理、经济信息化等部门和各区人民政府", .source, "按照", "科学合理、适度超前的原则", "布局建设充电桩、加氢站、港口岸电等配套基础设施"⟩
theorem rule_0805a830aefd_32 (e : Evidence) :
    review check_0805a830aefd_32 e = .met ↔ fulfilled check_0805a830aefd_32 e :=
  met_iff check_0805a830aefd_32 e
example : tests check_0805a830aefd_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第十条（节选）　专项规划应当依据发展规划编制，
遵照依据核对
-/
def check_0cdb7b1f3301_10 : Rule := ⟨"专项规划", .source, "依据", "发展规划", "编制"⟩
theorem rule_0cdb7b1f3301_10 (e : Evidence) :
    review check_0cdb7b1f3301_10 e = .met ↔ fulfilled check_0cdb7b1f3301_10 e :=
  met_iff check_0cdb7b1f3301_10 e
example : tests check_0cdb7b1f3301_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第十一条（节选）　区域规划应当依据发展规划编制，
遵照依据核对
-/
def check_0cdb7b1f3301_11 : Rule := ⟨"区域规划", .source, "依据", "发展规划", "编制"⟩
theorem rule_0cdb7b1f3301_11 (e : Evidence) :
    review check_0cdb7b1f3301_11 e = .met ↔ fulfilled check_0cdb7b1f3301_11 e :=
  met_iff check_0cdb7b1f3301_11 e
example : tests check_0cdb7b1f3301_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第十五条（节选）　专项规划、区域规划的规划期应当与发展规划相一致。
一致关系核对
-/
def check_0cdb7b1f3301_15 : Rule := ⟨"专项规划、区域规划的规划期", .relation, "与", "发展规划", "相一致"⟩
theorem rule_0cdb7b1f3301_15 (e : Evidence) :
    review check_0cdb7b1f3301_15 e = .met ↔ fulfilled check_0cdb7b1f3301_15 e :=
  met_iff check_0cdb7b1f3301_15 e
example : tests check_0cdb7b1f3301_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第七条（节选）　依法设立的市台湾同胞投资企业协会应当依照法律、法规和协会章程开展活动，
遵照依据核对
-/
def check_be7c0a20b66a_7 : Rule := ⟨"依法设立的市台湾同胞投资企业协会", .source, "依照", "法律、法规和协会章程", "开展活动"⟩
theorem rule_be7c0a20b66a_7 (e : Evidence) :
    review check_be7c0a20b66a_7 e = .met ↔ fulfilled check_be7c0a20b66a_7 e :=
  met_iff check_be7c0a20b66a_7 e
example : tests check_be7c0a20b66a_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
原文节选
第十五条（节选）　社区学校应当结合社区教育的特点，举办国防教育讲座、报告，
结合情形核对
-/
def check_0da91c4e8402_15 : Rule := ⟨"社区学校", .circumstance, "结合", "社区教育的特点", "举办国防教育讲座、报告"⟩
theorem rule_0da91c4e8402_15 (e : Evidence) :
    review check_0da91c4e8402_15 e = .met ↔ fulfilled check_0da91c4e8402_15 e :=
  met_iff check_0da91c4e8402_15 e
example : tests check_0da91c4e8402_15 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第四条（节选）　土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，应当采取有效措施，防止、减少土壤污染，
明示途径核对
-/
def check_8b94bdea824c_4 : Rule := ⟨"土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，", .means, "采取", "有效措施", "防止、减少土壤污染"⟩
theorem rule_8b94bdea824c_4 (e : Evidence) :
    review check_8b94bdea824c_4 e = .met ↔ fulfilled check_8b94bdea824c_4 e :=
  met_iff check_8b94bdea824c_4 e
example : tests check_8b94bdea824c_4 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第四十一条（节选）　土壤污染防治基金的设立、运行、管理应当按照政府投资基金相关规定执行。
遵照依据核对
-/
def check_8b94bdea824c_41 : Rule := ⟨"土壤污染防治基金的设立、运行、管理", .source, "按照", "政府投资基金相关规定", "执行"⟩
theorem rule_8b94bdea824c_41 (e : Evidence) :
    review check_8b94bdea824c_41 e = .met ↔ fulfilled check_8b94bdea824c_41 e :=
  met_iff check_8b94bdea824c_41 e
example : tests check_8b94bdea824c_41 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第三条（节选）　中心城规划的制定和实施，应当与人口疏解、功能提升、环境改善和景观优化相结合，
结合关系核对
-/
def check_f9563f9fdfd6_3 : Rule := ⟨"中心城规划的制定和实施，", .relation, "与", "人口疏解、功能提升、环境改善和景观优化", "相结合"⟩
theorem rule_f9563f9fdfd6_3 (e : Evidence) :
    review check_f9563f9fdfd6_3 e = .met ↔ fulfilled check_f9563f9fdfd6_3 e :=
  met_iff check_f9563f9fdfd6_3 e
example : tests check_f9563f9fdfd6_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第三十条（节选）　以出让方式提供建设用地的，在相关部门按照各自职责提出出让条件的同时，规划行政管理部门应当依据控制性详细规划提出出让地块的规划条件，作为出让合同的组成部分。
遵照依据核对
-/
def check_f9563f9fdfd6_30 : Rule := ⟨"以出让方式提供建设用地的，在相关部门按照各自职责提出出让条件的同时，规划行政管理部门", .source, "依据", "控制性详细规划提出出让地块的规划条件", "作为出让合同的组成部分"⟩
theorem rule_f9563f9fdfd6_30 (e : Evidence) :
    review check_f9563f9fdfd6_30 e = .met ↔ fulfilled check_f9563f9fdfd6_30 e :=
  met_iff check_f9563f9fdfd6_30 e
example : tests check_f9563f9fdfd6_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第五十八条（节选）　浦东新区应当通过保障民生服务设施、共享社区公共服务设施和公共活动空间、构建便捷社区生活圈等方式推进城市更新空间复合利用。
明示途径核对
-/
def check_6b4826a0ef79_58 : Rule := ⟨"浦东新区", .means, "通过", "保障民生服务设施、共享社区公共服务设施和公共活动空间、构建便捷社区生活圈等方式", "推进城市更新空间复合利用"⟩
theorem rule_6b4826a0ef79_58 (e : Evidence) :
    review check_6b4826a0ef79_58 e = .met ↔ fulfilled check_6b4826a0ef79_58 e :=
  met_iff check_6b4826a0ef79_58 e
example : tests check_6b4826a0ef79_58 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第四十八条（节选）　市宗教团体应当根据申请和当地寺观教堂的情况，拟定为外国人举行集体宗教活动提供专场服务的寺观教堂，
遵照依据核对
-/
def check_d24e8c610dab_48 : Rule := ⟨"市宗教团体", .source, "根据", "申请和当地寺观教堂的情况", "拟定为外国人举行集体宗教活动提供专场服务的寺观教堂"⟩
theorem rule_d24e8c610dab_48 (e : Evidence) :
    review check_d24e8c610dab_48 e = .met ↔ fulfilled check_d24e8c610dab_48 e :=
  met_iff check_d24e8c610dab_48 e
example : tests check_d24e8c610dab_48 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第三十二条（节选）　区人民政府应当按照规定，将市级义务教育转移支付资金全部用于义务教育。
遵照依据核对
-/
def check_3cfef4b3db1f_32 : Rule := ⟨"区人民政府", .source, "按照", "规定", "将市级义务教育转移支付资金全部用于义务教育"⟩
theorem rule_3cfef4b3db1f_32 (e : Evidence) :
    review check_3cfef4b3db1f_32 e = .met ↔ fulfilled check_3cfef4b3db1f_32 e :=
  met_iff check_3cfef4b3db1f_32 e
example : tests check_3cfef4b3db1f_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第五十八条（节选）　市、区人民代表大会常务委员会和乡、镇人民代表大会主席团应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_862463fa6200_58 : Rule := ⟨"市、区人民代表大会常务委员会和乡、镇人民代表大会主席团", .means, "通过", "多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_862463fa6200_58 (e : Evidence) :
    review check_862463fa6200_58 e = .met ↔ fulfilled check_862463fa6200_58 e :=
  met_iff check_862463fa6200_58 e
example : tests check_862463fa6200_58 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第八条（节选）　本市应当采取措施，推动公共服务行业以普通话为服务用语。
明示途径核对
-/
def check_073535fbf1cb_8 : Rule := ⟨"本市", .means, "采取", "措施", "推动公共服务行业以普通话为服务用语"⟩
theorem rule_073535fbf1cb_8 (e : Evidence) :
    review check_073535fbf1cb_8 e = .met ↔ fulfilled check_073535fbf1cb_8 e :=
  met_iff check_073535fbf1cb_8 e
example : tests check_073535fbf1cb_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第四条（节选）　国土空间规划应当按照国家和本市有关规定编制，
遵照依据核对
-/
def check_0a5e96b40015_4 : Rule := ⟨"国土空间规划", .source, "按照", "国家和本市有关规定", "编制"⟩
theorem rule_0a5e96b40015_4 (e : Evidence) :
    review check_0a5e96b40015_4 e = .met ↔ fulfilled check_0a5e96b40015_4 e :=
  met_iff check_0a5e96b40015_4 e
example : tests check_0a5e96b40015_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第三十八条（节选）　体育、人力资源社会保障、教育、财政等部门和残疾人联合会应当采取措施，培育、选拔残疾人竞技体育后备人才，
明示途径核对
-/
def check_017a46b6a220_38 : Rule := ⟨"体育、人力资源社会保障、教育、财政等部门和残疾人联合会", .means, "采取", "措施", "培育、选拔残疾人竞技体育后备人才"⟩
theorem rule_017a46b6a220_38 (e : Evidence) :
    review check_017a46b6a220_38 e = .met ↔ fulfilled check_017a46b6a220_38 e :=
  met_iff check_017a46b6a220_38 e
example : tests check_017a46b6a220_38 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第五十二条（节选）　公共服务机构和公共场所应当通过语音和文字提示并逐步采用手语、盲文等方式，为残疾人提供信息交流服务。
明示途径核对
-/
def check_017a46b6a220_52 : Rule := ⟨"公共服务机构和公共场所", .means, "通过", "语音和文字提示并逐步采用手语、盲文等方式", "为残疾人提供信息交流服务"⟩
theorem rule_017a46b6a220_52 (e : Evidence) :
    review check_017a46b6a220_52 e = .met ↔ fulfilled check_017a46b6a220_52 e :=
  met_iff check_017a46b6a220_52 e
example : tests check_017a46b6a220_52 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第二十条（节选）　新闻媒体应当通过公益广告、专题栏目等形式，无偿开展预防与应急、自救与互救知识的公益宣传。
明示途径核对
-/
def check_65cd11a7a5ee_20 : Rule := ⟨"新闻媒体", .means, "通过", "公益广告、专题栏目等形式", "无偿开展预防与应急、自救与互救知识的公益宣传"⟩
theorem rule_65cd11a7a5ee_20 (e : Evidence) :
    review check_65cd11a7a5ee_20 e = .met ↔ fulfilled check_65cd11a7a5ee_20 e :=
  met_iff check_65cd11a7a5ee_20 e
example : tests check_65cd11a7a5ee_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第十三条（节选）　学校、托幼机构、医院、大型文体活动场馆等人员密集场所的建设工程，应当按照国家有关规定，高于本市房屋建筑的抗震设防要求进行抗震设防。
遵照依据核对
-/
def check_5883591698f6_13 : Rule := ⟨"学校、托幼机构、医院、大型文体活动场馆等人员密集场所的建设工程，", .source, "按照", "国家有关规定", "高于本市房屋建筑的抗震设防要求进行抗震设防"⟩
theorem rule_5883591698f6_13 (e : Evidence) :
    review check_5883591698f6_13 e = .met ↔ fulfilled check_5883591698f6_13 e :=
  met_iff check_5883591698f6_13 e
example : tests check_5883591698f6_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第十六条（节选）　各类学校招生应当按照国家和本市有关规定，对义务教育以后的少数民族考生给予放宽录取标准。
遵照依据核对
-/
def check_6ff44c957235_16 : Rule := ⟨"各类学校招生", .source, "按照", "国家和本市有关规定", "对义务教育以后的少数民族考生给予放宽录取标准"⟩
theorem rule_6ff44c957235_16 (e : Evidence) :
    review check_6ff44c957235_16 e = .met ↔ fulfilled check_6ff44c957235_16 e :=
  met_iff check_6ff44c957235_16 e
example : tests check_6ff44c957235_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第四十六条（节选）　市、区人民政府及相关部门应当根据经济社会发展和市场需求，发展职业教育，
遵照依据核对
-/
def check_cec54cbf2876_46 : Rule := ⟨"市、区人民政府及相关部门", .source, "根据", "经济社会发展和市场需求", "发展职业教育"⟩
theorem rule_cec54cbf2876_46 (e : Evidence) :
    review check_cec54cbf2876_46 e = .met ↔ fulfilled check_cec54cbf2876_46 e :=
  met_iff check_cec54cbf2876_46 e
example : tests check_cec54cbf2876_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第十二条（节选）　突发事件发生时，居民委员会应当按照所在地人民政府的决定和要求，组织、动员居民，
遵照依据核对
-/
def check_142b5a1330fc_12 : Rule := ⟨"突发事件发生时，居民委员会", .source, "按照", "所在地人民政府的决定和要求", "组织、动员居民"⟩
theorem rule_142b5a1330fc_12 (e : Evidence) :
    review check_142b5a1330fc_12 e = .met ↔ fulfilled check_142b5a1330fc_12 e :=
  met_iff check_142b5a1330fc_12 e
example : tests check_142b5a1330fc_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第三十五条（节选）　街道办事处、乡镇人民政府应当通过政府购买服务等方式，鼓励和支持居民区引入专业社会组织，
明示途径核对
-/
def check_142b5a1330fc_35 : Rule := ⟨"街道办事处、乡镇人民政府", .means, "通过", "政府购买服务等方式", "鼓励和支持居民区引入专业社会组织"⟩
theorem rule_142b5a1330fc_35 (e : Evidence) :
    review check_142b5a1330fc_35 e = .met ↔ fulfilled check_142b5a1330fc_35 e :=
  met_iff check_142b5a1330fc_35 e
example : tests check_142b5a1330fc_35 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第二十四条（节选）　设置景观照明以及户外广告设施、户外招牌等户外设施，应当与区域功能相适应，
适应关系核对
-/
def check_99d08ad3a950_24 : Rule := ⟨"设置景观照明以及户外广告设施、户外招牌等户外设施，", .relation, "与", "区域功能", "相适应"⟩
theorem rule_99d08ad3a950_24 (e : Evidence) :
    review check_99d08ad3a950_24 e = .met ↔ fulfilled check_99d08ad3a950_24 e :=
  met_iff check_99d08ad3a950_24 e
example : tests check_99d08ad3a950_24 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第二十四条（节选）　设计单位应当按照技术规范，指派注册执业人员对设计文件进行校审。
遵照依据核对
-/
def check_d7062fcb715b_24 : Rule := ⟨"设计单位", .source, "按照", "技术规范", "指派注册执业人员对设计文件进行校审"⟩
theorem rule_d7062fcb715b_24 (e : Evidence) :
    review check_d7062fcb715b_24 e = .met ↔ fulfilled check_d7062fcb715b_24 e :=
  met_iff check_d7062fcb715b_24 e
example : tests check_d7062fcb715b_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第十条（节选）　征兵宣传教育工作应当按照国务院、中央军委的征兵命令以及市人民政府、上海警备区的征兵命令和其他有关规定进行。
遵照依据核对
-/
def check_881baf7c18cf_10 : Rule := ⟨"征兵宣传教育工作", .source, "按照", "国务院、中央军委的征兵命令以及市人民政府、上海警备区的征兵命令和其他有关规定", "进行"⟩
theorem rule_881baf7c18cf_10 (e : Evidence) :
    review check_881baf7c18cf_10 e = .met ↔ fulfilled check_881baf7c18cf_10 e :=
  met_iff check_881baf7c18cf_10 e
example : tests check_881baf7c18cf_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第十二条（节选）　排水与污水处理规划应当与国土空间规划、水污染防治规划和防洪除涝规划保持一致，
一致关系核对
-/
def check_efc9d9465cf8_12 : Rule := ⟨"排水与污水处理规划", .relation, "与", "国土空间规划、水污染防治规划和防洪除涝规划", "保持一致"⟩
theorem rule_efc9d9465cf8_12 (e : Evidence) :
    review check_efc9d9465cf8_12 e = .met ↔ fulfilled check_efc9d9465cf8_12 e :=
  met_iff check_efc9d9465cf8_12 e
example : tests check_efc9d9465cf8_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第十九条（节选）　建设排水管道检查井和雨水口，应当按照国家和本市有关规定进行，
遵照依据核对
-/
def check_efc9d9465cf8_19 : Rule := ⟨"建设排水管道检查井和雨水口，", .source, "按照", "国家和本市有关规定", "进行"⟩
theorem rule_efc9d9465cf8_19 (e : Evidence) :
    review check_efc9d9465cf8_19 e = .met ↔ fulfilled check_efc9d9465cf8_19 e :=
  met_iff check_efc9d9465cf8_19 e
example : tests check_efc9d9465cf8_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第十五条（节选）　洋山特殊综合保税区、外高桥保税区以及其他综合保税区等区域应当根据国家和本市部署要求，拓展保税研发、保税制造、保税维修等新业态，
遵照依据核对
-/
def check_3fad0a1087d9_15 : Rule := ⟨"洋山特殊综合保税区、外高桥保税区以及其他综合保税区等区域", .source, "根据", "国家和本市部署要求", "拓展保税研发、保税制造、保税维修等新业态"⟩
theorem rule_3fad0a1087d9_15 (e : Evidence) :
    review check_3fad0a1087d9_15 e = .met ↔ fulfilled check_3fad0a1087d9_15 e :=
  met_iff check_3fad0a1087d9_15 e
example : tests check_3fad0a1087d9_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第四十条（节选）　市、区商务部门应当通过开展培训、咨询、提供公共服务等方式，帮助企业提高运用自由贸易协定的能力，
明示途径核对
-/
def check_3fad0a1087d9_40 : Rule := ⟨"市、区商务部门", .means, "通过", "开展培训、咨询、提供公共服务等方式", "帮助企业提高运用自由贸易协定的能力"⟩
theorem rule_3fad0a1087d9_40 (e : Evidence) :
    review check_3fad0a1087d9_40 e = .met ↔ fulfilled check_3fad0a1087d9_40 e :=
  met_iff check_3fad0a1087d9_40 e
example : tests check_3fad0a1087d9_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第五十条（节选）　市、区人民政府及其有关部门和各类社会组织应当通过多种方式，广泛开展社会动员，
明示途径核对
-/
def check_4201e9beaee2_50 : Rule := ⟨"市、区人民政府及其有关部门和各类社会组织", .means, "通过", "多种方式", "广泛开展社会动员"⟩
theorem rule_4201e9beaee2_50 (e : Evidence) :
    review check_4201e9beaee2_50 e = .met ↔ fulfilled check_4201e9beaee2_50 e :=
  met_iff check_4201e9beaee2_50 e
example : tests check_4201e9beaee2_50 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第二十六条（节选）　负责本系统、行业公共数据管理的市级部门（以下简称市级责任部门）应当依据业务职能，制定本系统、行业公共数据资源规划，
遵照依据核对
-/
def check_73ae098bb7c2_26 : Rule := ⟨"负责本系统、行业公共数据管理的市级部门（以下简称市级责任部门）", .source, "依据", "业务职能", "制定本系统、行业公共数据资源规划"⟩
theorem rule_73ae098bb7c2_26 (e : Evidence) :
    review check_73ae098bb7c2_26 e = .met ↔ fulfilled check_73ae098bb7c2_26 e :=
  met_iff check_73ae098bb7c2_26 e
example : tests check_73ae098bb7c2_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第四条（节选）　旅游业发展应当与经济和社会发展相协调，
协调关系核对
-/
def check_e522a675232f_4 : Rule := ⟨"旅游业发展", .relation, "与", "经济和社会发展", "相协调"⟩
theorem rule_e522a675232f_4 (e : Evidence) :
    review check_e522a675232f_4 e = .met ↔ fulfilled check_e522a675232f_4 e :=
  met_iff check_e522a675232f_4 e
example : tests check_e522a675232f_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第十二条（节选）　市、区人民政府有关部门应当根据无废城市建设实施方案，将无废城市建设相关目标、任务纳入本部门工作计划，
遵照依据核对
-/
def check_041a6a6c507b_12 : Rule := ⟨"市、区人民政府有关部门", .source, "根据", "无废城市建设实施方案", "将无废城市建设相关目标、任务纳入本部门工作计划"⟩
theorem rule_041a6a6c507b_12 (e : Evidence) :
    review check_041a6a6c507b_12 e = .met ↔ fulfilled check_041a6a6c507b_12 e :=
  met_iff check_041a6a6c507b_12 e
example : tests check_041a6a6c507b_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第四十九条（节选）　生态环境、发展改革、经济信息化、商务、住房城乡建设管理、绿化市容、农业农村、水务、卫生健康等部门应当通过固体废物污染防治综合监管信息平台，加强资源节约集约利用和固体废物源头减量、循环利用、无害化处置等数据的归集和整合，
明示途径核对
-/
def check_041a6a6c507b_49 : Rule := ⟨"生态环境、发展改革、经济信息化、商务、住房城乡建设管理、绿化市容、农业农村、水务、卫生健康等部门", .means, "通过", "固体废物污染防治综合监管信息平台", "加强资源节约集约利用和固体废物源头减量、循环利用、无害化处置等数据的归集和整合"⟩
theorem rule_041a6a6c507b_49 (e : Evidence) :
    review check_041a6a6c507b_49 e = .met ↔ fulfilled check_041a6a6c507b_49 e :=
  met_iff check_041a6a6c507b_49 e
example : tests check_041a6a6c507b_49 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第三条（节选）　无障碍环境建设是全社会的共同责任，应当与经济社会发展水平相适应，
适应关系核对
-/
def check_8ffd735b1987_3 : Rule := ⟨"无障碍环境建设是全社会的共同责任，", .relation, "与", "经济社会发展水平", "相适应"⟩
theorem rule_8ffd735b1987_3 (e : Evidence) :
    review check_8ffd735b1987_3 e = .met ↔ fulfilled check_8ffd735b1987_3 e :=
  met_iff check_8ffd735b1987_3 e
example : tests check_8ffd735b1987_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第七条（节选）　从事无障碍环境建设的相关单位，应当根据法律、法规、标准和合同约定履行各自责任，加强对工作人员的培训，
遵照依据核对
-/
def check_8ffd735b1987_7 : Rule := ⟨"从事无障碍环境建设的相关单位，", .source, "根据", "法律、法规、标准和合同约定履行各自责任", "加强对工作人员的培训"⟩
theorem rule_8ffd735b1987_7 (e : Evidence) :
    review check_8ffd735b1987_7 e = .met ↔ fulfilled check_8ffd735b1987_7 e :=
  met_iff check_8ffd735b1987_7 e
example : tests check_8ffd735b1987_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第五十六条（节选）　各级人民政府及其有关部门和提供公共服务的场所应当根据残疾人、老年人等社会成员的无障碍需求，为其使用相关信息化服务给予帮助；
遵照依据核对
-/
def check_8ffd735b1987_56 : Rule := ⟨"各级人民政府及其有关部门和提供公共服务的场所", .source, "根据", "残疾人、老年人等社会成员的无障碍需求", "为其使用相关信息化服务给予帮助"⟩
theorem rule_8ffd735b1987_56 (e : Evidence) :
    review check_8ffd735b1987_56 e = .met ↔ fulfilled check_8ffd735b1987_56 e :=
  met_iff check_8ffd735b1987_56 e
example : tests check_8ffd735b1987_56 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第六十二条（节选）　行政服务、社区服务和供水、供电、供气等公共服务机构，以及教育、医疗、养老、托育、公共交通、物业管理等服务机构和企业，应当通过模拟体验、现场操作等多种方式，对工作人员进行无障碍职业道德教育和无障碍服务专业技能、心理咨询等培训，
明示途径核对
-/
def check_8ffd735b1987_62 : Rule := ⟨"行政服务、社区服务和供水、供电、供气等公共服务机构，以及教育、医疗、养老、托育、公共交通、物业管理等服务机构和企业，", .means, "通过", "模拟体验、现场操作等多种方式", "对工作人员进行无障碍职业道德教育和无障碍服务专业技能、心理咨询等培训"⟩
theorem rule_8ffd735b1987_62 (e : Evidence) :
    review check_8ffd735b1987_62 e = .met ↔ fulfilled check_8ffd735b1987_62 e :=
  met_iff check_8ffd735b1987_62 e
example : tests check_8ffd735b1987_62 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第十七条（节选）　机关用地应当按照规划实施土地供应，
遵照依据核对
-/
def check_374ee63cd649_17 : Rule := ⟨"机关用地", .source, "按照", "规划", "实施土地供应"⟩
theorem rule_374ee63cd649_17 (e : Evidence) :
    review check_374ee63cd649_17 e = .met ↔ fulfilled check_374ee63cd649_17 e :=
  met_iff check_374ee63cd649_17 e
example : tests check_374ee63cd649_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第二十条（节选）　市有关行政管理部门对其提出立项申请并组织起草的地方标准，应当采取配套措施，推进地方标准的实施，
明示途径核对
-/
def check_d4b3f4024383_20 : Rule := ⟨"市有关行政管理部门对其提出立项申请并组织起草的地方标准，", .means, "采取", "配套措施", "推进地方标准的实施"⟩
theorem rule_d4b3f4024383_20 (e : Evidence) :
    review check_d4b3f4024383_20 e = .met ↔ fulfilled check_d4b3f4024383_20 e :=
  met_iff check_d4b3f4024383_20 e
example : tests check_d4b3f4024383_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第六条（节选）　市、区人民政府及有关部门应当采取措施，加强档案宣传教育，
明示途径核对
-/
def check_d5645e67f5b6_6 : Rule := ⟨"市、区人民政府及有关部门", .means, "采取", "措施", "加强档案宣传教育"⟩
theorem rule_d5645e67f5b6_6 (e : Evidence) :
    review check_d5645e67f5b6_6 e = .met ↔ fulfilled check_d5645e67f5b6_6 e :=
  met_iff check_d5645e67f5b6_6 e
example : tests check_d5645e67f5b6_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第十八条（节选）　发展改革、经济信息化等部门应当结合本市发展规划和产业政策，发布鼓励民营经济投资重大项目信息，
结合情形核对
-/
def check_c452535b2b0c_18 : Rule := ⟨"发展改革、经济信息化等部门", .circumstance, "结合", "本市发展规划和产业政策", "发布鼓励民营经济投资重大项目信息"⟩
theorem rule_c452535b2b0c_18 (e : Evidence) :
    review check_c452535b2b0c_18 e = .met ↔ fulfilled check_c452535b2b0c_18 e :=
  met_iff check_c452535b2b0c_18 e
example : tests check_c452535b2b0c_18 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第五条（节选）　市水务行政管理部门应当根据取水总量控制指标，制定年度取水计划，
遵照依据核对
-/
def check_fd9a52212196_5 : Rule := ⟨"市水务行政管理部门", .source, "根据", "取水总量控制指标", "制定年度取水计划"⟩
theorem rule_fd9a52212196_5 (e : Evidence) :
    review check_fd9a52212196_5 e = .met ↔ fulfilled check_fd9a52212196_5 e :=
  met_iff check_fd9a52212196_5 e
example : tests check_fd9a52212196_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第二十四条（节选）　水路货物运输经营者运输危险货物，应当按照国家有关危险货物运输的规定执行。
遵照依据核对
-/
def check_8e8be50d9280_24 : Rule := ⟨"水路货物运输经营者运输危险货物，", .source, "按照", "国家有关危险货物运输的规定", "执行"⟩
theorem rule_8e8be50d9280_24 (e : Evidence) :
    review check_8e8be50d9280_24 e = .met ↔ fulfilled check_8e8be50d9280_24 e :=
  met_iff check_8e8be50d9280_24 e
example : tests check_8e8be50d9280_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第三十六条（节选）　各级人民政府应当按照河道规划所确定的分期目标，制定年度整治计划，
遵照依据核对
-/
def check_b15b03ef2e8b_36 : Rule := ⟨"各级人民政府", .source, "按照", "河道规划所确定的分期目标", "制定年度整治计划"⟩
theorem rule_b15b03ef2e8b_36 (e : Evidence) :
    review check_b15b03ef2e8b_36 e = .met ↔ fulfilled check_b15b03ef2e8b_36 e :=
  met_iff check_b15b03ef2e8b_36 e
example : tests check_b15b03ef2e8b_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第三十九条（节选）　干垃圾焚烧产生的热能应当通过发电、供热等方式进行利用。
明示途径核对
-/
def check_247de5fb2342_39 : Rule := ⟨"干垃圾焚烧产生的热能", .means, "通过", "发电、供热等方式", "进行利用"⟩
theorem rule_247de5fb2342_39 (e : Evidence) :
    review check_247de5fb2342_39 e = .met ↔ fulfilled check_247de5fb2342_39 e :=
  met_iff check_247de5fb2342_39 e
example : tests check_247de5fb2342_39 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第四十九条（节选）　市、区生态环境部门应当按照规定，对生活垃圾处理过程中产生的废水、废气、废渣、噪声等污染物排放以及周边土壤污染情况进行监督。
遵照依据核对
-/
def check_247de5fb2342_49 : Rule := ⟨"市、区生态环境部门", .source, "按照", "规定", "对生活垃圾处理过程中产生的废水、废气、废渣、噪声等污染物排放以及周边土壤污染情况进行监督"⟩
theorem rule_247de5fb2342_49 (e : Evidence) :
    review check_247de5fb2342_49 e = .met ↔ fulfilled check_247de5fb2342_49 e :=
  met_iff check_247de5fb2342_49 e
example : tests check_247de5fb2342_49 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第十条（节选）　市、区人大常委会应当通过听取和审议专项工作报告、开展执法检查等方式，加强对知识产权保护工作的监督。
明示途径核对
-/
def check_e20ebd3c05f8_10 : Rule := ⟨"市、区人大常委会", .means, "通过", "听取和审议专项工作报告、开展执法检查等方式", "加强对知识产权保护工作的监督"⟩
theorem rule_e20ebd3c05f8_10 (e : Evidence) :
    review check_e20ebd3c05f8_10 e = .met ↔ fulfilled check_e20ebd3c05f8_10 e :=
  met_iff check_e20ebd3c05f8_10 e
example : tests check_e20ebd3c05f8_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第三十二条（节选）　行政机关对信息主体实施信用惩戒措施的，应当与信息主体违法、违约行为的性质、情节和社会危害程度相适应，
适应关系核对
-/
def check_a75a1106ebe2_32 : Rule := ⟨"行政机关对信息主体实施信用惩戒措施的，", .relation, "与", "信息主体违法、违约行为的性质、情节和社会危害程度", "相适应"⟩
theorem rule_a75a1106ebe2_32 (e : Evidence) :
    review check_a75a1106ebe2_32 e = .met ↔ fulfilled check_a75a1106ebe2_32 e :=
  met_iff check_a75a1106ebe2_32 e
example : tests check_a75a1106ebe2_32 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第二十六条（节选）　最低生活保障家庭中有劳动能力的成员均处于失业状态的，乡镇人民政府、街道办事处和公共就业服务机构应当采取有针对性的措施，确保该家庭至少有一人就业。
明示途径核对
-/
def check_f63336d1b683_26 : Rule := ⟨"最低生活保障家庭中有劳动能力的成员均处于失业状态的，乡镇人民政府、街道办事处和公共就业服务机构", .means, "采取", "有针对性的措施", "确保该家庭至少有一人就业"⟩
theorem rule_f63336d1b683_26 (e : Evidence) :
    review check_f63336d1b683_26 e = .met ↔ fulfilled check_f63336d1b683_26 e :=
  met_iff check_f63336d1b683_26 e
example : tests check_f63336d1b683_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第三十三条（节选）　申请人户籍所在地的乡镇人民政府、街道办事处应当通过入户调查、邻里访问、信函索证、群众评议、居民经济状况核对等方式，对申请人家庭的人口、收入、财产、支出等状况进行调查核实。
明示途径核对
-/
def check_f63336d1b683_33 : Rule := ⟨"申请人户籍所在地的乡镇人民政府、街道办事处", .means, "通过", "入户调查、邻里访问、信函索证、群众评议、居民经济状况核对等方式", "对申请人家庭的人口、收入、财产、支出等状况进行调查核实"⟩
theorem rule_f63336d1b683_33 (e : Evidence) :
    review check_f63336d1b683_33 e = .met ↔ fulfilled check_f63336d1b683_33 e :=
  met_iff check_f63336d1b683_33 e
example : tests check_f63336d1b683_33 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第四十三条（节选）　社会力量参与社会救助，应当与社会救助管理部门及相关机构的救助工作相衔接，
衔接关系核对
-/
def check_f63336d1b683_43 : Rule := ⟨"社会力量参与社会救助，", .relation, "与", "社会救助管理部门及相关机构的救助工作", "相衔接"⟩
theorem rule_f63336d1b683_43 (e : Evidence) :
    review check_f63336d1b683_43 e = .met ↔ fulfilled check_f63336d1b683_43 e :=
  met_iff check_f63336d1b683_43 e
example : tests check_f63336d1b683_43 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第六条（节选）　区县、乡镇人民政府应当按照建设规模、服务项目、服务人口确定每年对社区文化活动中心的财政投入数量，
遵照依据核对
-/
def check_4634fbdddd88_6 : Rule := ⟨"区县、乡镇人民政府", .source, "按照", "建设规模、服务项目、服务人口", "确定每年对社区文化活动中心的财政投入数量"⟩
theorem rule_4634fbdddd88_6 (e : Evidence) :
    review check_4634fbdddd88_6 e = .met ↔ fulfilled check_4634fbdddd88_6 e :=
  met_iff check_4634fbdddd88_6 e
example : tests check_4634fbdddd88_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第十二条（节选）　社区文化活动中心应当通过征询公众意见等形式，了解公众对服务内容的需求，
明示途径核对
-/
def check_4634fbdddd88_12 : Rule := ⟨"社区文化活动中心", .means, "通过", "征询公众意见等形式", "了解公众对服务内容的需求"⟩
theorem rule_4634fbdddd88_12 (e : Evidence) :
    review check_4634fbdddd88_12 e = .met ↔ fulfilled check_4634fbdddd88_12 e :=
  met_iff check_4634fbdddd88_12 e
example : tests check_4634fbdddd88_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第三条（节选）　本市种业发展应当按照国家种业振兴战略部署和都市现代农业发展要求，夯实种质资源基础，
遵照依据核对
-/
def check_9e25e61ea8fc_3 : Rule := ⟨"本市种业发展", .source, "按照", "国家种业振兴战略部署和都市现代农业发展要求", "夯实种质资源基础"⟩
theorem rule_9e25e61ea8fc_3 (e : Evidence) :
    review check_9e25e61ea8fc_3 e = .met ↔ fulfilled check_9e25e61ea8fc_3 e :=
  met_iff check_9e25e61ea8fc_3 e
example : tests check_9e25e61ea8fc_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第十八条（节选）　各类公园、绿地、自然保护区、湿地和野生动物栖息地等生态空间的经营管理单位，应当根据所辖范围内生态空间的自然条件和实际情况，因地制宜建设科普设施，
遵照依据核对
-/
def check_0001d21d3106_18 : Rule := ⟨"各类公园、绿地、自然保护区、湿地和野生动物栖息地等生态空间的经营管理单位，", .source, "根据", "所辖范围内生态空间的自然条件和实际情况", "因地制宜建设科普设施"⟩
theorem rule_0001d21d3106_18 (e : Evidence) :
    review check_0001d21d3106_18 e = .met ↔ fulfilled check_0001d21d3106_18 e :=
  met_iff check_0001d21d3106_18 e
example : tests check_0001d21d3106_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第二十条（节选）　应急管理、民防、卫生健康以及其他相关行政管理部门应当结合本部门职责，开展自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件应对方面的科普活动。
结合情形核对
-/
def check_0001d21d3106_20 : Rule := ⟨"应急管理、民防、卫生健康以及其他相关行政管理部门", .circumstance, "结合", "本部门职责", "开展自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件应对方面的科普活动"⟩
theorem rule_0001d21d3106_20 (e : Evidence) :
    review check_0001d21d3106_20 e = .met ↔ fulfilled check_0001d21d3106_20 e :=
  met_iff check_0001d21d3106_20 e
example : tests check_0001d21d3106_20 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第十三条（节选）　市、区人民政府应当根据粮食和重要农产品保供目标任务，加强耕地种植用途管控。
遵照依据核对
-/
def check_184b7bdb6999_13 : Rule := ⟨"市、区人民政府", .source, "根据", "粮食和重要农产品保供目标任务", "加强耕地种植用途管控"⟩
theorem rule_184b7bdb6999_13 (e : Evidence) :
    review check_184b7bdb6999_13 e = .met ↔ fulfilled check_184b7bdb6999_13 e :=
  met_iff check_184b7bdb6999_13 e
example : tests check_184b7bdb6999_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第五十五条（节选）　学校应当通过学习实践、体验劳动、志愿服务等形式，引导学生养成爱惜粮食、勤俭节约、杜绝浪费的良好习惯。
明示途径核对
-/
def check_184b7bdb6999_55 : Rule := ⟨"学校", .means, "通过", "学习实践、体验劳动、志愿服务等形式", "引导学生养成爱惜粮食、勤俭节约、杜绝浪费的良好习惯"⟩
theorem rule_184b7bdb6999_55 (e : Evidence) :
    review check_184b7bdb6999_55 e = .met ↔ fulfilled check_184b7bdb6999_55 e :=
  met_iff check_184b7bdb6999_55 e
example : tests check_184b7bdb6999_55 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第六十条（节选）　市、区人民代表大会常务委员会应当通过听取和审议专项工作报告、开展执法检查等方式，加强本行政区域内粮食安全保障工作监督。
明示途径核对
-/
def check_184b7bdb6999_60 : Rule := ⟨"市、区人民代表大会常务委员会", .means, "通过", "听取和审议专项工作报告、开展执法检查等方式", "加强本行政区域内粮食安全保障工作监督"⟩
theorem rule_184b7bdb6999_60 (e : Evidence) :
    review check_184b7bdb6999_60 e = .met ↔ fulfilled check_184b7bdb6999_60 e :=
  met_iff check_184b7bdb6999_60 e
example : tests check_184b7bdb6999_60 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第六条（节选）　市、区人民政府应当根据有关规定，对为红十字事业作出突出贡献、社会影响较大的单位和个人给予表彰、奖励。
遵照依据核对
-/
def check_ed8919f13dc8_6 : Rule := ⟨"市、区人民政府", .source, "根据", "有关规定", "对为红十字事业作出突出贡献、社会影响较大的单位和个人给予表彰、奖励"⟩
theorem rule_ed8919f13dc8_6 (e : Evidence) :
    review check_ed8919f13dc8_6 e = .met ↔ fulfilled check_ed8919f13dc8_6 e :=
  met_iff check_ed8919f13dc8_6 e
example : tests check_ed8919f13dc8_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第四十七条（节选）　市、区人民政府及其相关部门、红色资源相关管理单位应当按照红色资源传承弘扬和保护利用的实际需要，加强专业人员培养和队伍建设，
遵照依据核对
-/
def check_37432314a98e_47 : Rule := ⟨"市、区人民政府及其相关部门、红色资源相关管理单位", .source, "按照", "红色资源传承弘扬和保护利用的实际需要", "加强专业人员培养和队伍建设"⟩
theorem rule_37432314a98e_47 (e : Evidence) :
    review check_37432314a98e_47 e = .met ↔ fulfilled check_37432314a98e_47 e :=
  met_iff check_37432314a98e_47 e
example : tests check_37432314a98e_47 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第十六条（节选）　教育培训机构应当按照教育、人力资源和社会保障部门、残疾人联合会的培训计划和要求，注重残疾人的潜能开发，
遵照依据核对
-/
def check_8d9c19d30985_16 : Rule := ⟨"教育培训机构", .source, "按照", "教育、人力资源和社会保障部门、残疾人联合会的培训计划和要求", "注重残疾人的潜能开发"⟩
theorem rule_8d9c19d30985_16 (e : Evidence) :
    review check_8d9c19d30985_16 e = .met ↔ fulfilled check_8d9c19d30985_16 e :=
  met_iff check_8d9c19d30985_16 e
example : tests check_8d9c19d30985_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第十九条（节选）　政府有关部门应当根据终身教育培训机构的性质，将从事终身教育工作的专职教师的职务评聘纳入相关行业职务评聘系列。
遵照依据核对
-/
def check_8d9c19d30985_19 : Rule := ⟨"政府有关部门", .source, "根据", "终身教育培训机构的性质", "将从事终身教育工作的专职教师的职务评聘纳入相关行业职务评聘系列"⟩
theorem rule_8d9c19d30985_19 (e : Evidence) :
    review check_8d9c19d30985_19 e = .met ↔ fulfilled check_8d9c19d30985_19 e :=
  met_iff check_8d9c19d30985_19 e
example : tests check_8d9c19d30985_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第三十一条（节选）　任何单位和个人公开使用市和区人民政府统计机构及有关部门公布的统计资料，应当与公布的统计资料保持一致，
一致关系核对
-/
def check_09241ef1afe9_31 : Rule := ⟨"任何单位和个人公开使用市和区人民政府统计机构及有关部门公布的统计资料，", .relation, "与", "公布的统计资料", "保持一致"⟩
theorem rule_09241ef1afe9_31 (e : Evidence) :
    review check_09241ef1afe9_31 e = .met ↔ fulfilled check_09241ef1afe9_31 e :=
  met_iff check_09241ef1afe9_31 e
example : tests check_09241ef1afe9_31 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第十条（节选）　本市各级人民政府及其有关部门、新闻媒体应当通过多种方式，广泛开展社会宣传教育，
明示途径核对
-/
def check_83b95ecc25f1_10 : Rule := ⟨"本市各级人民政府及其有关部门、新闻媒体", .means, "通过", "多种方式", "广泛开展社会宣传教育"⟩
theorem rule_83b95ecc25f1_10 (e : Evidence) :
    review check_83b95ecc25f1_10 e = .met ↔ fulfilled check_83b95ecc25f1_10 e :=
  met_iff check_83b95ecc25f1_10 e
example : tests check_83b95ecc25f1_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第十四条（节选）　中国（上海）自由贸易试验区临港新片区、崇明世界级生态岛、五个新城等区域的新建民用建筑，应当按照不低于超低能耗建筑标准建设。
遵照依据核对
-/
def check_83b95ecc25f1_14 : Rule := ⟨"中国（上海）自由贸易试验区临港新片区、崇明世界级生态岛、五个新城等区域的新建民用建筑，", .source, "按照", "不低于超低能耗建筑标准", "建设"⟩
theorem rule_83b95ecc25f1_14 (e : Evidence) :
    review check_83b95ecc25f1_14 e = .met ↔ fulfilled check_83b95ecc25f1_14 e :=
  met_iff check_83b95ecc25f1_14 e
example : tests check_83b95ecc25f1_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第二十五条（节选）　普通中小学校应当通过职业体验活动等形式，开展职业启蒙教育。
明示途径核对
-/
def check_e2b9ecad8a81_25 : Rule := ⟨"普通中小学校", .means, "通过", "职业体验活动等形式", "开展职业启蒙教育"⟩
theorem rule_e2b9ecad8a81_25 (e : Evidence) :
    review check_e2b9ecad8a81_25 e = .met ↔ fulfilled check_e2b9ecad8a81_25 e :=
  met_iff check_e2b9ecad8a81_25 e
example : tests check_e2b9ecad8a81_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第二十八条（节选）　公办职业学校的举办者应当按照不低于本市公办职业学校学生人均经费基本支出标准，足额拨付职业教育经费。
遵照依据核对
-/
def check_e2b9ecad8a81_28 : Rule := ⟨"公办职业学校的举办者", .source, "按照", "不低于本市公办职业学校学生人均经费基本支出标准", "足额拨付职业教育经费"⟩
theorem rule_e2b9ecad8a81_28 (e : Evidence) :
    review check_e2b9ecad8a81_28 e = .met ↔ fulfilled check_e2b9ecad8a81_28 e :=
  met_iff check_e2b9ecad8a81_28 e
example : tests check_e2b9ecad8a81_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第二十九条（节选）　城市教育费附加应当按照规定比例，用于职业教育。
遵照依据核对
-/
def check_e2b9ecad8a81_29 : Rule := ⟨"城市教育费附加", .source, "按照", "规定比例", "用于职业教育"⟩
theorem rule_e2b9ecad8a81_29 (e : Evidence) :
    review check_e2b9ecad8a81_29 e = .met ↔ fulfilled check_e2b9ecad8a81_29 e :=
  met_iff check_e2b9ecad8a81_29 e
example : tests check_e2b9ecad8a81_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第二十七条（节选）　港口、码头和船舶应当按照计划以及相关标准规范实施建设和改造。
遵照依据核对
-/
def check_9a97b3fe4cc8_27 : Rule := ⟨"港口、码头和船舶", .source, "按照", "计划以及相关标准", "规范实施建设和改造"⟩
theorem rule_9a97b3fe4cc8_27 (e : Evidence) :
    review check_9a97b3fe4cc8_27 e = .met ↔ fulfilled check_9a97b3fe4cc8_27 e :=
  met_iff check_9a97b3fe4cc8_27 e
example : tests check_9a97b3fe4cc8_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第十二条（节选）　市、区水务部门应当根据年度用水总量控制指标、用水定额，综合考虑用水单位的生产生活需要、节水措施落实情况等，
遵照依据核对
-/
def check_00e95d6e8d64_12 : Rule := ⟨"市、区水务部门", .source, "根据", "年度用水总量控制指标、用水定额", "综合考虑用水单位的生产生活需要、节水措施落实情况等"⟩
theorem rule_00e95d6e8d64_12 (e : Evidence) :
    review check_00e95d6e8d64_12 e = .met ↔ fulfilled check_00e95d6e8d64_12 e :=
  met_iff check_00e95d6e8d64_12 e
example : tests check_00e95d6e8d64_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第三十四条（节选）　公共机构和宾馆、商场、车站、机场、公园等公共场所应当通过设置节水提示和宣传标识等方式，加强节水宣传。
明示途径核对
-/
def check_00e95d6e8d64_34 : Rule := ⟨"公共机构和宾馆、商场、车站、机场、公园等公共场所", .means, "通过", "设置节水提示和宣传标识等方式", "加强节水宣传"⟩
theorem rule_00e95d6e8d64_34 (e : Evidence) :
    review check_00e95d6e8d64_34 e = .met ↔ fulfilled check_00e95d6e8d64_34 e :=
  met_iff check_00e95d6e8d64_34 e
example : tests check_00e95d6e8d64_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第十条（节选）　行业协会商会的名称应当与其业务范围、成员分布、活动地域相一致，
一致关系核对
-/
def check_3795c534d58a_10 : Rule := ⟨"行业协会商会的名称", .relation, "与", "其业务范围、成员分布、活动地域", "相一致"⟩
theorem rule_3795c534d58a_10 (e : Evidence) :
    review check_3795c534d58a_10 e = .met ↔ fulfilled check_3795c534d58a_10 e :=
  met_iff check_3795c534d58a_10 e
example : tests check_3795c534d58a_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第五十五条（节选）　市、区政府审计部门应当按照真实、合法和效益的要求，对本级预算执行和其他财政收支情况以及决算草案进行审计监督，
遵照依据核对
-/
def check_9b22b1f1488f_55 : Rule := ⟨"市、区政府审计部门", .source, "按照", "真实、合法和效益的要求", "对本级预算执行和其他财政收支情况以及决算草案进行审计监督"⟩
theorem rule_9b22b1f1488f_55 (e : Evidence) :
    review check_9b22b1f1488f_55 e = .met ↔ fulfilled check_9b22b1f1488f_55 e :=
  met_iff check_9b22b1f1488f_55 e
example : tests check_9b22b1f1488f_55 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第二十四条（节选）　各级人民政府及其有关部门、人民检察院、人民法院、共产主义青年团、少年先锋队、妇女联合会、残疾人联合会、关心下一代工作委员会等应当采用多种形式，运用融媒体手段和平台，
明示途径核对
-/
def check_861079669184_24 : Rule := ⟨"各级人民政府及其有关部门、人民检察院、人民法院、共产主义青年团、少年先锋队、妇女联合会、残疾人联合会、关心下一代工作委员会等", .means, "采用", "多种形式", "运用融媒体手段和平台"⟩
theorem rule_861079669184_24 (e : Evidence) :
    review check_861079669184_24 e = .met ↔ fulfilled check_861079669184_24 e :=
  met_iff check_861079669184_24 e
example : tests check_861079669184_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第四十三条（节选）　部属高校应当按照部市共建协议，定期向市人民政府提交本市财政经费投入使用绩效报告。
遵照依据核对
-/
def check_5afeaa5b644d_43 : Rule := ⟨"部属高校", .source, "按照", "部市共建协议", "定期向市人民政府提交本市财政经费投入使用绩效报告"⟩
theorem rule_5afeaa5b644d_43 (e : Evidence) :
    review check_5afeaa5b644d_43 e = .met ↔ fulfilled check_5afeaa5b644d_43 e :=
  met_iff check_5afeaa5b644d_43 e
example : tests check_5afeaa5b644d_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第十四条（节选）　港口建设工程安全监督机构应当按照有关规定，对港口设施建设工程施工安全开展监督工作。
遵照依据核对
-/
def check_f3a39d0f87f2_14 : Rule := ⟨"港口建设工程安全监督机构", .source, "按照", "有关规定", "对港口设施建设工程施工安全开展监督工作"⟩
theorem rule_f3a39d0f87f2_14 (e : Evidence) :
    review check_f3a39d0f87f2_14 e = .met ↔ fulfilled check_f3a39d0f87f2_14 e :=
  met_iff check_f3a39d0f87f2_14 e
example : tests check_f3a39d0f87f2_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第十一条（节选）　在特殊情况下，临港新片区为了公共利益的需要依照法律规定对外国投资者的投资实行征收的，应当依照法定程序、以非歧视性的方式进行，
遵照依据核对
-/
def check_cfdad18b2283_11 : Rule := ⟨"在特殊情况下，临港新片区为了公共利益的需要依照法律规定对外国投资者的投资实行征收的，", .source, "依照", "法定程序、以非歧视性的方式", "进行"⟩
theorem rule_cfdad18b2283_11 (e : Evidence) :
    review check_cfdad18b2283_11 e = .met ↔ fulfilled check_cfdad18b2283_11 e :=
  met_iff check_cfdad18b2283_11 e
example : tests check_cfdad18b2283_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
