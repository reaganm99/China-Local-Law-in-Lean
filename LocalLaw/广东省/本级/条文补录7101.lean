import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第一条（节选）　为提高专业技术人员素质，增强自主创新能力，规范继续教育活动，保障专业技术人员的权益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b2edb1bc5388_1 : Rule :=
  ⟨"提高专业技术人员素质", "增强自主创新能力", ["规范继续教育活动", "保障专业技术人员的权益"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b2edb1bc5388_1 (e : Evidence) :
    review check_b2edb1bc5388_1 e = .allSupported ↔ aligned check_b2edb1bc5388_1 e :=
  allSupported_iff check_b2edb1bc5388_1 e
example : tests check_b2edb1bc5388_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第一条（节选）　为了加强专利保护和管理，鼓励发明创造，推动发明创造的应用，提高自主创新能力，促进经济社会发展，根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_507b1c70ffe5_1 : Rule :=
  ⟨"加强专利保护和管理", "鼓励发明创造", ["推动发明创造的应用", "提高自主创新能力", "促进经济社会发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_507b1c70ffe5_1 (e : Evidence) :
    review check_507b1c70ffe5_1 e = .allSupported ↔ aligned check_507b1c70ffe5_1 e :=
  allSupported_iff check_507b1c70ffe5_1 e
example : tests check_507b1c70ffe5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第一条（节选）　为充分发挥流域水资源的综合效益，实现流域水资源可持续利用，防治水害，规范本省行政区域内东江、西江、北江、韩江流域水资源管理，根据《中华人民共和国水法》及有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ddfa9096da2_1 : Rule :=
  ⟨"充分发挥流域水资源的综合效益", "实现流域水资源可持续利用", ["防治水害", "规范本省行政区域内东江、西江、北江、韩江流域水资源管理"], (some "根据《中华人民共和国水法》及有关法律法规"), (some "结合本省实际")⟩
theorem rule_7ddfa9096da2_1 (e : Evidence) :
    review check_7ddfa9096da2_1 e = .allSupported ↔ aligned check_7ddfa9096da2_1 e :=
  allSupported_iff check_7ddfa9096da2_1 e
example : tests check_7ddfa9096da2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第一条（节选）　为了加强乡、民族乡、镇（以下简称乡镇）人民代表大会的工作和建设，完善人民代表大会制度，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_771f7932214d_1 : Rule :=
  ⟨"加强乡、民族乡、镇（以下简称乡镇）人民代表大会的工作和建设", "完善人民代表大会制度", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律规定"), (some "结合本省实际")⟩
theorem rule_771f7932214d_1 (e : Evidence) :
    review check_771f7932214d_1 e = .allSupported ↔ aligned check_771f7932214d_1 e :=
  allSupported_iff check_771f7932214d_1 e
example : tests check_771f7932214d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第一条（节选）　为了加强对产品质量的监督，明确产品质量责任，保护用户、消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》等法律、法规，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_8eac5d407c67_1 : Rule :=
  ⟨"加强对产品质量的监督", "明确产品质量责任", ["保护用户、消费者的合法权益", "维护社会经济秩序"], (some "根据《中华人民共和国产品质量法》等法律、法规"), (some "结合本省实际情况")⟩
theorem rule_8eac5d407c67_1 (e : Evidence) :
    review check_8eac5d407c67_1 e = .allSupported ↔ aligned check_8eac5d407c67_1 e :=
  allSupported_iff check_8eac5d407c67_1 e
example : tests check_8eac5d407c67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第一条（节选）　为了健全省人民代表大会常务委员会的议事程序，保障和规范其行使职权，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律规定，结合本省实际，制定本规则。
并列立法目的与制定依据
-/
def check_b244498400a5_1 : Rule :=
  ⟨"健全省人民代表大会常务委员会的议事程序", "保障和规范其行使职权", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律规定"), (some "结合本省实际")⟩
theorem rule_b244498400a5_1 (e : Evidence) :
    review check_b244498400a5_1 e = .allSupported ↔ aligned check_b244498400a5_1 e :=
  allSupported_iff check_b244498400a5_1 e
example : tests check_b244498400a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第一条（节选）　为了保护企业和企业经营者的合法权益，改善企业经营环境，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee848b5b04cf_1 : Rule :=
  ⟨"保护企业和企业经营者的合法权益", "改善企业经营环境", [], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_ee848b5b04cf_1 (e : Evidence) :
    review check_ee848b5b04cf_1 e = .allSupported ↔ aligned check_ee848b5b04cf_1 e :=
  allSupported_iff check_ee848b5b04cf_1 e
example : tests check_ee848b5b04cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842290301ab
原文节选
第一条（节选）　为了加强体育设施的建设与管理，发展体育事业，增强人民体质，根据《中华人民共和国体育法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0000635c91b0_1 : Rule :=
  ⟨"加强体育设施的建设与管理", "发展体育事业", ["增强人民体质"], (some "根据《中华人民共和国体育法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_0000635c91b0_1 (e : Evidence) :
    review check_0000635c91b0_1 e = .allSupported ↔ aligned check_0000635c91b0_1 e :=
  allSupported_iff check_0000635c91b0_1 e
example : tests check_0000635c91b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第一条（节选）　为了优化中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创新创业创造，促进中小企业健康发展，根据《中华人民共和国中小企业促进法》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_319a5831a2b3_1 : Rule :=
  ⟨"优化中小企业经营环境", "保障中小企业公平参与市场竞争", ["维护中小企业合法权益", "支持中小企业创新创业创造", "促进中小企业健康发展"], (some "根据《中华人民共和国中小企业促进法》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_319a5831a2b3_1 (e : Evidence) :
    review check_319a5831a2b3_1 e = .allSupported ↔ aligned check_319a5831a2b3_1 e :=
  allSupported_iff check_319a5831a2b3_1 e
example : tests check_319a5831a2b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第一条（节选）　为了促进产业有序转移，优化产业布局，推动区域协调发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_267877168b3a_1 : Rule :=
  ⟨"促进产业有序转移", "优化产业布局", ["推动区域协调发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_267877168b3a_1 (e : Evidence) :
    review check_267877168b3a_1 e = .allSupported ↔ aligned check_267877168b3a_1 e :=
  allSupported_iff check_267877168b3a_1 e
example : tests check_267877168b3a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第一条（节选）　为了加快本省民族地区高质量发展，促进民族团结和各民族共同繁荣，根据《中华人民共和国民族区域自治法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9501bf9e19b_1 : Rule :=
  ⟨"加快本省民族地区高质量发展", "促进民族团结和各民族共同繁荣", [], (some "根据《中华人民共和国民族区域自治法》等法律法规"), (some "结合本省实际")⟩
theorem rule_f9501bf9e19b_1 (e : Evidence) :
    review check_f9501bf9e19b_1 e = .allSupported ↔ aligned check_f9501bf9e19b_1 e :=
  allSupported_iff check_f9501bf9e19b_1 e
example : tests check_f9501bf9e19b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第一条（节选）　为了落实海洋强国战略，促进海洋经济高质量发展，全面推进海洋强省建设，根据《中华人民共和国生态环境法典》、《中华人民共和国海域使用管理法》、《中华人民共和国海岛保护法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_16d08a6506ba_1 : Rule :=
  ⟨"落实海洋强国战略", "促进海洋经济高质量发展", ["全面推进海洋强省建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国海域使用管理法》、《中华人民共和国海岛保护法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_16d08a6506ba_1 (e : Evidence) :
    review check_16d08a6506ba_1 e = .allSupported ↔ aligned check_16d08a6506ba_1 e :=
  allSupported_iff check_16d08a6506ba_1 e
example : tests check_16d08a6506ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第一条（节选）　为了贯彻落实《粤港澳大湾区发展规划纲要》，加强港澳青年在粤港澳大湾区内地九市就业创业的服务保障，拓展港澳青年就业创业空间，支持港澳青年更好融入国家发展大局，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f7d8a5744a6_1 : Rule :=
  ⟨"贯彻落实《粤港澳大湾区发展规划纲要》", "加强港澳青年在粤港澳大湾区内地九市就业创业的服务保障", ["拓展港澳青年就业创业空间", "支持港澳青年更好融入国家发展大局"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7f7d8a5744a6_1 (e : Evidence) :
    review check_7f7d8a5744a6_1 e = .allSupported ↔ aligned check_7f7d8a5744a6_1 e :=
  allSupported_iff check_7f7d8a5744a6_1 e
example : tests check_7f7d8a5744a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第一条（节选）　为促进科技成果转化为现实生产力，规范科技成果转化活动，加快实施创新驱动发展战略，推动经济建设和社会发展，根据《中华人民共和国促进科技成果转化法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2f3252d08cc9_1 : Rule :=
  ⟨"促进科技成果转化为现实生产力", "规范科技成果转化活动", ["加快实施创新驱动发展战略", "推动经济建设和社会发展"], (some "根据《中华人民共和国促进科技成果转化法》等法律法规"), (some "结合本省实际")⟩
theorem rule_2f3252d08cc9_1 (e : Evidence) :
    review check_2f3252d08cc9_1 e = .allSupported ↔ aligned check_2f3252d08cc9_1 e :=
  allSupported_iff check_2f3252d08cc9_1 e
example : tests check_2f3252d08cc9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第一条（节选）　为了贯彻落实《粤港澳大湾区发展规划纲要》，加强轨道交通规划建设和安全运营，提高多层次轨道交通互联互通水平，推动粤港澳大湾区轨道交通网络化、公交化、智慧化、便利化、可持续化发展，根据《中华人民共和国铁路法》、《铁路安全管理条例》、《城市公共交通条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa3c24ee55fb_1 : Rule :=
  ⟨"贯彻落实《粤港澳大湾区发展规划纲要》", "加强轨道交通规划建设和安全运营", ["提高多层次轨道交通互联互通水平", "推动粤港澳大湾区轨道交通网络化、公交化、智慧化、便利化、可持续化发展"], (some "根据《中华人民共和国铁路法》、《铁路安全管理条例》、《城市公共交通条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_aa3c24ee55fb_1 (e : Evidence) :
    review check_aa3c24ee55fb_1 e = .allSupported ↔ aligned check_aa3c24ee55fb_1 e :=
  allSupported_iff check_aa3c24ee55fb_1 e
example : tests check_aa3c24ee55fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第一条（节选）　为了加强粤港澳大湾区海上搜寻救助合作，提高海上搜寻救助协同处置能力和水平，保障人民群众生命财产安全，保护海洋生态环境，根据《中华人民共和国突发事件应对法》、《中华人民共和国海上交通安全法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_336f6937fc80_1 : Rule :=
  ⟨"加强粤港澳大湾区海上搜寻救助合作", "提高海上搜寻救助协同处置能力和水平", ["保障人民群众生命财产安全", "保护海洋生态环境"], (some "根据《中华人民共和国突发事件应对法》、《中华人民共和国海上交通安全法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_336f6937fc80_1 (e : Evidence) :
    review check_336f6937fc80_1 e = .allSupported ↔ aligned check_336f6937fc80_1 e :=
  allSupported_iff check_336f6937fc80_1 e
example : tests check_336f6937fc80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省促进粤港澳大湾区消费者权益保护协作规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210a15f200687
原文节选
第一条（节选）　为了贯彻落实《粤港澳大湾区发展规划纲要》，促进跨区域消费者权益保护协作，优化粤港澳大湾区消费环境，有效提升市场一体化水平，建设宜居宜业宜游优质生活圈，根据《中华人民共和国消费者权益保护法》等法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_d5a8fe351d7d_1 : Rule :=
  ⟨"贯彻落实《粤港澳大湾区发展规划纲要》", "促进跨区域消费者权益保护协作", ["优化粤港澳大湾区消费环境", "有效提升市场一体化水平", "建设宜居宜业宜游优质生活圈"], (some "根据《中华人民共和国消费者权益保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d5a8fe351d7d_1 (e : Evidence) :
    review check_d5a8fe351d7d_1 e = .allSupported ↔ aligned check_d5a8fe351d7d_1 e :=
  allSupported_iff check_d5a8fe351d7d_1 e
example : tests check_d5a8fe351d7d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文节选
第一条（节选）　为了贯彻落实《粤港澳大湾区发展规划纲要》，促进与香港特别行政区、澳门特别行政区的气象互利合作，保障人民生命财产安全，服务经济社会发展，根据《中华人民共和国气象法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4559c37c485e_1 : Rule :=
  ⟨"贯彻落实《粤港澳大湾区发展规划纲要》", "促进与香港特别行政区、澳门特别行政区的气象互利合作", ["保障人民生命财产安全", "服务经济社会发展"], (some "根据《中华人民共和国气象法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4559c37c485e_1 (e : Evidence) :
    review check_4559c37c485e_1 e = .allSupported ↔ aligned check_4559c37c485e_1 e :=
  allSupported_iff check_4559c37c485e_1 e
example : tests check_4559c37c485e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2126b84617ef
原文节选
第一条（节选）　为了传承弘扬老区精神，促进本省革命老区振兴发展，推动区域协调发展，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_559d4d0ca74f_1 : Rule :=
  ⟨"传承弘扬老区精神", "促进本省革命老区振兴发展", ["推动区域协调发展"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_559d4d0ca74f_1 (e : Evidence) :
    review check_559d4d0ca74f_1 e = .allSupported ↔ aligned check_559d4d0ca74f_1 e :=
  allSupported_iff check_559d4d0ca74f_1 e
example : tests check_559d4d0ca74f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第一条（节选）　为保证国家机关和国家工作人员廉洁奉公，保障公民控告和检举国家机关和国家工作人员违纪、违法和犯罪行为的权利，根据宪法第四十一条的规定，制定本条例。
并列立法目的与制定依据
-/
def check_faca61ffbb45_1 : Rule :=
  ⟨"保证国家机关和国家工作人员廉洁奉公", "保障公民控告和检举国家机关和国家工作人员违纪、违法和犯罪行为的权利", [], (some "根据宪法第四十一条的规定"), none⟩
theorem rule_faca61ffbb45_1 (e : Evidence) :
    review check_faca61ffbb45_1 e = .allSupported ↔ aligned check_faca61ffbb45_1 e :=
  allSupported_iff check_faca61ffbb45_1 e
example : tests check_faca61ffbb45_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《广东省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d24018170ace2184f2c
原文节选
第一条（节选）　为推动全民义务植树活动的开展，鼓励、组织社会力量参与国土绿化，保护和改善生态环境，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e41fec5872eb_1 : Rule :=
  ⟨"推动全民义务植树活动的开展", "鼓励、组织社会力量参与国土绿化", ["保护和改善生态环境"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_e41fec5872eb_1 (e : Evidence) :
    review check_e41fec5872eb_1 e = .allSupported ↔ aligned check_e41fec5872eb_1 e :=
  allSupported_iff check_e41fec5872eb_1 e
example : tests check_e41fec5872eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第一条（节选）　为了贯彻实施全民健身国家战略，推进健康广东建设，促进全民健身活动开展，提高公民身体素质和健康水平，根据《中华人民共和国体育法》《全民健身条例》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_38b348623363_1 : Rule :=
  ⟨"贯彻实施全民健身国家战略", "推进健康广东建设", ["促进全民健身活动开展", "提高公民身体素质和健康水平"], (some "根据《中华人民共和国体育法》《全民健身条例》等法律法规"), (some "结合本省实际")⟩
theorem rule_38b348623363_1 (e : Evidence) :
    review check_38b348623363_1 e = .allSupported ↔ aligned check_38b348623363_1 e :=
  allSupported_iff check_38b348623363_1 e
example : tests check_38b348623363_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第一条（节选）　为了保障公民的基本阅读权利，提高公民的思想道德素质和科学文化素质，培育和践行社会主义核心价值观，传承中华优秀传统文化，推动全民阅读和文化强省建设，根据《中华人民共和国公共文化服务保障法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef7378746420_1 : Rule :=
  ⟨"保障公民的基本阅读权利", "提高公民的思想道德素质和科学文化素质", ["培育和践行社会主义核心价值观", "传承中华优秀传统文化", "推动全民阅读和文化强省建设"], (some "根据《中华人民共和国公共文化服务保障法》等法律法规"), (some "结合本省实际")⟩
theorem rule_ef7378746420_1 (e : Evidence) :
    review check_ef7378746420_1 e = .allSupported ↔ aligned check_ef7378746420_1 e :=
  allSupported_iff check_ef7378746420_1 e
example : tests check_ef7378746420_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第一条（节选）　为了加强公共文化服务体系建设，保障公民基本文化权益，促进公共文化服务高质量发展，传承中华优秀传统文化，弘扬社会主义核心价值观，推进文化自信自强，提高全民文明素质，根据《中华人民共和国公共文化服务保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_984b277318d8_1 : Rule :=
  ⟨"加强公共文化服务体系建设", "保障公民基本文化权益", ["促进公共文化服务高质量发展", "传承中华优秀传统文化", "弘扬社会主义核心价值观", "推进文化自信自强", "提高全民文明素质"], (some "根据《中华人民共和国公共文化服务保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_984b277318d8_1 (e : Evidence) :
    review check_984b277318d8_1 e = .allSupported ↔ aligned check_984b277318d8_1 e :=
  allSupported_iff check_984b277318d8_1 e
example : tests check_984b277318d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第一条（节选）　为加强公路的建设、养护和管理，促进公路事业发展，根据《中华人民共和国公路法》（以下简称公路法）及有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_98c9515980b5_1 : Rule :=
  ⟨"加强公路的建设、养护和管理", "促进公路事业发展", [], (some "根据《中华人民共和国公路法》（以下简称公路法）及有关法律法规"), (some "结合本省实际")⟩
theorem rule_98c9515980b5_1 (e : Evidence) :
    review check_98c9515980b5_1 e = .allSupported ↔ aligned check_98c9515980b5_1 e :=
  allSupported_iff check_98c9515980b5_1 e
example : tests check_98c9515980b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第一条（节选）　为了积极应对人口老龄化，完善养老服务体系，规范养老服务工作，促进养老服务事业健康发展，根据《中华人民共和国老年人权益保障法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5097f06455cc_1 : Rule :=
  ⟨"积极应对人口老龄化", "完善养老服务体系", ["规范养老服务工作", "促进养老服务事业健康发展"], (some "根据《中华人民共和国老年人权益保障法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_5097f06455cc_1 (e : Evidence) :
    review check_5097f06455cc_1 e = .allSupported ↔ aligned check_5097f06455cc_1 e :=
  allSupported_iff check_5097f06455cc_1 e
example : tests check_5097f06455cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第一条（节选）　为加强农业机械管理，促进农业发展，推进农业机械化，保障人民生命和财产安全，根据国家有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4180d4cc159d_1 : Rule :=
  ⟨"加强农业机械管理", "促进农业发展", ["推进农业机械化", "保障人民生命和财产安全"], (some "根据国家有关法律法规"), (some "结合本省实际")⟩
theorem rule_4180d4cc159d_1 (e : Evidence) :
    review check_4180d4cc159d_1 e = .allSupported ↔ aligned check_4180d4cc159d_1 e :=
  allSupported_iff check_4180d4cc159d_1 e
example : tests check_4180d4cc159d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第一条（节选）　为了加强农村供水管理工作，提高农村供水用水安全保障能力，满足农村生活生产用水需求，促进乡村振兴，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国乡村振兴促进法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_941dbcbe1aaf_1 : Rule :=
  ⟨"加强农村供水管理工作", "提高农村供水用水安全保障能力", ["满足农村生活生产用水需求", "促进乡村振兴"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国乡村振兴促进法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_941dbcbe1aaf_1 (e : Evidence) :
    review check_941dbcbe1aaf_1 e = .allSupported ↔ aligned check_941dbcbe1aaf_1 e :=
  allSupported_iff check_941dbcbe1aaf_1 e
example : tests check_941dbcbe1aaf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第一条（节选）　为了加强农村公路的规划、建设、养护、管理和运营，促进农村公路事业发展，推进乡村振兴战略实施，根据《中华人民共和国公路法》《公路安全保护条例》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_03304b9e1c24_1 : Rule :=
  ⟨"加强农村公路的规划、建设、养护、管理和运营", "促进农村公路事业发展", ["推进乡村振兴战略实施"], (some "根据《中华人民共和国公路法》《公路安全保护条例》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_03304b9e1c24_1 (e : Evidence) :
    review check_03304b9e1c24_1 e = .allSupported ↔ aligned check_03304b9e1c24_1 e :=
  allSupported_iff check_03304b9e1c24_1 e
example : tests check_03304b9e1c24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第一条（节选）　为了规范农村集体资产管理，保护集体资产所有者和经营者的合法权益，促进农村集体经济发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4726bd58a5b3_1 : Rule :=
  ⟨"规范农村集体资产管理", "保护集体资产所有者和经营者的合法权益", ["促进农村集体经济发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4726bd58a5b3_1 (e : Evidence) :
    review check_4726bd58a5b3_1 e = .allSupported ↔ aligned check_4726bd58a5b3_1 e :=
  allSupported_iff check_4726bd58a5b3_1 e
example : tests check_4726bd58a5b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第一条（节选）　为了促进制造业高质量发展，加快推进新型工业化，建设制造强省，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c2d48c4bdde_1 : Rule :=
  ⟨"促进制造业高质量发展", "加快推进新型工业化", ["建设制造强省"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6c2d48c4bdde_1 (e : Evidence) :
    review check_6c2d48c4bdde_1 e = .allSupported ↔ aligned check_6c2d48c4bdde_1 e :=
  allSupported_iff check_6c2d48c4bdde_1 e
example : tests check_6c2d48c4bdde_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第一条（节选）　为了保证化妆品安全，保障公众身体健康，维护化妆品市场秩序，根据《化妆品卫生监督条例》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_da649505dfcc_1 : Rule :=
  ⟨"保证化妆品安全", "保障公众身体健康", ["维护化妆品市场秩序"], (some "根据《化妆品卫生监督条例》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_da649505dfcc_1 (e : Evidence) :
    review check_da649505dfcc_1 e = .allSupported ↔ aligned check_da649505dfcc_1 e :=
  allSupported_iff check_da649505dfcc_1 e
example : tests check_da649505dfcc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文节选
第一条（节选）　为加强企业民主制度建设，保障职工参与民主决策、民主管理和民主监督的权利，维护职工合法权益，促进企业发展，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_49e727816ee5_1 : Rule :=
  ⟨"加强企业民主制度建设", "保障职工参与民主决策、民主管理和民主监督的权利", ["维护职工合法权益", "促进企业发展"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_49e727816ee5_1 (e : Evidence) :
    review check_49e727816ee5_1 e = .allSupported ↔ aligned check_49e727816ee5_1 e :=
  allSupported_iff check_49e727816ee5_1 e
example : tests check_49e727816ee5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第一条（节选）　为了加强历史文化名城、名镇、名村的保护与管理，促进历史文化保护传承与城乡建设融合发展，根据《历史文化名城名镇名村保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4d2c208bd80d_1 : Rule :=
  ⟨"加强历史文化名城、名镇、名村的保护与管理", "促进历史文化保护传承与城乡建设融合发展", [], (some "根据《历史文化名城名镇名村保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4d2c208bd80d_1 (e : Evidence) :
    review check_4d2c208bd80d_1 e = .allSupported ↔ aligned check_4d2c208bd80d_1 e :=
  allSupported_iff check_4d2c208bd80d_1 e
example : tests check_4d2c208bd80d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第一条（节选）　为了加强司法鉴定管理，规范司法鉴定活动，提高司法鉴定质量和公信力，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_30a0141263f9_1 : Rule :=
  ⟨"加强司法鉴定管理", "规范司法鉴定活动", ["提高司法鉴定质量和公信力"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_30a0141263f9_1 (e : Evidence) :
    review check_30a0141263f9_1 e = .allSupported ↔ aligned check_30a0141263f9_1 e :=
  allSupported_iff check_30a0141263f9_1 e
example : tests check_30a0141263f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第一条（节选）　为了保障广东省各级人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，规范代表建议、批评和意见办理工作，根据有关法律法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_80a74871a5b7_1 : Rule :=
  ⟨"保障广东省各级人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "规范代表建议、批评和意见办理工作", [], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_80a74871a5b7_1 (e : Evidence) :
    review check_80a74871a5b7_1 e = .allSupported ↔ aligned check_80a74871a5b7_1 e :=
  allSupported_iff check_80a74871a5b7_1 e
example : tests check_80a74871a5b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第一条（节选）　为了加强规范性文件备案审查工作，保障宪法法律的实施和监督，维护国家法制统一，保障公民、法人和其他组织的合法权益，推进备案审查工作高质量发展，根据《中华人民共和国宪法》《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b392c501fc4c_1 : Rule :=
  ⟨"加强规范性文件备案审查工作", "保障宪法法律的实施和监督", ["维护国家法制统一", "保障公民、法人和其他组织的合法权益", "推进备案审查工作高质量发展"], (some "根据《中华人民共和国宪法》《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》的有关规定"), (some "结合本省实际")⟩
theorem rule_b392c501fc4c_1 (e : Evidence) :
    review check_b392c501fc4c_1 e = .allSupported ↔ aligned check_b392c501fc4c_1 e :=
  allSupported_iff check_b392c501fc4c_1 e
example : tests check_b392c501fc4c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第一条（节选）　为规范商品交易市场秩序，加强对商品交易市场的监督管理，保护经营者和消费者的合法权益，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a240eddbb710_1 : Rule :=
  ⟨"规范商品交易市场秩序", "加强对商品交易市场的监督管理", ["保护经营者和消费者的合法权益"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_a240eddbb710_1 (e : Evidence) :
    review check_a240eddbb710_1 e = .allSupported ↔ aligned check_a240eddbb710_1 e :=
  allSupported_iff check_a240eddbb710_1 e
example : tests check_a240eddbb710_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第一条（节选）　为了加强商品房预售管理，维护预售人和预购人的合法权益，促进房地产业的健康发展，根据《中华人民共和国城市房地产管理法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_104061040fa4_1 : Rule :=
  ⟨"加强商品房预售管理", "维护预售人和预购人的合法权益", ["促进房地产业的健康发展"], (some "根据《中华人民共和国城市房地产管理法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_104061040fa4_1 (e : Evidence) :
    review check_104061040fa4_1 e = .allSupported ↔ aligned check_104061040fa4_1 e :=
  allSupported_iff check_104061040fa4_1 e
example : tests check_104061040fa4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第一条（节选）　为了防治固体废物污染环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a1749b365d1_1 : Rule :=
  ⟨"防治固体废物污染环境", "保障公众健康", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_1a1749b365d1_1 (e : Evidence) :
    review check_1a1749b365d1_1 e = .allSupported ↔ aligned check_1a1749b365d1_1 e :=
  allSupported_iff check_1a1749b365d1_1 e
example : tests check_1a1749b365d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第一条（节选）　为了加强土地管理，保护、开发土地资源，合理利用土地，落实最严格的耕地保护制度，促进社会经济的可持续发展，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1495b88b4382_1 : Rule :=
  ⟨"加强土地管理", "保护、开发土地资源", ["合理利用土地", "落实最严格的耕地保护制度", "促进社会经济的可持续发展"], (some "根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1495b88b4382_1 (e : Evidence) :
    review check_1495b88b4382_1 e = .allSupported ↔ aligned check_1495b88b4382_1 e :=
  allSupported_iff check_1495b88b4382_1 e
example : tests check_1495b88b4382_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第一条（节选）　为加强地名管理，适应城乡建设、社会发展和人民生活需要，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_de589094c9ee_1 : Rule :=
  ⟨"加强地名管理", "适应城乡建设、社会发展和人民生活需要", [], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_de589094c9ee_1 (e : Evidence) :
    review check_de589094c9ee_1 e = .allSupported ↔ aligned check_de589094c9ee_1 e :=
  allSupported_iff check_de589094c9ee_1 e
example : tests check_de589094c9ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第一条（节选）　为了传承发展中华优秀传统文化，弘扬社会主义核心价值观，加强对地方志工作的组织、管理，发挥地方志在促进经济社会发展中的作用，根据国务院《地方志工作条例》及有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_86e00acbdc40_1 : Rule :=
  ⟨"传承发展中华优秀传统文化", "弘扬社会主义核心价值观", ["加强对地方志工作的组织、管理", "发挥地方志在促进经济社会发展中的作用"], (some "根据国务院《地方志工作条例》及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_86e00acbdc40_1 (e : Evidence) :
    review check_86e00acbdc40_1 e = .allSupported ↔ aligned check_86e00acbdc40_1 e :=
  allSupported_iff check_86e00acbdc40_1 e
example : tests check_86e00acbdc40_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一条（节选）　为了规范地方立法活动，健全本省立法制度，提高立法质量，发挥立法的引领和推动作用，保障和发展社会主义民主，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a9ef6a47ad76_1 : Rule :=
  ⟨"规范地方立法活动", "健全本省立法制度", ["提高立法质量", "发挥立法的引领和推动作用", "保障和发展社会主义民主"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律"), (some "结合本省实际")⟩
theorem rule_a9ef6a47ad76_1 (e : Evidence) :
    review check_a9ef6a47ad76_1 e = .allSupported ↔ aligned check_a9ef6a47ad76_1 e :=
  allSupported_iff check_a9ef6a47ad76_1 e
example : tests check_a9ef6a47ad76_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第一条（节选）　为了规范城乡生活垃圾管理，控制污染，保护环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f58a6e422c0b_1 : Rule :=
  ⟨"规范城乡生活垃圾管理", "控制污染", ["保护环境", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f58a6e422c0b_1 (e : Evidence) :
    review check_f58a6e422c0b_1 e = .allSupported ↔ aligned check_f58a6e422c0b_1 e :=
  allSupported_iff check_f58a6e422c0b_1 e
example : tests check_f58a6e422c0b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》（以下简称城乡规划法）和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_af315c3996bd_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》（以下简称城乡规划法）和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_af315c3996bd_1 (e : Evidence) :
    review check_af315c3996bd_1 e = .allSupported ↔ aligned check_af315c3996bd_1 e :=
  allSupported_iff check_af315c3996bd_1 e
example : tests check_af315c3996bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第一条（节选）　为了规范城市控制性详细规划的编制和审批程序，保障城市规划的有效实施，根据《中华人民共和国城乡规划法》等法律、法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_dca7ece526e2_1 : Rule :=
  ⟨"规范城市控制性详细规划的编制和审批程序", "保障城市规划的有效实施", [], (some "根据《中华人民共和国城乡规划法》等法律、法规"), (some "结合我省实际")⟩
theorem rule_dca7ece526e2_1 (e : Evidence) :
    review check_dca7ece526e2_1 e = .allSupported ↔ aligned check_dca7ece526e2_1 e :=
  allSupported_iff check_dca7ece526e2_1 e
example : tests check_dca7ece526e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省外商投资企业与来料加工企业直通港澳自货自运厂车行政许可规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2257c928048c
原文节选
第一条（节选）　为规范对本省外商投资企业、来料加工企业直通港澳自货自运厂车管理，维护直通港澳运输市场秩序，根据《行政许可法》，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_2be31e462720_1 : Rule :=
  ⟨"规范对本省外商投资企业、来料加工企业直通港澳自货自运厂车管理", "维护直通港澳运输市场秩序", [], (some "根据《行政许可法》"), (some "结合本省实际")⟩
theorem rule_2be31e462720_1 (e : Evidence) :
    review check_2be31e462720_1 e = .allSupported ↔ aligned check_2be31e462720_1 e :=
  allSupported_iff check_2be31e462720_1 e
example : tests check_2be31e462720_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第一条（节选）　为保护和改善大气环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2365ca7868c5_1 : Rule :=
  ⟨"保护和改善大气环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2365ca7868c5_1 (e : Evidence) :
    review check_2365ca7868c5_1 e = .allSupported ↔ aligned check_2365ca7868c5_1 e :=
  allSupported_iff check_2365ca7868c5_1 e
example : tests check_2365ca7868c5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第一条（节选）　为了保障失业人员的基本生活，预防失业，促进就业，根据《中华人民共和国社会保险法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a248f14b8e5_1 : Rule :=
  ⟨"保障失业人员的基本生活", "预防失业", ["促进就业"], (some "根据《中华人民共和国社会保险法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9a248f14b8e5_1 (e : Evidence) :
    review check_9a248f14b8e5_1 e = .allSupported ↔ aligned check_9a248f14b8e5_1 e :=
  allSupported_iff check_9a248f14b8e5_1 e
example : tests check_9a248f14b8e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故（以下简称事故），保障人民群众生命、健康和财产安全，促进经济社会协调发展，根据《中华人民共和国安全生产法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_030df7071791_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故（以下简称事故）", ["保障人民群众生命、健康和财产安全", "促进经济社会协调发展"], (some "根据《中华人民共和国安全生产法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_030df7071791_1 (e : Evidence) :
    review check_030df7071791_1 e = .allSupported ↔ aligned check_030df7071791_1 e :=
  allSupported_iff check_030df7071791_1 e
example : tests check_030df7071791_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据宪法、有关法律和《宗教事务条例》等行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_64a6d65d61f0_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据宪法、有关法律和《宗教事务条例》等行政法规"), (some "结合本省实际")⟩
theorem rule_64a6d65d61f0_1 (e : Evidence) :
    review check_64a6d65d61f0_1 e = .allSupported ↔ aligned check_64a6d65d61f0_1 e :=
  allSupported_iff check_64a6d65d61f0_1 e
example : tests check_64a6d65d61f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第一条（节选）　为了保护和鼓励台湾同胞投资者在本省投资，促进海峡两岸的经济发展，根据《中华人民共和国台湾同胞投资保护法》和有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_96c1fcec6903_1 : Rule :=
  ⟨"保护和鼓励台湾同胞投资者在本省投资", "促进海峡两岸的经济发展", [], (some "根据《中华人民共和国台湾同胞投资保护法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_96c1fcec6903_1 (e : Evidence) :
    review check_96c1fcec6903_1 e = .allSupported ↔ aligned check_96c1fcec6903_1 e :=
  allSupported_iff check_96c1fcec6903_1 e
example : tests check_96c1fcec6903_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第一条（节选）　为了促进循环经济发展，减少资源消耗和废物产生，提高资源利用效率，保护和改善环境，实现可持续发展，根据《中华人民共和国循环经济促进法》等有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_c16cb11b4deb_1 : Rule :=
  ⟨"促进循环经济发展", "减少资源消耗和废物产生", ["提高资源利用效率", "保护和改善环境", "实现可持续发展"], (some "根据《中华人民共和国循环经济促进法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_c16cb11b4deb_1 (e : Evidence) :
    review check_c16cb11b4deb_1 e = .allSupported ↔ aligned check_c16cb11b4deb_1 e :=
  allSupported_iff check_c16cb11b4deb_1 e
example : tests check_c16cb11b4deb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第一条（节选）　为了发展农村基层民主，保障农村村民依法实行自治，维护村民合法权益，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_232e4e643036_1 : Rule :=
  ⟨"发展农村基层民主", "保障农村村民依法实行自治", ["维护村民合法权益"], (some "根据《中华人民共和国村民委员会组织法》"), (some "结合本省实际")⟩
theorem rule_232e4e643036_1 (e : Evidence) :
    review check_232e4e643036_1 e = .allSupported ↔ aligned check_232e4e643036_1 e :=
  allSupported_iff check_232e4e643036_1 e
example : tests check_232e4e643036_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第一条（节选）　为实施《中华人民共和国民族区域自治法》和有关法律法规，加快民族自治地方经济和社会的发展，促进民族团结和各民族共同繁荣，结合本省实际，制定本办法。
并列立法目的及地方背景
-/
def check_20b9e05bf9b0_1 : Rule :=
  ⟨"实施《中华人民共和国民族区域自治法》和有关法律法规", "加快民族自治地方经济和社会的发展", ["促进民族团结和各民族共同繁荣"], none, (some "结合本省实际")⟩
theorem rule_20b9e05bf9b0_1 (e : Evidence) :
    review check_20b9e05bf9b0_1 e = .allSupported ↔ aligned check_20b9e05bf9b0_1 e :=
  allSupported_iff check_20b9e05bf9b0_1 e
example : tests check_20b9e05bf9b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第一条（节选）　为了节约保护与合理开发利用水资源，防治水害，实现水资源统一管理和可持续利用，推进生态文明建设，根据《中华人民共和国水法》等有关法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_f60d1610963a_1 : Rule :=
  ⟨"节约保护与合理开发利用水资源", "防治水害", ["实现水资源统一管理和可持续利用", "推进生态文明建设"], (some "根据《中华人民共和国水法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f60d1610963a_1 (e : Evidence) :
    review check_f60d1610963a_1 e = .allSupported ↔ aligned check_f60d1610963a_1 e :=
  allSupported_iff check_f60d1610963a_1 e
example : tests check_f60d1610963a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第一条（节选）　为了加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，促进生产、贸易和科学技术的发展，维护国家利益和消费者、经营者的合法权益，根据《中华人民共和国计量法》和其他有关法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_ee598fe0c04e_1 : Rule :=
  ⟨"加强计量监督管理", "保障国家计量单位制的统一和量值的准确可靠", ["促进生产、贸易和科学技术的发展", "维护国家利益和消费者、经营者的合法权益"], (some "根据《中华人民共和国计量法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ee598fe0c04e_1 (e : Evidence) :
    review check_ee598fe0c04e_1 e = .allSupported ↔ aligned check_ee598fe0c04e_1 e :=
  allSupported_iff check_ee598fe0c04e_1 e
example : tests check_ee598fe0c04e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第一条（节选）　为了保障珠江三角洲地区改革发展规划纲要（以下简称规划纲要）的实施，推动珠江三角洲地区改革创新，促进本省经济社会全面协调可持续发展，根据有关法律法规，制定本条例。
并列立法目的与制定依据
-/
def check_7ac62ae1d96d_1 : Rule :=
  ⟨"保障珠江三角洲地区改革发展规划纲要（以下简称规划纲要）的实施", "推动珠江三角洲地区改革创新", ["促进本省经济社会全面协调可持续发展"], (some "根据有关法律法规"), none⟩
theorem rule_7ac62ae1d96d_1 (e : Evidence) :
    review check_7ac62ae1d96d_1 e = .allSupported ↔ aligned check_7ac62ae1d96d_1 e :=
  allSupported_iff check_7ac62ae1d96d_1 e
example : tests check_7ac62ae1d96d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第一条（节选）　为推动和规范封山育林工作，保护和培育森林资源，促进经济社会和生态环境协调发展，根据《中华人民共和国森林法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5507fd7bc510_1 : Rule :=
  ⟨"推动和规范封山育林工作", "保护和培育森林资源", ["促进经济社会和生态环境协调发展"], (some "根据《中华人民共和国森林法》等法律法规"), (some "结合本省实际")⟩
theorem rule_5507fd7bc510_1 (e : Evidence) :
    review check_5507fd7bc510_1 e = .allSupported ↔ aligned check_5507fd7bc510_1 e :=
  allSupported_iff check_5507fd7bc510_1 e
example : tests check_5507fd7bc510_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第一条（节选）　为规范工会监督用人单位遵守劳动法律、法规，维护劳动者的合法权益，根据《中华人民共和国劳动法》、《中华人民共和国工会法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b96782351f07_1 : Rule :=
  ⟨"规范工会监督用人单位遵守劳动法律、法规", "维护劳动者的合法权益", [], (some "根据《中华人民共和国劳动法》、《中华人民共和国工会法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_b96782351f07_1 (e : Evidence) :
    review check_b96782351f07_1 e = .allSupported ↔ aligned check_b96782351f07_1 e :=
  allSupported_iff check_b96782351f07_1 e
example : tests check_b96782351f07_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第一条（节选）　为了加强工艺美术保护，推动工艺美术事业发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b2616f76cfd7_1 : Rule :=
  ⟨"加强工艺美术保护", "推动工艺美术事业发展", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b2616f76cfd7_1 (e : Evidence) :
    review check_b2616f76cfd7_1 e = .allSupported ↔ aligned check_b2616f76cfd7_1 e :=
  allSupported_iff check_b2616f76cfd7_1 e
example : tests check_b2616f76cfd7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第一条（节选）　为规范工资支付，保障劳动者取得劳动报酬的权利，建立和谐的劳动关系，促进社会稳定和经济发展，根据《中华人民共和国劳动法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9550d03b971_1 : Rule :=
  ⟨"规范工资支付", "保障劳动者取得劳动报酬的权利", ["建立和谐的劳动关系", "促进社会稳定和经济发展"], (some "根据《中华人民共和国劳动法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f9550d03b971_1 (e : Evidence) :
    review check_f9550d03b971_1 e = .allSupported ↔ aligned check_f9550d03b971_1 e :=
  allSupported_iff check_f9550d03b971_1 e
example : tests check_f9550d03b971_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文节选
第一条（节选）　为了加强建筑垃圾管理，推进源头减量和资源化利用，保护和改善生态环境，保障公众健康，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c9fd52e585b6_1 : Rule :=
  ⟨"加强建筑垃圾管理", "推进源头减量和资源化利用", ["保护和改善生态环境", "保障公众健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c9fd52e585b6_1 (e : Evidence) :
    review check_c9fd52e585b6_1 e = .allSupported ↔ aligned check_c9fd52e585b6_1 e :=
  allSupported_iff check_c9fd52e585b6_1 e
example : tests check_c9fd52e585b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第一条（节选）　为加强建设工程勘察、设计管理，保证建设工程勘察、设计质量，保护人民生命和财产安全，促进资源节约，根据《中华人民共和国建筑法》、《建设工程勘察设计管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7dc95508f848_1 : Rule :=
  ⟨"加强建设工程勘察、设计管理", "保证建设工程勘察、设计质量", ["保护人民生命和财产安全", "促进资源节约"], (some "根据《中华人民共和国建筑法》、《建设工程勘察设计管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7dc95508f848_1 (e : Evidence) :
    review check_7dc95508f848_1 e = .allSupported ↔ aligned check_7dc95508f848_1 e :=
  allSupported_iff check_7dc95508f848_1 e
example : tests check_7dc95508f848_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第一条（节选）　为了加强建设工程质量管理，保证建设工程质量和安全，保障公民、法人和其他组织的合法权益，根据《中华人民共和国建筑法》、《建设工程质量管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd2496bc8ea2_1 : Rule :=
  ⟨"加强建设工程质量管理", "保证建设工程质量和安全", ["保障公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国建筑法》、《建设工程质量管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_fd2496bc8ea2_1 (e : Evidence) :
    review check_fd2496bc8ea2_1 e = .allSupported ↔ aligned check_fd2496bc8ea2_1 e :=
  allSupported_iff check_fd2496bc8ea2_1 e
example : tests check_fd2496bc8ea2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省建设工程项目使用袋装水泥和现场搅拌混凝土行政许可规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d83e775d
原文节选
第一条（节选）　为推广散装水泥和预拌混凝土的使用，节约资源，减少环境污染，保障建设工程质量，根据《行政许可法》，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_5213b25b3178_1 : Rule :=
  ⟨"推广散装水泥和预拌混凝土的使用", "节约资源", ["减少环境污染", "保障建设工程质量"], (some "根据《行政许可法》"), (some "结合本省实际")⟩
theorem rule_5213b25b3178_1 (e : Evidence) :
    review check_5213b25b3178_1 e = .allSupported ↔ aligned check_5213b25b3178_1 e :=
  allSupported_iff check_5213b25b3178_1 e
example : tests check_5213b25b3178_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省征收农民集体所有土地各项补偿费管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e2f4e0ce0
原文节选
第一条（节选）　为了加强征收农民集体所有土地各项补偿费的管理，维护集体土地所有者的合法权益，根据《中华人民共和国土地管理法》及有关法律、法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_62d26dceae56_1 : Rule :=
  ⟨"加强征收农民集体所有土地各项补偿费的管理", "维护集体土地所有者的合法权益", [], (some "根据《中华人民共和国土地管理法》及有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_62d26dceae56_1 (e : Evidence) :
    review check_62d26dceae56_1 e = .allSupported ↔ aligned check_62d26dceae56_1 e :=
  allSupported_iff check_62d26dceae56_1 e
example : tests check_62d26dceae56_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织、志愿服务对象的合法权益，鼓励和规范志愿服务，促进志愿服务事业发展，倡导奉献、友爱、互助、进步的志愿服务精神，培育和践行社会主义核心价值观，促进社会文明进步，根据《志愿服务条例》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2965f1952397_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织、志愿服务对象的合法权益", "鼓励和规范志愿服务", ["促进志愿服务事业发展", "倡导奉献、友爱、互助、进步的志愿服务精神", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据《志愿服务条例》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_2965f1952397_1 (e : Evidence) :
    review check_2965f1952397_1 e = .allSupported ↔ aligned check_2965f1952397_1 e :=
  allSupported_iff check_2965f1952397_1 e
example : tests check_2965f1952397_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第一条（节选）　为了促进快递业高质量发展，保障快递安全，维护快递用户、快递从业人员和快递经营企业的合法权益，加强对快递业的监督管理，根据《中华人民共和国邮政法》、《快递暂行条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cddbaa8c4725_1 : Rule :=
  ⟨"促进快递业高质量发展", "保障快递安全", ["维护快递用户、快递从业人员和快递经营企业的合法权益", "加强对快递业的监督管理"], (some "根据《中华人民共和国邮政法》、《快递暂行条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_cddbaa8c4725_1 (e : Evidence) :
    review check_cddbaa8c4725_1 e = .allSupported ↔ aligned check_cddbaa8c4725_1 e :=
  allSupported_iff check_cddbaa8c4725_1 e
example : tests check_cddbaa8c4725_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第一条（节选）　为合理评估房地产价格，维护当事人的合法权益，加强房地产市场管理，根据《中华人民共和国城市房地产管理法》《中华人民共和国资产评估法》等法律法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_975a2db0da3d_1 : Rule :=
  ⟨"合理评估房地产价格", "维护当事人的合法权益", ["加强房地产市场管理"], (some "根据《中华人民共和国城市房地产管理法》《中华人民共和国资产评估法》等法律法规规定"), (some "结合本省实际")⟩
theorem rule_975a2db0da3d_1 (e : Evidence) :
    review check_975a2db0da3d_1 e = .allSupported ↔ aligned check_975a2db0da3d_1 e :=
  allSupported_iff check_975a2db0da3d_1 e
example : tests check_975a2db0da3d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第一条（节选）　为保障散居少数民族的合法权益，维护和发展平等、团结、互助、和谐的社会主义民族关系，促进各民族的共同繁荣，根据宪法和有关法律、法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6476eff2df5f_1 : Rule :=
  ⟨"保障散居少数民族的合法权益", "维护和发展平等、团结、互助、和谐的社会主义民族关系", ["促进各民族的共同繁荣"], (some "根据宪法和有关法律、法规规定"), (some "结合本省实际")⟩
theorem rule_6476eff2df5f_1 (e : Evidence) :
    review check_6476eff2df5f_1 e = .allSupported ↔ aligned check_6476eff2df5f_1 e :=
  allSupported_iff check_6476eff2df5f_1 e
example : tests check_6476eff2df5f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第一条（节选）　为促进文化设施的建设，充分发挥文化设施在繁荣文化事业、壮大文化产业中的作用，根据国务院《公共文化体育设施条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_296539ecca20_1 : Rule :=
  ⟨"促进文化设施的建设", "充分发挥文化设施在繁荣文化事业、壮大文化产业中的作用", [], (some "根据国务院《公共文化体育设施条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_296539ecca20_1 (e : Evidence) :
    review check_296539ecca20_1 e = .allSupported ↔ aligned check_296539ecca20_1 e :=
  allSupported_iff check_296539ecca20_1 e
example : tests check_296539ecca20_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第一条（节选）　为了保障旅游者、旅游经营者和旅游从业人员的合法权益，规范旅游市场秩序，保护和合理开发利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_42272f657f0e_1 : Rule :=
  ⟨"保障旅游者、旅游经营者和旅游从业人员的合法权益", "规范旅游市场秩序", ["保护和合理开发利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_42272f657f0e_1 (e : Evidence) :
    review check_42272f657f0e_1 e = .allSupported ↔ aligned check_42272f657f0e_1 e :=
  allSupported_iff check_42272f657f0e_1 e
example : tests check_42272f657f0e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第一条（节选）　为了加强无线电管理，维护空中电波秩序，有效开发、利用和保护无线电频谱资源，保证各种无线电业务的正常进行，根据《中华人民共和国无线电管理条例》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef99b9ac4dbb_1 : Rule :=
  ⟨"加强无线电管理", "维护空中电波秩序", ["有效开发、利用和保护无线电频谱资源", "保证各种无线电业务的正常进行"], (some "根据《中华人民共和国无线电管理条例》等法律法规"), (some "结合本省实际")⟩
theorem rule_ef99b9ac4dbb_1 (e : Evidence) :
    review check_ef99b9ac4dbb_1 e = .allSupported ↔ aligned check_ef99b9ac4dbb_1 e :=
  allSupported_iff check_ef99b9ac4dbb_1 e
example : tests check_ef99b9ac4dbb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第一条（节选）　为保护未成年人身心健康，保障未成年人合法权益，促进未成年人品德、心理、智力、体质等方面全面发展，根据《中华人民共和国未成年人保护法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a2efe1393b67_1 : Rule :=
  ⟨"保护未成年人身心健康", "保障未成年人合法权益", ["促进未成年人品德、心理、智力、体质等方面全面发展"], (some "根据《中华人民共和国未成年人保护法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_a2efe1393b67_1 (e : Evidence) :
    review check_a2efe1393b67_1 e = .allSupported ↔ aligned check_a2efe1393b67_1 e :=
  allSupported_iff check_a2efe1393b67_1 e
example : tests check_a2efe1393b67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第一条（节选）　为了防治机动车排气污染，保护和改善大气环境，保障人体健康，促进社会、经济、环境的协调发展，根据《大气污染防治法》及有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_648788fd1c7e_1 : Rule :=
  ⟨"防治机动车排气污染", "保护和改善大气环境", ["保障人体健康", "促进社会、经济、环境的协调发展"], (some "根据《大气污染防治法》及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_648788fd1c7e_1 (e : Evidence) :
    review check_648788fd1c7e_1 e = .allSupported ↔ aligned check_648788fd1c7e_1 e :=
  allSupported_iff check_648788fd1c7e_1 e
example : tests check_648788fd1c7e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fcd760f9b
原文节选
第一条（节选）　为了规范村务公开，加强农村基层民主建设，保障村民对村务的民主决策、民主管理、民主监督，推进村民自治，根据《中华人民共和国村民委员会组织法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1cfec205f617_1 : Rule :=
  ⟨"规范村务公开", "加强农村基层民主建设", ["保障村民对村务的民主决策、民主管理、民主监督", "推进村民自治"], (some "根据《中华人民共和国村民委员会组织法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_1cfec205f617_1 (e : Evidence) :
    review check_1cfec205f617_1 e = .allSupported ↔ aligned check_1cfec205f617_1 e :=
  allSupported_iff check_1cfec205f617_1 e
example : tests check_1cfec205f617_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第一条（节选）　为了规范村民委员会的选举工作，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》和有关法律，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_d7af62f10d57_1 : Rule :=
  ⟨"规范村民委员会的选举工作", "保障村民依法行使民主权利", [], (some "根据《中华人民共和国村民委员会组织法》和有关法律"), (some "结合本省实际")⟩
theorem rule_d7af62f10d57_1 (e : Evidence) :
    review check_d7af62f10d57_1 e = .allSupported ↔ aligned check_d7af62f10d57_1 e :=
  allSupported_iff check_d7af62f10d57_1 e
example : tests check_d7af62f10d57_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第一条（节选）　为了规范林木林地权属争议调解处理活动，保护当事人合法权益，促进林业发展和资源保护，维护社会和谐稳定，根据《中华人民共和国森林法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_49b213a3db02_1 : Rule :=
  ⟨"规范林木林地权属争议调解处理活动", "保护当事人合法权益", ["促进林业发展和资源保护", "维护社会和谐稳定"], (some "根据《中华人民共和国森林法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_49b213a3db02_1 (e : Evidence) :
    review check_49b213a3db02_1 e = .allSupported ↔ aligned check_49b213a3db02_1 e :=
  allSupported_iff check_49b213a3db02_1 e
example : tests check_49b213a3db02_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第一条（节选）　为了加强市场监管，引导生产者、销售者诚信经营，维护市场经济秩序，保护生产者、销售者、用户和消费者的合法权益，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc1bc7fc310f_1 : Rule :=
  ⟨"加强市场监管", "引导生产者、销售者诚信经营", ["维护市场经济秩序", "保护生产者、销售者、用户和消费者的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_cc1bc7fc310f_1 (e : Evidence) :
    review check_cc1bc7fc310f_1 e = .allSupported ↔ aligned check_cc1bc7fc310f_1 e :=
  allSupported_iff check_cc1bc7fc310f_1 e
example : tests check_cc1bc7fc310f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第一条（节选）　为了加强标准化工作，促进质量提升和科技进步，提高生产、经营、管理和服务的标准化水平，提高经济社会发展水平，根据《中华人民共和国标准化法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_847b7b9ab5dc_1 : Rule :=
  ⟨"加强标准化工作", "促进质量提升和科技进步", ["提高生产、经营、管理和服务的标准化水平", "提高经济社会发展水平"], (some "根据《中华人民共和国标准化法》等法律法规"), (some "结合本省实际")⟩
theorem rule_847b7b9ab5dc_1 (e : Evidence) :
    review check_847b7b9ab5dc_1 e = .allSupported ↔ aligned check_847b7b9ab5dc_1 e :=
  allSupported_iff check_847b7b9ab5dc_1 e
example : tests check_847b7b9ab5dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第一条（节选）　为加强档案的收集、管理，有效保护和利用档案，根据《中华人民共和国档案法》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a0809deadbb0_1 : Rule :=
  ⟨"加强档案的收集、管理", "有效保护和利用档案", [], (some "根据《中华人民共和国档案法》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_a0809deadbb0_1 (e : Evidence) :
    review check_a0809deadbb0_1 e = .allSupported ↔ aligned check_a0809deadbb0_1 e :=
  allSupported_iff check_a0809deadbb0_1 e
example : tests check_a0809deadbb0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，维护生态安全，根据《中华人民共和国森林法》《森林防火条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c93d9065b1c4_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保障人民生命财产安全", ["保护森林资源", "维护生态安全"], (some "根据《中华人民共和国森林法》《森林防火条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c93d9065b1c4_1 (e : Evidence) :
    review check_c93d9065b1c4_1 e = .allSupported ↔ aligned check_c93d9065b1c4_1 e :=
  allSupported_iff check_c93d9065b1c4_1 e
example : tests check_c93d9065b1c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
原文节选
第一条（节选）　为了保障母亲和婴儿健康，加强母婴保健管理，提高出生人口素质，根据《中华人民共和国母婴保健法》《中华人民共和国母婴保健法实施办法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fadcd7aa31ed_1 : Rule :=
  ⟨"保障母亲和婴儿健康", "加强母婴保健管理", ["提高出生人口素质"], (some "根据《中华人民共和国母婴保健法》《中华人民共和国母婴保健法实施办法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_fadcd7aa31ed_1 (e : Evidence) :
    review check_fadcd7aa31ed_1 e = .allSupported ↔ aligned check_fadcd7aa31ed_1 e :=
  allSupported_iff check_fadcd7aa31ed_1 e
example : tests check_fadcd7aa31ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533afc5e13a5f
原文节选
第一条（节选）　为了保护和合理开发利用气候资源，应对气候变化，促进经济社会与资源环境协调可持续发展，实现人与自然和谐共生，根据《中华人民共和国气象法》《中华人民共和国可再生能源法》《气象灾害防御条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c97c41010556_1 : Rule :=
  ⟨"保护和合理开发利用气候资源", "应对气候变化", ["促进经济社会与资源环境协调可持续发展", "实现人与自然和谐共生"], (some "根据《中华人民共和国气象法》《中华人民共和国可再生能源法》《气象灾害防御条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c97c41010556_1 (e : Evidence) :
    review check_c97c41010556_1 e = .allSupported ↔ aligned check_c97c41010556_1 e :=
  allSupported_iff check_c97c41010556_1 e
example : tests check_c97c41010556_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省气象管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d778021673
原文节选
第一条（节选）　为了发展气象事业，保障人民生命财产的安全，促进经济建设和社会发展，根据《中华人民共和国气象条例》和有关法律、法规，结合我省的实际，制定本规定。
并列立法目的与制定依据
-/
def check_0a929c6257c0_1 : Rule :=
  ⟨"发展气象事业", "保障人民生命财产的安全", ["促进经济建设和社会发展"], (some "根据《中华人民共和国气象条例》和有关法律、法规"), (some "结合我省的实际")⟩
theorem rule_0a929c6257c0_1 (e : Evidence) :
    review check_0a929c6257c0_1 e = .allSupported ↔ aligned check_0a929c6257c0_1 e :=
  allSupported_iff check_0a929c6257c0_1 e
example : tests check_0a929c6257c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第一条（节选）　为了保护和改善环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa0ffd2b5a0f_1 : Rule :=
  ⟨"保护和改善环境", "防治水污染", ["保护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_fa0ffd2b5a0f_1 (e : Evidence) :
    review check_fa0ffd2b5a0f_1 e = .allSupported ↔ aligned check_fa0ffd2b5a0f_1 e :=
  allSupported_iff check_fa0ffd2b5a0f_1 e
example : tests check_fa0ffd2b5a0f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第一条（节选）　为了保障和促进河湖长制的实施，加强河湖管理保护和合理利用，落实绿色发展理念，推进生态文明建设，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_acca8ae37184_1 : Rule :=
  ⟨"保障和促进河湖长制的实施", "加强河湖管理保护和合理利用", ["落实绿色发展理念", "推进生态文明建设"], (some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_acca8ae37184_1 (e : Evidence) :
    review check_acca8ae37184_1 e = .allSupported ↔ aligned check_acca8ae37184_1 e :=
  allSupported_iff check_acca8ae37184_1 e
example : tests check_acca8ae37184_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_722b769ff7dd_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["保障法律正确实施", "维护社会公平正义"], (some "根据《中华人民共和国法律援助法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_722b769ff7dd_1 (e : Evidence) :
    review check_722b769ff7dd_1 e = .allSupported ↔ aligned check_722b769ff7dd_1 e :=
  allSupported_iff check_722b769ff7dd_1 e
example : tests check_722b769ff7dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第一条（节选）　为了贯彻落实全面依法治国基本方略，增强全社会宪法意识和法治观念，建设社会主义法治文化，提高社会治理法治化水平，推动法治广东建设，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b7dbaa5b76f6_1 : Rule :=
  ⟨"贯彻落实全面依法治国基本方略", "增强全社会宪法意识和法治观念", ["建设社会主义法治文化", "提高社会治理法治化水平", "推动法治广东建设"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_b7dbaa5b76f6_1 (e : Evidence) :
    review check_b7dbaa5b76f6_1 e = .allSupported ↔ aligned check_b7dbaa5b76f6_1 e :=
  allSupported_iff check_b7dbaa5b76f6_1 e
example : tests check_b7dbaa5b76f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第一条（节选）　为了保障流动人口的合法权益，加强流动人口服务管理，维护社会秩序，根据国务院《居住证暂行条例》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a6d1dc385501_1 : Rule :=
  ⟨"保障流动人口的合法权益", "加强流动人口服务管理", ["维护社会秩序"], (some "根据国务院《居住证暂行条例》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_a6d1dc385501_1 (e : Evidence) :
    review check_a6d1dc385501_1 e = .allSupported ↔ aligned check_a6d1dc385501_1 e :=
  allSupported_iff check_a6d1dc385501_1 e
example : tests check_a6d1dc385501_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第一条（节选）　为保护海域生态环境，促进海域资源合理开发和可持续利用，维护海域使用权人的合法权益，加强海域使用管理，根据《中华人民共和国海域使用管理法》及有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc170a2f30e4_1 : Rule :=
  ⟨"保护海域生态环境", "促进海域资源合理开发和可持续利用", ["维护海域使用权人的合法权益", "加强海域使用管理"], (some "根据《中华人民共和国海域使用管理法》及有关法律法规"), (some "结合本省实际")⟩
theorem rule_fc170a2f30e4_1 (e : Evidence) :
    review check_fc170a2f30e4_1 e = .allSupported ↔ aligned check_fc170a2f30e4_1 e :=
  allSupported_iff check_fc170a2f30e4_1 e
example : tests check_fc170a2f30e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第一条（节选）　为了促进区域协调发展，规范、保障和促进深汕特别合作区健康有序发展，根据有关法律、行政法规规定，结合深汕特别合作区实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b047e1ff6a9_1 : Rule :=
  ⟨"促进区域协调发展", "规范、保障和促进深汕特别合作区健康有序发展", [], (some "根据有关法律、行政法规规定"), (some "结合深汕特别合作区实际")⟩
theorem rule_4b047e1ff6a9_1 (e : Evidence) :
    review check_4b047e1ff6a9_1 e = .allSupported ↔ aligned check_4b047e1ff6a9_1 e :=
  allSupported_iff check_4b047e1ff6a9_1 e
example : tests check_4b047e1ff6a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第一条（节选）　为了加强渔港和渔业船舶管理，保护渔港和渔业船舶所有者和经营者的合法权益，保障渔业生产安全，促进渔业发展，根据《中华人民共和国渔业法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f04223f90c3_1 : Rule :=
  ⟨"加强渔港和渔业船舶管理", "保护渔港和渔业船舶所有者和经营者的合法权益", ["保障渔业生产安全", "促进渔业发展"], (some "根据《中华人民共和国渔业法》等法律法规"), (some "结合本省实际")⟩
theorem rule_1f04223f90c3_1 (e : Evidence) :
    review check_1f04223f90c3_1 e = .allSupported ↔ aligned check_1f04223f90c3_1 e :=
  allSupported_iff check_1f04223f90c3_1 e
example : tests check_1f04223f90c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第一条（节选）　为加强港口建设和管理，维护港口的安全、经营秩序和当事人的合法权益，根据《中华人民共和国港口法》和有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5cb5fa1f73a2_1 : Rule :=
  ⟨"加强港口建设和管理", "维护港口的安全、经营秩序和当事人的合法权益", [], (some "根据《中华人民共和国港口法》和有关法律法规"), (some "结合本省实际")⟩
theorem rule_5cb5fa1f73a2_1 (e : Evidence) :
    review check_5cb5fa1f73a2_1 e = .allSupported ↔ aligned check_5cb5fa1f73a2_1 e :=
  allSupported_iff check_5cb5fa1f73a2_1 e
example : tests check_5cb5fa1f73a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第一条（节选）　为了加强湿地保护，改善生态状况，维护生态平衡，推进生态文明建设，促进经济社会可持续发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_282842e0aa2d_1 : Rule :=
  ⟨"加强湿地保护", "改善生态状况", ["维护生态平衡", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_282842e0aa2d_1 (e : Evidence) :
    review check_282842e0aa2d_1 e = .allSupported ↔ aligned check_282842e0aa2d_1 e :=
  allSupported_iff check_282842e0aa2d_1 e
example : tests check_282842e0aa2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务企业的合法权益，营造和谐、安全、文明、整洁的居住和工作环境，根据《中华人民共和国民法典》、《物业管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed8512bba398_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业服务企业的合法权益", ["营造和谐、安全、文明、整洁的居住和工作环境"], (some "根据《中华人民共和国民法典》、《物业管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ed8512bba398_1 (e : Evidence) :
    review check_ed8512bba398_1 e = .allSupported ↔ aligned check_ed8512bba398_1 e :=
  allSupported_iff check_ed8512bba398_1 e
example : tests check_ed8512bba398_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第一条（节选）　为了加强特种设备安全工作，预防特种设备事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ecbb29321be5_1 : Rule :=
  ⟨"加强特种设备安全工作", "预防特种设备事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ecbb29321be5_1 (e : Evidence) :
    review check_ecbb29321be5_1 e = .allSupported ↔ aligned check_ecbb29321be5_1 e :=
  allSupported_iff check_ecbb29321be5_1 e
example : tests check_ecbb29321be5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文节选
第一条（节选）　为了保护和改善生态环境，防治污染和其他公害，保障公众健康和生态环境权益，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_64dad8361302_1 : Rule :=
  ⟨"保护和改善生态环境", "防治污染和其他公害", ["保障公众健康和生态环境权益", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_64dad8361302_1 (e : Evidence) :
    review check_64dad8361302_1 e = .allSupported ↔ aligned check_64dad8361302_1 e :=
  allSupported_iff check_64dad8361302_1 e
example : tests check_64dad8361302_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文节选
第一条（节选）　为了贯彻落实习近平生态文明思想，加强生态环境教育工作，提升全社会生态环境素养，推进生态文明建设，推动高质量发展，根据《中华人民共和国环境保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e0f04755d60_1 : Rule :=
  ⟨"贯彻落实习近平生态文明思想", "加强生态环境教育工作", ["提升全社会生态环境素养", "推进生态文明建设", "推动高质量发展"], (some "根据《中华人民共和国环境保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0e0f04755d60_1 (e : Evidence) :
    review check_0e0f04755d60_1 e = .allSupported ↔ aligned check_0e0f04755d60_1 e :=
  allSupported_iff check_0e0f04755d60_1 e
example : tests check_0e0f04755d60_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第一条（节选）　为了加强电梯使用安全工作，预防电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_14da31b3fd67_1 : Rule :=
  ⟨"加强电梯使用安全工作", "预防电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_14da31b3fd67_1 (e : Evidence) :
    review check_14da31b3fd67_1 e = .allSupported ↔ aligned check_14da31b3fd67_1 e :=
  allSupported_iff check_14da31b3fd67_1 e
example : tests check_14da31b3fd67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第一条（节选）　为加强盐业管理，保障食盐加碘消除碘缺乏危害工作的有效实施，保护人民的身体健康，提高民族素质，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7a0b5ac66f3_1 : Rule :=
  ⟨"加强盐业管理", "保障食盐加碘消除碘缺乏危害工作的有效实施", ["保护人民的身体健康", "提高民族素质"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_c7a0b5ac66f3_1 (e : Evidence) :
    review check_c7a0b5ac66f3_1 e = .allSupported ↔ aligned check_c7a0b5ac66f3_1 e :=
  allSupported_iff check_c7a0b5ac66f3_1 e
example : tests check_c7a0b5ac66f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第一条（节选）　为了加强知识产权保护，激发创新活力，优化市场化、法治化、国际化营商环境，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8e1f04055e97_1 : Rule :=
  ⟨"加强知识产权保护", "激发创新活力", ["优化市场化、法治化、国际化营商环境"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8e1f04055e97_1 (e : Evidence) :
    review check_8e1f04055e97_1 e = .allSupported ↔ aligned check_8e1f04055e97_1 e :=
  allSupported_iff check_8e1f04055e97_1 e
example : tests check_8e1f04055e97_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第一条（节选）　为了加强对社会保险基金的监督，保障社会保险基金的安全，维护参保人的合法权益，根据《中华人民共和国社会保险法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f31acfacfe0_1 : Rule :=
  ⟨"加强对社会保险基金的监督", "保障社会保险基金的安全", ["维护参保人的合法权益"], (some "根据《中华人民共和国社会保险法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_1f31acfacfe0_1 (e : Evidence) :
    review check_1f31acfacfe0_1 e = .allSupported ↔ aligned check_1f31acfacfe0_1 e :=
  allSupported_iff check_1f31acfacfe0_1 e
example : tests check_1f31acfacfe0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第一条（节选）　为保障劳动者年老退休后的基本生活，维护社会安定，根据《中华人民共和国宪法》和有关法律、法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_dbc68c29efae_1 : Rule :=
  ⟨"保障劳动者年老退休后的基本生活", "维护社会安定", [], (some "根据《中华人民共和国宪法》和有关法律、法规"), (some "结合我省实际")⟩
theorem rule_dbc68c29efae_1 (e : Evidence) :
    review check_dbc68c29efae_1 e = .allSupported ↔ aligned check_dbc68c29efae_1 e :=
  allSupported_iff check_dbc68c29efae_1 e
example : tests check_dbc68c29efae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第一条（节选）　为了鼓励、引导和规范社会力量参与救灾工作，充分发挥社会力量在救灾中的重要作用，提高社会抵御自然灾害风险能力，根据《中华人民共和国突发事件应对法》、《自然灾害救助条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2602c837660d_1 : Rule :=
  ⟨"鼓励、引导和规范社会力量参与救灾工作", "充分发挥社会力量在救灾中的重要作用", ["提高社会抵御自然灾害风险能力"], (some "根据《中华人民共和国突发事件应对法》、《自然灾害救助条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_2602c837660d_1 (e : Evidence) :
    review check_2602c837660d_1 e = .allSupported ↔ aligned check_2602c837660d_1 e :=
  allSupported_iff check_2602c837660d_1 e
example : tests check_2602c837660d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第一条（节选）　为了加强社会救助，保障公民的基本生活，促进社会公平，维护社会和谐稳定，根据国务院《社会救助暂行办法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8df9b92c80c1_1 : Rule :=
  ⟨"加强社会救助", "保障公民的基本生活", ["促进社会公平", "维护社会和谐稳定"], (some "根据国务院《社会救助暂行办法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_8df9b92c80c1_1 (e : Evidence) :
    review check_8df9b92c80c1_1 e = .allSupported ↔ aligned check_8df9b92c80c1_1 e :=
  allSupported_iff check_8df9b92c80c1_1 e
example : tests check_8df9b92c80c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第一条（节选）　为了加强本省社会科学普及工作，提高公民社会科学文化素养，促进人与社会的全面发展，根据宪法及有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2e25f8bfe74_1 : Rule :=
  ⟨"加强本省社会科学普及工作", "提高公民社会科学文化素养", ["促进人与社会的全面发展"], (some "根据宪法及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_c2e25f8bfe74_1 (e : Evidence) :
    review check_c2e25f8bfe74_1 e = .allSupported ↔ aligned check_c2e25f8bfe74_1 e :=
  allSupported_iff check_c2e25f8bfe74_1 e
example : tests check_c2e25f8bfe74_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第一条（节选）　为了实施科教兴国战略、人才强国战略和创新驱动发展战略，加强科学技术普及工作，提高公民科学素质，促进经济社会高质量发展，根据《中华人民共和国科学技术普及法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0bfc5e30677_1 : Rule :=
  ⟨"实施科教兴国战略、人才强国战略和创新驱动发展战略", "加强科学技术普及工作", ["提高公民科学素质", "促进经济社会高质量发展"], (some "根据《中华人民共和国科学技术普及法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f0bfc5e30677_1 (e : Evidence) :
    review check_f0bfc5e30677_1 e = .allSupported ↔ aligned check_f0bfc5e30677_1 e :=
  allSupported_iff check_f0bfc5e30677_1 e
example : tests check_f0bfc5e30677_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第一条（节选）　为了保障粮食安全，提高防范和抵御粮食安全风险能力，维护经济社会稳定和国家安全，根据《中华人民共和国粮食安全保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_456221371312_1 : Rule :=
  ⟨"保障粮食安全", "提高防范和抵御粮食安全风险能力", ["维护经济社会稳定和国家安全"], (some "根据《中华人民共和国粮食安全保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_456221371312_1 (e : Evidence) :
    review check_456221371312_1 e = .allSupported ↔ aligned check_456221371312_1 e :=
  allSupported_iff check_456221371312_1 e
example : tests check_456221371312_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第一条（节选）　为发展红十字事业，培育和践行社会主义核心价值观，弘扬人道、博爱、奉献精神，保护人的生命和健康，维护人的尊严，保障和规范红十字会依法履行职责，根据《中华人民共和国红十字会法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc2036c8f60a_1 : Rule :=
  ⟨"发展红十字事业", "培育和践行社会主义核心价值观", ["弘扬人道、博爱、奉献精神", "保护人的生命和健康", "维护人的尊严", "保障和规范红十字会依法履行职责"], (some "根据《中华人民共和国红十字会法》等法律法规"), (some "结合本省实际")⟩
theorem rule_fc2036c8f60a_1 (e : Evidence) :
    review check_fc2036c8f60a_1 e = .allSupported ↔ aligned check_fc2036c8f60a_1 e :=
  allSupported_iff check_fc2036c8f60a_1 e
example : tests check_fc2036c8f60a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第一条（节选）　为保护和开发水运资源，加强航道建设、养护和管理，保障航道安全畅通，根据《中华人民共和国水法》和《中华人民共和国航道管理条例》等法律法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_07285a1726b2_1 : Rule :=
  ⟨"保护和开发水运资源", "加强航道建设、养护和管理", ["保障航道安全畅通"], (some "根据《中华人民共和国水法》和《中华人民共和国航道管理条例》等法律法规"), (some "结合我省实际")⟩
theorem rule_07285a1726b2_1 (e : Evidence) :
    review check_07285a1726b2_1 e = .allSupported ↔ aligned check_07285a1726b2_1 e :=
  allSupported_iff check_07285a1726b2_1 e
example : tests check_07285a1726b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第一条（节选）　为了规范荔枝产业发展的相关活动，提升荔枝产品质量和品牌特色，促进荔枝产业持续健康发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d7155a6f3d66_1 : Rule :=
  ⟨"规范荔枝产业发展的相关活动", "提升荔枝产品质量和品牌特色", ["促进荔枝产业持续健康发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d7155a6f3d66_1 (e : Evidence) :
    review check_d7155a6f3d66_1 e = .allSupported ↔ aligned check_d7155a6f3d66_1 e :=
  allSupported_iff check_d7155a6f3d66_1 e
example : tests check_d7155a6f3d66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第一条（节选）　为了规范行政执法，加强行政执法监督，促进行政机关及其工作人员依法行政，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c63a87e21e80_1 : Rule :=
  ⟨"规范行政执法", "加强行政执法监督", ["促进行政机关及其工作人员依法行政"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_c63a87e21e80_1 (e : Evidence) :
    review check_c63a87e21e80_1 e = .allSupported ↔ aligned check_c63a87e21e80_1 e :=
  allSupported_iff check_c63a87e21e80_1 e
example : tests check_c63a87e21e80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第一条（节选）　为健全行政执法责任制，保障法律、法规、规章的实施，保护公民、法人和其他组织的合法权益，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_42a641fe546f_1 : Rule :=
  ⟨"健全行政执法责任制", "保障法律、法规、规章的实施", ["保护公民、法人和其他组织的合法权益"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_42a641fe546f_1 (e : Evidence) :
    review check_42a641fe546f_1 e = .allSupported ↔ aligned check_42a641fe546f_1 e :=
  allSupported_iff check_42a641fe546f_1 e
example : tests check_42a641fe546f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第一条（节选）　为规范行政机构设置，加强编制管理，提高行政效能，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《地方各级人民政府机构设置和编制管理条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1606ed57b61b_1 : Rule :=
  ⟨"规范行政机构设置", "加强编制管理", ["提高行政效能"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《地方各级人民政府机构设置和编制管理条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_1606ed57b61b_1 (e : Evidence) :
    review check_1606ed57b61b_1 e = .allSupported ↔ aligned check_1606ed57b61b_1 e :=
  allSupported_iff check_1606ed57b61b_1 e
example : tests check_1606ed57b61b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第一条（节选）　为了鼓励见义勇为并保障见义勇为人员的合法权益，营造见义勇为社会氛围，弘扬社会正气，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7bee37c14c0c_1 : Rule :=
  ⟨"鼓励见义勇为并保障见义勇为人员的合法权益", "营造见义勇为社会氛围", ["弘扬社会正气"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7bee37c14c0c_1 (e : Evidence) :
    review check_7bee37c14c0c_1 e = .allSupported ↔ aligned check_7bee37c14c0c_1 e :=
  allSupported_iff check_7bee37c14c0c_1 e
example : tests check_7bee37c14c0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输有关各方当事人的合法权益，促进道路运输业的健康发展，依据《中华人民共和国道路运输条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_853061e5b1f4_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护道路运输有关各方当事人的合法权益", "促进道路运输业的健康发展"], (some "依据《中华人民共和国道路运输条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_853061e5b1f4_1 (e : Evidence) :
    review check_853061e5b1f4_1 e = .allSupported ↔ aligned check_853061e5b1f4_1 e :=
  allSupported_iff check_853061e5b1f4_1 e
example : tests check_853061e5b1f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第一条（节选）　为了加强铁路安全管理，保障铁路运输安全和畅通，预防安全事故发生，保护人民群众生命和财产安全，根据《中华人民共和国铁路法》《铁路安全管理条例》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e0da50bc38ba_1 : Rule :=
  ⟨"加强铁路安全管理", "保障铁路运输安全和畅通", ["预防安全事故发生", "保护人民群众生命和财产安全"], (some "根据《中华人民共和国铁路法》《铁路安全管理条例》等法律法规"), (some "结合本省实际")⟩
theorem rule_e0da50bc38ba_1 (e : Evidence) :
    review check_e0da50bc38ba_1 e = .allSupported ↔ aligned check_e0da50bc38ba_1 e :=
  allSupported_iff check_e0da50bc38ba_1 e
example : tests check_e0da50bc38ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第一条（节选）　为了继承和弘扬优秀的传统文化，加强对非物质文化遗产的保护、保存工作，根据《中华人民共和国非物质文化遗产法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f545c813c3d9_1 : Rule :=
  ⟨"继承和弘扬优秀的传统文化", "加强对非物质文化遗产的保护、保存工作", [], (some "根据《中华人民共和国非物质文化遗产法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f545c813c3d9_1 (e : Evidence) :
    review check_f545c813c3d9_1 e = .allSupported ↔ aligned check_f545c813c3d9_1 e :=
  allSupported_iff check_f545c813c3d9_1 e
example : tests check_f545c813c3d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第一条（节选）　为了保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》、《中华人民共和国农产品质量安全法》和《中华人民共和国食品安全法实施条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_963e732d8d37_1 : Rule :=
  ⟨"保证食品安全", "保障公众身体健康和生命安全", [], (some "根据《中华人民共和国食品安全法》、《中华人民共和国农产品质量安全法》和《中华人民共和国食品安全法实施条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_963e732d8d37_1 (e : Evidence) :
    review check_963e732d8d37_1 e = .allSupported ↔ aligned check_963e732d8d37_1 e :=
  allSupported_iff check_963e732d8d37_1 e
example : tests check_963e732d8d37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第一条（节选）　为了提高学生实践能力、就业能力和创新能力，完善人才培养机制，促进毕业生就业，根据《中华人民共和国教育法》、《中华人民共和国高等教育法》、《中华人民共和国职业教育法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba9d2c273243_1 : Rule :=
  ⟨"提高学生实践能力、就业能力和创新能力", "完善人才培养机制", ["促进毕业生就业"], (some "根据《中华人民共和国教育法》、《中华人民共和国高等教育法》、《中华人民共和国职业教育法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_ba9d2c273243_1 (e : Evidence) :
    review check_ba9d2c273243_1 e = .allSupported ↔ aligned check_ba9d2c273243_1 e :=
  allSupported_iff check_ba9d2c273243_1 e
example : tests check_ba9d2c273243_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
