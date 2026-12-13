import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8028d16fc
原文节选
第一条（节选）　为了加强市人大常委会对市人民政府工作的监督，促进重大决策的民主化、科学化，根据宪法和有关法律，制定本规定。
并列立法目的与制定依据
-/
def check_dc80effd8c9b_1 : Rule :=
  ⟨"加强市人大常委会对市人民政府工作的监督", "促进重大决策的民主化、科学化", [], (some "根据宪法和有关法律"), none⟩
theorem rule_dc80effd8c9b_1 (e : Evidence) :
    review check_dc80effd8c9b_1 e = .allSupported ↔ aligned check_dc80effd8c9b_1 e :=
  allSupported_iff check_dc80effd8c9b_1 e
example : tests check_dc80effd8c9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第一条（节选）　为了加强北京中轴线世界文化遗产保护，促进北京历史文脉的传承和可持续发展，推进全国文化中心建设，增强国际交往中心功能，根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b7cac74d8305_1 : Rule :=
  ⟨"加强北京中轴线世界文化遗产保护", "促进北京历史文脉的传承和可持续发展", ["推进全国文化中心建设", "增强国际交往中心功能"], (some "根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b7cac74d8305_1 (e : Evidence) :
    review check_b7cac74d8305_1 e = .allSupported ↔ aligned check_b7cac74d8305_1 e :=
  allSupported_iff check_b7cac74d8305_1 e
example : tests check_b7cac74d8305_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第一条（节选）　为了加强对北京历史文化名城的保护，传承城市历史文脉，改善人居环境，统筹协调历史文化保护利用与城乡建设发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dfbd274d6aa0_1 : Rule :=
  ⟨"加强对北京历史文化名城的保护", "传承城市历史文脉", ["改善人居环境", "统筹协调历史文化保护利用与城乡建设发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_dfbd274d6aa0_1 (e : Evidence) :
    review check_dfbd274d6aa0_1 e = .allSupported ↔ aligned check_dfbd274d6aa0_1 e :=
  allSupported_iff check_dfbd274d6aa0_1 e
example : tests check_dfbd274d6aa0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市专业技术人员继续教育规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77
原文节选
第一条（节选）　为促进本市继续教育发展，提高专业技术人员素质，适应社会主义现代化建设的需要，根据《中华人民共和国教育法》、《中华人民共和国科学技术进步法》和国家有关规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_fb856ee4d24c_1 : Rule :=
  ⟨"促进本市继续教育发展", "提高专业技术人员素质", ["适应社会主义现代化建设的需要"], (some "根据《中华人民共和国教育法》、《中华人民共和国科学技术进步法》和国家有关规定"), (some "结合本市实际")⟩
theorem rule_fb856ee4d24c_1 (e : Evidence) :
    review check_fb856ee4d24c_1 e = .allSupported ↔ aligned check_fb856ee4d24c_1 e :=
  allSupported_iff check_fb856ee4d24c_1 e
example : tests check_fb856ee4d24c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第一条（节选）　为了鼓励发明创造，保护专利权人的合法权益，推动发明创造的应用，促进科学技术进步和经济社会发展，提高创新能力，根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》和其他有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_a8bf81800eda_1 : Rule :=
  ⟨"鼓励发明创造", "保护专利权人的合法权益", ["推动发明创造的应用", "促进科学技术进步和经济社会发展", "提高创新能力"], (some "根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》和其他有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_a8bf81800eda_1 (e : Evidence) :
    review check_a8bf81800eda_1 e = .allSupported ↔ aligned check_a8bf81800eda_1 e :=
  allSupported_iff check_a8bf81800eda_1 e
example : tests check_a8bf81800eda_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第一条（节选）　为了健全乡、民族乡、镇人民代表大会的组织和工作制度，保障和规范其行使职权，坚持和完善人民代表大会制度，保证人民当家作主，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e99c62bae113_1 : Rule :=
  ⟨"健全乡、民族乡、镇人民代表大会的组织和工作制度", "保障和规范其行使职权", ["坚持和完善人民代表大会制度", "保证人民当家作主"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律"), (some "结合本市实际")⟩
theorem rule_e99c62bae113_1 (e : Evidence) :
    review check_e99c62bae113_1 e = .allSupported ↔ aligned check_e99c62bae113_1 e :=
  allSupported_iff check_e99c62bae113_1 e
example : tests check_e99c62bae113_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进乡村产业、人才、文化、生态、组织振兴，加快实现农业农村现代化，根据《中华人民共和国乡村振兴促进法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9233738b5baf_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "促进乡村产业、人才、文化、生态、组织振兴", ["加快实现农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_9233738b5baf_1 (e : Evidence) :
    review check_9233738b5baf_1 e = .allSupported ↔ aligned check_9233738b5baf_1 e :=
  allSupported_iff check_9233738b5baf_1 e
example : tests check_9233738b5baf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第一条（节选）　为了坚持和完善人民代表大会制度，保障市人民代表大会代表依法行使提出建议、批评和意见的权利，规范代表建议、批评和意见的提出、交办、办理和监督工作，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c744bcdb48a6_1 : Rule :=
  ⟨"坚持和完善人民代表大会制度", "保障市人民代表大会代表依法行使提出建议、批评和意见的权利", ["规范代表建议、批评和意见的提出、交办、办理和监督工作"], (some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律"), (some "结合本市实际")⟩
theorem rule_c744bcdb48a6_1 (e : Evidence) :
    review check_c744bcdb48a6_1 e = .allSupported ↔ aligned check_c744bcdb48a6_1 e :=
  allSupported_iff check_c744bcdb48a6_1 e
example : tests check_c744bcdb48a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
原文节选
第一条（节选）　为了保证北京市人民代表大会代表（以下简称代表）依法进行视察，增强视察实效，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_18a44c7ae0a5_1 : Rule :=
  ⟨"保证北京市人民代表大会代表（以下简称代表）依法进行视察", "增强视察实效", [], (some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律"), (some "结合本市实际")⟩
theorem rule_18a44c7ae0a5_1 (e : Evidence) :
    review check_18a44c7ae0a5_1 e = .allSupported ↔ aligned check_18a44c7ae0a5_1 e :=
  allSupported_iff check_18a44c7ae0a5_1 e
example : tests check_18a44c7ae0a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第一条（节选）　为了保障和规范北京市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定重大事项的职权，促进决策科学化、民主化，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和其他有关法律的规定，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_e3ac9ceea7c0_1 : Rule :=
  ⟨"保障和规范北京市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定重大事项的职权", "促进决策科学化、民主化", [], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和其他有关法律的规定"), (some "结合本市实际情况")⟩
theorem rule_e3ac9ceea7c0_1 (e : Evidence) :
    review check_e3ac9ceea7c0_1 e = .allSupported ↔ aligned check_e3ac9ceea7c0_1 e :=
  allSupported_iff check_e3ac9ceea7c0_1 e
example : tests check_e3ac9ceea7c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第一条（节选）　为了加强财政经济工作监督，健全监督制度，增强监督实效，提升监督专业化、规范化水平，服务保障经济社会高质量发展，根据《中华人民共和国各级人民代表大会常务委员会监督法》、《中华人民共和国国家发展规划法》、《中华人民共和国预算法》等有关法律、行政法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_c1a93b6a9d2c_1 : Rule :=
  ⟨"加强财政经济工作监督", "健全监督制度", ["增强监督实效", "提升监督专业化、规范化水平", "服务保障经济社会高质量发展"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》、《中华人民共和国国家发展规划法》、《中华人民共和国预算法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c1a93b6a9d2c_1 (e : Evidence) :
    review check_c1a93b6a9d2c_1 e = .allSupported ↔ aligned check_c1a93b6a9d2c_1 e :=
  allSupported_iff check_c1a93b6a9d2c_1 e
example : tests check_c1a93b6a9d2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第一条（节选）　为了持续优化营商环境，推进首都治理体系和治理能力现代化，推动高质量发展，根据国务院《优化营商环境条例》等法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_00d0640f5c72_1 : Rule :=
  ⟨"持续优化营商环境", "推进首都治理体系和治理能力现代化", ["推动高质量发展"], (some "根据国务院《优化营商环境条例》等法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_00d0640f5c72_1 (e : Evidence) :
    review check_00d0640f5c72_1 e = .allSupported ↔ aligned check_00d0640f5c72_1 e :=
  allSupported_iff check_00d0640f5c72_1 e
example : tests check_00d0640f5c72_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第一条（节选）　为了加强本市体育设施的管理，促进体育事业的发展，根据《中华人民共和国体育法》和国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_4ef847ad2add_1 : Rule :=
  ⟨"加强本市体育设施的管理", "促进体育事业的发展", [], (some "根据《中华人民共和国体育法》和国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_4ef847ad2add_1 (e : Evidence) :
    review check_4ef847ad2add_1 e = .allSupported ↔ aligned check_4ef847ad2add_1 e :=
  allSupported_iff check_4ef847ad2add_1 e
example : tests check_4ef847ad2add_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第一条（节选）　为了促进本市私营个体经济在社会主义市场经济体制下健康发展，保障私营企业和个体工商户的合法权益，根据有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_30c186e41709_1 : Rule :=
  ⟨"促进本市私营个体经济在社会主义市场经济体制下健康发展", "保障私营企业和个体工商户的合法权益", [], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_30c186e41709_1 (e : Evidence) :
    review check_30c186e41709_1 e = .allSupported ↔ aligned check_30c186e41709_1 e :=
  allSupported_iff check_30c186e41709_1 e
example : tests check_30c186e41709_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第一条（节选）　为了促进科技成果转化，规范科技成果转化活动，实施创新驱动发展战略，加快建设具有全球影响力的全国科技创新中心，推动经济高质量发展和社会进步，根据《中华人民共和国促进科技成果转化法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_832c2986d018_1 : Rule :=
  ⟨"促进科技成果转化", "规范科技成果转化活动", ["实施创新驱动发展战略", "加快建设具有全球影响力的全国科技创新中心", "推动经济高质量发展和社会进步"], (some "根据《中华人民共和国促进科技成果转化法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_832c2986d018_1 (e : Evidence) :
    review check_832c2986d018_1 e = .allSupported ↔ aligned check_832c2986d018_1 e :=
  allSupported_iff check_832c2986d018_1 e
example : tests check_832c2986d018_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第一条（节选）　为了实施全民健身和推进健康中国建设的国家战略，保障公民健康权益，满足公民健身需求，提高公民健康素养和健康水平，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a0ef8dd9b933_1 : Rule :=
  ⟨"实施全民健身和推进健康中国建设的国家战略", "保障公民健康权益", ["满足公民健身需求", "提高公民健康素养和健康水平"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a0ef8dd9b933_1 (e : Evidence) :
    review check_a0ef8dd9b933_1 e = .allSupported ↔ aligned check_a0ef8dd9b933_1 e :=
  allSupported_iff check_a0ef8dd9b933_1 e
example : tests check_a0ef8dd9b933_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第一条（节选）　为了加强本市公共文化服务体系建设，保障人民群众基本文化权益，推进全国文化中心建设，繁荣发展中国特色社会主义文化，促进人民精神生活共同富裕，根据《中华人民共和国公共文化服务保障法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_70b7445c1a91_1 : Rule :=
  ⟨"加强本市公共文化服务体系建设", "保障人民群众基本文化权益", ["推进全国文化中心建设", "繁荣发展中国特色社会主义文化", "促进人民精神生活共同富裕"], (some "根据《中华人民共和国公共文化服务保障法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_70b7445c1a91_1 (e : Evidence) :
    review check_70b7445c1a91_1 e = .allSupported ↔ aligned check_70b7445c1a91_1 e :=
  allSupported_iff check_70b7445c1a91_1 e
example : tests check_70b7445c1a91_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第一条（节选）　为加强本市公路的建设和管理，促进公路事业发展，根据《中华人民共和国公路法》、《收费公路管理条例》及有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_45c91a7b44e6_1 : Rule :=
  ⟨"加强本市公路的建设和管理", "促进公路事业发展", [], (some "根据《中华人民共和国公路法》、《收费公路管理条例》及有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_45c91a7b44e6_1 (e : Evidence) :
    review check_45c91a7b44e6_1 e = .allSupported ↔ aligned check_45c91a7b44e6_1 e :=
  allSupported_iff check_45c91a7b44e6_1 e
example : tests check_45c91a7b44e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第一条（节选）　为加强养犬管理，保障公民健康和人身安全，维护市容环境和社会公共秩序，根据国家有关法律、法规，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_c6ae6edc5ea8_1 : Rule :=
  ⟨"加强养犬管理", "保障公民健康和人身安全", ["维护市容环境和社会公共秩序"], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_c6ae6edc5ea8_1 (e : Evidence) :
    review check_c6ae6edc5ea8_1 e = .allSupported ↔ aligned check_c6ae6edc5ea8_1 e :=
  allSupported_iff check_c6ae6edc5ea8_1 e
example : tests check_c6ae6edc5ea8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第一条（节选）　为了鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械，促进本市农业机械化，建设都市型现代农业，根据《中华人民共和国农业机械化促进法》，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_7a1870422274_1 : Rule :=
  ⟨"鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械", "促进本市农业机械化", ["建设都市型现代农业"], (some "根据《中华人民共和国农业机械化促进法》"), (some "结合本市实际情况")⟩
theorem rule_7a1870422274_1 (e : Evidence) :
    review check_7a1870422274_1 e = .allSupported ↔ aligned check_7a1870422274_1 e :=
  allSupported_iff check_7a1870422274_1 e
example : tests check_7a1870422274_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第一条（节选）　为了加强农村集体资产管理，保护集体资产所有者、经营者的合法权益，促进农村社会主义市场经济健康发展，根据国家有关法律规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_e89f1cef2b5d_1 : Rule :=
  ⟨"加强农村集体资产管理", "保护集体资产所有者、经营者的合法权益", ["促进农村社会主义市场经济健康发展"], (some "根据国家有关法律规定"), (some "结合本市实际情况")⟩
theorem rule_e89f1cef2b5d_1 (e : Evidence) :
    review check_e89f1cef2b5d_1 e = .allSupported ↔ aligned check_e89f1cef2b5d_1 e :=
  allSupported_iff check_e89f1cef2b5d_1 e
example : tests check_e89f1cef2b5d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第一条（节选）　为了加强本市出租汽车管理，提高出租汽车服务水平，维护出租汽车的正常营运秩序，保障出租汽车乘客、经营者以及从业人员的合法权益，适应城市经济发展和人民生活的需要，制定本条例。
并列立法目的分项核对
-/
def check_c78ade3f8e20_1 : Rule :=
  ⟨"加强本市出租汽车管理", "提高出租汽车服务水平", ["维护出租汽车的正常营运秩序", "保障出租汽车乘客、经营者以及从业人员的合法权益", "适应城市经济发展和人民生活的需要"], none, none⟩
theorem rule_c78ade3f8e20_1 (e : Evidence) :
    review check_c78ade3f8e20_1 e = .allSupported ↔ aligned check_c78ade3f8e20_1 e :=
  allSupported_iff check_c78ade3f8e20_1 e
example : tests check_c78ade3f8e20_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .allSupported, .allSupported] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第一条（节选）　为了规范本市制定地方性法规的活动，完善立法程序，提高立法质量，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d2ac0144783_1 : Rule :=
  ⟨"规范本市制定地方性法规的活动", "完善立法程序", ["提高立法质量"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》"), (some "结合本市实际")⟩
theorem rule_8d2ac0144783_1 (e : Evidence) :
    review check_8d2ac0144783_1 e = .allSupported ↔ aligned check_8d2ac0144783_1 e :=
  allSupported_iff check_8d2ac0144783_1 e
example : tests check_8d2ac0144783_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第一条（节选）　为了加强单用途预付卡管理，保护消费者的合法权益，规范市场秩序，防范社会风险，根据《中华人民共和国消费者权益保护法》等法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_490acade2619_1 : Rule :=
  ⟨"加强单用途预付卡管理", "保护消费者的合法权益", ["规范市场秩序", "防范社会风险"], (some "根据《中华人民共和国消费者权益保护法》等法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_490acade2619_1 (e : Evidence) :
    review check_490acade2619_1 e = .allSupported ↔ aligned check_490acade2619_1 e :=
  allSupported_iff check_490acade2619_1 e
example : tests check_490acade2619_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第一条（节选）　为了促进可再生能源开发利用，推动本市经济社会绿色低碳转型和可持续发展，根据《中华人民共和国能源法》、《中华人民共和国可再生能源法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b70f2588d1a3_1 : Rule :=
  ⟨"促进可再生能源开发利用", "推动本市经济社会绿色低碳转型和可持续发展", [], (some "根据《中华人民共和国能源法》、《中华人民共和国可再生能源法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b70f2588d1a3_1 (e : Evidence) :
    review check_b70f2588d1a3_1 e = .allSupported ↔ aligned check_b70f2588d1a3_1 e :=
  allSupported_iff check_b70f2588d1a3_1 e
example : tests check_b70f2588d1a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第一条（节选）　为了加强对司法鉴定机构和司法鉴定人的管理，规范司法鉴定活动，保障司法鉴定质量，维护当事人的合法权益，促进司法公正，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_366595abd7c7_1 : Rule :=
  ⟨"加强对司法鉴定机构和司法鉴定人的管理", "规范司法鉴定活动", ["保障司法鉴定质量", "维护当事人的合法权益", "促进司法公正"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_366595abd7c7_1 (e : Evidence) :
    review check_366595abd7c7_1 e = .allSupported ↔ aligned check_366595abd7c7_1 e :=
  allSupported_iff check_366595abd7c7_1 e
example : tests check_366595abd7c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第一条（节选）　为了保障市和区人民代表大会常务委员会依法行使监督职权，推动监督工作高质量发展，坚持好、完善好、运行好人民代表大会制度，发展社会主义民主政治，推进全面依法治国，根据《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_40a96db71e92_1 : Rule :=
  ⟨"保障市和区人民代表大会常务委员会依法行使监督职权", "推动监督工作高质量发展", ["坚持好、完善好、运行好人民代表大会制度", "发展社会主义民主政治", "推进全面依法治国"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律"), (some "结合本市实际")⟩
theorem rule_40a96db71e92_1 (e : Evidence) :
    review check_40a96db71e92_1 e = .allSupported ↔ aligned check_40a96db71e92_1 e :=
  allSupported_iff check_40a96db71e92_1 e
example : tests check_40a96db71e92_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第一条（节选）　为了保护和改善生态环境，防治土壤污染，保障公众健康，促进土壤资源永续利用，推进首都生态文明建设，推动新时代首都发展，根据《中华人民共和国土壤污染防治法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d51425112e1d_1 : Rule :=
  ⟨"保护和改善生态环境", "防治土壤污染", ["保障公众健康", "促进土壤资源永续利用", "推进首都生态文明建设", "推动新时代首都发展"], (some "根据《中华人民共和国土壤污染防治法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d51425112e1d_1 (e : Evidence) :
    review check_d51425112e1d_1 e = .allSupported ↔ aligned check_d51425112e1d_1 e :=
  allSupported_iff check_d51425112e1d_1 e
example : tests check_d51425112e1d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第一条（节选）　为了做好本市城乡规划工作，协调城乡空间布局，改善人居和发展环境，促进经济、社会、人口、资源、环境全面协调可持续发展，根据《中华人民共和国城乡规划法》，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_6265f046b122_1 : Rule :=
  ⟨"做好本市城乡规划工作", "协调城乡空间布局", ["改善人居和发展环境", "促进经济、社会、人口、资源、环境全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》"), (some "结合本市实际情况")⟩
theorem rule_6265f046b122_1 (e : Evidence) :
    review check_6265f046b122_1 e = .allSupported ↔ aligned check_6265f046b122_1 e :=
  allSupported_iff check_6265f046b122_1 e
example : tests check_6265f046b122_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第一条（节选）　为了促进外商投资，保护外商投资合法权益，规范外商投资管理，服务和融入全面开放新格局，促进高质量发展，根据《中华人民共和国外商投资法》《中华人民共和国外商投资法实施条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2139762f0f55_1 : Rule :=
  ⟨"促进外商投资", "保护外商投资合法权益", ["规范外商投资管理", "服务和融入全面开放新格局", "促进高质量发展"], (some "根据《中华人民共和国外商投资法》《中华人民共和国外商投资法实施条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_2139762f0f55_1 (e : Evidence) :
    review check_2139762f0f55_1 e = .allSupported ↔ aligned check_2139762f0f55_1 e :=
  allSupported_iff check_2139762f0f55_1 e
example : tests check_2139762f0f55_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第一条（节选）　为了加强大型群众性活动安全管理，维护首都社会秩序、公共安全和社会稳定，保护国家、集体财产和公民生命、财产安全，促进经济和社会协调发展，根据有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_6975d7e377d9_1 : Rule :=
  ⟨"加强大型群众性活动安全管理", "维护首都社会秩序、公共安全和社会稳定", ["保护国家、集体财产和公民生命、财产安全", "促进经济和社会协调发展"], (some "根据有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_6975d7e377d9_1 (e : Evidence) :
    review check_6975d7e377d9_1 e = .allSupported ↔ aligned check_6975d7e377d9_1 e :=
  allSupported_iff check_6975d7e377d9_1 e
example : tests check_6975d7e377d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第一条（节选）　为了防治大气污染，改善本市大气环境质量，保障人体健康，推进生态文明建设，促进经济、社会可持续发展，根据有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_070b03337fb1_1 : Rule :=
  ⟨"防治大气污染", "改善本市大气环境质量", ["保障人体健康", "推进生态文明建设", "促进经济、社会可持续发展"], (some "根据有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_070b03337fb1_1 (e : Evidence) :
    review check_070b03337fb1_1 e = .allSupported ↔ aligned check_070b03337fb1_1 e :=
  allSupported_iff check_070b03337fb1_1 e
example : tests check_070b03337fb1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第一条（节选）　为了促进和保障本市学前教育事业的发展，提高学前教育质量，根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》以及有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_6d5ae69b36cc_1 : Rule :=
  ⟨"促进和保障本市学前教育事业的发展", "提高学前教育质量", [], (some "根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》以及有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_6d5ae69b36cc_1 (e : Evidence) :
    review check_6d5ae69b36cc_1 e = .allSupported ↔ aligned check_6d5ae69b36cc_1 e :=
  allSupported_iff check_6d5ae69b36cc_1 e
example : tests check_6d5ae69b36cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，维护城市安全运行，保障人民群众生命和财产安全，促进首都经济社会高质量发展，根据《中华人民共和国安全生产法》（以下简称安全生产法）等法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_714a6aeecc12_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["维护城市安全运行", "保障人民群众生命和财产安全", "促进首都经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》（以下简称安全生产法）等法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_714a6aeecc12_1 (e : Evidence) :
    review check_714a6aeecc12_1 e = .allSupported ↔ aligned check_714a6aeecc12_1 e :=
  allSupported_iff check_714a6aeecc12_1 e
example : tests check_714a6aeecc12_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据宪法、有关法律和《宗教事务条例》等行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_30bb351ee42a_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据宪法、有关法律和《宗教事务条例》等行政法规"), (some "结合本市实际")⟩
theorem rule_30bb351ee42a_1 (e : Evidence) :
    review check_30bb351ee42a_1 e = .allSupported ↔ aligned check_30bb351ee42a_1 e :=
  allSupported_iff check_30bb351ee42a_1 e
example : tests check_30bb351ee42a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第一条（节选）　为了保障矿山生产安全，防止矿山事故，保护矿山职工人身安全，促进采矿业的发展，根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）和《中华人民共和国矿山安全法实施条例》（以下简称《实施条例》），结合北京市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_290ebfbcc630_1 : Rule :=
  ⟨"保障矿山生产安全", "防止矿山事故", ["保护矿山职工人身安全", "促进采矿业的发展"], (some "根据《中华人民共和国矿山安全法》（以下简称《矿山安全法》）和《中华人民共和国矿山安全法实施条例》（以下简称《实施条例》）"), (some "结合北京市实际情况")⟩
theorem rule_290ebfbcc630_1 (e : Evidence) :
    review check_290ebfbcc630_1 e = .allSupported ↔ aligned check_290ebfbcc630_1 e :=
  allSupported_iff check_290ebfbcc630_1 e
example : tests check_290ebfbcc630_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第一条（节选）　为了加强小规模食品生产经营管理，保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_02061cc0a627_1 : Rule :=
  ⟨"加强小规模食品生产经营管理", "保证食品安全", ["保障公众身体健康和生命安全"], (some "根据《中华人民共和国食品安全法》"), (some "结合本市实际情况")⟩
theorem rule_02061cc0a627_1 (e : Evidence) :
    review check_02061cc0a627_1 e = .allSupported ↔ aligned check_02061cc0a627_1 e :=
  allSupported_iff check_02061cc0a627_1 e
example : tests check_02061cc0a627_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第一条（节选）　为了保障少数民族的合法权益，维护和发展平等、团结、互助的社会主义民族关系，促进各民族共同繁荣，根据宪法和有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_3a418b23f3a3_1 : Rule :=
  ⟨"保障少数民族的合法权益", "维护和发展平等、团结、互助的社会主义民族关系", ["促进各民族共同繁荣"], (some "根据宪法和有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_3a418b23f3a3_1 (e : Evidence) :
    review check_3a418b23f3a3_1 e = .allSupported ↔ aligned check_3a418b23f3a3_1 e :=
  allSupported_iff check_3a418b23f3a3_1 e
example : tests check_3a418b23f3a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文节选
第一条（节选）　为了促进就业困难人员就业，规范就业援助工作，根据《中华人民共和国就业促进法》等相关法律法规，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_41920b4784ac_1 : Rule :=
  ⟨"促进就业困难人员就业", "规范就业援助工作", [], (some "根据《中华人民共和国就业促进法》等相关法律法规"), (some "结合本市实际情况")⟩
theorem rule_41920b4784ac_1 (e : Evidence) :
    review check_41920b4784ac_1 e = .allSupported ↔ aligned check_41920b4784ac_1 e :=
  allSupported_iff check_41920b4784ac_1 e
example : tests check_41920b4784ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第一条（节选）　为了加强市容环境卫生工作，创造整洁、优美、文明的生活和工作环境，保障人民身体健康，根据国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_eece1816ecf7_1 : Rule :=
  ⟨"加强市容环境卫生工作", "创造整洁、优美、文明的生活和工作环境", ["保障人民身体健康"], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_eece1816ecf7_1 (e : Evidence) :
    review check_eece1816ecf7_1 e = .allSupported ↔ aligned check_eece1816ecf7_1 e :=
  allSupported_iff check_eece1816ecf7_1 e
example : tests check_eece1816ecf7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第一条（节选）　为了贯彻绿色发展理念，节约资源能源，减少污染和碳排放，提升建筑品质，改善人居环境，推动建筑领域绿色低碳高质量发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_869b4067cc8c_1 : Rule :=
  ⟨"贯彻绿色发展理念", "节约资源能源", ["减少污染和碳排放", "提升建筑品质", "改善人居环境", "推动建筑领域绿色低碳高质量发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_869b4067cc8c_1 (e : Evidence) :
    review check_869b4067cc8c_1 e = .allSupported ↔ aligned check_869b4067cc8c_1 e :=
  allSupported_iff check_869b4067cc8c_1 e
example : tests check_869b4067cc8c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第一条（节选）　为了明确建设工程质量责任，加强建设工程质量管理，保障建设工程质量，保护人民生命和财产安全，根据《中华人民共和国建筑法》、《建设工程质量管理条例》和其他有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_635dcb8af2d1_1 : Rule :=
  ⟨"明确建设工程质量责任", "加强建设工程质量管理", ["保障建设工程质量", "保护人民生命和财产安全"], (some "根据《中华人民共和国建筑法》、《建设工程质量管理条例》和其他有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_635dcb8af2d1_1 (e : Evidence) :
    review check_635dcb8af2d1_1 e = .allSupported ↔ aligned check_635dcb8af2d1_1 e :=
  allSupported_iff check_635dcb8af2d1_1 e
example : tests check_635dcb8af2d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第一条（节选）　为了弘扬奉献、友爱、互助、进步的志愿服务精神，保障志愿者、志愿服务组织、志愿服务对象的合法权益，发展志愿服务事业，培育和践行社会主义核心价值观，促进社会文明进步，根据《志愿服务条例》及相关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c2eccfbe339_1 : Rule :=
  ⟨"弘扬奉献、友爱、互助、进步的志愿服务精神", "保障志愿者、志愿服务组织、志愿服务对象的合法权益", ["发展志愿服务事业", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据《志愿服务条例》及相关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_1c2eccfbe339_1 (e : Evidence) :
    review check_1c2eccfbe339_1 e = .allSupported ↔ aligned check_1c2eccfbe339_1 e :=
  allSupported_iff check_1c2eccfbe339_1 e
example : tests check_1c2eccfbe339_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第一条（节选）　为了落实北京城市总体规划，加强本市户外广告设施、牌匾标识和标语宣传品管理，合理规划利用城市空间资源，维护城市景观风貌，建设高品质的城市公共空间，根据有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_a7be32fafc73_1 : Rule :=
  ⟨"落实北京城市总体规划", "加强本市户外广告设施、牌匾标识和标语宣传品管理", ["合理规划利用城市空间资源", "维护城市景观风貌", "建设高品质的城市公共空间"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_a7be32fafc73_1 (e : Evidence) :
    review check_a7be32fafc73_1 e = .allSupported ↔ aligned check_a7be32fafc73_1 e :=
  allSupported_iff check_a7be32fafc73_1 e
example : tests check_a7be32fafc73_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第一条（节选）　为了加强本市房屋建筑使用安全管理，保护公民、法人和其他组织的人身、财产安全，维护公共安全和社会秩序，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0358d2cfdd3e_1 : Rule :=
  ⟨"加强本市房屋建筑使用安全管理", "保护公民、法人和其他组织的人身、财产安全", ["维护公共安全和社会秩序"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0358d2cfdd3e_1 (e : Evidence) :
    review check_0358d2cfdd3e_1 e = .allSupported ↔ aligned check_0358d2cfdd3e_1 e :=
  allSupported_iff check_0358d2cfdd3e_1 e
example : tests check_0358d2cfdd3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第一条（节选）　为促进技术交易，维护技术市场秩序，保障技术交易当事人的合法权益，推动技术进步和经济发展，根据国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_c045ca4c6261_1 : Rule :=
  ⟨"促进技术交易", "维护技术市场秩序", ["保障技术交易当事人的合法权益", "推动技术进步和经济发展"], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_c045ca4c6261_1 (e : Evidence) :
    review check_c045ca4c6261_1 e = .allSupported ↔ aligned check_c045ca4c6261_1 e :=
  allSupported_iff check_c045ca4c6261_1 e
example : tests check_c045ca4c6261_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第一条（节选）　为了规范招标投标活动，保护国家利益、社会公共利益和招标投标活动当事人的合法权益，根据《中华人民共和国招标投标法》（以下简称《招标投标法》）和其他有关法律、法规的规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_2acedd4bc502_1 : Rule :=
  ⟨"规范招标投标活动", "保护国家利益、社会公共利益和招标投标活动当事人的合法权益", [], (some "根据《中华人民共和国招标投标法》（以下简称《招标投标法》）和其他有关法律、法规的规定"), (some "结合本市实际情况")⟩
theorem rule_2acedd4bc502_1 (e : Evidence) :
    review check_2acedd4bc502_1 e = .allSupported ↔ aligned check_2acedd4bc502_1 e :=
  allSupported_iff check_2acedd4bc502_1 e
example : tests check_2acedd4bc502_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第一条（节选）　为了巩固深化本市党建引领基层治理改革，提升为民服务水平，规范接诉即办工作，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d0b8878945dc_1 : Rule :=
  ⟨"巩固深化本市党建引领基层治理改革", "提升为民服务水平", ["规范接诉即办工作"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d0b8878945dc_1 (e : Evidence) :
    review check_d0b8878945dc_1 e = .allSupported ↔ aligned check_d0b8878945dc_1 e :=
  allSupported_iff check_d0b8878945dc_1 e
example : tests check_d0b8878945dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第一条（节选）　为了建立健全京津冀社会保障卡一卡通服务管理体系，提升公共服务便民化水平，推进京津冀公共服务共建共享，推动京津冀协同发展走深走实，根据国家有关规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_45d8995b8dcc_1 : Rule :=
  ⟨"建立健全京津冀社会保障卡一卡通服务管理体系", "提升公共服务便民化水平", ["推进京津冀公共服务共建共享", "推动京津冀协同发展走深走实"], (some "根据国家有关规定"), (some "结合本市实际")⟩
theorem rule_45d8995b8dcc_1 (e : Evidence) :
    review check_45d8995b8dcc_1 e = .allSupported ↔ aligned check_45d8995b8dcc_1 e :=
  allSupported_iff check_45d8995b8dcc_1 e
example : tests check_45d8995b8dcc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第一条（节选）　为了加强数字基础设施建设，培育数据要素市场，推进数字产业化和产业数字化，完善数字经济治理，促进数字经济发展，建设全球数字经济标杆城市，根据有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_38d40b066a52_1 : Rule :=
  ⟨"加强数字基础设施建设", "培育数据要素市场", ["推进数字产业化和产业数字化", "完善数字经济治理", "促进数字经济发展", "建设全球数字经济标杆城市"], (some "根据有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_38d40b066a52_1 (e : Evidence) :
    review check_38d40b066a52_1 e = .allSupported ↔ aligned check_38d40b066a52_1 e :=
  allSupported_iff check_38d40b066a52_1 e
example : tests check_38d40b066a52_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第一条（节选）　为了保障旅游者、旅游经营者和旅游从业人员的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业健康发展，根据《中华人民共和国旅游法》和其他有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_4c578a87a59e_1 : Rule :=
  ⟨"保障旅游者、旅游经营者和旅游从业人员的合法权益", "规范旅游市场秩序", ["保护和合理利用旅游资源", "促进旅游业健康发展"], (some "根据《中华人民共和国旅游法》和其他有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_4c578a87a59e_1 (e : Evidence) :
    review check_4c578a87a59e_1 e = .allSupported ↔ aligned check_4c578a87a59e_1 e :=
  allSupported_iff check_4c578a87a59e_1 e
example : tests check_4c578a87a59e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第一条（节选）　为了提升无障碍环境建设水平，保障社会成员平等参与社会生活的权利，促进友好人居环境建设，提高社会文明程度，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_79c697495497_1 : Rule :=
  ⟨"提升无障碍环境建设水平", "保障社会成员平等参与社会生活的权利", ["促进友好人居环境建设", "提高社会文明程度"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_79c697495497_1 (e : Evidence) :
    review check_79c697495497_1 e = .allSupported ↔ aligned check_79c697495497_1 e :=
  allSupported_iff check_79c697495497_1 e
example : tests check_79c697495497_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第一条（节选）　为了加强本市机动车停车治理，合理引导停车需求，严格规范停车秩序，促进城市综合交通体系协调、可持续发展，根据有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_68a446d89fc1_1 : Rule :=
  ⟨"加强本市机动车停车治理", "合理引导停车需求", ["严格规范停车秩序", "促进城市综合交通体系协调、可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_68a446d89fc1_1 (e : Evidence) :
    review check_68a446d89fc1_1 e = .allSupported ↔ aligned check_68a446d89fc1_1 e :=
  allSupported_iff check_68a446d89fc1_1 e
example : tests check_68a446d89fc1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排放污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb673a918136_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排放污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_bb673a918136_1 (e : Evidence) :
    review check_bb673a918136_1 e = .allSupported ↔ aligned check_bb673a918136_1 e :=
  allSupported_iff check_bb673a918136_1 e
example : tests check_bb673a918136_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第一条（节选）　为了加强殡葬管理，深化殡葬改革，保护土地资源和节约用地，促进首都社会主义精神文明建设，根据国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_fcc798a40ffb_1 : Rule :=
  ⟨"加强殡葬管理", "深化殡葬改革", ["保护土地资源和节约用地", "促进首都社会主义精神文明建设"], (some "根据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_fcc798a40ffb_1 (e : Evidence) :
    review check_fcc798a40ffb_1 e = .allSupported ↔ aligned check_fcc798a40ffb_1 e :=
  allSupported_iff check_fcc798a40ffb_1 e
example : tests check_fcc798a40ffb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第一条（节选）　为了预防和治理水土流失，严格保护和合理利用水土资源，改善首都生态环境，建设和谐宜居城市，根据《中华人民共和国水土保持法》，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_59c897e1fced_1 : Rule :=
  ⟨"预防和治理水土流失", "严格保护和合理利用水土资源", ["改善首都生态环境", "建设和谐宜居城市"], (some "根据《中华人民共和国水土保持法》"), (some "结合本市实际情况")⟩
theorem rule_59c897e1fced_1 (e : Evidence) :
    review check_59c897e1fced_1 e = .allSupported ↔ aligned check_59c897e1fced_1 e :=
  allSupported_iff check_59c897e1fced_1 e
example : tests check_59c897e1fced_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第一条（节选）　为了保护和改善本市水环境，保障饮用水安全，推进污水再生利用，促进经济社会全面协调可持续发展，根据《中华人民共和国水污染防治法》《中华人民共和国水法》及国家其他有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_c07088b7d566_1 : Rule :=
  ⟨"保护和改善本市水环境", "保障饮用水安全", ["推进污水再生利用", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国水污染防治法》《中华人民共和国水法》及国家其他有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_c07088b7d566_1 (e : Evidence) :
    review check_c07088b7d566_1 e = .allSupported ↔ aligned check_c07088b7d566_1 e :=
  allSupported_iff check_c07088b7d566_1 e
example : tests check_c07088b7d566_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第一条（节选）　为了保障永定河流域的防洪安全、水资源安全和生态安全，实现人与自然和谐共生，促进文化保护传承，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a1d28a3cc3d7_1 : Rule :=
  ⟨"保障永定河流域的防洪安全、水资源安全和生态安全", "实现人与自然和谐共生", ["促进文化保护传承"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a1d28a3cc3d7_1 (e : Evidence) :
    review check_a1d28a3cc3d7_1 e = .allSupported ↔ aligned check_a1d28a3cc3d7_1 e :=
  allSupported_iff check_a1d28a3cc3d7_1 e
example : tests check_a1d28a3cc3d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第一条（节选）　为了加强测绘管理，促进测绘事业发展，保障测绘事业为经济建设、城市建设和社会发展服务，根据《中华人民共和国测绘法》和有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_c48ba73bd3a9_1 : Rule :=
  ⟨"加强测绘管理", "促进测绘事业发展", ["保障测绘事业为经济建设、城市建设和社会发展服务"], (some "根据《中华人民共和国测绘法》和有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_c48ba73bd3a9_1 (e : Evidence) :
    review check_c48ba73bd3a9_1 e = .allSupported ↔ aligned check_c48ba73bd3a9_1 e :=
  allSupported_iff check_c48ba73bd3a9_1 e
example : tests check_c48ba73bd3a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e9ae54ac125c_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_e9ae54ac125c_1 (e : Evidence) :
    review check_e9ae54ac125c_1 e = .allSupported ↔ aligned check_e9ae54ac125c_1 e :=
  allSupported_iff check_e9ae54ac125c_1 e
example : tests check_e9ae54ac125c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第一条（节选）　为了加强本市燃气管理，维护燃气市场秩序，保障公民生命、财产安全和公共安全，促进燃气事业发展，制定本条例。
并列立法目的分项核对
-/
def check_5f15951357a5_1 : Rule :=
  ⟨"加强本市燃气管理", "维护燃气市场秩序", ["保障公民生命、财产安全和公共安全", "促进燃气事业发展"], none, none⟩
theorem rule_5f15951357a5_1 (e : Evidence) :
    review check_5f15951357a5_1 e = .allSupported ↔ aligned check_5f15951357a5_1 e :=
  allSupported_iff check_5f15951357a5_1 e
example : tests check_5f15951357a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .allSupported, .allSupported] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第一条（节选）　为了构建党建引领社区治理框架下的物业管理体系，建设和谐宜居社区，规范物业管理，维护物业管理相关主体的合法权益，保障物业的依法、安全、合理使用，根据相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f6387d871123_1 : Rule :=
  ⟨"构建党建引领社区治理框架下的物业管理体系", "建设和谐宜居社区", ["规范物业管理", "维护物业管理相关主体的合法权益", "保障物业的依法、安全、合理使用"], (some "根据相关法律法规"), (some "结合本市实际")⟩
theorem rule_f6387d871123_1 (e : Evidence) :
    review check_f6387d871123_1 e = .allSupported ↔ aligned check_f6387d871123_1 e :=
  allSupported_iff check_f6387d871123_1 e
example : tests check_f6387d871123_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第一条（节选）　为了加强生活垃圾管理，改善城乡环境，保障人体健康，维护生态安全，促进首都经济社会可持续发展，依据国家有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_1cbc7a1b3f49_1 : Rule :=
  ⟨"加强生活垃圾管理", "改善城乡环境", ["保障人体健康", "维护生态安全", "促进首都经济社会可持续发展"], (some "依据国家有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_1cbc7a1b3f49_1 (e : Evidence) :
    review check_1cbc7a1b3f49_1 e = .allSupported ↔ aligned check_1cbc7a1b3f49_1 e :=
  allSupported_iff check_1cbc7a1b3f49_1 e
example : tests check_1cbc7a1b3f49_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第一条（节选）　为了保证生活饮用水（以下简称饮用水）卫生，防止饮用水污染和有害因素对人体的危害，保障人民身体健康，制定本条例。
并列立法目的分项核对
-/
def check_9760137ced04_1 : Rule :=
  ⟨"保证生活饮用水（以下简称饮用水）卫生", "防止饮用水污染和有害因素对人体的危害", ["保障人民身体健康"], none, none⟩
theorem rule_9760137ced04_1 (e : Evidence) :
    review check_9760137ced04_1 e = .allSupported ↔ aligned check_9760137ced04_1 e :=
  allSupported_iff check_9760137ced04_1 e
example : tests check_9760137ced04_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .allSupported, .allSupported] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第一条（节选）　为了加强知识产权保护，激发创新创造活力，建设知识产权首善之区，支持和促进国际科技创新中心和全国文化中心建设，服务和推动首都经济社会高质量发展，根据有关法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_37cf4ece56e5_1 : Rule :=
  ⟨"加强知识产权保护", "激发创新创造活力", ["建设知识产权首善之区", "支持和促进国际科技创新中心和全国文化中心建设", "服务和推动首都经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_37cf4ece56e5_1 (e : Evidence) :
    review check_37cf4ece56e5_1 e = .allSupported ↔ aligned check_37cf4ece56e5_1 e :=
  allSupported_iff check_37cf4ece56e5_1 e
example : tests check_37cf4ece56e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第一条（节选）　为了建设统一高效的公共卫生应急管理体系，预防、有效控制和应对突发公共卫生事件，保障人民群众生命安全和身体健康，维护首都安全，依据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d0d3c410d074_1 : Rule :=
  ⟨"建设统一高效的公共卫生应急管理体系", "预防、有效控制和应对突发公共卫生事件", ["保障人民群众生命安全和身体健康", "维护首都安全"], (some "依据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d0d3c410d074_1 (e : Evidence) :
    review check_d0d3c410d074_1 e = .allSupported ↔ aligned check_d0d3c410d074_1 e :=
  allSupported_iff check_d0d3c410d074_1 e
example : tests check_d0d3c410d074_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第一条（节选）　为了加强本市绿化建设和管理，改善和保护生态环境，建设宜居城市促进生态文明建设，根据有关法律和行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_0073d439641f_1 : Rule :=
  ⟨"加强本市绿化建设和管理", "改善和保护生态环境", ["建设宜居城市促进生态文明建设"], (some "根据有关法律和行政法规"), (some "结合本市实际情况")⟩
theorem rule_0073d439641f_1 (e : Evidence) :
    review check_0073d439641f_1 e = .allSupported ↔ aligned check_0073d439641f_1 e :=
  allSupported_iff check_0073d439641f_1 e
example : tests check_0073d439641f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第一条（节选）　为了保障老年人的合法权益，弘扬中华民族敬老、养老的传统美德，根据宪法和有关法律，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_e5aafec255f5_1 : Rule :=
  ⟨"保障老年人的合法权益", "弘扬中华民族敬老、养老的传统美德", [], (some "根据宪法和有关法律"), (some "结合本市实际情况")⟩
theorem rule_e5aafec255f5_1 (e : Evidence) :
    review check_e5aafec255f5_1 e = .allSupported ↔ aligned check_e5aafec255f5_1 e :=
  allSupported_iff check_e5aafec255f5_1 e
example : tests check_e5aafec255f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第一条（节选）　为了规范和促进自动驾驶汽车创新应用，推动智慧交通和智慧城市建设，维护社会公共利益，保护公民生命财产安全，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef82b6b0f7fb_1 : Rule :=
  ⟨"规范和促进自动驾驶汽车创新应用", "推动智慧交通和智慧城市建设", ["维护社会公共利益", "保护公民生命财产安全"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ef82b6b0f7fb_1 (e : Evidence) :
    review check_ef82b6b0f7fb_1 e = .allSupported ↔ aligned check_ef82b6b0f7fb_1 e :=
  allSupported_iff check_ef82b6b0f7fb_1 e
example : tests check_ef82b6b0f7fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第一条（节选）　为了推动全社会节水，提高水资源利用效率，形成节水型生产生活方式，保障水安全，促进经济社会高质量发展，根据《中华人民共和国水法》等法律、行政法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_a06122e15e49_1 : Rule :=
  ⟨"推动全社会节水", "提高水资源利用效率", ["形成节水型生产生活方式", "保障水安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国水法》等法律、行政法规"), (some "结合本市实际情况")⟩
theorem rule_a06122e15e49_1 (e : Evidence) :
    review check_a06122e15e49_1 e = .allSupported ↔ aligned check_a06122e15e49_1 e :=
  allSupported_iff check_a06122e15e49_1 e
example : tests check_a06122e15e49_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第一条（节选）　为了规范、保障街道办事处依法履职，构建党委领导、政府负责、多元共治、简约高效的基层公共服务、城市管理和社会治理体制，推进基层治理体系和治理能力现代化，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb64a57ec8c1_1 : Rule :=
  ⟨"规范、保障街道办事处依法履职", "构建党委领导、政府负责、多元共治、简约高效的基层公共服务、城市管理和社会治理体制", ["推进基层治理体系和治理能力现代化"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_bb64a57ec8c1_1 (e : Evidence) :
    review check_bb64a57ec8c1_1 e = .allSupported ↔ aligned check_bb64a57ec8c1_1 e :=
  allSupported_iff check_bb64a57ec8c1_1 e
example : tests check_bb64a57ec8c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第一条（节选）　为规范轨道交通运营及相关活动，保障轨道交通运营安全，维护轨道交通各方主体的合法权益，根据有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_74c873796ae2_1 : Rule :=
  ⟨"规范轨道交通运营及相关活动", "保障轨道交通运营安全", ["维护轨道交通各方主体的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_74c873796ae2_1 (e : Evidence) :
    review check_74c873796ae2_1 e = .allSupported ↔ aligned check_74c873796ae2_1 e :=
  allSupported_iff check_74c873796ae2_1 e
example : tests check_74c873796ae2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，提高道路运输服务水平，保护道路运输有关各方当事人的合法权益，根据有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_80728dd05c7f_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["提高道路运输服务水平", "保护道路运输有关各方当事人的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_80728dd05c7f_1 (e : Evidence) :
    review check_80728dd05c7f_1 e = .allSupported ↔ aligned check_80728dd05c7f_1 e :=
  allSupported_iff check_80728dd05c7f_1 e
example : tests check_80728dd05c7f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第一条（节选）　为了加强非机动车管理，保障道路交通有序、安全，维护公民、法人和其他组织的合法权益，根据《中华人民共和国道路交通安全法》、《中华人民共和国产品质量法》、《中华人民共和国道路交通安全法实施条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b6d4c5db074_1 : Rule :=
  ⟨"加强非机动车管理", "保障道路交通有序、安全", ["维护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国产品质量法》、《中华人民共和国道路交通安全法实施条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3b6d4c5db074_1 (e : Evidence) :
    review check_3b6d4c5db074_1 e = .allSupported ↔ aligned check_3b6d4c5db074_1 e :=
  allSupported_iff check_3b6d4c5db074_1 e
example : tests check_3b6d4c5db074_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第一条（节选）　为了加强非物质文化遗产保护、保存工作，传承北京历史文脉，弘扬中华优秀传统文化，推进全国文化中心建设，根据《中华人民共和国非物质文化遗产法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5d83e6244aa_1 : Rule :=
  ⟨"加强非物质文化遗产保护、保存工作", "传承北京历史文脉", ["弘扬中华优秀传统文化", "推进全国文化中心建设"], (some "根据《中华人民共和国非物质文化遗产法》"), (some "结合本市实际")⟩
theorem rule_b5d83e6244aa_1 (e : Evidence) :
    review check_b5d83e6244aa_1 e = .allSupported ↔ aligned check_b5d83e6244aa_1 e :=
  allSupported_iff check_b5d83e6244aa_1 e
example : tests check_b5d83e6244aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第一条（节选）　为了加快北京经济技术开发区的建设，促进本市对外开放，发展国内外经济技术合作与贸易，根据国家法律、法规的有关规定，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_a4db9d566f2a_1 : Rule :=
  ⟨"加快北京经济技术开发区的建设", "促进本市对外开放", ["发展国内外经济技术合作与贸易"], (some "根据国家法律、法规的有关规定"), (some "结合本市实际情况")⟩
theorem rule_a4db9d566f2a_1 (e : Evidence) :
    review check_a4db9d566f2a_1 e = .allSupported ↔ aligned check_a4db9d566f2a_1 e :=
  allSupported_iff check_a4db9d566f2a_1 e
example : tests check_a4db9d566f2a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
