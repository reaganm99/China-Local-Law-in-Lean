import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第一条（节选）　为了推进和保障中国（云南）自由贸易试验区高质量建设和发展，深化改革开放和制度创新，实施自由贸易试验区提升战略，根据有关法律、行政法规和国务院批准的《中国（云南）自由贸易试验区总体方案》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_91637a509686_1 : Rule :=
  ⟨"推进和保障中国（云南）自由贸易试验区高质量建设和发展", "深化改革开放和制度创新", ["实施自由贸易试验区提升战略"], (some "根据有关法律、行政法规和国务院批准的《中国（云南）自由贸易试验区总体方案》"), (some "结合本省实际")⟩
theorem rule_91637a509686_1 (e : Evidence) :
    review check_91637a509686_1 e = .allSupported ↔ aligned check_91637a509686_1 e :=
  allSupported_iff check_91637a509686_1 e
example : tests check_91637a509686_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第一条（节选）　为了保障个体工商户和私营企业的合法权益，促进个体私营经济的健康发展，充分发挥其在社会主义市场经济中的积极作用，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ba4a75d5e8c_1 : Rule :=
  ⟨"保障个体工商户和私营企业的合法权益", "促进个体私营经济的健康发展", ["充分发挥其在社会主义市场经济中的积极作用"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_0ba4a75d5e8c_1 (e : Evidence) :
    review check_0ba4a75d5e8c_1 e = .allSupported ↔ aligned check_0ba4a75d5e8c_1 e :=
  allSupported_iff check_0ba4a75d5e8c_1 e
example : tests check_0ba4a75d5e8c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快农业农村现代化，根据《中华人民共和国乡村振兴促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c42008274b45_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "促进农业全面升级、农村全面进步、农民全面发展", ["加快农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c42008274b45_1 (e : Evidence) :
    review check_c42008274b45_1 e = .allSupported ↔ aligned check_c42008274b45_1 e :=
  allSupported_iff check_c42008274b45_1 e
example : tests check_c42008274b45_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e090971f77
原文节选
第一条（节选）　为了完善人民代表大会制度，发挥乡、民族乡、镇的人民代表大会主席团的作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5ca48b12460_1 : Rule :=
  ⟨"完善人民代表大会制度", "发挥乡、民族乡、镇的人民代表大会主席团的作用", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定"), (some "结合我省实际")⟩
theorem rule_d5ca48b12460_1 (e : Evidence) :
    review check_d5ca48b12460_1 e = .allSupported ↔ aligned check_d5ca48b12460_1 e :=
  allSupported_iff check_d5ca48b12460_1 e
example : tests check_d5ca48b12460_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第一条（节选）　为了加强云龙水库的保护，保障饮用水安全，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_59a511bca632_1 : Rule :=
  ⟨"加强云龙水库的保护", "保障饮用水安全", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_59a511bca632_1 (e : Evidence) :
    review check_59a511bca632_1 e = .allSupported ↔ aligned check_59a511bca632_1 e :=
  allSupported_iff check_59a511bca632_1 e
example : tests check_59a511bca632_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第一条（节选）　为了培育和发展人才市场，实现人才的合理流动、合理配置和合理使用，维护人才和用人单位的合法权益，根据国家有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0f5246af47fb_1 : Rule :=
  ⟨"培育和发展人才市场", "实现人才的合理流动、合理配置和合理使用", ["维护人才和用人单位的合法权益"], (some "根据国家有关规定"), (some "结合本省实际")⟩
theorem rule_0f5246af47fb_1 (e : Evidence) :
    review check_0f5246af47fb_1 e = .allSupported ↔ aligned check_0f5246af47fb_1 e :=
  allSupported_iff check_0f5246af47fb_1 e
example : tests check_0f5246af47fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第一条（节选）　为了实施人才强省战略，规范和促进人才资源开发，结合本省实际，制定本条例。
并列立法目的及地方背景
-/
def check_f96a3e24ac96_1 : Rule :=
  ⟨"实施人才强省战略", "规范和促进人才资源开发", [], none, (some "结合本省实际")⟩
theorem rule_f96a3e24ac96_1 (e : Evidence) :
    review check_f96a3e24ac96_1 e = .allSupported ↔ aligned check_f96a3e24ac96_1 e :=
  allSupported_iff check_f96a3e24ac96_1 e
example : tests check_f96a3e24ac96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第一条（节选）　为保障省人民代表大会代表依法行使提出议案的权利，充分发挥代表参与管理国家事务的作用，做好代表议案工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_e9109e2158a0_1 : Rule :=
  ⟨"保障省人民代表大会代表依法行使提出议案的权利", "充分发挥代表参与管理国家事务的作用", ["做好代表议案工作"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》"), (some "结合本省实际")⟩
theorem rule_e9109e2158a0_1 (e : Evidence) :
    review check_e9109e2158a0_1 e = .allSupported ↔ aligned check_e9109e2158a0_1 e :=
  allSupported_iff check_e9109e2158a0_1 e
example : tests check_e9109e2158a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第一条（节选）　为了规范省人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》（以下简称立法法）、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国民族区域自治法》的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_97c3cc85b930_1 : Rule :=
  ⟨"规范省人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》（以下简称立法法）、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国民族区域自治法》的有关规定"), (some "结合本省实际")⟩
theorem rule_97c3cc85b930_1 (e : Evidence) :
    review check_97c3cc85b930_1 e = .allSupported ↔ aligned check_97c3cc85b930_1 e :=
  allSupported_iff check_97c3cc85b930_1 e
example : tests check_97c3cc85b930_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第一条（节选）　为了加强和规范对经济工作的监督，增强监督实效，促进经济社会全面、协调、可持续发展，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_45e8c844b237_1 : Rule :=
  ⟨"加强和规范对经济工作的监督", "增强监督实效", ["促进经济社会全面、协调、可持续发展"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_45e8c844b237_1 (e : Evidence) :
    review check_45e8c844b237_1 e = .allSupported ↔ aligned check_45e8c844b237_1 e :=
  allSupported_iff check_45e8c844b237_1 e
example : tests check_45e8c844b237_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第一条（节选）　为了加强云南省人民代表大会常务委员会（以下简称省人大常委会）同云南省人民代表大会代表（以下简称省人大代表）的联系，充分发挥代表作用，保证其依法履行职责和行使权利，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律、法规，结合代表工作实际，制定本办法。
并列立法目的与制定依据
-/
def check_801d57c97d13_1 : Rule :=
  ⟨"加强云南省人民代表大会常务委员会（以下简称省人大常委会）同云南省人民代表大会代表（以下简称省人大代表）的联系", "充分发挥代表作用", ["保证其依法履行职责和行使权利"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律、法规"), (some "结合代表工作实际")⟩
theorem rule_801d57c97d13_1 (e : Evidence) :
    review check_801d57c97d13_1 e = .allSupported ↔ aligned check_801d57c97d13_1 e :=
  allSupported_iff check_801d57c97d13_1 e
example : tests check_801d57c97d13_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第一条（节选）　为保障企业工会依法行使权利和履行义务，发挥企业工会在促进企业健康发展、维护职工合法权益、构建和谐劳动关系中的积极作用，根据《中华人民共和国工会法》、《中华人民共和国劳动法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f8c9d6542a0_1 : Rule :=
  ⟨"保障企业工会依法行使权利和履行义务", "发挥企业工会在促进企业健康发展、维护职工合法权益、构建和谐劳动关系中的积极作用", [], (some "根据《中华人民共和国工会法》、《中华人民共和国劳动法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_7f8c9d6542a0_1 (e : Evidence) :
    review check_7f8c9d6542a0_1 e = .allSupported ↔ aligned check_7f8c9d6542a0_1 e :=
  allSupported_iff check_7f8c9d6542a0_1 e
example : tests check_7f8c9d6542a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第一条（节选）　为推动和规范企业工资集体协商，维护企业和职工的合法权益，促进劳动关系和谐稳定，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0cffaca70271_1 : Rule :=
  ⟨"推动和规范企业工资集体协商", "维护企业和职工的合法权益", ["促进劳动关系和谐稳定"], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_0cffaca70271_1 (e : Evidence) :
    review check_0cffaca70271_1 e = .allSupported ↔ aligned check_0cffaca70271_1 e :=
  allSupported_iff check_0cffaca70271_1 e
example : tests check_0cffaca70271_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第一条（节选）　为了持续优化营商环境，培育壮大市场主体，维护市场主体合法权益，激发市场活力和社会创造力，推动经济社会高质量跨越式发展，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_dbcf27b4b922_1 : Rule :=
  ⟨"持续优化营商环境", "培育壮大市场主体", ["维护市场主体合法权益", "激发市场活力和社会创造力", "推动经济社会高质量跨越式发展"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_dbcf27b4b922_1 (e : Evidence) :
    review check_dbcf27b4b922_1 e = .allSupported ↔ aligned check_dbcf27b4b922_1 e :=
  allSupported_iff check_dbcf27b4b922_1 e
example : tests check_dbcf27b4b922_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文节选
第一条（节选）　为了加强体育设施的建设和管理，发展体育事业，根据《中华人民共和国体育法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_700b1c6fe47b_1 : Rule :=
  ⟨"加强体育设施的建设和管理", "发展体育事业", [], (some "根据《中华人民共和国体育法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_700b1c6fe47b_1 (e : Evidence) :
    review check_700b1c6fe47b_1 e = .allSupported ↔ aligned check_700b1c6fe47b_1 e :=
  allSupported_iff check_700b1c6fe47b_1 e
example : tests check_700b1c6fe47b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第一条（节选）　为了全面实施创新驱动发展战略，促进科技成果转化为现实生产力，规范科技成果转化活动，维护科技成果转化各方合法权益，推动经济社会高质量跨越式发展，根据《中华人民共和国促进科技成果转化法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_063ba18f75c9_1 : Rule :=
  ⟨"全面实施创新驱动发展战略", "促进科技成果转化为现实生产力", ["规范科技成果转化活动", "维护科技成果转化各方合法权益", "推动经济社会高质量跨越式发展"], (some "根据《中华人民共和国促进科技成果转化法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_063ba18f75c9_1 (e : Evidence) :
    review check_063ba18f75c9_1 e = .allSupported ↔ aligned check_063ba18f75c9_1 e :=
  allSupported_iff check_063ba18f75c9_1 e
example : tests check_063ba18f75c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第一条（节选）　为了促进信息化建设，规范信息化管理，全面提升信息化水平，加快经济发展和社会进步，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e153af2ce67c_1 : Rule :=
  ⟨"促进信息化建设", "规范信息化管理", ["全面提升信息化水平", "加快经济发展和社会进步"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_e153af2ce67c_1 (e : Evidence) :
    review check_e153af2ce67c_1 e = .allSupported ↔ aligned check_e153af2ce67c_1 e :=
  allSupported_iff check_e153af2ce67c_1 e
example : tests check_e153af2ce67c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第一条（节选）　为了促进全民健身活动的开展，提高公民健康素质，根据《中华人民共和国体育法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f94b97ff836f_1 : Rule :=
  ⟨"促进全民健身活动的开展", "提高公民健康素质", [], (some "根据《中华人民共和国体育法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f94b97ff836f_1 (e : Evidence) :
    review check_f94b97ff836f_1 e = .allSupported ↔ aligned check_f94b97ff836f_1 e :=
  allSupported_iff check_f94b97ff836f_1 e
example : tests check_f94b97ff836f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第一条（节选）　为了加强公共文化服务体系建设，保障公民基本文化权益，传承中华优秀传统文化，弘扬社会主义核心价值观，增强文化自信，推动文化强省建设，根据《中华人民共和国公共文化服务保障法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2cb45fe740c_1 : Rule :=
  ⟨"加强公共文化服务体系建设", "保障公民基本文化权益", ["传承中华优秀传统文化", "弘扬社会主义核心价值观", "增强文化自信", "推动文化强省建设"], (some "根据《中华人民共和国公共文化服务保障法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e2cb45fe740c_1 (e : Evidence) :
    review check_e2cb45fe740c_1 e = .allSupported ↔ aligned check_e2cb45fe740c_1 e :=
  allSupported_iff check_e2cb45fe740c_1 e
example : tests check_e2cb45fe740c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第一条（节选）　为了加强公路路政管理和服务，保障公路完好、安全和畅通，根据《中华人民共和国公路法》、国务院《公路安全保护条例》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf49fd4f3a54_1 : Rule :=
  ⟨"加强公路路政管理和服务", "保障公路完好、安全和畅通", [], (some "根据《中华人民共和国公路法》、国务院《公路安全保护条例》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_cf49fd4f3a54_1 (e : Evidence) :
    review check_cf49fd4f3a54_1 e = .allSupported ↔ aligned check_cf49fd4f3a54_1 e :=
  allSupported_iff check_cf49fd4f3a54_1 e
example : tests check_cf49fd4f3a54_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第一条（节选）　为了加强农村公路的规划、建设、养护和管理，促进农村公路事业发展，根据《中华人民共和国公路法》、《公路安全保护条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d68e3d3cfcfe_1 : Rule :=
  ⟨"加强农村公路的规划、建设、养护和管理", "促进农村公路事业发展", [], (some "根据《中华人民共和国公路法》、《公路安全保护条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_d68e3d3cfcfe_1 (e : Evidence) :
    review check_d68e3d3cfcfe_1 e = .allSupported ↔ aligned check_d68e3d3cfcfe_1 e :=
  allSupported_iff check_d68e3d3cfcfe_1 e
example : tests check_d68e3d3cfcfe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第一条（节选）　为了规范农村扶贫开发工作，推动农村贫困人口脱贫致富，加快农村贫困地区经济和社会发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ec6f9c60497f_1 : Rule :=
  ⟨"规范农村扶贫开发工作", "推动农村贫困人口脱贫致富", ["加快农村贫困地区经济和社会发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ec6f9c60497f_1 (e : Evidence) :
    review check_ec6f9c60497f_1 e = .allSupported ↔ aligned check_ec6f9c60497f_1 e :=
  allSupported_iff check_ec6f9c60497f_1 e
example : tests check_ec6f9c60497f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第一条（节选）　为建立与社会主义市场经济相适应的就业机制，保护劳动者和用人单位的合法权益，推动经济发展和维护社会稳定，根据《中华人民共和国劳动法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a799242c1e6_1 : Rule :=
  ⟨"建立与社会主义市场经济相适应的就业机制", "保护劳动者和用人单位的合法权益", ["推动经济发展和维护社会稳定"], (some "根据《中华人民共和国劳动法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_1a799242c1e6_1 (e : Evidence) :
    review check_1a799242c1e6_1 e = .allSupported ↔ aligned check_1a799242c1e6_1 e :=
  allSupported_iff check_1a799242c1e6_1 e
example : tests check_1a799242c1e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第一条（节选）　为保障劳动和社会保障法律、法规的贯彻实施，维护劳动者的合法权益，根据《中华人民共和国劳动法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3721f41a2614_1 : Rule :=
  ⟨"保障劳动和社会保障法律、法规的贯彻实施", "维护劳动者的合法权益", [], (some "根据《中华人民共和国劳动法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_3721f41a2614_1 (e : Evidence) :
    review check_3721f41a2614_1 e = .allSupported ↔ aligned check_3721f41a2614_1 e :=
  allSupported_iff check_3721f41a2614_1 e
example : tests check_3721f41a2614_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第一条（节选）　为了加强对历史文化名城、名镇、名村、名街的保护和管理，继承优秀的历史文化遗产，根据《中华人民共和国文物保护法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_de6d0d43c97f_1 : Rule :=
  ⟨"加强对历史文化名城、名镇、名村、名街的保护和管理", "继承优秀的历史文化遗产", [], (some "根据《中华人民共和国文物保护法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_de6d0d43c97f_1 (e : Evidence) :
    review check_de6d0d43c97f_1 e = .allSupported ↔ aligned check_de6d0d43c97f_1 e :=
  allSupported_iff check_de6d0d43c97f_1 e
example : tests check_de6d0d43c97f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第一条（节选）　为了做好县级以上地方各级人民代表大会代表建议、批评和意见的处理工作，保障代表依法行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_e934690c6559_1 : Rule :=
  ⟨"做好县级以上地方各级人民代表大会代表建议、批评和意见的处理工作", "保障代表依法行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定"), (some "结合本省实际")⟩
theorem rule_e934690c6559_1 (e : Evidence) :
    review check_e934690c6559_1 e = .allSupported ↔ aligned check_e934690c6559_1 e :=
  allSupported_iff check_e934690c6559_1 e
example : tests check_e934690c6559_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第一条（节选）　为了保护土地资源和生态环境，发展新型墙体材料，促进资源综合利用，推进经济和社会可持续发展，根据《中华人民共和国循环经济促进法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_224995b3831f_1 : Rule :=
  ⟨"保护土地资源和生态环境", "发展新型墙体材料", ["促进资源综合利用", "推进经济和社会可持续发展"], (some "根据《中华人民共和国循环经济促进法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_224995b3831f_1 (e : Evidence) :
    review check_224995b3831f_1 e = .allSupported ↔ aligned check_224995b3831f_1 e :=
  allSupported_iff check_224995b3831f_1 e
example : tests check_224995b3831f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第一条（节选）　为了规范发展规划的制定和管理，保障发展规划的实施，发挥发展规划在经济社会中的指导和调控作用，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d41f376829e3_1 : Rule :=
  ⟨"规范发展规划的制定和管理", "保障发展规划的实施", ["发挥发展规划在经济社会中的指导和调控作用"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_d41f376829e3_1 (e : Evidence) :
    review check_d41f376829e3_1 e = .allSupported ↔ aligned check_d41f376829e3_1 e :=
  allSupported_iff check_d41f376829e3_1 e
example : tests check_d41f376829e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第一条（节选）　为了规范口岸开放，优化口岸服务，提高口岸通关效率，保障口岸安全高效运行，推进口岸功能提升、口岸经济发展、口岸城市建设，持续推进兴边富民、稳边固边，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d599cdc0152_1 : Rule :=
  ⟨"规范口岸开放", "优化口岸服务", ["提高口岸通关效率", "保障口岸安全高效运行", "推进口岸功能提升、口岸经济发展、口岸城市建设", "持续推进兴边富民、稳边固边"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0d599cdc0152_1 (e : Evidence) :
    review check_0d599cdc0152_1 e = .allSupported ↔ aligned check_0d599cdc0152_1 e :=
  allSupported_iff check_0d599cdc0152_1 e
example : tests check_0d599cdc0152_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第一条（节选）　为了规范司法鉴定活动，促进司法公正，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e78d0a27883_1 : Rule :=
  ⟨"规范司法鉴定活动", "促进司法公正", [], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_1e78d0a27883_1 (e : Evidence) :
    review check_1e78d0a27883_1 e = .allSupported ↔ aligned check_1e78d0a27883_1 e :=
  allSupported_iff check_1e78d0a27883_1 e
example : tests check_1e78d0a27883_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第一条（节选）　为了规范本省各级人民代表大会常务委员会规范性文件备案审查工作，加强对规范性文件的监督，提高规范性文件质量，维护宪法、法律权威，根据宪法、《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_82e591382a37_1 : Rule :=
  ⟨"规范本省各级人民代表大会常务委员会规范性文件备案审查工作", "加强对规范性文件的监督", ["提高规范性文件质量", "维护宪法、法律权威"], (some "根据宪法、《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》"), (some "结合本省实际")⟩
theorem rule_82e591382a37_1 (e : Evidence) :
    review check_82e591382a37_1 e = .allSupported ↔ aligned check_82e591382a37_1 e :=
  allSupported_iff check_82e591382a37_1 e
example : tests check_82e591382a37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第一条（节选）　为了规范国家公园管理，保护、利用自然资源和人文资源，推进生态文明建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2a1f5f75a109_1 : Rule :=
  ⟨"规范国家公园管理", "保护、利用自然资源和人文资源", ["推进生态文明建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2a1f5f75a109_1 (e : Evidence) :
    review check_2a1f5f75a109_1 e = .allSupported ↔ aligned check_2a1f5f75a109_1 e :=
  allSupported_iff check_2a1f5f75a109_1 e
example : tests check_2a1f5f75a109_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第一条（节选）　为了加强对国家通用语言文字应用的管理，促进各民族、各地区经济文化交流和社会发展，根据《中华人民共和国国家通用语言文字法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9425964b76fa_1 : Rule :=
  ⟨"加强对国家通用语言文字应用的管理", "促进各民族、各地区经济文化交流和社会发展", [], (some "根据《中华人民共和国国家通用语言文字法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_9425964b76fa_1 (e : Evidence) :
    review check_9425964b76fa_1 e = .allSupported ↔ aligned check_9425964b76fa_1 e :=
  allSupported_iff check_9425964b76fa_1 e
example : tests check_9425964b76fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第一条（节选）　为了加强土地管理，保护、开发土地资源，合理利用土地，切实保护耕地，促进经济社会高质量发展，根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_05f6355fd45e_1 : Rule :=
  ⟨"加强土地管理", "保护、开发土地资源", ["合理利用土地", "切实保护耕地", "促进经济社会高质量发展"], (some "根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_05f6355fd45e_1 (e : Evidence) :
    review check_05f6355fd45e_1 e = .allSupported ↔ aligned check_05f6355fd45e_1 e :=
  allSupported_iff check_05f6355fd45e_1 e
example : tests check_05f6355fd45e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第一条（节选）　为了传承弘扬中华优秀传统文化，培育和践行社会主义核心价值观，加强对地方志工作的组织、协调、管理，充分发挥地方志在云南高质量跨越式发展中的重要作用，根据国务院《地方志工作条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d100e2576239_1 : Rule :=
  ⟨"传承弘扬中华优秀传统文化", "培育和践行社会主义核心价值观", ["加强对地方志工作的组织、协调、管理", "充分发挥地方志在云南高质量跨越式发展中的重要作用"], (some "根据国务院《地方志工作条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d100e2576239_1 (e : Evidence) :
    review check_d100e2576239_1 e = .allSupported ↔ aligned check_d100e2576239_1 e :=
  allSupported_iff check_d100e2576239_1 e
example : tests check_d100e2576239_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第一条（节选）　为了保护地质环境，防治地质灾害，保护公共财产和公民生命财产安全，保障社会经济可持续发展，根据《中华人民共和国矿产资源法》、《中华人民共和国环境保护法》等有关法律和行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e38c14fe24de_1 : Rule :=
  ⟨"保护地质环境", "防治地质灾害", ["保护公共财产和公民生命财产安全", "保障社会经济可持续发展"], (some "根据《中华人民共和国矿产资源法》、《中华人民共和国环境保护法》等有关法律和行政法规"), (some "结合本省实际")⟩
theorem rule_e38c14fe24de_1 (e : Evidence) :
    review check_e38c14fe24de_1 e = .allSupported ↔ aligned check_e38c14fe24de_1 e :=
  allSupported_iff check_e38c14fe24de_1 e
example : tests check_e38c14fe24de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》等有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bba0e05a6b9b_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》等有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_bba0e05a6b9b_1 (e : Evidence) :
    review check_bba0e05a6b9b_1 e = .allSupported ↔ aligned check_bba0e05a6b9b_1 e :=
  allSupported_iff check_bba0e05a6b9b_1 e
example : tests check_bba0e05a6b9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第一条（节选）　为了加强城市房地产开发交易管理，规范房地产市场秩序，保护当事人的合法权益，促进房地产业健康发展，根据《中华人民共和国城市房地产管理法》、国务院《城市房地产开发经营管理条例》及有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b2ce50a859b_1 : Rule :=
  ⟨"加强城市房地产开发交易管理", "规范房地产市场秩序", ["保护当事人的合法权益", "促进房地产业健康发展"], (some "根据《中华人民共和国城市房地产管理法》、国务院《城市房地产开发经营管理条例》及有关法律法规"), (some "结合本省实际")⟩
theorem rule_0b2ce50a859b_1 (e : Evidence) :
    review check_0b2ce50a859b_1 e = .allSupported ↔ aligned check_0b2ce50a859b_1 e :=
  allSupported_iff check_0b2ce50a859b_1 e
example : tests check_0b2ce50a859b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第一条（节选）　为了加强城市民族工作，依法保障城市少数民族的合法权益，促进城市少数民族经济、文化事业的发展，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_68a1d5296313_1 : Rule :=
  ⟨"加强城市民族工作", "依法保障城市少数民族的合法权益", ["促进城市少数民族经济、文化事业的发展"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_68a1d5296313_1 (e : Evidence) :
    review check_68a1d5296313_1 e = .allSupported ↔ aligned check_68a1d5296313_1 e :=
  allSupported_iff check_68a1d5296313_1 e
example : tests check_68a1d5296313_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第一条（节选）　为了促进外来投资，保障外来投资者的合法权益，营造良好的投资环境，加快经济社会发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_29ddc9b31494_1 : Rule :=
  ⟨"促进外来投资", "保障外来投资者的合法权益", ["营造良好的投资环境", "加快经济社会发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_29ddc9b31494_1 (e : Evidence) :
    review check_29ddc9b31494_1 e = .allSupported ↔ aligned check_29ddc9b31494_1 e :=
  allSupported_iff check_29ddc9b31494_1 e
example : tests check_29ddc9b31494_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第一条（节选）　为了保障失业人员失业期间的基本生活，促进失业人员再就业，根据《中华人民共和国劳动法》和国务院《失业保险条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5613db692789_1 : Rule :=
  ⟨"保障失业人员失业期间的基本生活", "促进失业人员再就业", [], (some "根据《中华人民共和国劳动法》和国务院《失业保险条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_5613db692789_1 (e : Evidence) :
    review check_5613db692789_1 e = .allSupported ↔ aligned check_5613db692789_1 e :=
  allSupported_iff check_5613db692789_1 e
example : tests check_5613db692789_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第一条（节选）　为了促进和保障学前教育事业发展，提高学前教育质量，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8a63c1ff232_1 : Rule :=
  ⟨"促进和保障学前教育事业发展", "提高学前教育质量", [], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f8a63c1ff232_1 (e : Evidence) :
    review check_f8a63c1ff232_1 e = .allSupported ↔ aligned check_f8a63c1ff232_1 e :=
  allSupported_iff check_f8a63c1ff232_1 e
example : tests check_f8a63c1ff232_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》（以下简称安全生产法）等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2f23ad7f1a9c_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》（以下简称安全生产法）等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2f23ad7f1a9c_1 (e : Evidence) :
    review check_2f23ad7f1a9c_1 e = .allSupported ↔ aligned check_2f23ad7f1a9c_1 e :=
  allSupported_iff check_2f23ad7f1a9c_1 e
example : tests check_2f23ad7f1a9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据宪法、有关法律和国务院《宗教事务条例》等行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4e4c62831a2_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据宪法、有关法律和国务院《宗教事务条例》等行政法规"), (some "结合本省实际")⟩
theorem rule_e4e4c62831a2_1 (e : Evidence) :
    review check_e4e4c62831a2_1 e = .allSupported ↔ aligned check_e4e4c62831a2_1 e :=
  allSupported_iff check_e4e4c62831a2_1 e
example : tests check_e4e4c62831a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第一条（节选）　为了保障适龄儿童、少年接受义务教育的权利，保证义务教育的实施，提高公民素质，根据《中华人民共和国义务教育法》等法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_e8176409a317_1 : Rule :=
  ⟨"保障适龄儿童、少年接受义务教育的权利", "保证义务教育的实施", ["提高公民素质"], (some "根据《中华人民共和国义务教育法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_e8176409a317_1 (e : Evidence) :
    review check_e8176409a317_1 e = .allSupported ↔ aligned check_e8176409a317_1 e :=
  allSupported_iff check_e8176409a317_1 e
example : tests check_e8176409a317_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第一条（节选）　为了保障云南省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权，坚持好、完善好、运行好人民代表大会制度，根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）和有关法律的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_3bc990566fe4_1 : Rule :=
  ⟨"保障云南省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权", "坚持好、完善好、运行好人民代表大会制度", [], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）和有关法律的规定"), (some "结合本省实际")⟩
theorem rule_3bc990566fe4_1 (e : Evidence) :
    review check_3bc990566fe4_1 e = .allSupported ↔ aligned check_3bc990566fe4_1 e :=
  allSupported_iff check_3bc990566fe4_1 e
example : tests check_3bc990566fe4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第一条（节选）　为保障妇女的合法权益，促进男女平等，充分发挥妇女在社会主义建设中的作用，根据《中华人民共和国妇女权益保障法》和有关法律、法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_8db231baf677_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等", ["充分发挥妇女在社会主义建设中的作用"], (some "根据《中华人民共和国妇女权益保障法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_8db231baf677_1 (e : Evidence) :
    review check_8db231baf677_1 e = .allSupported ↔ aligned check_8db231baf677_1 e :=
  allSupported_iff check_8db231baf677_1 e
example : tests check_8db231baf677_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第一条（节选）　为保障教师的合法权益，加强教师队伍建设，促进教育事业的改革和发展，根据《中华人民共和国教师法》，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_de55a09ceed6_1 : Rule :=
  ⟨"保障教师的合法权益", "加强教师队伍建设", ["促进教育事业的改革和发展"], (some "根据《中华人民共和国教师法》"), (some "结合本省实际")⟩
theorem rule_de55a09ceed6_1 (e : Evidence) :
    review check_de55a09ceed6_1 e = .allSupported ↔ aligned check_de55a09ceed6_1 e :=
  allSupported_iff check_de55a09ceed6_1 e
example : tests check_de55a09ceed6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，优化未成年人成长环境，促进未成年人德智体美劳全面发展，根据《中华人民共和国未成年人保护法》和有关法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_56303d26da9f_1 : Rule :=
  ⟨"保护未成年人身心健康", "保障未成年人合法权益", ["优化未成年人成长环境", "促进未成年人德智体美劳全面发展"], (some "根据《中华人民共和国未成年人保护法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_56303d26da9f_1 (e : Evidence) :
    review check_56303d26da9f_1 e = .allSupported ↔ aligned check_56303d26da9f_1 e :=
  allSupported_iff check_56303d26da9f_1 e
example : tests check_56303d26da9f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国民族区域自治法》，巩固和发展平等、团结、互助的社会主义民族关系，促进各民族共同繁荣进步，结合本省实际，制定本办法。
并列立法目的及地方背景
-/
def check_f6470282491c_1 : Rule :=
  ⟨"贯彻实施《中华人民共和国民族区域自治法》", "巩固和发展平等、团结、互助的社会主义民族关系", ["促进各民族共同繁荣进步"], none, (some "结合本省实际")⟩
theorem rule_f6470282491c_1 (e : Evidence) :
    review check_f6470282491c_1 e = .allSupported ↔ aligned check_f6470282491c_1 e :=
  allSupported_iff check_f6470282491c_1 e
example : tests check_f6470282491c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第一条（节选）　为了加强少数民族语言文字工作，保障各少数民族使用和发展本民族语言文字的权利，保护和抢救少数民族传统文化，促进民族团结进步和少数民族文化繁荣发展，根据《中华人民共和国民族区域自治法》、《中华人民共和国国家通用语言文字法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8eb53944d164_1 : Rule :=
  ⟨"加强少数民族语言文字工作", "保障各少数民族使用和发展本民族语言文字的权利", ["保护和抢救少数民族传统文化", "促进民族团结进步和少数民族文化繁荣发展"], (some "根据《中华人民共和国民族区域自治法》、《中华人民共和国国家通用语言文字法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_8eb53944d164_1 (e : Evidence) :
    review check_8eb53944d164_1 e = .allSupported ↔ aligned check_8eb53944d164_1 e :=
  allSupported_iff check_8eb53944d164_1 e
example : tests check_8eb53944d164_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第一条（节选）　为了加强工会劳动法律监督，维护职工合法权益，构建和谐劳动关系，根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b1b055269ebd_1 : Rule :=
  ⟨"加强工会劳动法律监督", "维护职工合法权益", ["构建和谐劳动关系"], (some "根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_b1b055269ebd_1 (e : Evidence) :
    review check_b1b055269ebd_1 e = .allSupported ↔ aligned check_b1b055269ebd_1 e :=
  allSupported_iff check_b1b055269ebd_1 e
example : tests check_b1b055269ebd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第一条（节选）　为加强广播电视管理，发展广播电视事业，促进社会主义精神文明和物质文明建设，根据国务院《广播电视管理条例》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_729dd2e81900_1 : Rule :=
  ⟨"加强广播电视管理", "发展广播电视事业", ["促进社会主义精神文明和物质文明建设"], (some "根据国务院《广播电视管理条例》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_729dd2e81900_1 (e : Evidence) :
    review check_729dd2e81900_1 e = .allSupported ↔ aligned check_729dd2e81900_1 e :=
  allSupported_iff check_729dd2e81900_1 e
example : tests check_729dd2e81900_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第一条（节选）　为加强建筑市场的管理，保护建筑经营活动当事人的合法权益，维护建筑市场的正常秩序，促进建筑业的健康发展，根据国家有关法律、法规的规定，结合云南实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ef6de54a6c4_1 : Rule :=
  ⟨"加强建筑市场的管理", "保护建筑经营活动当事人的合法权益", ["维护建筑市场的正常秩序", "促进建筑业的健康发展"], (some "根据国家有关法律、法规的规定"), (some "结合云南实际")⟩
theorem rule_5ef6de54a6c4_1 (e : Evidence) :
    review check_5ef6de54a6c4_1 e = .allSupported ↔ aligned check_5ef6de54a6c4_1 e :=
  allSupported_iff check_5ef6de54a6c4_1 e
example : tests check_5ef6de54a6c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第一条（节选）　为了加强对建设工程勘察、设计活动的管理，保证勘察、设计质量，提高建设工程投资效益，保护人民生命财产安全，促进经济社会发展，根据《中华人民共和国建筑法》、《建设工程勘察设计管理条例》、《建设工程质量管理条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_15849bb47fa9_1 : Rule :=
  ⟨"加强对建设工程勘察、设计活动的管理", "保证勘察、设计质量", ["提高建设工程投资效益", "保护人民生命财产安全", "促进经济社会发展"], (some "根据《中华人民共和国建筑法》、《建设工程勘察设计管理条例》、《建设工程质量管理条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_15849bb47fa9_1 (e : Evidence) :
    review check_15849bb47fa9_1 e = .allSupported ↔ aligned check_15849bb47fa9_1 e :=
  allSupported_iff check_15849bb47fa9_1 e
example : tests check_15849bb47fa9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第一条（节选）　为加强建设工程质量的监督管理，保证建设工程质量，维护建设工程活动各方及工程用户的合法权益，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b13c7f8c6f2_1 : Rule :=
  ⟨"加强建设工程质量的监督管理", "保证建设工程质量", ["维护建设工程活动各方及工程用户的合法权益"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_4b13c7f8c6f2_1 (e : Evidence) :
    review check_4b13c7f8c6f2_1 e = .allSupported ↔ aligned check_4b13c7f8c6f2_1 e :=
  allSupported_iff check_4b13c7f8c6f2_1 e
example : tests check_4b13c7f8c6f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第一条（节选）　为了加强建设工程造价管理，合理确定工程造价，确保工程质量，提高投资效益，维护工程建设各方的合法权益，促进建设事业的发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1822cd00a144_1 : Rule :=
  ⟨"加强建设工程造价管理", "合理确定工程造价", ["确保工程质量", "提高投资效益", "维护工程建设各方的合法权益", "促进建设事业的发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_1822cd00a144_1 (e : Evidence) :
    review check_1822cd00a144_1 e = .allSupported ↔ aligned check_1822cd00a144_1 e :=
  allSupported_iff check_1822cd00a144_1 e
example : tests check_1822cd00a144_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第一条（节选）　为繁荣技术市场，加强技术市场管理，维护技术市场秩序，保障技术贸易当事人的合法权益，促进技术成果向现实生产力转化，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_082ac1a05497_1 : Rule :=
  ⟨"繁荣技术市场", "加强技术市场管理", ["维护技术市场秩序", "保障技术贸易当事人的合法权益", "促进技术成果向现实生产力转化"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_082ac1a05497_1 (e : Evidence) :
    review check_082ac1a05497_1 e = .allSupported ↔ aligned check_082ac1a05497_1 e :=
  allSupported_iff check_082ac1a05497_1 e
example : tests check_082ac1a05497_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第一条（节选）　为了促进散装水泥的发展和应用，提高建设工程质量，节约能源资源，保护生态环境，根据《中华人民共和国循环经济促进法》、《中华人民共和国建筑法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d5c6e2b6953_1 : Rule :=
  ⟨"促进散装水泥的发展和应用", "提高建设工程质量", ["节约能源资源", "保护生态环境"], (some "根据《中华人民共和国循环经济促进法》、《中华人民共和国建筑法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_8d5c6e2b6953_1 (e : Evidence) :
    review check_8d5c6e2b6953_1 e = .allSupported ↔ aligned check_8d5c6e2b6953_1 e :=
  allSupported_iff check_8d5c6e2b6953_1 e
example : tests check_8d5c6e2b6953_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第一条（节选）　为了规范旅游市场秩序，保障旅游者、旅游经营者及从业人员的合法权益，保护和合理开发旅游资源，促进旅游业发展，根据《中华人民共和国旅游法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b4b74dd4243_1 : Rule :=
  ⟨"规范旅游市场秩序", "保障旅游者、旅游经营者及从业人员的合法权益", ["保护和合理开发旅游资源", "促进旅游业发展"], (some "根据《中华人民共和国旅游法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_2b4b74dd4243_1 (e : Evidence) :
    review check_2b4b74dd4243_1 e = .allSupported ↔ aligned check_2b4b74dd4243_1 e :=
  allSupported_iff check_2b4b74dd4243_1 e
example : tests check_2b4b74dd4243_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第一条（节选）　为了保护无线电电磁环境，有效利用无线电频谱资源，保障电磁频谱空间安全，根据《中华人民共和国无线电管理条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7de1530649c5_1 : Rule :=
  ⟨"保护无线电电磁环境", "有效利用无线电频谱资源", ["保障电磁频谱空间安全"], (some "根据《中华人民共和国无线电管理条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_7de1530649c5_1 (e : Evidence) :
    review check_7de1530649c5_1 e = .allSupported ↔ aligned check_7de1530649c5_1 e :=
  allSupported_iff check_7de1530649c5_1 e
example : tests check_7de1530649c5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第一条（节选）　为了加强无线电管理，维护无线电波秩序，合理规划、有效利用和保护无线电频谱资源，促进无线电事业的发展，根据《中华人民共和国无线电管理条例》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aeea00442006_1 : Rule :=
  ⟨"加强无线电管理", "维护无线电波秩序", ["合理规划、有效利用和保护无线电频谱资源", "促进无线电事业的发展"], (some "根据《中华人民共和国无线电管理条例》"), (some "结合本省实际")⟩
theorem rule_aeea00442006_1 (e : Evidence) :
    review check_aeea00442006_1 e = .allSupported ↔ aligned check_aeea00442006_1 e :=
  allSupported_iff check_aeea00442006_1 e
example : tests check_aeea00442006_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第一条（节选）　为了高质量推进昭通大山包黑颈鹤国家级自然保护区的建设，加强保护和管理，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》、《中华人民共和国野生动物保护法》、《中华人民共和国自然保护区条例》等法律、行政法规，结合当地实际，制定本条例。
并列立法目的与制定依据
-/
def check_073a43434952_1 : Rule :=
  ⟨"高质量推进昭通大山包黑颈鹤国家级自然保护区的建设", "加强保护和管理", ["加快推进人与自然和谐共生的现代化"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国野生动物保护法》、《中华人民共和国自然保护区条例》等法律、行政法规"), (some "结合当地实际")⟩
theorem rule_073a43434952_1 (e : Evidence) :
    review check_073a43434952_1 e = .allSupported ↔ aligned check_073a43434952_1 e :=
  allSupported_iff check_073a43434952_1 e
example : tests check_073a43434952_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第一条（节选）　为了加强渔洞水库的保护和管理，防治水体污染、水土流失和水库淤积，保障人民生活、生产用水安全，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、行政法规，结合当地实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd7f344690f6_1 : Rule :=
  ⟨"加强渔洞水库的保护和管理", "防治水体污染、水土流失和水库淤积", ["保障人民生活、生产用水安全"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、行政法规"), (some "结合当地实际")⟩
theorem rule_bd7f344690f6_1 (e : Evidence) :
    review check_bd7f344690f6_1 e = .allSupported ↔ aligned check_bd7f344690f6_1 e :=
  allSupported_iff check_bd7f344690f6_1 e
example : tests check_bd7f344690f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第一条（节选）　为了规范城市管理，完善城市功能，提高城市公共服务水平，建设生态宜居城市，根据相关法律、行政法规，结合普洱市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9374027db797_1 : Rule :=
  ⟨"规范城市管理", "完善城市功能", ["提高城市公共服务水平", "建设生态宜居城市"], (some "根据相关法律、行政法规"), (some "结合普洱市实际")⟩
theorem rule_9374027db797_1 (e : Evidence) :
    review check_9374027db797_1 e = .allSupported ↔ aligned check_9374027db797_1 e :=
  allSupported_iff check_9374027db797_1 e
example : tests check_9374027db797_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第一条（节选）　为了规范村民委员会选举工作，保障村民依法行使选举权利，根据《中华人民共和国村民委员会组织法》等有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_b17795a7fa49_1 : Rule :=
  ⟨"规范村民委员会选举工作", "保障村民依法行使选举权利", [], (some "根据《中华人民共和国村民委员会组织法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_b17795a7fa49_1 (e : Evidence) :
    review check_b17795a7fa49_1 e = .allSupported ↔ aligned check_b17795a7fa49_1 e :=
  allSupported_iff check_b17795a7fa49_1 e
example : tests check_b17795a7fa49_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第一条（节选）　为了加强林地的保护和管理，科学合理开发利用林地资源，提高森林覆盖率，改善生态环境，促进林业可持续发展，根据《中华人民共和国森林法》、《中华人民共和国土地管理法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_728fa0ad8392_1 : Rule :=
  ⟨"加强林地的保护和管理", "科学合理开发利用林地资源", ["提高森林覆盖率", "改善生态环境", "促进林业可持续发展"], (some "根据《中华人民共和国森林法》、《中华人民共和国土地管理法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_728fa0ad8392_1 (e : Evidence) :
    review check_728fa0ad8392_1 e = .allSupported ↔ aligned check_728fa0ad8392_1 e :=
  allSupported_iff check_728fa0ad8392_1 e
example : tests check_728fa0ad8392_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第一条（节选）　为了保护、培育和合理利用森林资源，促进林业发展，改善生态环境，根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_92400f06f3dc_1 : Rule :=
  ⟨"保护、培育和合理利用森林资源", "促进林业发展", ["改善生态环境"], (some "根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》等法律、法规"), (some "结合本省实际")⟩
theorem rule_92400f06f3dc_1 (e : Evidence) :
    review check_92400f06f3dc_1 e = .allSupported ↔ aligned check_92400f06f3dc_1 e :=
  allSupported_iff check_92400f06f3dc_1 e
example : tests check_92400f06f3dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第一条（节选）　为了促进和规范民办教育的发展，维护民办学校及其举办者、校长、教职工和受教育者的合法权益，根据《中华人民共和国民办教育促进法》及其实施条例等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3235798723b2_1 : Rule :=
  ⟨"促进和规范民办教育的发展", "维护民办学校及其举办者、校长、教职工和受教育者的合法权益", [], (some "根据《中华人民共和国民办教育促进法》及其实施条例等法律、法规"), (some "结合本省实际")⟩
theorem rule_3235798723b2_1 (e : Evidence) :
    review check_3235798723b2_1 e = .allSupported ↔ aligned check_3235798723b2_1 e :=
  allSupported_iff check_3235798723b2_1 e
example : tests check_3235798723b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第一条（节选）　为了加强民族乡工作，促进民族乡经济社会发展，根据《中华人民共和国宪法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_31b103bfedbe_1 : Rule :=
  ⟨"加强民族乡工作", "促进民族乡经济社会发展", [], (some "根据《中华人民共和国宪法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_31b103bfedbe_1 (e : Evidence) :
    review check_31b103bfedbe_1 e = .allSupported ↔ aligned check_31b103bfedbe_1 e :=
  allSupported_iff check_31b103bfedbe_1 e
example : tests check_31b103bfedbe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第一条（节选）　为了加强民用运输机场的保护，保障民用运输机场安全和有序运营，根据《中华人民共和国民用航空法》、《民用机场管理条例》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bbc689f75d0d_1 : Rule :=
  ⟨"加强民用运输机场的保护", "保障民用运输机场安全和有序运营", [], (some "根据《中华人民共和国民用航空法》、《民用机场管理条例》等法律、法规"), (some "结合本省实际")⟩
theorem rule_bbc689f75d0d_1 (e : Evidence) :
    review check_bbc689f75d0d_1 e = .allSupported ↔ aligned check_bbc689f75d0d_1 e :=
  allSupported_iff check_bbc689f75d0d_1 e
example : tests check_bbc689f75d0d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文节选
第一条（节选）　为了规范气候资源的保护和开发利用，应对气候变化，加强生态文明建设，促进经济社会与生态环境协调发展，根据《中华人民共和国气象法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ee527aa9bcb_1 : Rule :=
  ⟨"规范气候资源的保护和开发利用", "应对气候变化", ["加强生态文明建设", "促进经济社会与生态环境协调发展"], (some "根据《中华人民共和国气象法》等法律法规"), (some "结合本省实际")⟩
theorem rule_4ee527aa9bcb_1 (e : Evidence) :
    review check_4ee527aa9bcb_1 e = .allSupported ↔ aligned check_4ee527aa9bcb_1 e :=
  allSupported_iff check_4ee527aa9bcb_1 e
example : tests check_4ee527aa9bcb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第一条（节选）　为了加强水利工程的管理，保障水利工程的安全与正常运行，促进生态文明建设，发挥水利工程的综合效益，根据《中华人民共和国水法》《农田水利条例》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b95c1a0a03f_1 : Rule :=
  ⟨"加强水利工程的管理", "保障水利工程的安全与正常运行", ["促进生态文明建设", "发挥水利工程的综合效益"], (some "根据《中华人民共和国水法》《农田水利条例》等法律、法规"), (some "结合本省实际")⟩
theorem rule_9b95c1a0a03f_1 (e : Evidence) :
    review check_9b95c1a0a03f_1 e = .allSupported ↔ aligned check_9b95c1a0a03f_1 e :=
  allSupported_iff check_9b95c1a0a03f_1 e
example : tests check_9b95c1a0a03f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_88ed7bdd31cf_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["保障法律正确实施", "维护社会公平正义"], (some "根据《中华人民共和国法律援助法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_88ed7bdd31cf_1 (e : Evidence) :
    review check_88ed7bdd31cf_1 e = .allSupported ↔ aligned check_88ed7bdd31cf_1 e :=
  allSupported_iff check_88ed7bdd31cf_1 e
example : tests check_88ed7bdd31cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第一条（节选）　为了加强流动人口服务管理，保障流动人口合法权益，促进经济社会协调发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b5ad3b45515_1 : Rule :=
  ⟨"加强流动人口服务管理", "保障流动人口合法权益", ["促进经济社会协调发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_9b5ad3b45515_1 (e : Evidence) :
    review check_9b5ad3b45515_1 e = .allSupported ↔ aligned check_9b5ad3b45515_1 e :=
  allSupported_iff check_9b5ad3b45515_1 e
example : tests check_9b5ad3b45515_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0495550ab552_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_0495550ab552_1 (e : Evidence) :
    review check_0495550ab552_1 e = .allSupported ↔ aligned check_0495550ab552_1 e :=
  allSupported_iff check_0495550ab552_1 e
example : tests check_0495550ab552_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第一条（节选）　为了推行清洁生产，提高资源利用效率，减少和避免污染物的产生，保护和改善环境，保障人体健康，促进经济与社会可持续发展，根据《中华人民共和国清洁生产促进法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a63e96a1814e_1 : Rule :=
  ⟨"推行清洁生产", "提高资源利用效率", ["减少和避免污染物的产生", "保护和改善环境", "保障人体健康", "促进经济与社会可持续发展"], (some "根据《中华人民共和国清洁生产促进法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_a63e96a1814e_1 (e : Evidence) :
    review check_a63e96a1814e_1 e = .allSupported ↔ aligned check_a63e96a1814e_1 e :=
  allSupported_iff check_a63e96a1814e_1 e
example : tests check_a63e96a1814e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第一条（节选）　为了加强渔业资源的保护、增殖、开发和合理利用，发展人工养殖，保障渔业生产者的合法权益、水产品质量和渔业生态安全，促进渔业可持续发展，根据《中华人民共和国渔业法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d2efe5c1d31_1 : Rule :=
  ⟨"加强渔业资源的保护、增殖、开发和合理利用", "发展人工养殖", ["保障渔业生产者的合法权益、水产品质量和渔业生态安全", "促进渔业可持续发展"], (some "根据《中华人民共和国渔业法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_2d2efe5c1d31_1 (e : Evidence) :
    review check_2d2efe5c1d31_1 e = .allSupported ↔ aligned check_2d2efe5c1d31_1 e :=
  allSupported_iff check_2d2efe5c1d31_1 e
example : tests check_2d2efe5c1d31_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，防止和减少燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气用户和燃气经营企业的合法权益，促进燃气事业健康发展，根据国务院《城镇燃气管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_945afbc0a546_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["防止和减少燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气用户和燃气经营企业的合法权益", "促进燃气事业健康发展"], (some "根据国务院《城镇燃气管理条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_945afbc0a546_1 (e : Evidence) :
    review check_945afbc0a546_1 e = .allSupported ↔ aligned check_945afbc0a546_1 e :=
  allSupported_iff check_945afbc0a546_1 e
example : tests check_945afbc0a546_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第一条（节选）　为了加强牛栏江流域水资源的保护，防治水污染，提高水资源开发利用综合效益，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2acda9c27ecf_1 : Rule :=
  ⟨"加强牛栏江流域水资源的保护", "防治水污染", ["提高水资源开发利用综合效益"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_2acda9c27ecf_1 (e : Evidence) :
    review check_2acda9c27ecf_1 e = .allSupported ↔ aligned check_2acda9c27ecf_1 e :=
  allSupported_iff check_2acda9c27ecf_1 e
example : tests check_2acda9c27ecf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第一条（节选）　为了建设现代宜居生态城市，完善城市服务功能，加强城市管理，促进经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、国务院《城市市容和环境卫生管理条例》等法律、法规，结合玉溪市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b9e686adc1df_1 : Rule :=
  ⟨"建设现代宜居生态城市", "完善城市服务功能", ["加强城市管理", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》、国务院《城市市容和环境卫生管理条例》等法律、法规"), (some "结合玉溪市实际")⟩
theorem rule_b9e686adc1df_1 (e : Evidence) :
    review check_b9e686adc1df_1 e = .allSupported ↔ aligned check_b9e686adc1df_1 e :=
  allSupported_iff check_b9e686adc1df_1 e
example : tests check_b9e686adc1df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第一条（节选）　为了保护电力设施，保障电力建设、生产和交易的顺利进行，维护公共安全，根据《中华人民共和国电力法》和国务院《电力设施保护条例》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5cedd6ce132_1 : Rule :=
  ⟨"保护电力设施", "保障电力建设、生产和交易的顺利进行", ["维护公共安全"], (some "根据《中华人民共和国电力法》和国务院《电力设施保护条例》等法律、法规"), (some "结合本省实际")⟩
theorem rule_b5cedd6ce132_1 (e : Evidence) :
    review check_b5cedd6ce132_1 e = .allSupported ↔ aligned check_b5cedd6ce132_1 e :=
  allSupported_iff check_b5cedd6ce132_1 e
example : tests check_b5cedd6ce132_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第一条（节选）　为了规范和促进矛盾纠纷多元化解工作，有效预防和化解矛盾纠纷，提高社会治理能力，促进社会和谐和公平正义，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_107e7062defb_1 : Rule :=
  ⟨"规范和促进矛盾纠纷多元化解工作", "有效预防和化解矛盾纠纷", ["提高社会治理能力", "促进社会和谐和公平正义"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_107e7062defb_1 (e : Evidence) :
    review check_107e7062defb_1 e = .allSupported ↔ aligned check_107e7062defb_1 e :=
  allSupported_iff check_107e7062defb_1 e
example : tests check_107e7062defb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第一条（节选）　为了加强和规范社会保险费征缴工作，保障社会保险金按时、足额发放，维护缴费单位和缴费个人的合法权益，根据国务院《社会保险费征缴暂行条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_86cf78450574_1 : Rule :=
  ⟨"加强和规范社会保险费征缴工作", "保障社会保险金按时、足额发放", ["维护缴费单位和缴费个人的合法权益"], (some "根据国务院《社会保险费征缴暂行条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_86cf78450574_1 (e : Evidence) :
    review check_86cf78450574_1 e = .allSupported ↔ aligned check_86cf78450574_1 e :=
  allSupported_iff check_86cf78450574_1 e
example : tests check_86cf78450574_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第一条（节选）　为了规范社会信用管理，推进社会信用体系建设，保护信用主体合法权益，弘扬社会主义核心价值观，优化营商环境，提升全社会诚信意识和信用水平，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_646339c1cae0_1 : Rule :=
  ⟨"规范社会信用管理", "推进社会信用体系建设", ["保护信用主体合法权益", "弘扬社会主义核心价值观", "优化营商环境", "提升全社会诚信意识和信用水平"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_646339c1cae0_1 (e : Evidence) :
    review check_646339c1cae0_1 e = .allSupported ↔ aligned check_646339c1cae0_1 e :=
  allSupported_iff check_646339c1cae0_1 e
example : tests check_646339c1cae0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第一条（节选）　为了加强社会科学普及工作，提高公民的社会科学素质，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_60ebaf5d7016_1 : Rule :=
  ⟨"加强社会科学普及工作", "提高公民的社会科学素质", [], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_60ebaf5d7016_1 (e : Evidence) :
    review check_60ebaf5d7016_1 e = .allSupported ↔ aligned check_60ebaf5d7016_1 e :=
  allSupported_iff check_60ebaf5d7016_1 e
example : tests check_60ebaf5d7016_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第一条（节选）　为加强科学技术普及工作，提高公民的科学文化素质，促进科教兴滇，根据《中华人民共和国科学技术普及法》和有关法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_38bcbcf0f3e8_1 : Rule :=
  ⟨"加强科学技术普及工作", "提高公民的科学文化素质", ["促进科教兴滇"], (some "根据《中华人民共和国科学技术普及法》和有关法律"), (some "结合本省实际")⟩
theorem rule_38bcbcf0f3e8_1 (e : Evidence) :
    review check_38bcbcf0f3e8_1 e = .allSupported ↔ aligned check_38bcbcf0f3e8_1 e :=
  allSupported_iff check_38bcbcf0f3e8_1 e
example : tests check_38bcbcf0f3e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第一条（节选）　为了促进科学技术进步，发挥科学技术第一生产力的作用，加快科学技术成果向现实生产力转化，推动全省经济社会发展，根据《中华人民共和国科学技术进步法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_44be6c3b5df0_1 : Rule :=
  ⟨"促进科学技术进步", "发挥科学技术第一生产力的作用", ["加快科学技术成果向现实生产力转化", "推动全省经济社会发展"], (some "根据《中华人民共和国科学技术进步法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_44be6c3b5df0_1 (e : Evidence) :
    review check_44be6c3b5df0_1 e = .allSupported ↔ aligned check_44be6c3b5df0_1 e :=
  allSupported_iff check_44be6c3b5df0_1 e
example : tests check_44be6c3b5df0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第一条（节选）　为了保护人的生命和健康，维护人的尊严，发扬人道主义精神，保障和规范红十字会依法履行职责，促进红十字事业发展，培育和践行社会主义核心价值观，根据《中华人民共和国红十字会法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_73c3d006b287_1 : Rule :=
  ⟨"保护人的生命和健康", "维护人的尊严", ["发扬人道主义精神", "保障和规范红十字会依法履行职责", "促进红十字事业发展", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国红十字会法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_73c3d006b287_1 (e : Evidence) :
    review check_73c3d006b287_1 e = .allSupported ↔ aligned check_73c3d006b287_1 e :=
  allSupported_iff check_73c3d006b287_1 e
example : tests check_73c3d006b287_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第一条（节选）　为了加强对纳西族东巴文化的保护，继承和弘扬优秀文化遗产，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_74fbb3b67dc7_1 : Rule :=
  ⟨"加强对纳西族东巴文化的保护", "继承和弘扬优秀文化遗产", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_74fbb3b67dc7_1 (e : Evidence) :
    review check_74fbb3b67dc7_1 e = .allSupported ↔ aligned check_74fbb3b67dc7_1 e :=
  allSupported_iff check_74fbb3b67dc7_1 e
example : tests check_74fbb3b67dc7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第一条（节选）　为了培育森林资源，加快本省国土绿化，改善生态环境，实现农业可持续发展，根据《中华人民共和国森林法》和《城市绿化条例》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b28f62dd237_1 : Rule :=
  ⟨"培育森林资源", "加快本省国土绿化", ["改善生态环境", "实现农业可持续发展"], (some "根据《中华人民共和国森林法》和《城市绿化条例》等法律法规"), (some "结合本省实际")⟩
theorem rule_7b28f62dd237_1 (e : Evidence) :
    review check_7b28f62dd237_1 e = .allSupported ↔ aligned check_7b28f62dd237_1 e :=
  allSupported_iff check_7b28f62dd237_1 e
example : tests check_7b28f62dd237_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，积极应对人口老龄化，弘扬中华民族敬老、养老、助老的美德，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f478852bd49_1 : Rule :=
  ⟨"保障老年人合法权益", "发展老龄事业", ["积极应对人口老龄化", "弘扬中华民族敬老、养老、助老的美德"], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7f478852bd49_1 (e : Evidence) :
    review check_7f478852bd49_1 e = .allSupported ↔ aligned check_7f478852bd49_1 e :=
  allSupported_iff check_7f478852bd49_1 e
example : tests check_7f478852bd49_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第一条（节选）　为实施科教兴滇战略，发展职业教育，提高劳动者素质，促进社会主义现代化建设，根据《中华人民共和国职业教育法》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_89cfef37425b_1 : Rule :=
  ⟨"实施科教兴滇战略", "发展职业教育", ["提高劳动者素质", "促进社会主义现代化建设"], (some "根据《中华人民共和国职业教育法》"), (some "结合本省实际")⟩
theorem rule_89cfef37425b_1 (e : Evidence) :
    review check_89cfef37425b_1 e = .allSupported ↔ aligned check_89cfef37425b_1 e :=
  allSupported_iff check_89cfef37425b_1 e
example : tests check_89cfef37425b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第一条（节选）　为了保障职工的劳动权益，促进经济发展和社会进步，构建和谐社会，根据《中华人民共和国劳动法》、《中华人民共和国工会法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_64f566872831_1 : Rule :=
  ⟨"保障职工的劳动权益", "促进经济发展和社会进步", ["构建和谐社会"], (some "根据《中华人民共和国劳动法》、《中华人民共和国工会法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_64f566872831_1 (e : Evidence) :
    review check_64f566872831_1 e = .allSupported ↔ aligned check_64f566872831_1 e :=
  allSupported_iff check_64f566872831_1 e
example : tests check_64f566872831_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第一条（节选）　为保护自然环境和自然资源，加强自然保护区的建设和管理，根据《中华人民共和国环境保护法》、《中华人民共和国自然保护区条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c9a3280ebba_1 : Rule :=
  ⟨"保护自然环境和自然资源", "加强自然保护区的建设和管理", [], (some "根据《中华人民共和国环境保护法》、《中华人民共和国自然保护区条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_8c9a3280ebba_1 (e : Evidence) :
    review check_8c9a3280ebba_1 e = .allSupported ↔ aligned check_8c9a3280ebba_1 e :=
  allSupported_iff check_8c9a3280ebba_1 e
example : tests check_8c9a3280ebba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第一条（节选）　为了推进全社会节约能源，合理利用资源、保护环境，提高能源利用效率和经济效益，促进经济和社会的可持续发展，根据《中华人民共和国节约能源法》及有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cd5dce7ffe4d_1 : Rule :=
  ⟨"推进全社会节约能源", "合理利用资源、保护环境", ["提高能源利用效率和经济效益", "促进经济和社会的可持续发展"], (some "根据《中华人民共和国节约能源法》及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_cd5dce7ffe4d_1 (e : Evidence) :
    review check_cd5dce7ffe4d_1 e = .allSupported ↔ aligned check_cd5dce7ffe4d_1 e :=
  allSupported_iff check_cd5dce7ffe4d_1 e
example : tests check_cd5dce7ffe4d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第一条（节选）　为促进花卉产业健康、有序和可持续发展，建立现代花卉产业，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a9c82b6ba4c4_1 : Rule :=
  ⟨"促进花卉产业健康、有序和可持续发展", "建立现代花卉产业", [], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_a9c82b6ba4c4_1 (e : Evidence) :
    review check_a9c82b6ba4c4_1 e = .allSupported ↔ aligned check_a9c82b6ba4c4_1 e :=
  allSupported_iff check_a9c82b6ba4c4_1 e
example : tests check_a9c82b6ba4c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第一条（节选）　为了保障道路交通有序、安全和畅通，预防和减少交通事故，保护人身安全，保护公民、法人和其他组织的财产安全及其他合法权益，根据《中华人民共和国道路交通安全法》及其实施条例等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3448b42a8954_1 : Rule :=
  ⟨"保障道路交通有序、安全和畅通", "预防和减少交通事故", ["保护人身安全", "保护公民、法人和其他组织的财产安全及其他合法权益"], (some "根据《中华人民共和国道路交通安全法》及其实施条例等法律、法规"), (some "结合本省实际")⟩
theorem rule_3448b42a8954_1 (e : Evidence) :
    review check_3448b42a8954_1 e = .allSupported ↔ aligned check_3448b42a8954_1 e :=
  allSupported_iff check_3448b42a8954_1 e
example : tests check_3448b42a8954_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输当事人的合法权益，促进道路运输业的健康发展，根据《中华人民共和国道路运输条例》和其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6110da471c08_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护道路运输当事人的合法权益", "促进道路运输业的健康发展"], (some "根据《中华人民共和国道路运输条例》和其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_6110da471c08_1 (e : Evidence) :
    review check_6110da471c08_1 e = .allSupported ↔ aligned check_6110da471c08_1 e :=
  allSupported_iff check_6110da471c08_1 e
example : tests check_6110da471c08_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全，保护用户合法权益，促进邮政业的健康发展，根据《中华人民共和国邮政法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5332dcce0624_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护邮政通信与信息安全", "保护用户合法权益", "促进邮政业的健康发展"], (some "根据《中华人民共和国邮政法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_5332dcce0624_1 (e : Evidence) :
    review check_5332dcce0624_1 e = .allSupported ↔ aligned check_5332dcce0624_1 e :=
  allSupported_iff check_5332dcce0624_1 e
example : tests check_5332dcce0624_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第一条（节选）　为了加强铁路安全管理，保障铁路运输安全和畅通，防止和减少铁路安全事故，保护人身和财产安全，根据《中华人民共和国铁路法》、《中华人民共和国安全生产法》、国务院《铁路安全管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_89d26a5e34bd_1 : Rule :=
  ⟨"加强铁路安全管理", "保障铁路运输安全和畅通", ["防止和减少铁路安全事故", "保护人身和财产安全"], (some "根据《中华人民共和国铁路法》、《中华人民共和国安全生产法》、国务院《铁路安全管理条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_89d26a5e34bd_1 (e : Evidence) :
    review check_89d26a5e34bd_1 e = .allSupported ↔ aligned check_89d26a5e34bd_1 e :=
  allSupported_iff check_89d26a5e34bd_1 e
example : tests check_89d26a5e34bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第一条（节选）　为了加强对非物质文化遗产的保护，继承和弘扬各民族优秀传统文化，促进社会主义精神文明建设，根据《中华人民共和国非物质文化遗产法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f5ea3bef7e3b_1 : Rule :=
  ⟨"加强对非物质文化遗产的保护", "继承和弘扬各民族优秀传统文化", ["促进社会主义精神文明建设"], (some "根据《中华人民共和国非物质文化遗产法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f5ea3bef7e3b_1 (e : Evidence) :
    review check_f5ea3bef7e3b_1 e = .allSupported ↔ aligned check_f5ea3bef7e3b_1 e :=
  allSupported_iff check_f5ea3bef7e3b_1 e
example : tests check_f5ea3bef7e3b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第一条（节选）　为了加强非税收入管理，规范国民收入分配秩序，增强政府宏观调控和公共服务能力，保护缴款人的合法权益，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_177328e32259_1 : Rule :=
  ⟨"加强非税收入管理", "规范国民收入分配秩序", ["增强政府宏观调控和公共服务能力", "保护缴款人的合法权益"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_177328e32259_1 (e : Evidence) :
    review check_177328e32259_1 e = .allSupported ↔ aligned check_177328e32259_1 e :=
  allSupported_iff check_177328e32259_1 e
example : tests check_177328e32259_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第一条（节选）　为了加强预算的审查和监督，规范政府收支行为,强化预算约束，提高预算绩效，促进经济社会高质量发展，根据《中华人民共和国预算法》（以下简称预算法）、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e7cdf2e70fbc_1 : Rule :=
  ⟨"加强预算的审查和监督", "规范政府收支行为,强化预算约束", ["提高预算绩效", "促进经济社会高质量发展"], (some "根据《中华人民共和国预算法》（以下简称预算法）、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e7cdf2e70fbc_1 (e : Evidence) :
    review check_e7cdf2e70fbc_1 e = .allSupported ↔ aligned check_e7cdf2e70fbc_1 e :=
  allSupported_iff check_e7cdf2e70fbc_1 e
example : tests check_e7cdf2e70fbc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第一条（节选）　为了加强对风景名胜区的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4527826d65d0_1 : Rule :=
  ⟨"加强对风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_4527826d65d0_1 (e : Evidence) :
    review check_4527826d65d0_1 e = .allSupported ↔ aligned check_4527826d65d0_1 e :=
  allSupported_iff check_4527826d65d0_1 e
example : tests check_4527826d65d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文节选
第一条（节选）　为了加强和规范龙陵黄龙玉资源的管理，合理开发利用资源和保护生态环境，促进经济社会可持续发展，根据《中华人民共和国矿产资源法》和有关法律、行政法规，制定本条例。
并列立法目的与制定依据
-/
def check_abaa2ad4b8a0_1 : Rule :=
  ⟨"加强和规范龙陵黄龙玉资源的管理", "合理开发利用资源和保护生态环境", ["促进经济社会可持续发展"], (some "根据《中华人民共和国矿产资源法》和有关法律、行政法规"), none⟩
theorem rule_abaa2ad4b8a0_1 (e : Evidence) :
    review check_abaa2ad4b8a0_1 e = .allSupported ↔ aligned check_abaa2ad4b8a0_1 e :=
  allSupported_iff check_abaa2ad4b8a0_1 e
example : tests check_abaa2ad4b8a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

end LocalLaw.Supplement
