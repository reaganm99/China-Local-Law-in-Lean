import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文节选
第一条（节选）　为加强浏阳河的管理，保护和开发利用浏阳河的资源，根据有关法律法规和实际需要，制定本条例。
并列立法目的与制定依据
-/
def check_9723e4b8a9b8_1 : Rule :=
  ⟨"加强浏阳河的管理", "保护和开发利用浏阳河的资源", [], (some "根据有关法律法规和实际需要"), none⟩
theorem rule_9723e4b8a9b8_1 (e : Evidence) :
    review check_9723e4b8a9b8_1 e = .allSupported ↔ aligned check_9723e4b8a9b8_1 e :=
  allSupported_iff check_9723e4b8a9b8_1 e
example : tests check_9723e4b8a9b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第一条（节选）　为了规范制定地方性法规活动，提高地方性法规质量，维护社会主义法制的统一，发挥立法对经济社会发展的引领和推动作用，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《湖南省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3f3ca786257_1 : Rule :=
  ⟨"规范制定地方性法规活动", "提高地方性法规质量", ["维护社会主义法制的统一", "发挥立法对经济社会发展的引领和推动作用"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《湖南省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_d3f3ca786257_1 (e : Evidence) :
    review check_d3f3ca786257_1 e = .allSupported ↔ aligned check_d3f3ca786257_1 e :=
  allSupported_iff check_d3f3ca786257_1 e
example : tests check_d3f3ca786257_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第一条（节选）　为了促进会展业高质量发展，规范会展活动，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f2aa6336533_1 : Rule :=
  ⟨"促进会展业高质量发展", "规范会展活动", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3f2aa6336533_1 (e : Evidence) :
    review check_3f2aa6336533_1 e = .allSupported ↔ aligned check_3f2aa6336533_1 e :=
  allSupported_iff check_3f2aa6336533_1 e
example : tests check_3f2aa6336533_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第一条（节选）　为加强住房公积金管理，维护住房公积金所有者的合法权益，促进城镇住房建设，提高居民居住水平，根据国务院《住房公积金管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1d3b17c1168b_1 : Rule :=
  ⟨"加强住房公积金管理", "维护住房公积金所有者的合法权益", ["促进城镇住房建设", "提高居民居住水平"], (some "根据国务院《住房公积金管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1d3b17c1168b_1 (e : Evidence) :
    review check_1d3b17c1168b_1 e = .allSupported ↔ aligned check_1d3b17c1168b_1 e :=
  allSupported_iff check_1d3b17c1168b_1 e
example : tests check_1d3b17c1168b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
原文节选
第一条（节选）　为了促进工程机械产业高质量发展，增强产业创新能力、产业链韧性和产业竞争力，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b42d3e9c05b_1 : Rule :=
  ⟨"促进工程机械产业高质量发展", "增强产业创新能力、产业链韧性和产业竞争力", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7b42d3e9c05b_1 (e : Evidence) :
    review check_7b42d3e9c05b_1 e = .allSupported ↔ aligned check_7b42d3e9c05b_1 e :=
  allSupported_iff check_7b42d3e9c05b_1 e
example : tests check_7b42d3e9c05b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第一条（节选）　为加强公路建设和管理，保障公路完好畅通，促进经济发展，根据国家有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_6a80de6dc6a8_1 : Rule :=
  ⟨"加强公路建设和管理", "保障公路完好畅通", ["促进经济发展"], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6a80de6dc6a8_1 (e : Evidence) :
    review check_6a80de6dc6a8_1 e = .allSupported ↔ aligned check_6a80de6dc6a8_1 e :=
  allSupported_iff check_6a80de6dc6a8_1 e
example : tests check_6a80de6dc6a8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第一条（节选）　为了加强农村村民住宅建设管理，引导村民集约、节约利用土地资源，保护耕地，改善村民居住环境和条件，促进美丽乡村建设，根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b7e8ad42dc8_1 : Rule :=
  ⟨"加强农村村民住宅建设管理", "引导村民集约、节约利用土地资源", ["保护耕地", "改善村民居住环境和条件", "促进美丽乡村建设"], (some "根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_3b7e8ad42dc8_1 (e : Evidence) :
    review check_3b7e8ad42dc8_1 e = .allSupported ↔ aligned check_3b7e8ad42dc8_1 e :=
  allSupported_iff check_3b7e8ad42dc8_1 e
example : tests check_3b7e8ad42dc8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第一条（节选）　为加强对长沙市历史文化名城（以下简称历史文化名城）的保护，继承和弘扬优秀历史文化，根据有关法律法规和本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8cd18d6a2722_1 : Rule :=
  ⟨"加强对长沙市历史文化名城（以下简称历史文化名城）的保护", "继承和弘扬优秀历史文化", [], (some "根据有关法律法规和本市实际"), none⟩
theorem rule_8cd18d6a2722_1 (e : Evidence) :
    review check_8cd18d6a2722_1 e = .allSupported ↔ aligned check_8cd18d6a2722_1 e :=
  allSupported_iff check_8cd18d6a2722_1 e
example : tests check_8cd18d6a2722_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第一条（节选）　为了加强城市中小学校、幼儿园规划和建设的管理，促进教育事业发展，根据《中华人民共和国教育法》、《中华人民共和国城乡规划法》等法律法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d68ae3c5c176_1 : Rule :=
  ⟨"加强城市中小学校、幼儿园规划和建设的管理", "促进教育事业发展", [], (some "根据《中华人民共和国教育法》、《中华人民共和国城乡规划法》等法律法规的有关规定"), (some "结合本市实际")⟩
theorem rule_d68ae3c5c176_1 (e : Evidence) :
    review check_d68ae3c5c176_1 e = .allSupported ↔ aligned check_d68ae3c5c176_1 e :=
  allSupported_iff check_d68ae3c5c176_1 e
example : tests check_d68ae3c5c176_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第一条（节选）　为了加强城市供水用水管理，维护用户和供水企业的合法权益，保障城市生活、生产用水和其他用水，推进节水型城市建设，根据国务院《供水条例》和有关法律、法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d905177eea96_1 : Rule :=
  ⟨"加强城市供水用水管理", "维护用户和供水企业的合法权益", ["保障城市生活、生产用水和其他用水", "推进节水型城市建设"], (some "根据国务院《供水条例》和有关法律、法规"), (some "结合我市实际")⟩
theorem rule_d905177eea96_1 (e : Evidence) :
    review check_d905177eea96_1 e = .allSupported ↔ aligned check_d905177eea96_1 e :=
  allSupported_iff check_d905177eea96_1 e
example : tests check_d905177eea96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第一条（节选）　为规范城市公共客运的管理，维护乘车人、经营者及其从业人员的合法权益，促进城市公共客运事业的健康发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_186f49e2f736_1 : Rule :=
  ⟨"规范城市公共客运的管理", "维护乘车人、经营者及其从业人员的合法权益", ["促进城市公共客运事业的健康发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_186f49e2f736_1 (e : Evidence) :
    review check_186f49e2f736_1 e = .allSupported ↔ aligned check_186f49e2f736_1 e :=
  allSupported_iff check_186f49e2f736_1 e
example : tests check_186f49e2f736_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第一条（节选）　为加强城市地下管线工程档案管理，适应城市建设和管理的需要，根据《中华人民共和国档案法》、《建设工程质量管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5d0d0730aab_1 : Rule :=
  ⟨"加强城市地下管线工程档案管理", "适应城市建设和管理的需要", [], (some "根据《中华人民共和国档案法》、《建设工程质量管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_d5d0d0730aab_1 (e : Evidence) :
    review check_d5d0d0730aab_1 e = .allSupported ↔ aligned check_d5d0d0730aab_1 e :=
  allSupported_iff check_d5d0d0730aab_1 e
example : tests check_d5d0d0730aab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，建设文明整洁的城市，根据国务院《城市市容和环境卫生管理条例》及有关法律法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_010ccf4d1ae8_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "建设文明整洁的城市", [], (some "根据国务院《城市市容和环境卫生管理条例》及有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_010ccf4d1ae8_1 (e : Evidence) :
    review check_010ccf4d1ae8_1 e = .allSupported ↔ aligned check_010ccf4d1ae8_1 e :=
  allSupported_iff check_010ccf4d1ae8_1 e
example : tests check_010ccf4d1ae8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第一条（节选）　为了加强城市桥梁、隧道安全管理，确保城市桥梁、隧道完好、畅通，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_96d06283357f_1 : Rule :=
  ⟨"加强城市桥梁、隧道安全管理", "确保城市桥梁、隧道完好、畅通", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_96d06283357f_1 (e : Evidence) :
    review check_96d06283357f_1 e = .allSupported ↔ aligned check_96d06283357f_1 e :=
  allSupported_iff check_96d06283357f_1 e
example : tests check_96d06283357f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第一条（节选）　为规范城市管理，提高城市公共服务水平，建设文明、和谐、宜居的城市环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_936d43f730bf_1 : Rule :=
  ⟨"规范城市管理", "提高城市公共服务水平", ["建设文明、和谐、宜居的城市环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_936d43f730bf_1 (e : Evidence) :
    review check_936d43f730bf_1 e = .allSupported ↔ aligned check_936d43f730bf_1 e :=
  allSupported_iff check_936d43f730bf_1 e
example : tests check_936d43f730bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第一条（节选）　为规范城市道路车辆通行秩序，保障城市道路交通有序、安全、畅通，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《湖南省实施＜中华人民共和国道路交通安全法＞办法》等有关法律、法规，结合我市实际，制定本规定。
并列立法目的与制定依据
-/
def check_35bf5e19674b_1 : Rule :=
  ⟨"规范城市道路车辆通行秩序", "保障城市道路交通有序、安全、畅通", [], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《湖南省实施＜中华人民共和国道路交通安全法＞办法》等有关法律、法规"), (some "结合我市实际")⟩
theorem rule_35bf5e19674b_1 (e : Evidence) :
    review check_35bf5e19674b_1 e = .allSupported ↔ aligned check_35bf5e19674b_1 e :=
  allSupported_iff check_35bf5e19674b_1 e
example : tests check_35bf5e19674b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第一条（节选）　为了加强大围山区域生态和人文资源的保护，促进资源合理利用，实现经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_23dc8af0ed94_1 : Rule :=
  ⟨"加强大围山区域生态和人文资源的保护", "促进资源合理利用", ["实现经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_23dc8af0ed94_1 (e : Evidence) :
    review check_23dc8af0ed94_1 e = .allSupported ↔ aligned check_23dc8af0ed94_1 e :=
  allSupported_iff check_23dc8af0ed94_1 e
example : tests check_23dc8af0ed94_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第一条（节选）　为了满足居家老年人的养老服务需求，规范居家养老服务工作，促进居家养老服务健康发展，根据《中华人民共和国老年人权益保障法》《湖南省实施〈中华人民共和国老年人权益保障法〉办法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_74641ee329ee_1 : Rule :=
  ⟨"满足居家老年人的养老服务需求", "规范居家养老服务工作", ["促进居家养老服务健康发展"], (some "根据《中华人民共和国老年人权益保障法》《湖南省实施〈中华人民共和国老年人权益保障法〉办法》等法律法规"), (some "结合本市实际")⟩
theorem rule_74641ee329ee_1 (e : Evidence) :
    review check_74641ee329ee_1 e = .allSupported ↔ aligned check_74641ee329ee_1 e :=
  allSupported_iff check_74641ee329ee_1 e
example : tests check_74641ee329ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第一条（节选）　为了防范和化解社会风险，维护社会安全稳定，营造共建共治共享社会治理格局，推进平安长沙建设，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0031ec4127a1_1 : Rule :=
  ⟨"防范和化解社会风险", "维护社会安全稳定", ["营造共建共治共享社会治理格局", "推进平安长沙建设"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_0031ec4127a1_1 (e : Evidence) :
    review check_0031ec4127a1_1 e = .allSupported ↔ aligned check_0031ec4127a1_1 e :=
  allSupported_iff check_0031ec4127a1_1 e
example : tests check_0031ec4127a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文节选
第一条（节选）　为了规范本市农民集体所有土地征收补偿安置工作，保障被征地的农村集体经济组织及其成员和其他利害关系人的合法权益，根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》、《湖南省实施〈中华人民共和国土地管理法〉办法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_c5d8a3f74220_1 : Rule :=
  ⟨"规范本市农民集体所有土地征收补偿安置工作", "保障被征地的农村集体经济组织及其成员和其他利害关系人的合法权益", [], (some "根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》、《湖南省实施〈中华人民共和国土地管理法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c5d8a3f74220_1 (e : Evidence) :
    review check_c5d8a3f74220_1 e = .allSupported ↔ aligned check_c5d8a3f74220_1 e :=
  allSupported_iff check_c5d8a3f74220_1 e
example : tests check_c5d8a3f74220_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第一条（节选）　为了规范慈善活动，保障慈善活动当事人的合法权益，弘扬慈善文化，促进慈善事业发展与社会和谐，根据《中华人民共和国公益事业捐赠法》和《湖南省募捐条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_34afc8529bbb_1 : Rule :=
  ⟨"规范慈善活动", "保障慈善活动当事人的合法权益", ["弘扬慈善文化", "促进慈善事业发展与社会和谐"], (some "根据《中华人民共和国公益事业捐赠法》和《湖南省募捐条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_34afc8529bbb_1 (e : Evidence) :
    review check_34afc8529bbb_1 e = .allSupported ↔ aligned check_34afc8529bbb_1 e :=
  allSupported_iff check_34afc8529bbb_1 e
example : tests check_34afc8529bbb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排放污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》、《湖南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_007f4facfc71_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排放污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、《湖南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_007f4facfc71_1 (e : Evidence) :
    review check_007f4facfc71_1 e = .allSupported ↔ aligned check_007f4facfc71_1 e :=
  allSupported_iff check_007f4facfc71_1 e
example : tests check_007f4facfc71_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第一条（节选）　为加强株树桥水库饮用水水源保护，防治水污染，保障城市饮水安全，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d35091af297d_1 : Rule :=
  ⟨"加强株树桥水库饮用水水源保护", "防治水污染", ["保障城市饮水安全"], (some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d35091af297d_1 (e : Evidence) :
    review check_d35091af297d_1 e = .allSupported ↔ aligned check_d35091af297d_1 e :=
  allSupported_iff check_d35091af297d_1 e
example : tests check_d35091af297d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》《湖南省档案管理条例》等有关法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d59dc1d78fec_1 : Rule :=
  ⟨"加强档案管理", "规范档案收集、整理工作", ["有效保护和利用档案", "提高档案信息化建设水平"], (some "根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》《湖南省档案管理条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d59dc1d78fec_1 (e : Evidence) :
    review check_d59dc1d78fec_1 e = .allSupported ↔ aligned check_d59dc1d78fec_1 e :=
  allSupported_iff check_d59dc1d78fec_1 e
example : tests check_d59dc1d78fec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，满足殡葬服务需求，促进社会主义精神文明和生态文明建设，根据国务院《殡葬管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7017398b2769_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["满足殡葬服务需求", "促进社会主义精神文明和生态文明建设"], (some "根据国务院《殡葬管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_7017398b2769_1 (e : Evidence) :
    review check_7017398b2769_1 e = .allSupported ↔ aligned check_7017398b2769_1 e :=
  allSupported_iff check_7017398b2769_1 e
example : tests check_7017398b2769_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第一条（节选）　为了加强水资源管理，合理开发、利用、节约和保护水资源，发挥水资源的综合效益，加快节水型社会建设，实现水资源的可持续利用，维护生态系统平衡，根据《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_93c037c72ffe_1 : Rule :=
  ⟨"加强水资源管理", "合理开发、利用、节约和保护水资源", ["发挥水资源的综合效益", "加快节水型社会建设", "实现水资源的可持续利用", "维护生态系统平衡"], (some "根据《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_93c037c72ffe_1 (e : Evidence) :
    review check_93c037c72ffe_1 e = .allSupported ↔ aligned check_93c037c72ffe_1 e :=
  allSupported_iff check_93c037c72ffe_1 e
example : tests check_93c037c72ffe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第一条（节选）　为了加强对沩山风景名胜区的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》等有关法律、法规的规定，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_169b04385274_1 : Rule :=
  ⟨"加强对沩山风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》等有关法律、法规的规定"), (some "结合实际")⟩
theorem rule_169b04385274_1 (e : Evidence) :
    review check_169b04385274_1 e = .allSupported ↔ aligned check_169b04385274_1 e :=
  allSupported_iff check_169b04385274_1 e
example : tests check_169b04385274_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第一条（节选）　为了防治长沙市湘江流域水污染，保护和改善水环境，保障饮用水安全和公众健康，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《湖南省湘江保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f541893adba_1 : Rule :=
  ⟨"防治长沙市湘江流域水污染", "保护和改善水环境", ["保障饮用水安全和公众健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《湖南省湘江保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_4f541893adba_1 (e : Evidence) :
    review check_4f541893adba_1 e = .allSupported ↔ aligned check_4f541893adba_1 e :=
  allSupported_iff check_4f541893adba_1 e
example : tests check_4f541893adba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第一条（节选）　为加强对灰汤地热资源的保护，保障灰汤地热资源的合理开发和持续利用，根据《中华人民共和国矿产资源法》、《中华人民共和国水法》、《中华人民共和国矿产资源法实施细则》、《湖南省矿产资源管理条例》及其他相关法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_6e79316bbad8_1 : Rule :=
  ⟨"加强对灰汤地热资源的保护", "保障灰汤地热资源的合理开发和持续利用", [], (some "根据《中华人民共和国矿产资源法》、《中华人民共和国水法》、《中华人民共和国矿产资源法实施细则》、《湖南省矿产资源管理条例》及其他相关法律、法规"), none⟩
theorem rule_6e79316bbad8_1 (e : Evidence) :
    review check_6e79316bbad8_1 e = .allSupported ↔ aligned check_6e79316bbad8_1 e :=
  allSupported_iff check_6e79316bbad8_1 e
example : tests check_6e79316bbad8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第一条（节选）　为了加强对炭河里遗址的保护，继承和弘扬优秀历史文化，发挥文化遗产在经济社会发展中的作用，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe561022b93d_1 : Rule :=
  ⟨"加强对炭河里遗址的保护", "继承和弘扬优秀历史文化", ["发挥文化遗产在经济社会发展中的作用"], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fe561022b93d_1 (e : Evidence) :
    review check_fe561022b93d_1 e = .allSupported ↔ aligned check_fe561022b93d_1 e :=
  allSupported_iff check_fe561022b93d_1 e
example : tests check_fe561022b93d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应和安全，维护燃气用户和燃气经营企业的合法权益，促进燃气事业健康发展，根据《城镇燃气管理条例》《湖南省燃气管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a17f0c8551a5_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应和安全", ["维护燃气用户和燃气经营企业的合法权益", "促进燃气事业健康发展"], (some "根据《城镇燃气管理条例》《湖南省燃气管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a17f0c8551a5_1 (e : Evidence) :
    review check_a17f0c8551a5_1 e = .allSupported ↔ aligned check_a17f0c8551a5_1 e :=
  allSupported_iff check_a17f0c8551a5_1 e
example : tests check_a17f0c8551a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第一条（节选）　为了规范本市生活垃圾管理，提升生活垃圾减量化、资源化、无害化水平，改善人居环境，推进生态文明建设，保障经济社会可持续发展，根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a13eacbc090_1 : Rule :=
  ⟨"规范本市生活垃圾管理", "提升生活垃圾减量化、资源化、无害化水平", ["改善人居环境", "推进生态文明建设", "保障经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、国务院《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9a13eacbc090_1 (e : Evidence) :
    review check_9a13eacbc090_1 e = .allSupported ↔ aligned check_9a13eacbc090_1 e :=
  allSupported_iff check_9a13eacbc090_1 e
example : tests check_9a13eacbc090_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第一条（节选）　为了规范和促进自动驾驶汽车创新应用，维护道路交通安全，推动自动驾驶汽车产业高质量发展，促进智慧交通和智慧城市建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f34282a3343_1 : Rule :=
  ⟨"规范和促进自动驾驶汽车创新应用", "维护道路交通安全", ["推动自动驾驶汽车产业高质量发展", "促进智慧交通和智慧城市建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4f34282a3343_1 (e : Evidence) :
    review check_4f34282a3343_1 e = .allSupported ↔ aligned check_4f34282a3343_1 e :=
  allSupported_iff check_4f34282a3343_1 e
example : tests check_4f34282a3343_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第一条（节选）　为加强行政执法监督工作，促进依法行政，保护公民、法人和其他组织的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad31adc68c0c_1 : Rule :=
  ⟨"加强行政执法监督工作", "促进依法行政", ["保护公民、法人和其他组织的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ad31adc68c0c_1 (e : Evidence) :
    review check_ad31adc68c0c_1 e = .allSupported ↔ aligned check_ad31adc68c0c_1 e :=
  allSupported_iff check_ad31adc68c0c_1 e
example : tests check_ad31adc68c0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第一条（节选）　为了促进轨道交通发展，加强轨道交通管理，保障轨道交通建设的顺利进行和安全运营，维护乘客、建设和运营单位、利益相关人的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_22e2bec29548_1 : Rule :=
  ⟨"促进轨道交通发展", "加强轨道交通管理", ["保障轨道交通建设的顺利进行和安全运营", "维护乘客、建设和运营单位、利益相关人的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_22e2bec29548_1 (e : Evidence) :
    review check_22e2bec29548_1 e = .allSupported ↔ aligned check_22e2bec29548_1 e :=
  allSupported_iff check_22e2bec29548_1 e
example : tests check_22e2bec29548_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec3a5f5e
原文节选
第一条（节选）　为了防治餐饮业油烟污染，改善大气环境质量，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》、《湖南省大气污染防治条例》、《湖南省城市综合管理条例》等有关法律、法规规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_50fd231f0d79_1 : Rule :=
  ⟨"防治餐饮业油烟污染", "改善大气环境质量", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《湖南省大气污染防治条例》、《湖南省城市综合管理条例》等有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_50fd231f0d79_1 (e : Evidence) :
    review check_50fd231f0d79_1 e = .allSupported ↔ aligned check_50fd231f0d79_1 e :=
  allSupported_iff check_50fd231f0d79_1 e
example : tests check_50fd231f0d79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第一条（节选）　为加强对长沙铜官窑遗址的保护，继承和弘扬优秀历史文化，发挥文化遗产在经济社会发展中的作用，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_ccf8c61819f7_1 : Rule :=
  ⟨"加强对长沙铜官窑遗址的保护", "继承和弘扬优秀历史文化", ["发挥文化遗产在经济社会发展中的作用"], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等法律、法规"), (some "结合实际")⟩
theorem rule_ccf8c61819f7_1 (e : Evidence) :
    review check_ccf8c61819f7_1 e = .allSupported ↔ aligned check_ccf8c61819f7_1 e :=
  allSupported_iff check_ccf8c61819f7_1 e
example : tests check_ccf8c61819f7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
