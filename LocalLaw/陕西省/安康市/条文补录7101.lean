import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第一条（节选）　为了加强安康市12345政务服务便民热线（以下简称12345热线）建设与管理，规范诉求活动，提升政务服务质效和社会治理水平，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_59eb8441898c_1 : Rule :=
  ⟨"加强安康市12345政务服务便民热线（以下简称12345热线）建设与管理", "规范诉求活动", ["提升政务服务质效和社会治理水平"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_59eb8441898c_1 (e : Evidence) :
    review check_59eb8441898c_1 e = .allSupported ↔ aligned check_59eb8441898c_1 e :=
  allSupported_iff check_59eb8441898c_1 e
example : tests check_59eb8441898c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第一条（节选）　为了加强新时代中小学劳动教育，构建德智体美劳全面培养的教育体系，促进中小学生全面发展，根据《中华人民共和国教育法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5861900f2674_1 : Rule :=
  ⟨"加强新时代中小学劳动教育", "构建德智体美劳全面培养的教育体系", ["促进中小学生全面发展"], (some "根据《中华人民共和国教育法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_5861900f2674_1 (e : Evidence) :
    review check_5861900f2674_1 e = .allSupported ↔ aligned check_5861900f2674_1 e :=
  allSupported_iff check_5861900f2674_1 e
example : tests check_5861900f2674_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第一条（节选）　为了加强历史文化街区的保护和利用，传承优秀历史文化遗产，促进城乡建设和历史文化融合发展，根据《中华人民共和国城乡规划法》、《历史文化名城名镇名村保护条例》和《陕西省历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_32044757cabb_1 : Rule :=
  ⟨"加强历史文化街区的保护和利用", "传承优秀历史文化遗产", ["促进城乡建设和历史文化融合发展"], (some "根据《中华人民共和国城乡规划法》、《历史文化名城名镇名村保护条例》和《陕西省历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_32044757cabb_1 (e : Evidence) :
    review check_32044757cabb_1 e = .allSupported ↔ aligned check_32044757cabb_1 e :=
  allSupported_iff check_32044757cabb_1 e
example : tests check_32044757cabb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第一条（节选）　为了规范本市地方立法活动，推进地方治理体系建设，确保地方立法质量，保证宪法、法律和行政法规的实施，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《陕西省地方立法条例》和有关法律，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ecba978946f_1 : Rule :=
  ⟨"规范本市地方立法活动", "推进地方治理体系建设", ["确保地方立法质量", "保证宪法、法律和行政法规的实施"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《陕西省地方立法条例》和有关法律"), (some "结合本市实际")⟩
theorem rule_3ecba978946f_1 (e : Evidence) :
    review check_3ecba978946f_1 e = .allSupported ↔ aligned check_3ecba978946f_1 e :=
  allSupported_iff check_3ecba978946f_1 e
example : tests check_3ecba978946f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第一条（节选）　为了加强对城市排水与污水处理的管理，保障排水与污水处理设施安全运行，防治城市内涝，保障城市安全，保护生态环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9aef9bf942a0_1 : Rule :=
  ⟨"加强对城市排水与污水处理的管理", "保障排水与污水处理设施安全运行", ["防治城市内涝", "保障城市安全", "保护生态环境"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_9aef9bf942a0_1 (e : Evidence) :
    review check_9aef9bf942a0_1 e = .allSupported ↔ aligned check_9aef9bf942a0_1 e :=
  allSupported_iff check_9aef9bf942a0_1 e
example : tests check_9aef9bf942a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第一条（节选）　为了规范和促进居家养老服务，满足老年人居家养老服务需求，推动养老服务高质量发展，根据《中华人民共和国老年人权益保障法》、《陕西省养老服务条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b9186209e1a_1 : Rule :=
  ⟨"规范和促进居家养老服务", "满足老年人居家养老服务需求", ["推动养老服务高质量发展"], (some "根据《中华人民共和国老年人权益保障法》、《陕西省养老服务条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_7b9186209e1a_1 (e : Evidence) :
    review check_7b9186209e1a_1 e = .allSupported ↔ aligned check_7b9186209e1a_1 e :=
  allSupported_iff check_7b9186209e1a_1 e
example : tests check_7b9186209e1a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第一条（节选）　为了规范户外广告设施和牌匾标识设置管理，合理利用城市空间资源，保护城市景观风貌，根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》《陕西省城市市容环境卫生条例》和《陕西省城市公共空间管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_551502af1f56_1 : Rule :=
  ⟨"规范户外广告设施和牌匾标识设置管理", "合理利用城市空间资源", ["保护城市景观风貌"], (some "根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》《陕西省城市市容环境卫生条例》和《陕西省城市公共空间管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_551502af1f56_1 (e : Evidence) :
    review check_551502af1f56_1 e = .allSupported ↔ aligned check_551502af1f56_1 e :=
  allSupported_iff check_551502af1f56_1 e
example : tests check_551502af1f56_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第一条（节选）　为了保护汉江流域水质，防治水污染，保障国家南水北调中线工程和本省引汉济渭工程水源水质安全，促进汉江流域协同发展，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cd8b0bce80e4_1 : Rule :=
  ⟨"保护汉江流域水质", "防治水污染", ["保障国家南水北调中线工程和本省引汉济渭工程水源水质安全", "促进汉江流域协同发展", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等相关法律法规"), (some "结合本市实际")⟩
theorem rule_cd8b0bce80e4_1 (e : Evidence) :
    review check_cd8b0bce80e4_1 e = .allSupported ↔ aligned check_cd8b0bce80e4_1 e :=
  allSupported_iff check_cd8b0bce80e4_1 e
example : tests check_cd8b0bce80e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第一条（节选）　为保护传承发展汉调二黄艺术，推动本土优秀传统文化创造性转化、创新性发展，促进社会主义精神文明建设，根据《中华人民共和国非物质文化遗产法》《中华人民共和国公共文化服务保障法》《陕西省非物质文化遗产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5b9ac36e4944_1 : Rule :=
  ⟨"保护传承发展汉调二黄艺术", "推动本土优秀传统文化创造性转化、创新性发展", ["促进社会主义精神文明建设"], (some "根据《中华人民共和国非物质文化遗产法》《中华人民共和国公共文化服务保障法》《陕西省非物质文化遗产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5b9ac36e4944_1 (e : Evidence) :
    review check_5b9ac36e4944_1 e = .allSupported ↔ aligned check_5b9ac36e4944_1 e :=
  allSupported_iff check_5b9ac36e4944_1 e
example : tests check_5b9ac36e4944_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第一条（节选）　为加强河道管理，确保河道行洪畅通和南水北调中线工程水源安全，发挥河道的综合效益，根据《中华人民共和国水法》、《中华人民共和国河道管理条例》和《陕西省河道管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_37668a2b39dc_1 : Rule :=
  ⟨"加强河道管理", "确保河道行洪畅通和南水北调中线工程水源安全", ["发挥河道的综合效益"], (some "根据《中华人民共和国水法》、《中华人民共和国河道管理条例》和《陕西省河道管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_37668a2b39dc_1 (e : Evidence) :
    review check_37668a2b39dc_1 e = .allSupported ↔ aligned check_37668a2b39dc_1 e :=
  allSupported_iff check_37668a2b39dc_1 e
example : tests check_37668a2b39dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第一条（节选）　为了构建党建引领社区治理框架下的物业服务管理体系，规范物业服务与管理活动，维护物业活动各方合法权益，营造安全、文明、和谐的生活环境，根据《中华人民共和国民法典》《陕西省物业服务管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_653562bb8a03_1 : Rule :=
  ⟨"构建党建引领社区治理框架下的物业服务管理体系", "规范物业服务与管理活动", ["维护物业活动各方合法权益", "营造安全、文明、和谐的生活环境"], (some "根据《中华人民共和国民法典》《陕西省物业服务管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_653562bb8a03_1 (e : Evidence) :
    review check_653562bb8a03_1 e = .allSupported ↔ aligned check_653562bb8a03_1 e :=
  allSupported_iff check_653562bb8a03_1 e
example : tests check_653562bb8a03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第一条（节选）　为了有效保护和合理开发利用生态旅游资源，促进本市生态旅游高质量发展，根据《中华人民共和国旅游法》、《陕西省旅游条例》和《陕西省秦岭生态环境保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4bfbf97d6eb8_1 : Rule :=
  ⟨"有效保护和合理开发利用生态旅游资源", "促进本市生态旅游高质量发展", [], (some "根据《中华人民共和国旅游法》、《陕西省旅游条例》和《陕西省秦岭生态环境保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4bfbf97d6eb8_1 (e : Evidence) :
    review check_4bfbf97d6eb8_1 e = .allSupported ↔ aligned check_4bfbf97d6eb8_1 e :=
  allSupported_iff check_4bfbf97d6eb8_1 e
example : tests check_4bfbf97d6eb8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第一条（节选）　为了有效保护、合理利用和科学管理硒资源，促进硒产业可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb192b0190a6_1 : Rule :=
  ⟨"有效保护、合理利用和科学管理硒资源", "促进硒产业可持续发展", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_cb192b0190a6_1 (e : Evidence) :
    review check_cb192b0190a6_1 e = .allSupported ↔ aligned check_cb192b0190a6_1 e :=
  allSupported_iff check_cb192b0190a6_1 e
example : tests check_cb192b0190a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第一条（节选）　为了加强红色文化遗存的保护、管理、传承和利用，加强爱国主义和革命传统教育，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》、《陕西省革命文物保护利用条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_279066df337a_1 : Rule :=
  ⟨"加强红色文化遗存的保护、管理、传承和利用", "加强爱国主义和革命传统教育", ["培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》、《陕西省革命文物保护利用条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_279066df337a_1 (e : Evidence) :
    review check_279066df337a_1 e = .allSupported ↔ aligned check_279066df337a_1 e :=
  allSupported_iff check_279066df337a_1 e
example : tests check_279066df337a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文节选
第一条（节选）　为了规范街道居民议事工作，保障街道居民参与街道公共事务管理和监督，发展全过程人民民主，根据《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f027bfb22b4c_1 : Rule :=
  ⟨"规范街道居民议事工作", "保障街道居民参与街道公共事务管理和监督", ["发展全过程人民民主"], (some "根据《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》"), (some "结合本市实际")⟩
theorem rule_f027bfb22b4c_1 (e : Evidence) :
    review check_f027bfb22b4c_1 e = .allSupported ↔ aligned check_f027bfb22b4c_1 e :=
  allSupported_iff check_f027bfb22b4c_1 e
example : tests check_f027bfb22b4c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
