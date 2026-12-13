import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第一条（节选）　为推动我市继续教育事业的发展，提高专业技术人员的专业技术水平和创新能力，适应经济、社会发展的需要，根据《中华人民共和国教育法》、《中华人民共和国科学技术进步法》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5b2e5c24f544_1 : Rule :=
  ⟨"推动我市继续教育事业的发展", "提高专业技术人员的专业技术水平和创新能力", ["适应经济、社会发展的需要"], (some "根据《中华人民共和国教育法》、《中华人民共和国科学技术进步法》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5b2e5c24f544_1 (e : Evidence) :
    review check_5b2e5c24f544_1 e = .allSupported ↔ aligned check_5b2e5c24f544_1 e :=
  allSupported_iff check_5b2e5c24f544_1 e
example : tests check_5b2e5c24f544_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第一条（节选）　为了保护专利权人的合法权益，鼓励发明创造，推动发明创造的应用，提高创新能力，促进我市的科学技术进步和经济社会发展，根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_511dfeb2afa4_1 : Rule :=
  ⟨"保护专利权人的合法权益", "鼓励发明创造", ["推动发明创造的应用", "提高创新能力", "促进我市的科学技术进步和经济社会发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》等法律法规"), (some "结合本市实际")⟩
theorem rule_511dfeb2afa4_1 (e : Evidence) :
    review check_511dfeb2afa4_1 e = .allSupported ↔ aligned check_511dfeb2afa4_1 e :=
  allSupported_iff check_511dfeb2afa4_1 e
example : tests check_511dfeb2afa4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文节选
第一条（节选）　为了推动义务植树，组织社会力量参与国土绿化，保护和改善生态环境，根据全国人民代表大会《关于开展全民义务植树运动的决议》、《中华人民共和国森林法》、《国务院关于开展全民义务植树运动的实施办法》和《内蒙古自治区义务植树条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f22c9cd98c73_1 : Rule :=
  ⟨"推动义务植树", "组织社会力量参与国土绿化", ["保护和改善生态环境"], (some "根据全国人民代表大会《关于开展全民义务植树运动的决议》、《中华人民共和国森林法》、《国务院关于开展全民义务植树运动的实施办法》和《内蒙古自治区义务植树条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_f22c9cd98c73_1 (e : Evidence) :
    review check_f22c9cd98c73_1 e = .allSupported ↔ aligned check_f22c9cd98c73_1 e :=
  allSupported_iff check_f22c9cd98c73_1 e
example : tests check_f22c9cd98c73_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第一条（节选）　为了加强对五当召的保护和管理，促进地方经济、社会、文化协调发展，根据《中华人民共和国文物保护法》、国务院《宗教事务条例》和《内蒙古自治区文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4028106d266e_1 : Rule :=
  ⟨"加强对五当召的保护和管理", "促进地方经济、社会、文化协调发展", [], (some "根据《中华人民共和国文物保护法》、国务院《宗教事务条例》和《内蒙古自治区文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4028106d266e_1 (e : Evidence) :
    review check_4028106d266e_1 e = .allSupported ↔ aligned check_4028106d266e_1 e :=
  allSupported_iff check_4028106d266e_1 e
example : tests check_4028106d266e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第一条（节选）　为了加强和规范人力资源市场管理，维护市场秩序，保护劳动者和用人单位的合法权益，促进人力资源的合理配置，促进就业，根据《中华人民共和国劳动法》、《内蒙古自治区人才市场管理条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_114b03176ccc_1 : Rule :=
  ⟨"加强和规范人力资源市场管理", "维护市场秩序", ["保护劳动者和用人单位的合法权益", "促进人力资源的合理配置", "促进就业"], (some "根据《中华人民共和国劳动法》、《内蒙古自治区人才市场管理条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_114b03176ccc_1 (e : Evidence) :
    review check_114b03176ccc_1 e = .allSupported ↔ aligned check_114b03176ccc_1 e :=
  allSupported_iff check_114b03176ccc_1 e
example : tests check_114b03176ccc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第一条（节选）　为了规范包头市人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3cb1c0258161_1 : Rule :=
  ⟨"规范包头市人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_3cb1c0258161_1 (e : Evidence) :
    review check_3cb1c0258161_1 e = .allSupported ↔ aligned check_3cb1c0258161_1 e :=
  allSupported_iff check_3cb1c0258161_1 e
example : tests check_3cb1c0258161_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第一条（节选）　为了加强供水管理，统筹发展城乡供水事业，保障城乡生活、生产用水和其他用水，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《供水条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dd076b7da067_1 : Rule :=
  ⟨"加强供水管理", "统筹发展城乡供水事业", ["保障城乡生活、生产用水和其他用水"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《供水条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dd076b7da067_1 (e : Evidence) :
    review check_dd076b7da067_1 e = .allSupported ↔ aligned check_dd076b7da067_1 e :=
  allSupported_iff check_dd076b7da067_1 e
example : tests check_dd076b7da067_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第一条（节选）　为了加强供热管理，规范供热市场秩序，维护供用热双方合法权益，根据《内蒙古自治区城镇供热条例》和国家、自治区有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_62d4cfe243e5_1 : Rule :=
  ⟨"加强供热管理", "规范供热市场秩序", ["维护供用热双方合法权益"], (some "根据《内蒙古自治区城镇供热条例》和国家、自治区有关法律、法规"), (some "结合本市实际")⟩
theorem rule_62d4cfe243e5_1 (e : Evidence) :
    review check_62d4cfe243e5_1 e = .allSupported ↔ aligned check_62d4cfe243e5_1 e :=
  allSupported_iff check_62d4cfe243e5_1 e
example : tests check_62d4cfe243e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第一条（节选）　为了加强再生水利用和管理，推进水资源节约集约利用，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_17accc1d7e15_1 : Rule :=
  ⟨"加强再生水利用和管理", "推进水资源节约集约利用", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_17accc1d7e15_1 (e : Evidence) :
    review check_17accc1d7e15_1 e = .allSupported ↔ aligned check_17accc1d7e15_1 e :=
  allSupported_iff check_17accc1d7e15_1 e
example : tests check_17accc1d7e15_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第一条（节选）　为了加强本市地名管理，推进地名标准化、规范化，适应城乡建设、社会发展和人民生活的需要，根据国务院《地名管理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_be39493878b4_1 : Rule :=
  ⟨"加强本市地名管理", "推进地名标准化、规范化", ["适应城乡建设、社会发展和人民生活的需要"], (some "根据国务院《地名管理条例》"), (some "结合本市实际")⟩
theorem rule_be39493878b4_1 (e : Evidence) :
    review check_be39493878b4_1 e = .allSupported ↔ aligned check_be39493878b4_1 e :=
  allSupported_iff check_be39493878b4_1 e
example : tests check_be39493878b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第一条（节选）　为了规范城市公共汽车客运活动，保障运营安全，提高服务质量，维护乘客、运营企业和从业人员的合法权益，促进城市公共汽车客运事业健康有序发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_843d252c2bb0_1 : Rule :=
  ⟨"规范城市公共汽车客运活动", "保障运营安全", ["提高服务质量", "维护乘客、运营企业和从业人员的合法权益", "促进城市公共汽车客运事业健康有序发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_843d252c2bb0_1 (e : Evidence) :
    review check_843d252c2bb0_1 e = .allSupported ↔ aligned check_843d252c2bb0_1 e :=
  allSupported_iff check_843d252c2bb0_1 e
example : tests check_843d252c2bb0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第一条（节选）　为了规范和推进城市更新，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，促进老工业基地绿色转型创新发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ece0151f5db6_1 : Rule :=
  ⟨"规范和推进城市更新", "建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市", ["促进老工业基地绿色转型创新发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ece0151f5db6_1 (e : Evidence) :
    review check_ece0151f5db6_1 e = .allSupported ↔ aligned check_ece0151f5db6_1 e :=
  allSupported_iff check_ece0151f5db6_1 e
example : tests check_ece0151f5db6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第一条（节选）　为了加强城市绿化建设和管理，促进城市绿化事业高质量发展，建设宜居生态城市，根据国务院《城市绿化条例》、《内蒙古自治区城镇绿化条例》以及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fb6ea4ccd338_1 : Rule :=
  ⟨"加强城市绿化建设和管理", "促进城市绿化事业高质量发展", ["建设宜居生态城市"], (some "根据国务院《城市绿化条例》、《内蒙古自治区城镇绿化条例》以及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fb6ea4ccd338_1 (e : Evidence) :
    review check_fb6ea4ccd338_1 e = .allSupported ↔ aligned check_fb6ea4ccd338_1 e :=
  allSupported_iff check_fb6ea4ccd338_1 e
example : tests check_fb6ea4ccd338_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文节选
第一条（节选）　为了加强城镇开发边界管理，协调城乡空间布局，引导城镇健康发展，根据国家、自治区有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b6085fcc2d8_1 : Rule :=
  ⟨"加强城镇开发边界管理", "协调城乡空间布局", ["引导城镇健康发展"], (some "根据国家、自治区有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6b6085fcc2d8_1 (e : Evidence) :
    review check_6b6085fcc2d8_1 e = .allSupported ↔ aligned check_6b6085fcc2d8_1 e :=
  allSupported_iff check_6b6085fcc2d8_1 e
example : tests check_6b6085fcc2d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第一条（节选）　为了保护大气环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c5a1cc5473a8_1 : Rule :=
  ⟨"保护大气环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c5a1cc5473a8_1 (e : Evidence) :
    review check_c5a1cc5473a8_1 e = .allSupported ↔ aligned check_c5a1cc5473a8_1 e :=
  allSupported_iff check_c5a1cc5473a8_1 e
example : tests check_c5a1cc5473a8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等，根据《中华人民共和国妇女权益保障法》和《内蒙古自治区实施〈中华人民共和国妇女权益保障法〉办法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a0e9d924ed5c_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等", [], (some "根据《中华人民共和国妇女权益保障法》和《内蒙古自治区实施〈中华人民共和国妇女权益保障法〉办法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a0e9d924ed5c_1 (e : Evidence) :
    review check_a0e9d924ed5c_1 e = .allSupported ↔ aligned check_a0e9d924ed5c_1 e :=
  allSupported_iff check_a0e9d924ed5c_1 e
example : tests check_a0e9d924ed5c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第一条（节选）　为了加强市政设施管理，保障市政设施安全、有序、高效运行，建设现代化城市，服务高质量发展、高品质生活，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2adbdcce9b70_1 : Rule :=
  ⟨"加强市政设施管理", "保障市政设施安全、有序、高效运行", ["建设现代化城市", "服务高质量发展、高品质生活"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2adbdcce9b70_1 (e : Evidence) :
    review check_2adbdcce9b70_1 e = .allSupported ↔ aligned check_2adbdcce9b70_1 e :=
  allSupported_iff check_2adbdcce9b70_1 e
example : tests check_2adbdcce9b70_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第一条（节选）　为了加强对建筑垃圾的管理，保护生态环境，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《内蒙古自治区固体废物污染环境防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_93474a5f59a9_1 : Rule :=
  ⟨"加强对建筑垃圾的管理", "保护生态环境", ["促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《内蒙古自治区固体废物污染环境防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_93474a5f59a9_1 (e : Evidence) :
    review check_93474a5f59a9_1 e = .allSupported ↔ aligned check_93474a5f59a9_1 e :=
  allSupported_iff check_93474a5f59a9_1 e
example : tests check_93474a5f59a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第一条（节选）　为了弘扬和倡导奉献、友爱、互助、进步的志愿精神，鼓励和规范志愿服务活动，保障志愿服务组织、志愿者和志愿服务对象的合法权益，促进志愿服务事业发展，根据法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_194f17f0e88d_1 : Rule :=
  ⟨"弘扬和倡导奉献、友爱、互助、进步的志愿精神", "鼓励和规范志愿服务活动", ["保障志愿服务组织、志愿者和志愿服务对象的合法权益", "促进志愿服务事业发展"], (some "根据法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_194f17f0e88d_1 (e : Evidence) :
    review check_194f17f0e88d_1 e = .allSupported ↔ aligned check_194f17f0e88d_1 e :=
  allSupported_iff check_194f17f0e88d_1 e
example : tests check_194f17f0e88d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第一条（节选）　为了保护未成年人的身心健康，保障未成年人的合法权益，促进未成年人全面发展，根据《中华人民共和国未成年人保护法》、《内蒙古自治区未成年人保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_99d6c6655cee_1 : Rule :=
  ⟨"保护未成年人的身心健康", "保障未成年人的合法权益", ["促进未成年人全面发展"], (some "根据《中华人民共和国未成年人保护法》、《内蒙古自治区未成年人保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_99d6c6655cee_1 (e : Evidence) :
    review check_99d6c6655cee_1 e = .allSupported ↔ aligned check_99d6c6655cee_1 e :=
  allSupported_iff check_99d6c6655cee_1 e
example : tests check_99d6c6655cee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，根据《中华人民共和国残疾人保障法》、《残疾人就业条例》、《残疾人教育条例》、《内蒙古自治区实施〈中华人民共和国残疾人保障法〉办法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b020486b7c59_1 : Rule :=
  ⟨"维护残疾人的合法权益", "发展残疾人事业", [], (some "根据《中华人民共和国残疾人保障法》、《残疾人就业条例》、《残疾人教育条例》、《内蒙古自治区实施〈中华人民共和国残疾人保障法〉办法》"), (some "结合本市实际")⟩
theorem rule_b020486b7c59_1 (e : Evidence) :
    review check_b020486b7c59_1 e = .allSupported ↔ aligned check_b020486b7c59_1 e :=
  allSupported_iff check_b020486b7c59_1 e
example : tests check_b020486b7c59_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，保护生态环境，促进生态文明建设，保障经济社会高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水土保持法》、《中华人民共和国黄河保护法》、《内蒙古自治区水土保持条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c36a0377ffda_1 : Rule :=
  ⟨"预防和治理水土流失", "保护和合理利用水土资源", ["保护生态环境", "促进生态文明建设", "保障经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水土保持法》、《中华人民共和国黄河保护法》、《内蒙古自治区水土保持条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c36a0377ffda_1 (e : Evidence) :
    review check_c36a0377ffda_1 e = .allSupported ↔ aligned check_c36a0377ffda_1 e :=
  allSupported_iff check_c36a0377ffda_1 e
example : tests check_c36a0377ffda_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第一条（节选）　为了保护、开发、利用和节约水资源，促进黄河流域生态保护和高质量发展，实现水资源的可持续利用，适应国民经济和社会发展的需要，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国黄河保护法》、《内蒙古自治区实施〈中华人民共和国水法〉办法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_58721e56d333_1 : Rule :=
  ⟨"保护、开发、利用和节约水资源", "促进黄河流域生态保护和高质量发展", ["实现水资源的可持续利用", "适应国民经济和社会发展的需要"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国黄河保护法》、《内蒙古自治区实施〈中华人民共和国水法〉办法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_58721e56d333_1 (e : Evidence) :
    review check_58721e56d333_1 e = .allSupported ↔ aligned check_58721e56d333_1 e :=
  allSupported_iff check_58721e56d333_1 e
example : tests check_58721e56d333_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第一条（节选）　为了加强燃气管理，保障社会公共安全和人民生命财产安全，维护燃气用户和燃气经营者的合法权益，根据国务院《城镇燃气管理条例》、《内蒙古自治区燃气管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ab5320e6888_1 : Rule :=
  ⟨"加强燃气管理", "保障社会公共安全和人民生命财产安全", ["维护燃气用户和燃气经营者的合法权益"], (some "根据国务院《城镇燃气管理条例》、《内蒙古自治区燃气管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7ab5320e6888_1 (e : Evidence) :
    review check_7ab5320e6888_1 e = .allSupported ↔ aligned check_7ab5320e6888_1 e :=
  allSupported_iff check_7ab5320e6888_1 e
example : tests check_7ab5320e6888_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第一条（节选）　为了加强爱国卫生工作，提高整体卫生水平，促进全民身心健康和经济社会协调发展，根据《内蒙古自治区爱国卫生条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a9f5e7c9cad1_1 : Rule :=
  ⟨"加强爱国卫生工作", "提高整体卫生水平", ["促进全民身心健康和经济社会协调发展"], (some "根据《内蒙古自治区爱国卫生条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_a9f5e7c9cad1_1 (e : Evidence) :
    review check_a9f5e7c9cad1_1 e = .allSupported ↔ aligned check_a9f5e7c9cad1_1 e :=
  allSupported_iff check_a9f5e7c9cad1_1 e
example : tests check_a9f5e7c9cad1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务人的合法权益，根据《中华人民共和国民法典》、国务院《物业管理条例》和《内蒙古自治区物业管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2279b50fbf3_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务人的合法权益", [], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《内蒙古自治区物业管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_e2279b50fbf3_1 (e : Evidence) :
    review check_e2279b50fbf3_1 e = .allSupported ↔ aligned check_e2279b50fbf3_1 e :=
  allSupported_iff check_e2279b50fbf3_1 e
example : tests check_e2279b50fbf3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1
原文节选
第一条（节选）　为了规范和加强禁牧、休牧，推动林草植被休养生息，保护生态环境，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国草原法》、《中华人民共和国森林法》、《内蒙古自治区草畜平衡和禁牧休牧条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c10702ffd8f8_1 : Rule :=
  ⟨"规范和加强禁牧、休牧", "推动林草植被休养生息", ["保护生态环境", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国草原法》、《中华人民共和国森林法》、《内蒙古自治区草畜平衡和禁牧休牧条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c10702ffd8f8_1 (e : Evidence) :
    review check_c10702ffd8f8_1 e = .allSupported ↔ aligned check_c10702ffd8f8_1 e :=
  allSupported_iff check_c10702ffd8f8_1 e
example : tests check_c10702ffd8f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第一条（节选）　为了促进科学技术普及工作，实施科教兴市战略，提高公民科学文化素质，推动物质文明、政治文明和精神文明建设，根据《中华人民共和国科学技术普及法》、《内蒙古自治区科学技术普及条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_db1eac3e8e24_1 : Rule :=
  ⟨"促进科学技术普及工作", "实施科教兴市战略", ["提高公民科学文化素质", "推动物质文明、政治文明和精神文明建设"], (some "根据《中华人民共和国科学技术普及法》、《内蒙古自治区科学技术普及条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_db1eac3e8e24_1 (e : Evidence) :
    review check_db1eac3e8e24_1 e = .allSupported ↔ aligned check_db1eac3e8e24_1 e :=
  allSupported_iff check_db1eac3e8e24_1 e
example : tests check_db1eac3e8e24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第一条（节选）　为了保障老年人的合法权益，发展老龄事业，弘扬敬老、养老、助老的美德，根据《中华人民共和国老年人权益保障法》、《内蒙古自治区老年人权益保障条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a54a85d9a01c_1 : Rule :=
  ⟨"保障老年人的合法权益", "发展老龄事业", ["弘扬敬老、养老、助老的美德"], (some "根据《中华人民共和国老年人权益保障法》、《内蒙古自治区老年人权益保障条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_a54a85d9a01c_1 (e : Evidence) :
    review check_a54a85d9a01c_1 e = .allSupported ↔ aligned check_a54a85d9a01c_1 e :=
  allSupported_iff check_a54a85d9a01c_1 e
example : tests check_a54a85d9a01c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第一条（节选）　为了保护赛汗塔拉城中草原（以下简称城中草原），发挥生态功能，改善城市人居环境和生态环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_36e36358ffd1_1 : Rule :=
  ⟨"保护赛汗塔拉城中草原（以下简称城中草原）", "发挥生态功能", ["改善城市人居环境和生态环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_36e36358ffd1_1 (e : Evidence) :
    review check_36e36358ffd1_1 e = .allSupported ↔ aligned check_36e36358ffd1_1 e :=
  allSupported_iff check_36e36358ffd1_1 e
example : tests check_36e36358ffd1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第一条（节选）　为了加强对长城的保护，规范对长城的管理和利用，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》、《长城保护条例》、《内蒙古自治区文物保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba4ec63e8bdc_1 : Rule :=
  ⟨"加强对长城的保护", "规范对长城的管理和利用", [], (some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》、《长城保护条例》、《内蒙古自治区文物保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_ba4ec63e8bdc_1 (e : Evidence) :
    review check_ba4ec63e8bdc_1 e = .allSupported ↔ aligned check_ba4ec63e8bdc_1 e :=
  allSupported_iff check_ba4ec63e8bdc_1 e
example : tests check_ba4ec63e8bdc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《内蒙古自治区饮用水水源保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf934df222ff_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《内蒙古自治区饮用水水源保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bf934df222ff_1 (e : Evidence) :
    review check_bf934df222ff_1 e = .allSupported ↔ aligned check_bf934df222ff_1 e :=
  allSupported_iff check_bf934df222ff_1 e
example : tests check_bf934df222ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
