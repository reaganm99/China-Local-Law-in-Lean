import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第一条（节选）　为了满足居家老年人的养老服务需求，提高老年人生活质量，根据《中华人民共和国老年人权益保障法》《福建省老年人权益保障条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d74f3835b931_1 : Rule :=
  ⟨"满足居家老年人的养老服务需求", "提高老年人生活质量", [], (some "根据《中华人民共和国老年人权益保障法》《福建省老年人权益保障条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_d74f3835b931_1 (e : Evidence) :
    review check_d74f3835b931_1 e = .allSupported ↔ aligned check_d74f3835b931_1 e :=
  allSupported_iff check_d74f3835b931_1 e
example : tests check_d74f3835b931_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第一条（节选）　为促进专业技术人员继续教育工作，提高专业技术人员的素质，适应社会主义现代化建设的需要，根据《中华人民共和国教育法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_60835743f05b_1 : Rule :=
  ⟨"促进专业技术人员继续教育工作", "提高专业技术人员的素质", ["适应社会主义现代化建设的需要"], (some "根据《中华人民共和国教育法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_60835743f05b_1 (e : Evidence) :
    review check_60835743f05b_1 e = .allSupported ↔ aligned check_60835743f05b_1 e :=
  allSupported_iff check_60835743f05b_1 e
example : tests check_60835743f05b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第一条（节选）　为鼓励发明创造，促进专利运用，加强专利保护，提高创新能力和水平，根据《中华人民共和国专利法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb3d125c8f0f_1 : Rule :=
  ⟨"鼓励发明创造", "促进专利运用", ["加强专利保护", "提高创新能力和水平"], (some "根据《中华人民共和国专利法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_cb3d125c8f0f_1 (e : Evidence) :
    review check_cb3d125c8f0f_1 e = .allSupported ↔ aligned check_cb3d125c8f0f_1 e :=
  allSupported_iff check_cb3d125c8f0f_1 e
example : tests check_cb3d125c8f0f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第一条（节选）　为了保障适龄儿童、少年平等接受义务教育的权利，提高义务教育水平，根据《中华人民共和国义务教育法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d460a97e7f6_1 : Rule :=
  ⟨"保障适龄儿童、少年平等接受义务教育的权利", "提高义务教育水平", [], (some "根据《中华人民共和国义务教育法》等法律法规"), (some "结合本省实际")⟩
theorem rule_6d460a97e7f6_1 (e : Evidence) :
    review check_6d460a97e7f6_1 e = .allSupported ↔ aligned check_6d460a97e7f6_1 e :=
  allSupported_iff check_6d460a97e7f6_1 e
example : tests check_6d460a97e7f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省乡镇人民代表大会主席团工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff1c364056
原文节选
第一条（节选）　为了充分发挥乡镇人民代表大会作用，保障乡镇人民代表大会主席团依法履行职责，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_69dc0f3d9009_1 : Rule :=
  ⟨"充分发挥乡镇人民代表大会作用", "保障乡镇人民代表大会主席团依法履行职责", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_69dc0f3d9009_1 (e : Evidence) :
    review check_69dc0f3d9009_1 e = .allSupported ↔ aligned check_69dc0f3d9009_1 e :=
  allSupported_iff check_69dc0f3d9009_1 e
example : tests check_69dc0f3d9009_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第一条（节选）　为了培育和发展人力资源市场，规范人力资源市场活动，推动人力资源合理流动和优化配置，促进高质量充分就业，服务保障经济社会高质量发展，根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_863a85107256_1 : Rule :=
  ⟨"培育和发展人力资源市场", "规范人力资源市场活动", ["推动人力资源合理流动和优化配置", "促进高质量充分就业", "服务保障经济社会高质量发展"], (some "根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_863a85107256_1 (e : Evidence) :
    review check_863a85107256_1 e = .allSupported ↔ aligned check_863a85107256_1 e :=
  allSupported_iff check_863a85107256_1 e
example : tests check_863a85107256_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第一条（节选）　为了保障省人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，提高代表建议、批评和意见办理工作质量，更好发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_99fcf72dac5d_1 : Rule :=
  ⟨"保障省人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "提高代表建议、批评和意见办理工作质量", ["更好发挥代表作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律"), (some "结合本省实际")⟩
theorem rule_99fcf72dac5d_1 (e : Evidence) :
    review check_99fcf72dac5d_1 e = .allSupported ↔ aligned check_99fcf72dac5d_1 e :=
  allSupported_iff check_99fcf72dac5d_1 e
example : tests check_99fcf72dac5d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量和效率，发挥立法的引领和推动作用，全面推进依法治省，维护国家法制统一，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a8dc95d80edd_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量和效率", ["发挥立法的引领和推动作用", "全面推进依法治省", "维护国家法制统一"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的规定"), (some "结合本省实际")⟩
theorem rule_a8dc95d80edd_1 (e : Evidence) :
    review check_a8dc95d80edd_1 e = .allSupported ↔ aligned check_a8dc95d80edd_1 e :=
  allSupported_iff check_a8dc95d80edd_1 e
example : tests check_a8dc95d80edd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第一条（节选）　为加强对法律、法规执行情况的检查监督，提高执法监督实效，保证宪法、法律和法规在本行政区域的贯彻实施，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》以及有关法律，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_7567bd1001b7_1 : Rule :=
  ⟨"加强对法律、法规执行情况的检查监督", "提高执法监督实效", ["保证宪法、法律和法规在本行政区域的贯彻实施"], (some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》以及有关法律"), (some "结合本省实际")⟩
theorem rule_7567bd1001b7_1 (e : Evidence) :
    review check_7567bd1001b7_1 e = .allSupported ↔ aligned check_7567bd1001b7_1 e :=
  allSupported_iff check_7567bd1001b7_1 e
example : tests check_7567bd1001b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc58ba49075e
原文节选
第一条（节选）　为了保证和规范福建省人民代表大会常务委员会（以下简称常委会）组成人员依法履行职责，健全常委会工作制度，依据宪法和法律的有关规定，制定本守则。
并列立法目的与制定依据
-/
def check_fca926bf7974_1 : Rule :=
  ⟨"保证和规范福建省人民代表大会常务委员会（以下简称常委会）组成人员依法履行职责", "健全常委会工作制度", [], (some "依据宪法和法律的有关规定"), none⟩
theorem rule_fca926bf7974_1 (e : Evidence) :
    review check_fca926bf7974_1 e = .allSupported ↔ aligned check_fca926bf7974_1 e :=
  allSupported_iff check_fca926bf7974_1 e
example : tests check_fca926bf7974_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第一条（节选）　为了规范和保障省人民代表大会依法行使职权，提高议事质量和效率，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，结合本省实际，制定本规则。
并列立法目的与制定依据
-/
def check_5c39907991c8_1 : Rule :=
  ⟨"规范和保障省人民代表大会依法行使职权", "提高议事质量和效率", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律"), (some "结合本省实际")⟩
theorem rule_5c39907991c8_1 (e : Evidence) :
    review check_5c39907991c8_1 e = .allSupported ↔ aligned check_5c39907991c8_1 e :=
  allSupported_iff check_5c39907991c8_1 e
example : tests check_5c39907991c8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第一条（节选）　为了保护企业和企业经营管理者合法权益，优化营商环境，促进企业高质量发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_88be323fca16_1 : Rule :=
  ⟨"保护企业和企业经营管理者合法权益", "优化营商环境", ["促进企业高质量发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_88be323fca16_1 (e : Evidence) :
    review check_88be323fca16_1 e = .allSupported ↔ aligned check_88be323fca16_1 e :=
  allSupported_iff check_88be323fca16_1 e
example : tests check_88be323fca16_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第一条（节选）　为保障本省企业职工的合法权益，维护和发展稳定和谐的劳动关系，促进经济发展和社会进步，根据宪法、法律、法规和本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_f623fb229e98_1 : Rule :=
  ⟨"保障本省企业职工的合法权益", "维护和发展稳定和谐的劳动关系", ["促进经济发展和社会进步"], (some "根据宪法、法律、法规和本省实际情况"), none⟩
theorem rule_f623fb229e98_1 (e : Evidence) :
    review check_f623fb229e98_1 e = .allSupported ↔ aligned check_f623fb229e98_1 e :=
  allSupported_iff check_f623fb229e98_1 e
example : tests check_f623fb229e98_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第一条（节选）　为完善集体协商和集体合同制度，构建和发展和谐稳定的劳动关系，维护职工和企业的合法权益，促进企业发展，根据《中华人民共和国劳动法》、《中华人民共和国工会法》、《中华人民共和国劳动合同法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f4d54f4ee91_1 : Rule :=
  ⟨"完善集体协商和集体合同制度", "构建和发展和谐稳定的劳动关系", ["维护职工和企业的合法权益", "促进企业发展"], (some "根据《中华人民共和国劳动法》、《中华人民共和国工会法》、《中华人民共和国劳动合同法》等法律法规"), (some "结合本省实际")⟩
theorem rule_4f4d54f4ee91_1 (e : Evidence) :
    review check_4f4d54f4ee91_1 e = .allSupported ↔ aligned check_4f4d54f4ee91_1 e :=
  allSupported_iff check_4f4d54f4ee91_1 e
example : tests check_4f4d54f4ee91_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第一条（节选）　为了加强传统风貌建筑的保护利用，传承地域特色建筑文化，促进城乡经济、社会、文化一体发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_541ff0189d65_1 : Rule :=
  ⟨"加强传统风貌建筑的保护利用", "传承地域特色建筑文化", ["促进城乡经济、社会、文化一体发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_541ff0189d65_1 (e : Evidence) :
    review check_541ff0189d65_1 e = .allSupported ↔ aligned check_541ff0189d65_1 e :=
  allSupported_iff check_541ff0189d65_1 e
example : tests check_541ff0189d65_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第一条（节选）　为规范体育经营活动，发展体育产业，保障体育经营活动经营者和消费者的合法权益，促进体育事业发展，增强人民体质，根据《中华人民共和国体育法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3a2749317dd_1 : Rule :=
  ⟨"规范体育经营活动", "发展体育产业", ["保障体育经营活动经营者和消费者的合法权益", "促进体育事业发展", "增强人民体质"], (some "根据《中华人民共和国体育法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_a3a2749317dd_1 (e : Evidence) :
    review check_a3a2749317dd_1 e = .allSupported ↔ aligned check_a3a2749317dd_1 e :=
  allSupported_iff check_a3a2749317dd_1 e
example : tests check_a3a2749317dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省促进两岸标准共通条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43c82f556d05
原文节选
第一条（节选）　为了促进两岸标准共通，深化闽台融合发展，加快两岸融合发展示范区建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2447ad7fab9c_1 : Rule :=
  ⟨"促进两岸标准共通", "深化闽台融合发展", ["加快两岸融合发展示范区建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2447ad7fab9c_1 (e : Evidence) :
    review check_2447ad7fab9c_1 e = .allSupported ↔ aligned check_2447ad7fab9c_1 e :=
  allSupported_iff check_2447ad7fab9c_1 e
example : tests check_2447ad7fab9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第一条（节选）　为了优化中小企业发展环境，促进中小企业健康可持续发展，保障中小企业的合法权益，根据《中华人民共和国中小企业促进法》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_26a4d8af53d9_1 : Rule :=
  ⟨"优化中小企业发展环境", "促进中小企业健康可持续发展", ["保障中小企业的合法权益"], (some "根据《中华人民共和国中小企业促进法》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_26a4d8af53d9_1 (e : Evidence) :
    review check_26a4d8af53d9_1 e = .allSupported ↔ aligned check_26a4d8af53d9_1 e :=
  allSupported_iff check_26a4d8af53d9_1 e
example : tests check_26a4d8af53d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第一条（节选）　为了大力推进全国统一大市场建设，维护市场竞争秩序，促进市场公平竞争，保障各种所有制经营者（以下统称经营者）和消费者合法权益，维护社会公共利益，全面深化改革，优化营商环境，推动高质量发展，根据《中华人民共和国反不正当竞争法》（以下简称反不正当竞争法）、《中华人民共和国反垄断法》（以下简称反垄断法）、《公平竞争审查条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_189e56389d61_1 : Rule :=
  ⟨"大力推进全国统一大市场建设", "维护市场竞争秩序", ["促进市场公平竞争", "保障各种所有制经营者（以下统称经营者）和消费者合法权益", "维护社会公共利益", "全面深化改革", "优化营商环境", "推动高质量发展"], (some "根据《中华人民共和国反不正当竞争法》（以下简称反不正当竞争法）、《中华人民共和国反垄断法》（以下简称反垄断法）、《公平竞争审查条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_189e56389d61_1 (e : Evidence) :
    review check_189e56389d61_1 e = .allSupported ↔ aligned check_189e56389d61_1 e :=
  allSupported_iff check_189e56389d61_1 e
example : tests check_189e56389d61_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第一条（节选）　为了加快发展散装水泥、预拌混凝土和预拌砂浆，节约资源，促进清洁生产，保护和改善环境，提高经济、社会、环境效益，根据国家有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c40d9fef15ef_1 : Rule :=
  ⟨"加快发展散装水泥、预拌混凝土和预拌砂浆", "节约资源", ["促进清洁生产", "保护和改善环境", "提高经济、社会、环境效益"], (some "根据国家有关法律法规"), (some "结合本省实际")⟩
theorem rule_c40d9fef15ef_1 (e : Evidence) :
    review check_c40d9fef15ef_1 e = .allSupported ↔ aligned check_c40d9fef15ef_1 e :=
  allSupported_iff check_c40d9fef15ef_1 e
example : tests check_c40d9fef15ef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第一条（节选）　为了促进现代物流业发展，推动传统物流业转型，建立社会化、专业化的现代物流服务体系，推进海峡西岸经济区建设，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_63bd457f2811_1 : Rule :=
  ⟨"促进现代物流业发展", "推动传统物流业转型", ["建立社会化、专业化的现代物流服务体系", "推进海峡西岸经济区建设"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_63bd457f2811_1 (e : Evidence) :
    review check_63bd457f2811_1 e = .allSupported ↔ aligned check_63bd457f2811_1 e :=
  allSupported_iff check_63bd457f2811_1 e
example : tests check_63bd457f2811_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第一条（节选）　为了促进科技成果转化为现实生产力，规范科技成果转化，加快实施创新驱动发展战略，推动经济建设和社会发展，根据《中华人民共和国促进科技成果转化法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_36b1793e431f_1 : Rule :=
  ⟨"促进科技成果转化为现实生产力", "规范科技成果转化", ["加快实施创新驱动发展战略", "推动经济建设和社会发展"], (some "根据《中华人民共和国促进科技成果转化法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_36b1793e431f_1 (e : Evidence) :
    review check_36b1793e431f_1 e = .allSupported ↔ aligned check_36b1793e431f_1 e :=
  allSupported_iff check_36b1793e431f_1 e
example : tests check_36b1793e431f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第一条（节选）　为了促进闽台农业全面合作，推进海峡两岸合作与交流，加快海峡西岸经济区建设，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef0f175013c2_1 : Rule :=
  ⟨"促进闽台农业全面合作", "推进海峡两岸合作与交流", ["加快海峡西岸经济区建设"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_ef0f175013c2_1 (e : Evidence) :
    review check_ef0f175013c2_1 e = .allSupported ↔ aligned check_ef0f175013c2_1 e :=
  allSupported_iff check_ef0f175013c2_1 e
example : tests check_ef0f175013c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第一条（节选）　为了促进闽台职业教育合作，提高劳动者素质，增强职业教育服务经济和社会发展的能力，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_52a10519b3e4_1 : Rule :=
  ⟨"促进闽台职业教育合作", "提高劳动者素质", ["增强职业教育服务经济和社会发展的能力"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_52a10519b3e4_1 (e : Evidence) :
    review check_52a10519b3e4_1 e = .allSupported ↔ aligned check_52a10519b3e4_1 e :=
  allSupported_iff check_52a10519b3e4_1 e
example : tests check_52a10519b3e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文节选
第一条（节选）　为了发展新质生产力，推进新型工业化，加快制造强省建设，提高先进技术装备自主研制能力，促进首台（套）技术装备推广应用，推动装备制造业高端化、智能化、绿色化发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_adacbab48a8b_1 : Rule :=
  ⟨"发展新质生产力", "推进新型工业化", ["加快制造强省建设", "提高先进技术装备自主研制能力", "促进首台（套）技术装备推广应用", "推动装备制造业高端化、智能化、绿色化发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_adacbab48a8b_1 (e : Evidence) :
    review check_adacbab48a8b_1 e = .allSupported ↔ aligned check_adacbab48a8b_1 e :=
  allSupported_iff check_adacbab48a8b_1 e
example : tests check_adacbab48a8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省保护华侨房屋租赁权益的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285452fc13d4
原文节选
第一条（节选）　为保护华侨房屋所有权人的合法权益，加强对华侨房屋租赁的管理，根据国家有关法律、法规的规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_6e78ac9ad7a7_1 : Rule :=
  ⟨"保护华侨房屋所有权人的合法权益", "加强对华侨房屋租赁的管理", [], (some "根据国家有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_6e78ac9ad7a7_1 (e : Evidence) :
    review check_6e78ac9ad7a7_1 e = .allSupported ↔ aligned check_6e78ac9ad7a7_1 e :=
  allSupported_iff check_6e78ac9ad7a7_1 e
example : tests check_6e78ac9ad7a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第一条（节选）　为了贯彻实施全民健身国家战略，推进健康福建建设，提高公民身体素质和健康水平，根据《中华人民共和国体育法》《全民健身条例》《公共文化体育设施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c63d7728e3c_1 : Rule :=
  ⟨"贯彻实施全民健身国家战略", "推进健康福建建设", ["提高公民身体素质和健康水平"], (some "根据《中华人民共和国体育法》《全民健身条例》《公共文化体育设施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5c63d7728e3c_1 (e : Evidence) :
    review check_5c63d7728e3c_1 e = .allSupported ↔ aligned check_5c63d7728e3c_1 e :=
  allSupported_iff check_5c63d7728e3c_1 e
example : tests check_5c63d7728e3c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第一条（节选）　为了加强公共文化服务体系建设，保障人民群众基本文化权益，丰富人民群众精神文化生活，传承中华优秀传统文化，增强文化自信，提升文化影响力，建设更高水平文化强省，促进中国特色社会主义文化繁荣发展，根据《中华人民共和国公共文化服务保障法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_21e41f5ac9d3_1 : Rule :=
  ⟨"加强公共文化服务体系建设", "保障人民群众基本文化权益", ["丰富人民群众精神文化生活", "传承中华优秀传统文化", "增强文化自信", "提升文化影响力", "建设更高水平文化强省", "促进中国特色社会主义文化繁荣发展"], (some "根据《中华人民共和国公共文化服务保障法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_21e41f5ac9d3_1 (e : Evidence) :
    review check_21e41f5ac9d3_1 e = .allSupported ↔ aligned check_21e41f5ac9d3_1 e :=
  allSupported_iff check_21e41f5ac9d3_1 e
example : tests check_21e41f5ac9d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第一条（节选）　为加强公路路政管理，保障公路完好、安全、畅通，根据《中华人民共和国公路法》及有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aafcd7199ffd_1 : Rule :=
  ⟨"加强公路路政管理", "保障公路完好、安全、畅通", [], (some "根据《中华人民共和国公路法》及有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_aafcd7199ffd_1 (e : Evidence) :
    review check_aafcd7199ffd_1 e = .allSupported ↔ aligned check_aafcd7199ffd_1 e :=
  allSupported_iff check_aafcd7199ffd_1 e
example : tests check_aafcd7199ffd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第一条（节选）　为确保农业投资的稳定增长和合理使用，提高农业综合生产能力，加强农业基础地位，根据《中华人民共和国农业法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9c95c2d7e41_1 : Rule :=
  ⟨"确保农业投资的稳定增长和合理使用", "提高农业综合生产能力", ["加强农业基础地位"], (some "根据《中华人民共和国农业法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f9c95c2d7e41_1 (e : Evidence) :
    review check_f9c95c2d7e41_1 e = .allSupported ↔ aligned check_f9c95c2d7e41_1 e :=
  allSupported_iff check_f9c95c2d7e41_1 e
example : tests check_f9c95c2d7e41_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第一条（节选）　为维护农业机械所有者、经营者、使用者的合法权益，加强农业机械安全管理，促进农业机械化，建设现代农业，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_258f51bbffcd_1 : Rule :=
  ⟨"维护农业机械所有者、经营者、使用者的合法权益", "加强农业机械安全管理", ["促进农业机械化", "建设现代农业"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_258f51bbffcd_1 (e : Evidence) :
    review check_258f51bbffcd_1 e = .allSupported ↔ aligned check_258f51bbffcd_1 e :=
  allSupported_iff check_258f51bbffcd_1 e
example : tests check_258f51bbffcd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第一条（节选）　为了全面贯彻总体国家安全观，保障农产品质量安全，维护公众身体健康和生命安全，促进农业和农村经济高质量发展，推进乡村全面振兴，根据《中华人民共和国农产品质量安全法》《中华人民共和国食品安全法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7638779670e2_1 : Rule :=
  ⟨"全面贯彻总体国家安全观", "保障农产品质量安全", ["维护公众身体健康和生命安全", "促进农业和农村经济高质量发展", "推进乡村全面振兴"], (some "根据《中华人民共和国农产品质量安全法》《中华人民共和国食品安全法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7638779670e2_1 (e : Evidence) :
    review check_7638779670e2_1 e = .allSupported ↔ aligned check_7638779670e2_1 e :=
  allSupported_iff check_7638779670e2_1 e
example : tests check_7638779670e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第一条（节选）　为实现人人享有卫生保健，提高人民健康水平，促进国民经济和社会发展，制定本条例。
并列立法目的分项核对
-/
def check_476a402fd75c_1 : Rule :=
  ⟨"实现人人享有卫生保健", "提高人民健康水平", ["促进国民经济和社会发展"], none, none⟩
theorem rule_476a402fd75c_1 (e : Evidence) :
    review check_476a402fd75c_1 e = .allSupported ↔ aligned check_476a402fd75c_1 e :=
  allSupported_iff check_476a402fd75c_1 e
example : tests check_476a402fd75c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .allSupported, .allSupported] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第一条（节选）　为了加强历史文化名城、名镇、名村和传统村落的保护与管理，推进优秀历史文化传承发展，根据国务院《历史文化名城名镇名村保护条例》和其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_87beb5c038b7_1 : Rule :=
  ⟨"加强历史文化名城、名镇、名村和传统村落的保护与管理", "推进优秀历史文化传承发展", [], (some "根据国务院《历史文化名城名镇名村保护条例》和其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_87beb5c038b7_1 (e : Evidence) :
    review check_87beb5c038b7_1 e = .allSupported ↔ aligned check_87beb5c038b7_1 e :=
  allSupported_iff check_87beb5c038b7_1 e
example : tests check_87beb5c038b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第一条（节选）　为了预防和惩治走私，规范和推进反走私综合治理工作，维护社会主义市场经济秩序，根据《中华人民共和国海关法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f50f37c1f6e_1 : Rule :=
  ⟨"预防和惩治走私", "规范和推进反走私综合治理工作", ["维护社会主义市场经济秩序"], (some "根据《中华人民共和国海关法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3f50f37c1f6e_1 (e : Evidence) :
    review check_3f50f37c1f6e_1 e = .allSupported ↔ aligned check_3f50f37c1f6e_1 e :=
  allSupported_iff check_3f50f37c1f6e_1 e
example : tests check_3f50f37c1f6e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文节选
第一条（节选）　为加强台湾船舶停泊点的管理，确保来靠台湾船舶的安全，方便台湾居民往来，促进闽台经济、文化交流，根据《中国公民往来台湾地区管理办法》以及有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_bc1610477d42_1 : Rule :=
  ⟨"加强台湾船舶停泊点的管理", "确保来靠台湾船舶的安全", ["方便台湾居民往来", "促进闽台经济、文化交流"], (some "根据《中国公民往来台湾地区管理办法》以及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_bc1610477d42_1 (e : Evidence) :
    review check_bc1610477d42_1 e = .allSupported ↔ aligned check_bc1610477d42_1 e :=
  allSupported_iff check_bc1610477d42_1 e
example : tests check_bc1610477d42_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第一条（节选）　为了加强规范性文件备案审查工作，完善备案审查制度，推进国家治理体系和治理能力现代化，保证党中央决策部署贯彻落实，保障宪法法律实施，保护自然人、法人和非法人组织的合法权益，维护国家法制统一，根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_74d45ed4ac3e_1 : Rule :=
  ⟨"加强规范性文件备案审查工作", "完善备案审查制度", ["推进国家治理体系和治理能力现代化", "保证党中央决策部署贯彻落实", "保障宪法法律实施", "保护自然人、法人和非法人组织的合法权益", "维护国家法制统一"], (some "根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》的有关规定"), (some "结合本省实际")⟩
theorem rule_74d45ed4ac3e_1 (e : Evidence) :
    review check_74d45ed4ac3e_1 e = .allSupported ↔ aligned check_74d45ed4ac3e_1 e :=
  allSupported_iff check_74d45ed4ac3e_1 e
example : tests check_74d45ed4ac3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第一条（节选）　为维护社会主义土地公有制，加强土地管理，保护土地所有者、使用者和他项权利者（以下统称土地权利人）的合法权益，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e6325da2d62_1 : Rule :=
  ⟨"维护社会主义土地公有制", "加强土地管理", ["保护土地所有者、使用者和他项权利者（以下统称土地权利人）的合法权益"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_2e6325da2d62_1 (e : Evidence) :
    review check_2e6325da2d62_1 e = .allSupported ↔ aligned check_2e6325da2d62_1 e :=
  allSupported_iff check_2e6325da2d62_1 e
example : tests check_2e6325da2d62_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第一条（节选）　为保障土地法律、法规的贯彻实施，保证正确、及时查处土地违法案件，维护和监督土地管理部门依法行使行政职权，根据《中华人民共和国土地管理法》等法律、法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_358088361cfc_1 : Rule :=
  ⟨"保障土地法律、法规的贯彻实施", "保证正确、及时查处土地违法案件", ["维护和监督土地管理部门依法行使行政职权"], (some "根据《中华人民共和国土地管理法》等法律、法规规定"), (some "结合本省实际")⟩
theorem rule_358088361cfc_1 (e : Evidence) :
    review check_358088361cfc_1 e = .allSupported ↔ aligned check_358088361cfc_1 e :=
  allSupported_iff check_358088361cfc_1 e
example : tests check_358088361cfc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第一条（节选）　为了加强土地管理，促进经济社会可持续发展，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a6764ba02342_1 : Rule :=
  ⟨"加强土地管理", "促进经济社会可持续发展", [], (some "根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a6764ba02342_1 (e : Evidence) :
    review check_a6764ba02342_1 e = .allSupported ↔ aligned check_a6764ba02342_1 e :=
  allSupported_iff check_a6764ba02342_1 e
example : tests check_a6764ba02342_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第一条（节选）　为了保护和改善生态环境，防治土壤污染，保障公众健康，推动土壤资源永续利用，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6460a94dc013_1 : Rule :=
  ⟨"保护和改善生态环境", "防治土壤污染", ["保障公众健康", "推动土壤资源永续利用", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6460a94dc013_1 (e : Evidence) :
    review check_6460a94dc013_1 e = .allSupported ↔ aligned check_6460a94dc013_1 e :=
  allSupported_iff check_6460a94dc013_1 e
example : tests check_6460a94dc013_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第一条（节选）　为了加强地方金融监督管理，规范地方金融组织及其活动，防范、化解与处置金融风险，促进地方金融健康发展，服务实体经济，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1559be5bd051_1 : Rule :=
  ⟨"加强地方金融监督管理", "规范地方金融组织及其活动", ["防范、化解与处置金融风险", "促进地方金融健康发展", "服务实体经济"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1559be5bd051_1 (e : Evidence) :
    review check_1559be5bd051_1 e = .allSupported ↔ aligned check_1559be5bd051_1 e :=
  allSupported_iff check_1559be5bd051_1 e
example : tests check_1559be5bd051_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第一条（节选）　为推动城乡供水统筹发展，满足城乡居民生活、生产用水以及其他用水需求，保障饮用水安全，维护用户和供水单位的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0188c5294eeb_1 : Rule :=
  ⟨"推动城乡供水统筹发展", "满足城乡居民生活、生产用水以及其他用水需求", ["保障饮用水安全", "维护用户和供水单位的合法权益"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0188c5294eeb_1 (e : Evidence) :
    review check_0188c5294eeb_1 e = .allSupported ↔ aligned check_0188c5294eeb_1 e :=
  allSupported_iff check_0188c5294eeb_1 e
example : tests check_0188c5294eeb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第一条（节选）　为了加强城乡生活垃圾管理，促进生活垃圾减量化、资源化和无害化，改善城乡人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d29a035b8004_1 : Rule :=
  ⟨"加强城乡生活垃圾管理", "促进生活垃圾减量化、资源化和无害化", ["改善城乡人居环境", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d29a035b8004_1 (e : Evidence) :
    review check_d29a035b8004_1 e = .allSupported ↔ aligned check_d29a035b8004_1 e :=
  allSupported_iff check_d29a035b8004_1 e
example : tests check_d29a035b8004_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第一条（节选）　为加强城市建设（以下简称城建）管理，保障城建管理法律、法规、规章的实施，根据国家有关法律、法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f3cf5c86687a_1 : Rule :=
  ⟨"加强城市建设（以下简称城建）管理", "保障城建管理法律、法规、规章的实施", [], (some "根据国家有关法律、法规规定"), (some "结合本省实际")⟩
theorem rule_f3cf5c86687a_1 (e : Evidence) :
    review check_f3cf5c86687a_1 e = .allSupported ↔ aligned check_f3cf5c86687a_1 e :=
  allSupported_iff check_f3cf5c86687a_1 e
example : tests check_f3cf5c86687a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第一条（节选）　为加强城市房屋产权管理，保障房屋产权人的合法权益，根据《中华人民共和国城市房地产管理法》及其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce545c71258e_1 : Rule :=
  ⟨"加强城市房屋产权管理", "保障房屋产权人的合法权益", [], (some "根据《中华人民共和国城市房地产管理法》及其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ce545c71258e_1 (e : Evidence) :
    review check_ce545c71258e_1 e = .allSupported ↔ aligned check_ce545c71258e_1 e :=
  allSupported_iff check_ce545c71258e_1 e
example : tests check_ce545c71258e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第一条（节选）　为保障城镇企业职工离退休后的基本生活，促进经济与社会发展，根据《中华人民共和国劳动法》及其他有关法律法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba140424a521_1 : Rule :=
  ⟨"保障城镇企业职工离退休后的基本生活", "促进经济与社会发展", [], (some "根据《中华人民共和国劳动法》及其他有关法律法规的规定"), (some "结合本省实际")⟩
theorem rule_ba140424a521_1 (e : Evidence) :
    review check_ba140424a521_1 e = .allSupported ↔ aligned check_ba140424a521_1 e :=
  allSupported_iff check_ba140424a521_1 e
example : tests check_ba140424a521_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第一条（节选）　为了明确本省外商投资企业工会的法律地位，保障外商投资企业工会独立自主地行使权利和履行义务，维护职工和企业的合法权益，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_397580c0f0a6_1 : Rule :=
  ⟨"明确本省外商投资企业工会的法律地位", "保障外商投资企业工会独立自主地行使权利和履行义务", ["维护职工和企业的合法权益"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_397580c0f0a6_1 (e : Evidence) :
    review check_397580c0f0a6_1 e = .allSupported ↔ aligned check_397580c0f0a6_1 e :=
  allSupported_iff check_397580c0f0a6_1 e
example : tests check_397580c0f0a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_451fcd34a361_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_451fcd34a361_1 (e : Evidence) :
    review check_451fcd34a361_1 e = .allSupported ↔ aligned check_451fcd34a361_1 e :=
  allSupported_iff check_451fcd34a361_1 e
example : tests check_451fcd34a361_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第一条（节选）　为了保障劳动者失业期间的基本生活，促进再就业，根据《中华人民共和国劳动法》和国务院《失业保险条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0bf2f3cfdc27_1 : Rule :=
  ⟨"保障劳动者失业期间的基本生活", "促进再就业", [], (some "根据《中华人民共和国劳动法》和国务院《失业保险条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_0bf2f3cfdc27_1 (e : Evidence) :
    review check_0bf2f3cfdc27_1 e = .allSupported ↔ aligned check_0bf2f3cfdc27_1 e :=
  allSupported_iff check_0bf2f3cfdc27_1 e
example : tests check_0bf2f3cfdc27_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第一条（节选）　为了加强对女职工的劳动保护，减少和解决女职工在劳动中因生理特点造成的特殊困难，保障其安全和健康，维护女职工的合法权益，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c1afcf18f76_1 : Rule :=
  ⟨"加强对女职工的劳动保护", "减少和解决女职工在劳动中因生理特点造成的特殊困难", ["保障其安全和健康", "维护女职工的合法权益"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_6c1afcf18f76_1 (e : Evidence) :
    review check_6c1afcf18f76_1 e = .allSupported ↔ aligned check_6c1afcf18f76_1 e :=
  allSupported_iff check_6c1afcf18f76_1 e
example : tests check_6c1afcf18f76_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等和妇女全面发展，充分发挥妇女在建设中国式现代化中的作用，弘扬社会主义核心价值观，根据《中华人民共和国妇女权益保障法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b6067f62677_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等和妇女全面发展", ["充分发挥妇女在建设中国式现代化中的作用", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国妇女权益保障法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6b6067f62677_1 (e : Evidence) :
    review check_6b6067f62677_1 e = .allSupported ↔ aligned check_6b6067f62677_1 e :=
  allSupported_iff check_6b6067f62677_1 e
example : tests check_6b6067f62677_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第一条（节选）　为了加强学校安全管理，保障学生、教职工和学校的合法权益，预防和妥善处理学校安全事故，维护教育教学秩序，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5496b09eb24_1 : Rule :=
  ⟨"加强学校安全管理", "保障学生、教职工和学校的合法权益", ["预防和妥善处理学校安全事故", "维护教育教学秩序"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b5496b09eb24_1 (e : Evidence) :
    review check_b5496b09eb24_1 e = .allSupported ↔ aligned check_b5496b09eb24_1 e :=
  allSupported_iff check_b5496b09eb24_1 e
example : tests check_b5496b09eb24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第一条（节选）　为了贯彻落实总体国家安全观，统筹发展和安全，加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9fd29a9da5cc_1 : Rule :=
  ⟨"贯彻落实总体国家安全观", "统筹发展和安全", ["加强安全生产工作", "防止和减少生产安全事故", "保障人民群众生命和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9fd29a9da5cc_1 (e : Evidence) :
    review check_9fd29a9da5cc_1 e = .allSupported ↔ aligned check_9fd29a9da5cc_1 e :=
  allSupported_iff check_9fd29a9da5cc_1 e
example : tests check_9fd29a9da5cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据《宗教事务条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac423f2b220e_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据《宗教事务条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ac423f2b220e_1 (e : Evidence) :
    review check_ac423f2b220e_1 e = .allSupported ↔ aligned check_ac423f2b220e_1 e :=
  allSupported_iff check_ac423f2b220e_1 e
example : tests check_ac423f2b220e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第一条（节选）　为加强农业技术推广工作，促进农业科研成果和实用技术应用于农业生产，保障推广者和应用者的合法权益，推动农业科技进步，根据《中华人民共和国农业技术推广法》和有关法律法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_80597f834cfb_1 : Rule :=
  ⟨"加强农业技术推广工作", "促进农业科研成果和实用技术应用于农业生产", ["保障推广者和应用者的合法权益", "推动农业科技进步"], (some "根据《中华人民共和国农业技术推广法》和有关法律法规"), (some "结合本省实际")⟩
theorem rule_80597f834cfb_1 (e : Evidence) :
    review check_80597f834cfb_1 e = .allSupported ↔ aligned check_80597f834cfb_1 e :=
  allSupported_iff check_80597f834cfb_1 e
example : tests check_80597f834cfb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第一条（节选）　为了保护和鼓励台湾同胞来闽投资，加快海峡西岸经济区建设，促进闽台经济的共同繁荣和发展，根据《中华人民共和国台湾同胞投资保护法》和有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_c72ec35c080a_1 : Rule :=
  ⟨"保护和鼓励台湾同胞来闽投资", "加快海峡西岸经济区建设", ["促进闽台经济的共同繁荣和发展"], (some "根据《中华人民共和国台湾同胞投资保护法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_c72ec35c080a_1 (e : Evidence) :
    review check_c72ec35c080a_1 e = .allSupported ↔ aligned check_c72ec35c080a_1 e :=
  allSupported_iff check_c72ec35c080a_1 e
example : tests check_c72ec35c080a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第一条（节选）　为了保障本省县级以上地方各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权，坚持好、完善好、运行好人民代表大会制度，发展社会主义民主政治，推进全面依法治省，根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）等有关法律，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_0b08bedcdc43_1 : Rule :=
  ⟨"保障本省县级以上地方各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权", "坚持好、完善好、运行好人民代表大会制度", ["发展社会主义民主政治", "推进全面依法治省"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）等有关法律"), (some "结合本省实际")⟩
theorem rule_0b08bedcdc43_1 (e : Evidence) :
    review check_0b08bedcdc43_1 e = .allSupported ↔ aligned check_0b08bedcdc43_1 e :=
  allSupported_iff check_0b08bedcdc43_1 e
example : tests check_0b08bedcdc43_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第一条（节选）　为推动国家通用语言文字的规范化、标准化及其健康发展，加强国家通用语言文字使用的管理，促进经济文化交流和社会发展，根据《中华人民共和国国家通用语言文字法》和有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_7c0a4edf3beb_1 : Rule :=
  ⟨"推动国家通用语言文字的规范化、标准化及其健康发展", "加强国家通用语言文字使用的管理", ["促进经济文化交流和社会发展"], (some "根据《中华人民共和国国家通用语言文字法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_7c0a4edf3beb_1 (e : Evidence) :
    review check_7c0a4edf3beb_1 e = .allSupported ↔ aligned check_7c0a4edf3beb_1 e :=
  allSupported_iff check_7c0a4edf3beb_1 e
example : tests check_7c0a4edf3beb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进我省城乡经济社会全面协调可持续发展，加快海峡西岸经济区建设，根据《中华人民共和国城乡规划法》和有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_8bb9819fece5_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进我省城乡经济社会全面协调可持续发展", "加快海峡西岸经济区建设"], (some "根据《中华人民共和国城乡规划法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_8bb9819fece5_1 (e : Evidence) :
    review check_8bb9819fece5_1 e = .allSupported ↔ aligned check_8bb9819fece5_1 e :=
  allSupported_iff check_8bb9819fece5_1 e
example : tests check_8bb9819fece5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第一条（节选）　为保障教师的合法权益，提高教师队伍素质，加强教师队伍建设，促进教育强省战略目标的实现，根据《中华人民共和国教师法》（以下简称《教师法》），结合本省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_cff8c7c62e58_1 : Rule :=
  ⟨"保障教师的合法权益", "提高教师队伍素质", ["加强教师队伍建设", "促进教育强省战略目标的实现"], (some "根据《中华人民共和国教师法》（以下简称《教师法》）"), (some "结合本省实际情况")⟩
theorem rule_cff8c7c62e58_1 (e : Evidence) :
    review check_cff8c7c62e58_1 e = .allSupported ↔ aligned check_cff8c7c62e58_1 e :=
  allSupported_iff check_cff8c7c62e58_1 e
example : tests check_cff8c7c62e58_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第一条（节选）　为了健全基层群众自治制度，发展农村基层民主，保障农村依法实行村民自治，维护村民的合法权益，推进基层治理体系和治理能力现代化，根据《中华人民共和国村民委员会组织法》等法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_e013f4ca8f2e_1 : Rule :=
  ⟨"健全基层群众自治制度", "发展农村基层民主", ["保障农村依法实行村民自治", "维护村民的合法权益", "推进基层治理体系和治理能力现代化"], (some "根据《中华人民共和国村民委员会组织法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e013f4ca8f2e_1 (e : Evidence) :
    review check_e013f4ca8f2e_1 e = .allSupported ↔ aligned check_e013f4ca8f2e_1 e :=
  allSupported_iff check_e013f4ca8f2e_1 e
example : tests check_e013f4ca8f2e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第一条（节选）　为保障母亲和婴儿的健康，提高出生人口素质，根据《中华人民共和国母婴保健法》，结合本省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_66e0ce365311_1 : Rule :=
  ⟨"保障母亲和婴儿的健康", "提高出生人口素质", [], (some "根据《中华人民共和国母婴保健法》"), (some "结合本省实际情况")⟩
theorem rule_66e0ce365311_1 (e : Evidence) :
    review check_66e0ce365311_1 e = .allSupported ↔ aligned check_66e0ce365311_1 e :=
  allSupported_iff check_66e0ce365311_1 e
example : tests check_66e0ce365311_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第一条（节选）　为了保护消费者的合法权益，维护社会经济秩序，促进社会主义市场经济健康发展，根据《中华人民共和国消费者权益保护法》和有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_daa5c4dc28a9_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", ["促进社会主义市场经济健康发展"], (some "根据《中华人民共和国消费者权益保护法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_daa5c4dc28a9_1 (e : Evidence) :
    review check_daa5c4dc28a9_1 e = .allSupported ↔ aligned check_daa5c4dc28a9_1 e :=
  allSupported_iff check_daa5c4dc28a9_1 e
example : tests check_daa5c4dc28a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第一条（节选）　为了加强渔业资源的保护、增殖、开发和合理利用，发展人工养殖，保障渔业生产者的合法权益，促进渔业的可持续发展，根据《中华人民共和国渔业法》等有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_8324ad2d5752_1 : Rule :=
  ⟨"加强渔业资源的保护、增殖、开发和合理利用", "发展人工养殖", ["保障渔业生产者的合法权益", "促进渔业的可持续发展"], (some "根据《中华人民共和国渔业法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_8324ad2d5752_1 (e : Evidence) :
    review check_8324ad2d5752_1 e = .allSupported ↔ aligned check_8324ad2d5752_1 e :=
  allSupported_iff check_8324ad2d5752_1 e
example : tests check_8324ad2d5752_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第一条（节选）　为了保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序，根据《中华人民共和国集会游行示威法》第三十五条规定，制定本实施办法。
并列立法目的与制定依据
-/
def check_1f0192212018_1 : Rule :=
  ⟨"保障公民依法行使集会、游行、示威的权利", "维护社会安定和公共秩序", [], (some "根据《中华人民共和国集会游行示威法》第三十五条规定"), none⟩
theorem rule_1f0192212018_1 (e : Evidence) :
    review check_1f0192212018_1 e = .allSupported ↔ aligned check_1f0192212018_1 e :=
  allSupported_iff check_1f0192212018_1 e
example : tests check_1f0192212018_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第一条（节选）　为保障少数民族的合法权益，维护和发展平等、团结、互助的社会主义民族关系，促进各民族共同繁荣，根据宪法和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c6b2fd5b196_1 : Rule :=
  ⟨"保障少数民族的合法权益", "维护和发展平等、团结、互助的社会主义民族关系", ["促进各民族共同繁荣"], (some "根据宪法和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_1c6b2fd5b196_1 (e : Evidence) :
    review check_1c6b2fd5b196_1 e = .allSupported ↔ aligned check_1c6b2fd5b196_1 e :=
  allSupported_iff check_1c6b2fd5b196_1 e
example : tests check_1c6b2fd5b196_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第一条（节选）　为了规范居民委员会选举工作，保障居民依法行使民主权利，实行民主选举，根据《中华人民共和国城市居民委员会组织法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_0e1c11fbaba7_1 : Rule :=
  ⟨"规范居民委员会选举工作", "保障居民依法行使民主权利", ["实行民主选举"], (some "根据《中华人民共和国城市居民委员会组织法》"), (some "结合本省实际")⟩
theorem rule_0e1c11fbaba7_1 (e : Evidence) :
    review check_0e1c11fbaba7_1 e = .allSupported ↔ aligned check_0e1c11fbaba7_1 e :=
  allSupported_iff check_0e1c11fbaba7_1 e
example : tests check_0e1c11fbaba7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第一条（节选）　为了保障和规范工会劳动法律监督，维护职工合法权益，构建和谐劳动关系，根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国安全生产法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_65c6174df4a3_1 : Rule :=
  ⟨"保障和规范工会劳动法律监督", "维护职工合法权益", ["构建和谐劳动关系"], (some "根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国安全生产法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_65c6174df4a3_1 (e : Evidence) :
    review check_65c6174df4a3_1 e = .allSupported ↔ aligned check_65c6174df4a3_1 e :=
  allSupported_iff check_65c6174df4a3_1 e
example : tests check_65c6174df4a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第一条（节选）　为了建设更高水平平安福建，维护国家安全、社会安定和人民安宁，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_55dd285e32aa_1 : Rule :=
  ⟨"建设更高水平平安福建", "维护国家安全、社会安定和人民安宁", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_55dd285e32aa_1 (e : Evidence) :
    review check_55dd285e32aa_1 e = .allSupported ↔ aligned check_55dd285e32aa_1 e :=
  allSupported_iff check_55dd285e32aa_1 e
example : tests check_55dd285e32aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第一条（节选）　为了加强广播电视设施的保护，保障广播电视设施的安全，确保广播电视信号安全优质地播出、发射和传输，促进广播电视事业发展，维护公众收听收看广播电视的权益，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_568a48b678f6_1 : Rule :=
  ⟨"加强广播电视设施的保护", "保障广播电视设施的安全", ["确保广播电视信号安全优质地播出、发射和传输", "促进广播电视事业发展", "维护公众收听收看广播电视的权益"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_568a48b678f6_1 (e : Evidence) :
    review check_568a48b678f6_1 e = .allSupported ↔ aligned check_568a48b678f6_1 e :=
  allSupported_iff check_568a48b678f6_1 e
example : tests check_568a48b678f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第一条（节选）　为加强对建设工程质量的管理，保证建设工程质量，保护人民生命和财产安全，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e9cdd2da3691_1 : Rule :=
  ⟨"加强对建设工程质量的管理", "保证建设工程质量", ["保护人民生命和财产安全"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_e9cdd2da3691_1 (e : Evidence) :
    review check_e9cdd2da3691_1 e = .allSupported ↔ aligned check_e9cdd2da3691_1 e :=
  allSupported_iff check_e9cdd2da3691_1 e
example : tests check_e9cdd2da3691_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第一条（节选）　为了统筹发展和安全，加强房屋使用安全管理，保护公民、法人和其他组织的人身、财产安全，维护公共安全和社会秩序，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_acc8978a5a84_1 : Rule :=
  ⟨"统筹发展和安全", "加强房屋使用安全管理", ["保护公民、法人和其他组织的人身、财产安全", "维护公共安全和社会秩序"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_acc8978a5a84_1 (e : Evidence) :
    review check_acc8978a5a84_1 e = .allSupported ↔ aligned check_acc8978a5a84_1 e :=
  allSupported_iff check_acc8978a5a84_1 e
example : tests check_acc8978a5a84_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第一条（节选）　为保护房屋消费者的合法权益，维护房地产市场秩序，促进房地产业的健康发展，根据《中华人民共和国消费者权益保护法》及其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_63ac0f9702a5_1 : Rule :=
  ⟨"保护房屋消费者的合法权益", "维护房地产市场秩序", ["促进房地产业的健康发展"], (some "根据《中华人民共和国消费者权益保护法》及其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_63ac0f9702a5_1 (e : Evidence) :
    review check_63ac0f9702a5_1 e = .allSupported ↔ aligned check_63ac0f9702a5_1 e :=
  allSupported_iff check_63ac0f9702a5_1 e
example : tests check_63ac0f9702a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
原文节选
第一条（节选）　为了加快本省扫除文盲工作步伐，促进社会主义物质文明和精神文明建设，根据国家有关法律、法规，结合本省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_7db38cd1d778_1 : Rule :=
  ⟨"加快本省扫除文盲工作步伐", "促进社会主义物质文明和精神文明建设", [], (some "根据国家有关法律、法规"), (some "结合本省实际情况")⟩
theorem rule_7db38cd1d778_1 (e : Evidence) :
    review check_7db38cd1d778_1 e = .allSupported ↔ aligned check_7db38cd1d778_1 e :=
  allSupported_iff check_7db38cd1d778_1 e
example : tests check_7db38cd1d778_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第一条（节选）　为了规范招标投标活动，保护国家利益、社会公共利益和招标投标活动当事人的合法权益，提高经济效益，保证项目质量，促进廉政建设，根据《中华人民共和国招标投标法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e6718b0a6d5c_1 : Rule :=
  ⟨"规范招标投标活动", "保护国家利益、社会公共利益和招标投标活动当事人的合法权益", ["提高经济效益", "保证项目质量", "促进廉政建设"], (some "根据《中华人民共和国招标投标法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_e6718b0a6d5c_1 (e : Evidence) :
    review check_e6718b0a6d5c_1 e = .allSupported ↔ aligned check_e6718b0a6d5c_1 e :=
  allSupported_iff check_e6718b0a6d5c_1 e
example : tests check_e6718b0a6d5c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第一条（节选）　为了推进教育治理体系和治理能力现代化建设，推动教育事业科学发展，根据国务院《教育督导条例》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_96bc2f7f8a28_1 : Rule :=
  ⟨"推进教育治理体系和治理能力现代化建设", "推动教育事业科学发展", [], (some "根据国务院《教育督导条例》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_96bc2f7f8a28_1 (e : Evidence) :
    review check_96bc2f7f8a28_1 e = .allSupported ↔ aligned check_96bc2f7f8a28_1 e :=
  allSupported_iff check_96bc2f7f8a28_1 e
example : tests check_96bc2f7f8a28_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第一条（节选）　为了规范旅游市场秩序，保障旅游者、旅游经营者及从业人员的合法权益，保护和合理开发利用旅游资源，促进旅游业发展，根据《中华人民共和国旅游法》等有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_50df47bf24e8_1 : Rule :=
  ⟨"规范旅游市场秩序", "保障旅游者、旅游经营者及从业人员的合法权益", ["保护和合理开发利用旅游资源", "促进旅游业发展"], (some "根据《中华人民共和国旅游法》等有关法律法规"), (some "结合本省实际")⟩
theorem rule_50df47bf24e8_1 (e : Evidence) :
    review check_50df47bf24e8_1 e = .allSupported ↔ aligned check_50df47bf24e8_1 e :=
  allSupported_iff check_50df47bf24e8_1 e
example : tests check_50df47bf24e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第一条（节选）　为了规范村民委员会选举工作，保障村民依法行使民主权利，实行民主选举，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_ef70b5ebcc81_1 : Rule :=
  ⟨"规范村民委员会选举工作", "保障村民依法行使民主权利", ["实行民主选举"], (some "根据《中华人民共和国村民委员会组织法》"), (some "结合本省实际")⟩
theorem rule_ef70b5ebcc81_1 (e : Evidence) :
    review check_ef70b5ebcc81_1 e = .allSupported ↔ aligned check_ef70b5ebcc81_1 e :=
  allSupported_iff check_ef70b5ebcc81_1 e
example : tests check_ef70b5ebcc81_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第一条（节选）　为加强村镇规划建设管理，改善村镇生产、生活环境，促进农村经济和各项建设事业协调发展，制定本条例。
并列立法目的分项核对
-/
def check_75a7ddc08d4e_1 : Rule :=
  ⟨"加强村镇规划建设管理", "改善村镇生产、生活环境", ["促进农村经济和各项建设事业协调发展"], none, none⟩
theorem rule_75a7ddc08d4e_1 (e : Evidence) :
    review check_75a7ddc08d4e_1 e = .allSupported ↔ aligned check_75a7ddc08d4e_1 e :=
  allSupported_iff check_75a7ddc08d4e_1 e
example : tests check_75a7ddc08d4e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .allSupported, .allSupported] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第一条（节选）　为规范和加强村集体财务管理，维护村民合法权益，促进农村经济发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a4e5b9f52cc8_1 : Rule :=
  ⟨"规范和加强村集体财务管理", "维护村民合法权益", ["促进农村经济发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_a4e5b9f52cc8_1 (e : Evidence) :
    review check_a4e5b9f52cc8_1 e = .allSupported ↔ aligned check_a4e5b9f52cc8_1 e :=
  allSupported_iff check_a4e5b9f52cc8_1 e
example : tests check_a4e5b9f52cc8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，维护生态安全，根据《中华人民共和国森林法》、国务院《森林防火条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7241dc953955_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保障人民生命财产安全", ["保护森林资源", "维护生态安全"], (some "根据《中华人民共和国森林法》、国务院《森林防火条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_7241dc953955_1 (e : Evidence) :
    review check_7241dc953955_1 e = .allSupported ↔ aligned check_7241dc953955_1 e :=
  allSupported_iff check_7241dc953955_1 e
example : tests check_7241dc953955_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第一条（节选）　为了科学保护和合理利用气候资源，促进生态文明建设和经济高质量发展，实现碳达峰碳中和的目标，根据《中华人民共和国气象法》《中华人民共和国可再生能源法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2f2ccac6d2cf_1 : Rule :=
  ⟨"科学保护和合理利用气候资源", "促进生态文明建设和经济高质量发展", ["实现碳达峰碳中和的目标"], (some "根据《中华人民共和国气象法》《中华人民共和国可再生能源法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2f2ccac6d2cf_1 (e : Evidence) :
    review check_2f2ccac6d2cf_1 e = .allSupported ↔ aligned check_2f2ccac6d2cf_1 e :=
  allSupported_iff check_2f2ccac6d2cf_1 e
example : tests check_2f2ccac6d2cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第一条（节选）　为了加强水利工程的管理，保障水利工程的安全运行，发挥水利工程的功能和效益，根据《中华人民共和国水法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d12f80c5e90_1 : Rule :=
  ⟨"加强水利工程的管理", "保障水利工程的安全运行", ["发挥水利工程的功能和效益"], (some "根据《中华人民共和国水法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9d12f80c5e90_1 (e : Evidence) :
    review check_9d12f80c5e90_1 e = .allSupported ↔ aligned check_9d12f80c5e90_1 e :=
  allSupported_iff check_9d12f80c5e90_1 e
example : tests check_9d12f80c5e90_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第一条（节选）　为了保护和改善水环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，建设生态文明，推动绿色低碳循环发展，根据《中华人民共和国生态环境法典》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b68f96ee18c7_1 : Rule :=
  ⟨"保护和改善水环境", "防治水污染", ["保护水生态", "保障饮用水安全", "维护公众健康", "建设生态文明", "推动绿色低碳循环发展"], (some "根据《中华人民共和国生态环境法典》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b68f96ee18c7_1 (e : Evidence) :
    review check_b68f96ee18c7_1 e = .allSupported ↔ aligned check_b68f96ee18c7_1 e :=
  allSupported_iff check_b68f96ee18c7_1 e
example : tests check_b68f96ee18c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第一条（节选）　为了保护和合理开发、利用、节约水资源，防治水害，发挥水资源综合效益，实现水资源的可持续利用，适应国民经济和社会发展的需要，促进生态文明建设，根据《中华人民共和国水法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2cd644869775_1 : Rule :=
  ⟨"保护和合理开发、利用、节约水资源", "防治水害", ["发挥水资源综合效益", "实现水资源的可持续利用", "适应国民经济和社会发展的需要", "促进生态文明建设"], (some "根据《中华人民共和国水法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2cd644869775_1 (e : Evidence) :
    review check_2cd644869775_1 e = .allSupported ↔ aligned check_2cd644869775_1 e :=
  allSupported_iff check_2cd644869775_1 e
example : tests check_2cd644869775_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第一条（节选）　为了加强对公路货物运输车辆超限超载的治理，促进公正文明规范执法，保障公路完好、安全和畅通，保护人民生命财产安全，根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a068e8f87dec_1 : Rule :=
  ⟨"加强对公路货物运输车辆超限超载的治理", "促进公正文明规范执法", ["保障公路完好、安全和畅通", "保护人民生命财产安全"], (some "根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a068e8f87dec_1 (e : Evidence) :
    review check_a068e8f87dec_1 e = .allSupported ↔ aligned check_a068e8f87dec_1 e :=
  allSupported_iff check_a068e8f87dec_1 e
example : tests check_a068e8f87dec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第一条（节选）　为了加强沿海防护林的规划、建设、保护和管理，充分发挥沿海防护林防风固沙、涵养水源和保持水土等作用，保障人民生命财产安全，推进生态文明建设，根据《中华人民共和国森林法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_dadd7591e1dd_1 : Rule :=
  ⟨"加强沿海防护林的规划、建设、保护和管理", "充分发挥沿海防护林防风固沙、涵养水源和保持水土等作用", ["保障人民生命财产安全", "推进生态文明建设"], (some "根据《中华人民共和国森林法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_dadd7591e1dd_1 (e : Evidence) :
    review check_dadd7591e1dd_1 e = .allSupported ↔ aligned check_dadd7591e1dd_1 e :=
  allSupported_iff check_dadd7591e1dd_1 e
example : tests check_dadd7591e1dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第一条（节选）　为合理开发利用浅海、滩涂资源，保护渔业生态环境，保障水产增养殖投资者和生产者的合法权益，促进水产增养殖业的可持续发展，依据国家有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c9b5488f0aca_1 : Rule :=
  ⟨"合理开发利用浅海、滩涂资源", "保护渔业生态环境", ["保障水产增养殖投资者和生产者的合法权益", "促进水产增养殖业的可持续发展"], (some "依据国家有关法律法规"), (some "结合本省实际")⟩
theorem rule_c9b5488f0aca_1 (e : Evidence) :
    review check_c9b5488f0aca_1 e = .allSupported ↔ aligned check_c9b5488f0aca_1 e :=
  allSupported_iff check_c9b5488f0aca_1 e
example : tests check_c9b5488f0aca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第一条（节选）　为了加强海上搜寻救助工作，保障人民群众生命财产安全，保护海洋生态环境，根据《中华人民共和国突发事件应对法》《中华人民共和国海上交通安全法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f310a655a25c_1 : Rule :=
  ⟨"加强海上搜寻救助工作", "保障人民群众生命财产安全", ["保护海洋生态环境"], (some "根据《中华人民共和国突发事件应对法》《中华人民共和国海上交通安全法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f310a655a25c_1 (e : Evidence) :
    review check_f310a655a25c_1 e = .allSupported ↔ aligned check_f310a655a25c_1 e :=
  allSupported_iff check_f310a655a25c_1 e
example : tests check_f310a655a25c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第一条（节选）　为了规范海域使用管理，维护国家海域所有权和海域使用权人的合法权益，促进海域的保护、开发和利用，推动海洋经济的可持续发展，根据《中华人民共和国海域使用管理法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d90097a694d_1 : Rule :=
  ⟨"规范海域使用管理", "维护国家海域所有权和海域使用权人的合法权益", ["促进海域的保护、开发和利用", "推动海洋经济的可持续发展"], (some "根据《中华人民共和国海域使用管理法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_5d90097a694d_1 (e : Evidence) :
    review check_5d90097a694d_1 e = .allSupported ↔ aligned check_5d90097a694d_1 e :=
  allSupported_iff check_5d90097a694d_1 e
example : tests check_5d90097a694d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第一条（节选）　为了加强海岸带管理，有效保护海岸带生态环境，合理利用海岸带资源，充分发挥海岸带在经济、社会、文化及生态文明建设中的重要作用，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f2574a4b8563_1 : Rule :=
  ⟨"加强海岸带管理", "有效保护海岸带生态环境", ["合理利用海岸带资源", "充分发挥海岸带在经济、社会、文化及生态文明建设中的重要作用"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f2574a4b8563_1 (e : Evidence) :
    review check_f2574a4b8563_1 e = .allSupported ↔ aligned check_f2574a4b8563_1 e :=
  allSupported_iff check_f2574a4b8563_1 e
example : tests check_f2574a4b8563_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第一条（节选）　为保护和改善海洋环境，保护海洋资源，防治污染损害，维护生态平衡，保障人体健康，促进经济和社会的可持续发展，根据《中华人民共和国生态环境法典》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_827a225daf50_1 : Rule :=
  ⟨"保护和改善海洋环境", "保护海洋资源", ["防治污染损害", "维护生态平衡", "保障人体健康", "促进经济和社会的可持续发展"], (some "根据《中华人民共和国生态环境法典》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_827a225daf50_1 (e : Evidence) :
    review check_827a225daf50_1 e = .allSupported ↔ aligned check_827a225daf50_1 e :=
  allSupported_iff check_827a225daf50_1 e
example : tests check_827a225daf50_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》（以下简称消防法）等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef8e53219b83_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》（以下简称消防法）等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ef8e53219b83_1 (e : Evidence) :
    review check_ef8e53219b83_1 e = .allSupported ↔ aligned check_ef8e53219b83_1 e :=
  allSupported_iff check_ef8e53219b83_1 e
example : tests check_ef8e53219b83_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第一条（节选）　为了加强渔港和渔业船舶管理，发挥渔港功能，保障渔港设施、渔业船舶和从业人员人身、财产的安全，促进渔业经济可持续发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e15f6fdb746a_1 : Rule :=
  ⟨"加强渔港和渔业船舶管理", "发挥渔港功能", ["保障渔港设施、渔业船舶和从业人员人身、财产的安全", "促进渔业经济可持续发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_e15f6fdb746a_1 (e : Evidence) :
    review check_e15f6fdb746a_1 e = .allSupported ↔ aligned check_e15f6fdb746a_1 e :=
  allSupported_iff check_e15f6fdb746a_1 e
example : tests check_e15f6fdb746a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第一条（节选）　为了加强港口管理，保护和合理利用港口资源，维护港口的安全与生产经营秩序，保护当事人的合法权益，促进港口的建设和发展，根据《中华人民共和国港口法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ab1fd097ab2_1 : Rule :=
  ⟨"加强港口管理", "保护和合理利用港口资源", ["维护港口的安全与生产经营秩序", "保护当事人的合法权益", "促进港口的建设和发展"], (some "根据《中华人民共和国港口法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_5ab1fd097ab2_1 (e : Evidence) :
    review check_5ab1fd097ab2_1 e = .allSupported ↔ aligned check_5ab1fd097ab2_1 e :=
  allSupported_iff check_5ab1fd097ab2_1 e
example : tests check_5ab1fd097ab2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第一条（节选）　为了加强燃气规划、建设和管理，保障燃气供应，防范燃气安全事故，保障公民生命财产安全和社会公共安全，维护燃气经营者和用户的合法权益，促进燃气事业健康发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1289ae3a3fe4_1 : Rule :=
  ⟨"加强燃气规划、建设和管理", "保障燃气供应", ["防范燃气安全事故", "保障公民生命财产安全和社会公共安全", "维护燃气经营者和用户的合法权益", "促进燃气事业健康发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1289ae3a3fe4_1 (e : Evidence) :
    review check_1289ae3a3fe4_1 e = .allSupported ↔ aligned check_1289ae3a3fe4_1 e :=
  allSupported_iff check_1289ae3a3fe4_1 e
example : tests check_1289ae3a3fe4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第一条（节选）　为促进爱国卫生工作，保护人民健康，加强社会主义精神文明和物质文明建设，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_25d68d00f837_1 : Rule :=
  ⟨"促进爱国卫生工作", "保护人民健康", ["加强社会主义精神文明和物质文明建设"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_25d68d00f837_1 (e : Evidence) :
    review check_25d68d00f837_1 e = .allSupported ↔ aligned check_25d68d00f837_1 e :=
  allSupported_iff check_25d68d00f837_1 e
example : tests check_25d68d00f837_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第一条（节选）　为了规范物业管理活动，提升物业服务水平，维护物业管理相关主体的合法权益，改善人民群众生活和居住环境，弘扬社会主义核心价值观，促进和谐社区建设，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_52156570acf2_1 : Rule :=
  ⟨"规范物业管理活动", "提升物业服务水平", ["维护物业管理相关主体的合法权益", "改善人民群众生活和居住环境", "弘扬社会主义核心价值观", "促进和谐社区建设"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_52156570acf2_1 (e : Evidence) :
    review check_52156570acf2_1 e = .allSupported ↔ aligned check_52156570acf2_1 e :=
  allSupported_iff check_52156570acf2_1 e
example : tests check_52156570acf2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第一条（节选）　为了加强生态公益林的保护和管理，改善生态环境，维护生态安全，促进生态文明建设，保护生态公益林所有者、承包者和经营者的合法权益，实现人与自然和谐共生，根据《中华人民共和国森林法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4396bc09c9d_1 : Rule :=
  ⟨"加强生态公益林的保护和管理", "改善生态环境", ["维护生态安全", "促进生态文明建设", "保护生态公益林所有者、承包者和经营者的合法权益", "实现人与自然和谐共生"], (some "根据《中华人民共和国森林法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f4396bc09c9d_1 (e : Evidence) :
    review check_f4396bc09c9d_1 e = .allSupported ↔ aligned check_f4396bc09c9d_1 e :=
  allSupported_iff check_f4396bc09c9d_1 e
example : tests check_f4396bc09c9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第一条（节选）　为了深入实施生态省战略，促进生态文明建设，满足人民日益增长的优美生态环境需要，实现经济社会文化生态全面协调的可持续发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a6d04900bfbf_1 : Rule :=
  ⟨"深入实施生态省战略", "促进生态文明建设", ["满足人民日益增长的优美生态环境需要", "实现经济社会文化生态全面协调的可持续发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a6d04900bfbf_1 (e : Evidence) :
    review check_a6d04900bfbf_1 e = .allSupported ↔ aligned check_a6d04900bfbf_1 e :=
  allSupported_iff check_a6d04900bfbf_1 e
example : tests check_a6d04900bfbf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第一条（节选）　为了保障电力设施建设和电力生产顺利进行，规范供用电秩序，维护社会公共安全，保护电力投资者、经营者和使用者合法权益，根据《中华人民共和国电力法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e3195043a382_1 : Rule :=
  ⟨"保障电力设施建设和电力生产顺利进行", "规范供用电秩序", ["维护社会公共安全", "保护电力投资者、经营者和使用者合法权益"], (some "根据《中华人民共和国电力法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_e3195043a382_1 (e : Evidence) :
    review check_e3195043a382_1 e = .allSupported ↔ aligned check_e3195043a382_1 e :=
  allSupported_iff check_e3195043a382_1 e
example : tests check_e3195043a382_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_28cf3d04b0e9_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_28cf3d04b0e9_1 (e : Evidence) :
    review check_28cf3d04b0e9_1 e = .allSupported ↔ aligned check_28cf3d04b0e9_1 e :=
  allSupported_iff check_28cf3d04b0e9_1 e
example : tests check_28cf3d04b0e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第一条（节选）　为了全面加强知识产权保护，促进知识产权转化和运用，激发全社会创新活力，推动知识产权强省建设，加快发展新质生产力，促进经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a181ee11d8c_1 : Rule :=
  ⟨"全面加强知识产权保护", "促进知识产权转化和运用", ["激发全社会创新活力", "推动知识产权强省建设", "加快发展新质生产力", "促进经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1a181ee11d8c_1 (e : Evidence) :
    review check_1a181ee11d8c_1 e = .allSupported ↔ aligned check_1a181ee11d8c_1 e :=
  allSupported_iff check_1a181ee11d8c_1 e
example : tests check_1a181ee11d8c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第一条（节选）　为规范矿产资源的勘查、开发、利用和保护工作，维护矿产资源国家所有者权益和矿业权人合法权益，促进矿业的可持续发展，根据《中华人民共和国矿产资源法》和其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_db10386e0afb_1 : Rule :=
  ⟨"规范矿产资源的勘查、开发、利用和保护工作", "维护矿产资源国家所有者权益和矿业权人合法权益", ["促进矿业的可持续发展"], (some "根据《中华人民共和国矿产资源法》和其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_db10386e0afb_1 (e : Evidence) :
    review check_db10386e0afb_1 e = .allSupported ↔ aligned check_db10386e0afb_1 e :=
  allSupported_iff check_db10386e0afb_1 e
example : tests check_db10386e0afb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第一条（节选）　为了促进社会信用体系建设，规范社会信用管理，弘扬诚信文化，提升社会诚信意识和信用水平，推动经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_57dff31da651_1 : Rule :=
  ⟨"促进社会信用体系建设", "规范社会信用管理", ["弘扬诚信文化", "提升社会诚信意识和信用水平", "推动经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_57dff31da651_1 (e : Evidence) :
    review check_57dff31da651_1 e = .allSupported ↔ aligned check_57dff31da651_1 e :=
  allSupported_iff check_57dff31da651_1 e
example : tests check_57dff31da651_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第一条（节选）　为了加强社会科学普及工作，提高公民的社会科学文化素质，促进人与社会的全面发展，根据宪法和有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa9f8bfcad5f_1 : Rule :=
  ⟨"加强社会科学普及工作", "提高公民的社会科学文化素质", ["促进人与社会的全面发展"], (some "根据宪法和有关法律法规"), (some "结合本省实际")⟩
theorem rule_aa9f8bfcad5f_1 (e : Evidence) :
    review check_aa9f8bfcad5f_1 e = .allSupported ↔ aligned check_aa9f8bfcad5f_1 e :=
  allSupported_iff check_aa9f8bfcad5f_1 e
example : tests check_aa9f8bfcad5f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853b3a21349
原文节选
第一条（节选）　为维护私营企业劳动者合法权益，建立协调稳定的劳动关系，促进企业发展，根据有关法律、法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_1c002fee1a01_1 : Rule :=
  ⟨"维护私营企业劳动者合法权益", "建立协调稳定的劳动关系", ["促进企业发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_1c002fee1a01_1 (e : Evidence) :
    review check_1c002fee1a01_1 e = .allSupported ↔ aligned check_1c002fee1a01_1 e :=
  allSupported_iff check_1c002fee1a01_1 e
example : tests check_1c002fee1a01_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第一条（节选）　为了实施科教兴省、人才强省和可持续发展战略，加强科学技术普及工作，提高公民的科学文化素质，增强自主创新能力，推动经济发展和社会进步，根据《中华人民共和国科学技术普及法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d253e906b541_1 : Rule :=
  ⟨"实施科教兴省、人才强省和可持续发展战略", "加强科学技术普及工作", ["提高公民的科学文化素质", "增强自主创新能力", "推动经济发展和社会进步"], (some "根据《中华人民共和国科学技术普及法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_d253e906b541_1 (e : Evidence) :
    review check_d253e906b541_1 e = .allSupported ↔ aligned check_d253e906b541_1 e :=
  allSupported_iff check_d253e906b541_1 e
example : tests check_d253e906b541_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第一条（节选）　为了促进科学技术进步，增强自主创新能力，加快科学技术成果转化和产业化，推动本省经济社会发展，根据《中华人民共和国科学技术进步法》及其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4463078aba46_1 : Rule :=
  ⟨"促进科学技术进步", "增强自主创新能力", ["加快科学技术成果转化和产业化", "推动本省经济社会发展"], (some "根据《中华人民共和国科学技术进步法》及其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_4463078aba46_1 (e : Evidence) :
    review check_4463078aba46_1 e = .allSupported ↔ aligned check_4463078aba46_1 e :=
  allSupported_iff check_4463078aba46_1 e
example : tests check_4463078aba46_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省第九届人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc51df3d50
原文节选
第一条（节选）　为了加强省人民代表大会常务委员会自身建设，促进常务委员会组成人员更好地履行职责，依据宪法、法律和本省地方性法规的有关规定，结合省人民代表大会常务委员会的实际，制定本守则。
并列立法目的与制定依据
-/
def check_8230a356aaac_1 : Rule :=
  ⟨"加强省人民代表大会常务委员会自身建设", "促进常务委员会组成人员更好地履行职责", [], (some "依据宪法、法律和本省地方性法规的有关规定"), (some "结合省人民代表大会常务委员会的实际")⟩
theorem rule_8230a356aaac_1 (e : Evidence) :
    review check_8230a356aaac_1 e = .allSupported ↔ aligned check_8230a356aaac_1 e :=
  allSupported_iff check_8230a356aaac_1 e
example : tests check_8230a356aaac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第一条（节选）　为了提高防范和抵御粮食安全风险能力，保障粮食有效供给，确保粮食安全，维护社会安定稳定，根据《中华人民共和国粮食安全保障法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3eec6a90b5bc_1 : Rule :=
  ⟨"提高防范和抵御粮食安全风险能力", "保障粮食有效供给", ["确保粮食安全", "维护社会安定稳定"], (some "根据《中华人民共和国粮食安全保障法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3eec6a90b5bc_1 (e : Evidence) :
    review check_3eec6a90b5bc_1 e = .allSupported ↔ aligned check_3eec6a90b5bc_1 e :=
  allSupported_iff check_3eec6a90b5bc_1 e
example : tests check_3eec6a90b5bc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第一条（节选）　为了发展红十字事业，保护人的生命和健康，维护人的尊严，弘扬人道、博爱、奉献精神，保障和规范我省红十字会依法履行职责，根据《中华人民共和国红十字会法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_73a95ddf73e6_1 : Rule :=
  ⟨"发展红十字事业", "保护人的生命和健康", ["维护人的尊严", "弘扬人道、博爱、奉献精神", "保障和规范我省红十字会依法履行职责"], (some "根据《中华人民共和国红十字会法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_73a95ddf73e6_1 (e : Evidence) :
    review check_73a95ddf73e6_1 e = .allSupported ↔ aligned check_73a95ddf73e6_1 e :=
  allSupported_iff check_73a95ddf73e6_1 e
example : tests check_73a95ddf73e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第一条（节选）　为了加强红色文化遗存的保护和利用，传承红色基因，弘扬红色文化，培育和践行社会主义核心价值观，根据国家有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3e274fecfd86_1 : Rule :=
  ⟨"加强红色文化遗存的保护和利用", "传承红色基因", ["弘扬红色文化", "培育和践行社会主义核心价值观"], (some "根据国家有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3e274fecfd86_1 (e : Evidence) :
    review check_3e274fecfd86_1 e = .allSupported ↔ aligned check_3e274fecfd86_1 e :=
  allSupported_iff check_3e274fecfd86_1 e
example : tests check_3e274fecfd86_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第一条（节选）　为了贯彻新发展理念，推进建筑业高质量发展，减少碳排放，改善人居环境，根据《中华人民共和国建筑法》《中华人民共和国节约能源法》《民用建筑节能条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_86fe564a3c5e_1 : Rule :=
  ⟨"贯彻新发展理念", "推进建筑业高质量发展", ["减少碳排放", "改善人居环境"], (some "根据《中华人民共和国建筑法》《中华人民共和国节约能源法》《民用建筑节能条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_86fe564a3c5e_1 (e : Evidence) :
    review check_86fe564a3c5e_1 e = .allSupported ↔ aligned check_86fe564a3c5e_1 e :=
  allSupported_iff check_86fe564a3c5e_1 e
example : tests check_86fe564a3c5e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，积极应对人口老龄化，弘扬中华民族敬老、养老、助老的美德，根据《中华人民共和国老年人权益保障法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_852b3b54a213_1 : Rule :=
  ⟨"保障老年人合法权益", "发展老龄事业", ["积极应对人口老龄化", "弘扬中华民族敬老、养老、助老的美德"], (some "根据《中华人民共和国老年人权益保障法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_852b3b54a213_1 (e : Evidence) :
    review check_852b3b54a213_1 e = .allSupported ↔ aligned check_852b3b54a213_1 e :=
  allSupported_iff check_852b3b54a213_1 e
example : tests check_852b3b54a213_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第一条（节选）　为了合理开发利用水运资源，加强航道管理，保障航道畅通和航行安全，充分发挥航道在交通运输中的基础作用，促进国民经济和社会发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8279be21f511_1 : Rule :=
  ⟨"合理开发利用水运资源", "加强航道管理", ["保障航道畅通和航行安全", "充分发挥航道在交通运输中的基础作用", "促进国民经济和社会发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_8279be21f511_1 (e : Evidence) :
    review check_8279be21f511_1 e = .allSupported ↔ aligned check_8279be21f511_1 e :=
  allSupported_iff check_8279be21f511_1 e
example : tests check_8279be21f511_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第一条（节选）　为了推动全社会节约能源，提高能源利用效率，保护和改善环境，促进经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3d7983851b4_1 : Rule :=
  ⟨"推动全社会节约能源", "提高能源利用效率", ["保护和改善环境", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_d3d7983851b4_1 (e : Evidence) :
    review check_d3d7983851b4_1 e = .allSupported ↔ aligned check_d3d7983851b4_1 e :=
  allSupported_iff check_d3d7983851b4_1 e
example : tests check_d3d7983851b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第一条（节选）　为了维护财经秩序，提高财政资金使用效益，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_69957600e75c_1 : Rule :=
  ⟨"维护财经秩序", "提高财政资金使用效益", [], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_69957600e75c_1 (e : Evidence) :
    review check_69957600e75c_1 e = .allSupported ↔ aligned check_69957600e75c_1 e :=
  allSupported_iff check_69957600e75c_1 e
example : tests check_69957600e75c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第一条（节选）　为了规范违法建设的防控和治理工作，保障城乡规划的实施，推进宜居环境建设，根据《中华人民共和国城乡规划法》等法律、法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_bb9214469b24_1 : Rule :=
  ⟨"规范违法建设的防控和治理工作", "保障城乡规划的实施", ["推进宜居环境建设"], (some "根据《中华人民共和国城乡规划法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_bb9214469b24_1 (e : Evidence) :
    review check_bb9214469b24_1 e = .allSupported ↔ aligned check_bb9214469b24_1 e :=
  allSupported_iff check_bb9214469b24_1 e
example : tests check_bb9214469b24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第一条（节选）　为维护道路运输市场秩序，保障道路运输安全，保护道路运输有关各方当事人的合法权益，推进道路运输业的健康发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a4237eca946_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护道路运输有关各方当事人的合法权益", "推进道路运输业的健康发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_5a4237eca946_1 (e : Evidence) :
    review check_5a4237eca946_1 e = .allSupported ↔ aligned check_5a4237eca946_1 e :=
  allSupported_iff check_5a4237eca946_1 e
example : tests check_5a4237eca946_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第一条（节选）　为保护和合理利用重要水生动物苗种、亲体资源，促进水产业健康发展，根据国家有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5620425e5eb3_1 : Rule :=
  ⟨"保护和合理利用重要水生动物苗种、亲体资源", "促进水产业健康发展", [], (some "根据国家有关法律法规"), (some "结合本省实际")⟩
theorem rule_5620425e5eb3_1 (e : Evidence) :
    review check_5620425e5eb3_1 e = .allSupported ↔ aligned check_5620425e5eb3_1 e :=
  allSupported_iff check_5620425e5eb3_1 e
example : tests check_5620425e5eb3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第一条（节选）　为了加强非物质文化遗产的保护、保存，传承和发展福建历史文脉，继承和弘扬中华优秀传统文化，根据《中华人民共和国非物质文化遗产法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a7b32e078eb1_1 : Rule :=
  ⟨"加强非物质文化遗产的保护、保存", "传承和发展福建历史文脉", ["继承和弘扬中华优秀传统文化"], (some "根据《中华人民共和国非物质文化遗产法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a7b32e078eb1_1 (e : Evidence) :
    review check_a7b32e078eb1_1 e = .allSupported ↔ aligned check_a7b32e078eb1_1 e :=
  allSupported_iff check_a7b32e078eb1_1 e
example : tests check_a7b32e078eb1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第一条（节选）　为了加强对风景名胜区的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_73e408255b19_1 : Rule :=
  ⟨"加强对风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_73e408255b19_1 (e : Evidence) :
    review check_73e408255b19_1 e = .allSupported ↔ aligned check_73e408255b19_1 e :=
  allSupported_iff check_73e408255b19_1 e
example : tests check_73e408255b19_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第一条（节选）　为了促进高质量充分就业，推动经济发展与扩大就业相协调，构建就业友好型发展方式，维护社会和谐稳定，推进共同富裕，根据《中华人民共和国就业促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5b6bf305be7_1 : Rule :=
  ⟨"促进高质量充分就业", "推动经济发展与扩大就业相协调", ["构建就业友好型发展方式", "维护社会和谐稳定", "推进共同富裕"], (some "根据《中华人民共和国就业促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b5b6bf305be7_1 (e : Evidence) :
    review check_b5b6bf305be7_1 e = .allSupported ↔ aligned check_b5b6bf305be7_1 e :=
  allSupported_iff check_b5b6bf305be7_1 e
example : tests check_b5b6bf305be7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
