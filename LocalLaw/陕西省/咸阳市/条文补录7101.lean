import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第一条（节选）　为了加强东庄水库库区周边管理，依法保障东庄水库库区周边的生态安全和高质量发展，保护传承弘扬泾河流域文化，根据《中华人民共和国黄河保护法》、国务院《水库大坝安全管理条例》、《陕西省渭河保护条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_02bd70752234_1 : Rule :=
  ⟨"加强东庄水库库区周边管理", "依法保障东庄水库库区周边的生态安全和高质量发展", ["保护传承弘扬泾河流域文化"], (some "根据《中华人民共和国黄河保护法》、国务院《水库大坝安全管理条例》、《陕西省渭河保护条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_02bd70752234_1 (e : Evidence) :
    review check_02bd70752234_1 e = .allSupported ↔ aligned check_02bd70752234_1 e :=
  allSupported_iff check_02bd70752234_1 e
example : tests check_02bd70752234_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文节选
第一条（节选）　为了加强全市中小学校、幼儿园周边交通安全治理工作，保障中小学生及幼儿人身安全，根据《中华人民共和国道路交通安全法》《中华人民共和国教育法》《中华人民共和国未成年人保护法》等法律法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_c9327c69fa52_1 : Rule :=
  ⟨"加强全市中小学校、幼儿园周边交通安全治理工作", "保障中小学生及幼儿人身安全", [], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国教育法》《中华人民共和国未成年人保护法》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_c9327c69fa52_1 (e : Evidence) :
    review check_c9327c69fa52_1 e = .allSupported ↔ aligned check_c9327c69fa52_1 e :=
  allSupported_iff check_c9327c69fa52_1 e
example : tests check_c9327c69fa52_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第一条（节选）　为了规范和加强市人民代表大会常务委员会（以下简称市人大常委会）规范性文件备案审查工作，维护社会主义法制的统一和尊严，根据《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》、《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》和《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_3d27038124b3_1 : Rule :=
  ⟨"规范和加强市人民代表大会常务委员会（以下简称市人大常委会）规范性文件备案审查工作", "维护社会主义法制的统一和尊严", [], (some "根据《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》、《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》和《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》等法律法规"), (some "结合本市实际")⟩
theorem rule_3d27038124b3_1 (e : Evidence) :
    review check_3d27038124b3_1 e = .allSupported ↔ aligned check_3d27038124b3_1 e :=
  allSupported_iff check_3d27038124b3_1 e
example : tests check_3d27038124b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第一条（节选）　为了持续优化营商环境，激发市场活力，维护市场主体合法权益，提高政府政务服务水平，推动本市经济高质量发展，加快西安—咸阳一体化进程，根据国务院《优化营商环境条例》和《陕西省优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ba6611f49a4_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场活力", ["维护市场主体合法权益", "提高政府政务服务水平", "推动本市经济高质量发展", "加快西安—咸阳一体化进程"], (some "根据国务院《优化营商环境条例》和《陕西省优化营商环境条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5ba6611f49a4_1 (e : Evidence) :
    review check_5ba6611f49a4_1 e = .allSupported ↔ aligned check_5ba6611f49a4_1 e :=
  allSupported_iff check_5ba6611f49a4_1 e
example : tests check_5ba6611f49a4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第一条（节选）　为了实施创新驱动发展战略，促进科技成果转化为现实生产力，规范科技成果转化活动，发展新质生产力，推动高质量发展，根据《中华人民共和国促进科技成果转化法》《陕西省促进科技成果转化条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_736701d5a470_1 : Rule :=
  ⟨"实施创新驱动发展战略", "促进科技成果转化为现实生产力", ["规范科技成果转化活动", "发展新质生产力", "推动高质量发展"], (some "根据《中华人民共和国促进科技成果转化法》《陕西省促进科技成果转化条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_736701d5a470_1 (e : Evidence) :
    review check_736701d5a470_1 e = .allSupported ↔ aligned check_736701d5a470_1 e :=
  allSupported_iff check_736701d5a470_1 e
example : tests check_736701d5a470_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量，发挥地方立法的引领和推动作用，保证宪法、法律、行政法规和省地方性法规的实施，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《陕西省地方立法条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6cb0dcf265d9_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量", ["发挥地方立法的引领和推动作用", "保证宪法、法律、行政法规和省地方性法规的实施"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《陕西省地方立法条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6cb0dcf265d9_1 (e : Evidence) :
    review check_6cb0dcf265d9_1 e = .allSupported ↔ aligned check_6cb0dcf265d9_1 e :=
  allSupported_iff check_6cb0dcf265d9_1 e
example : tests check_6cb0dcf265d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第一条（节选）　为防治大气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进我市经济社会可持续发展，根据《中华人民共和国大气污染防治法》《中华人民共和国环境保护法》《陕西省大气污染防治条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_56768805f4ca_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进我市经济社会可持续发展"], (some "根据《中华人民共和国大气污染防治法》《中华人民共和国环境保护法》《陕西省大气污染防治条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_56768805f4ca_1 (e : Evidence) :
    review check_56768805f4ca_1 e = .allSupported ↔ aligned check_56768805f4ca_1 e :=
  allSupported_iff check_56768805f4ca_1 e
example : tests check_56768805f4ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第一条（节选）　为了加强世界文化遗产、全国重点文物保护单位大佛寺石窟的保护、管理和合理利用，传承中华民族优秀历史文化，根据《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_09534db470f8_1 : Rule :=
  ⟨"加强世界文化遗产、全国重点文物保护单位大佛寺石窟的保护、管理和合理利用", "传承中华民族优秀历史文化", [], (some "根据《中华人民共和国文物保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_09534db470f8_1 (e : Evidence) :
    review check_09534db470f8_1 e = .allSupported ↔ aligned check_09534db470f8_1 e :=
  allSupported_iff check_09534db470f8_1 e
example : tests check_09534db470f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善城乡人居环境，保障公众健康，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》国务院《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ae5fe15a34b6_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善城乡人居环境", ["保障公众健康", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》国务院《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ae5fe15a34b6_1 (e : Evidence) :
    review check_ae5fe15a34b6_1 e = .allSupported ↔ aligned check_ae5fe15a34b6_1 e :=
  allSupported_iff check_ae5fe15a34b6_1 e
example : tests check_ae5fe15a34b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第一条（节选）　为了防止秸秆露天焚烧造成大气污染，促进秸秆综合利用，保护生态环境，保障公众健康，维护公共安全，推动绿色低碳发展，根据《中华人民共和国生态环境法典》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c3614a2155ae_1 : Rule :=
  ⟨"防止秸秆露天焚烧造成大气污染", "促进秸秆综合利用", ["保护生态环境", "保障公众健康", "维护公共安全", "推动绿色低碳发展"], (some "根据《中华人民共和国生态环境法典》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c3614a2155ae_1 (e : Evidence) :
    review check_c3614a2155ae_1 e = .allSupported ↔ aligned check_c3614a2155ae_1 e :=
  allSupported_iff check_c3614a2155ae_1 e
example : tests check_c3614a2155ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强非物质文化遗产保护、保存，根据《中华人民共和国非物质文化遗产法》《陕西省非物质文化遗产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f014826b5d4c_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强非物质文化遗产保护、保存", [], (some "根据《中华人民共和国非物质文化遗产法》《陕西省非物质文化遗产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f014826b5d4c_1 (e : Evidence) :
    review check_f014826b5d4c_1 e = .allSupported ↔ aligned check_f014826b5d4c_1 e :=
  allSupported_iff check_f014826b5d4c_1 e
example : tests check_f014826b5d4c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
