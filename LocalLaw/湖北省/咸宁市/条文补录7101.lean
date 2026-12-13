import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，健全地方立法制度，提高立法质量和效率，发挥立法的引领、推动、规范、保障作用，全面推进依法治市，根据《中华人民共和国立法法》《湖北省人民代表大会及其常务委员会立法条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2c60e2ae236_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "健全地方立法制度", ["提高立法质量和效率", "发挥立法的引领、推动、规范、保障作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》《湖北省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e2c60e2ae236_1 (e : Evidence) :
    review check_e2c60e2ae236_1 e = .allSupported ↔ aligned check_e2c60e2ae236_1 e :=
  allSupported_iff check_e2c60e2ae236_1 e
example : tests check_e2c60e2ae236_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第一条（节选）　为了规范和加强农村生活垃圾治理，保护和改善农村人居环境，推进美丽乡村和生态文明建设，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e8ce9ade0f5_1 : Rule :=
  ⟨"规范和加强农村生活垃圾治理", "保护和改善农村人居环境", ["推进美丽乡村和生态文明建设"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1e8ce9ade0f5_1 (e : Evidence) :
    review check_1e8ce9ade0f5_1 e = .allSupported ↔ aligned check_1e8ce9ade0f5_1 e :=
  allSupported_iff check_1e8ce9ade0f5_1 e
example : tests check_1e8ce9ade0f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第一条（节选）　为了加强古桂花树保护管理，传承历史文化，促进生态文明建设，根据《中华人民共和国森林法》《城市绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1d395759dc42_1 : Rule :=
  ⟨"加强古桂花树保护管理", "传承历史文化", ["促进生态文明建设"], (some "根据《中华人民共和国森林法》《城市绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1d395759dc42_1 (e : Evidence) :
    review check_1d395759dc42_1 e = .allSupported ↔ aligned check_1d395759dc42_1 e :=
  allSupported_iff check_1d395759dc42_1 e
example : tests check_1d395759dc42_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第一条（节选）　为了加强古民居保护，传承优秀传统文化，根据《中华人民共和国文物保护法》、《中华人民共和国城乡规划法》、《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d2cb3a6c9dc7_1 : Rule :=
  ⟨"加强古民居保护", "传承优秀传统文化", [], (some "根据《中华人民共和国文物保护法》、《中华人民共和国城乡规划法》、《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d2cb3a6c9dc7_1 (e : Evidence) :
    review check_d2cb3a6c9dc7_1 e = .allSupported ↔ aligned check_d2cb3a6c9dc7_1 e :=
  allSupported_iff check_d2cb3a6c9dc7_1 e
example : tests check_d2cb3a6c9dc7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第一条（节选）　为了加强地热资源保护，保障地热资源的科学、合理开采和可持续利用，根据《中华人民共和国矿产资源法》、《中华人民共和国水法》、《中华人民共和国环境保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_78057e6cea68_1 : Rule :=
  ⟨"加强地热资源保护", "保障地热资源的科学、合理开采和可持续利用", [], (some "根据《中华人民共和国矿产资源法》、《中华人民共和国水法》、《中华人民共和国环境保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_78057e6cea68_1 (e : Evidence) :
    review check_78057e6cea68_1 e = .allSupported ↔ aligned check_78057e6cea68_1 e :=
  allSupported_iff check_78057e6cea68_1 e
example : tests check_78057e6cea68_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第一条（节选）　为了规范既有住宅加装电梯工作，完善既有住宅使用功能，提升居民生活品质，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d9457914818a_1 : Rule :=
  ⟨"规范既有住宅加装电梯工作", "完善既有住宅使用功能", ["提升居民生活品质"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d9457914818a_1 (e : Evidence) :
    review check_d9457914818a_1 e = .allSupported ↔ aligned check_d9457914818a_1 e :=
  allSupported_iff check_d9457914818a_1 e
example : tests check_d9457914818a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第一条（节选）　为了加强淦河保护，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国长江保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a89886fb643f_1 : Rule :=
  ⟨"加强淦河保护", "促进生态文明建设", ["实现人与自然和谐共生"], (some "根据《中华人民共和国长江保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a89886fb643f_1 (e : Evidence) :
    review check_a89886fb643f_1 e = .allSupported ↔ aligned check_a89886fb643f_1 e :=
  allSupported_iff check_a89886fb643f_1 e
example : tests check_a89886fb643f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第一条（节选）　为了保护和修复西凉湖生态环境，防止湖泊面积、容积减少和水质污染，保障湖泊功能，推进流域综合治理和统筹发展，根据《中华人民共和国环境保护法》《中华人民共和国长江保护法》《湖北省湖泊保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d9d13e4a2565_1 : Rule :=
  ⟨"保护和修复西凉湖生态环境", "防止湖泊面积、容积减少和水质污染", ["保障湖泊功能", "推进流域综合治理和统筹发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国长江保护法》《湖北省湖泊保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d9d13e4a2565_1 (e : Evidence) :
    review check_d9d13e4a2565_1 e = .allSupported ↔ aligned check_d9d13e4a2565_1 e :=
  allSupported_iff check_d9d13e4a2565_1 e
example : tests check_d9d13e4a2565_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第一条（节选）　为了保护和改善陆水流域生态环境，合理利用水资源，防治水污染，促进流域经济社会可持续发展，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国长江保护法》《湖北省水污染防治条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f9ed77475b2_1 : Rule :=
  ⟨"保护和改善陆水流域生态环境", "合理利用水资源", ["防治水污染", "促进流域经济社会可持续发展", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国长江保护法》《湖北省水污染防治条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_4f9ed77475b2_1 (e : Evidence) :
    review check_4f9ed77475b2_1 e = .allSupported ↔ aligned check_4f9ed77475b2_1 e :=
  allSupported_iff check_4f9ed77475b2_1 e
example : tests check_4f9ed77475b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
