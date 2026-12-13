import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第一条（节选）　为了加强绍兴会稽山古香榧群的保护，传承重要农业文化遗产，促进可持续发展，根据《中华人民共和国森林法》《浙江省森林管理条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f2245953167f_1 : Rule :=
  ⟨"加强绍兴会稽山古香榧群的保护", "传承重要农业文化遗产", ["促进可持续发展"], (some "根据《中华人民共和国森林法》《浙江省森林管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f2245953167f_1 (e : Evidence) :
    review check_f2245953167f_1 e = .allSupported ↔ aligned check_f2245953167f_1 e :=
  allSupported_iff check_f2245953167f_1 e
example : tests check_f2245953167f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第一条（节选）　为了保护和利用绍兴古城，继承优秀历史文化遗产，促进可持续发展，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》《浙江省历史文化名城名镇名村保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d94837381a7b_1 : Rule :=
  ⟨"保护和利用绍兴古城", "继承优秀历史文化遗产", ["促进可持续发展"], (some "根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》《浙江省历史文化名城名镇名村保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_d94837381a7b_1 (e : Evidence) :
    review check_d94837381a7b_1 e = .allSupported ↔ aligned check_d94837381a7b_1 e :=
  allSupported_iff check_d94837381a7b_1 e
example : tests check_d94837381a7b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，保证地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1d643f0b43b8_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["保证地方立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_1d643f0b43b8_1 (e : Evidence) :
    review check_1d643f0b43b8_1 e = .allSupported ↔ aligned check_1d643f0b43b8_1 e :=
  allSupported_iff check_1d643f0b43b8_1 e
example : tests check_1d643f0b43b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第一条（节选）　为了加强城市轨道交通管理，保障城市轨道交通建设和运营安全，维护各方合法权益，促进城市轨道交通事业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1cd8e404c84f_1 : Rule :=
  ⟨"加强城市轨道交通管理", "保障城市轨道交通建设和运营安全", ["维护各方合法权益", "促进城市轨道交通事业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1cd8e404c84f_1 (e : Evidence) :
    review check_1cd8e404c84f_1 e = .allSupported ↔ aligned check_1cd8e404c84f_1 e :=
  allSupported_iff check_1cd8e404c84f_1 e
example : tests check_1cd8e404c84f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第一条（节选）　为保护和改善大气环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》《浙江省大气污染防治条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_94a8a79196ed_1 : Rule :=
  ⟨"保护和改善大气环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《浙江省大气污染防治条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_94a8a79196ed_1 (e : Evidence) :
    review check_94a8a79196ed_1 e = .allSupported ↔ aligned check_94a8a79196ed_1 e :=
  allSupported_iff check_94a8a79196ed_1 e
example : tests check_94a8a79196ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第一条（节选）　为了加强大运河世界文化遗产的保护，促进大运河文化保护传承利用，根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_635aa00eeb3c_1 : Rule :=
  ⟨"加强大运河世界文化遗产的保护", "促进大运河文化保护传承利用", [], (some "根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_635aa00eeb3c_1 (e : Evidence) :
    review check_635aa00eeb3c_1 e = .allSupported ↔ aligned check_635aa00eeb3c_1 e :=
  allSupported_iff check_635aa00eeb3c_1 e
example : tests check_635aa00eeb3c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第一条（节选）　为了促进居家养老服务高质量发展，满足居家老年人的养老服务需求，根据《中华人民共和国老年人权益保障法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_289913d1a614_1 : Rule :=
  ⟨"促进居家养老服务高质量发展", "满足居家老年人的养老服务需求", [], (some "根据《中华人民共和国老年人权益保障法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_289913d1a614_1 (e : Evidence) :
    review check_289913d1a614_1 e = .allSupported ↔ aligned check_289913d1a614_1 e :=
  allSupported_iff check_289913d1a614_1 e
example : tests check_289913d1a614_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、优美、文明、宜居的城市环境，根据国务院《城市市容和环境卫生管理条例》《浙江省城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_a1d6f6b3aecc_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、优美、文明、宜居的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》《浙江省城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a1d6f6b3aecc_1 (e : Evidence) :
    review check_a1d6f6b3aecc_1 e = .allSupported ↔ aligned check_a1d6f6b3aecc_1 e :=
  allSupported_iff check_a1d6f6b3aecc_1 e
example : tests check_a1d6f6b3aecc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第一条（节选）　为了规范村庄规划建设活动，协调空间布局，完善基础设施和公共服务设施配置，提升村庄人居环境，根据《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bdb1d17e94fa_1 : Rule :=
  ⟨"规范村庄规划建设活动", "协调空间布局", ["完善基础设施和公共服务设施配置", "提升村庄人居环境"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_bdb1d17e94fa_1 (e : Evidence) :
    review check_bdb1d17e94fa_1 e = .allSupported ↔ aligned check_bdb1d17e94fa_1 e :=
  allSupported_iff check_bdb1d17e94fa_1 e
example : tests check_bdb1d17e94fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第一条（节选）　为了保护和管理水资源，统筹水资源、水环境、水生态治理，保障水安全，根据《中华人民共和国生态环境法典》《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_28af1bb4ab61_1 : Rule :=
  ⟨"保护和管理水资源", "统筹水资源、水环境、水生态治理", ["保障水安全"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_28af1bb4ab61_1 (e : Evidence) :
    review check_28af1bb4ab61_1 e = .allSupported ↔ aligned check_28af1bb4ab61_1 e :=
  allSupported_iff check_28af1bb4ab61_1 e
example : tests check_28af1bb4ab61_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务人和其他当事人的合法权益，根据《中华人民共和国民法典》《物业管理条例》《浙江省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c234ef54cf3c_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业服务人和其他当事人的合法权益", [], (some "根据《中华人民共和国民法典》《物业管理条例》《浙江省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c234ef54cf3c_1 (e : Evidence) :
    review check_c234ef54cf3c_1 e = .allSupported ↔ aligned check_c234ef54cf3c_1 e :=
  allSupported_iff check_c234ef54cf3c_1 e
example : tests check_c234ef54cf3c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文节选
第一条（节选）　为了加强电梯安全管理，预防电梯安全事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《浙江省特种设备安全管理条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_34aa106691ef_1 : Rule :=
  ⟨"加强电梯安全管理", "预防电梯安全事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《浙江省特种设备安全管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_34aa106691ef_1 (e : Evidence) :
    review check_34aa106691ef_1 e = .allSupported ↔ aligned check_34aa106691ef_1 e :=
  allSupported_iff check_34aa106691ef_1 e
example : tests check_34aa106691ef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第一条（节选）　为了加强知识产权全链条保护，促进知识产权创造与运用，激发全社会创新活力，推进知识产权强市建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aeebc9a1b2d1_1 : Rule :=
  ⟨"加强知识产权全链条保护", "促进知识产权创造与运用", ["激发全社会创新活力", "推进知识产权强市建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_aeebc9a1b2d1_1 (e : Evidence) :
    review check_aeebc9a1b2d1_1 e = .allSupported ↔ aligned check_aeebc9a1b2d1_1 e :=
  allSupported_iff check_aeebc9a1b2d1_1 e
example : tests check_aeebc9a1b2d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第一条（节选）　为了加强越剧的保护传承，推动优秀传统文化创造性转化、创新性发展，丰富人民群众文化生活，根据《中华人民共和国非物质文化遗产法》《浙江省非物质文化遗产保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_da67583dbcee_1 : Rule :=
  ⟨"加强越剧的保护传承", "推动优秀传统文化创造性转化、创新性发展", ["丰富人民群众文化生活"], (some "根据《中华人民共和国非物质文化遗产法》《浙江省非物质文化遗产保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_da67583dbcee_1 (e : Evidence) :
    review check_da67583dbcee_1 e = .allSupported ↔ aligned check_da67583dbcee_1 e :=
  allSupported_iff check_da67583dbcee_1 e
example : tests check_da67583dbcee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第一条（节选）　为了保护与发展绍兴老字号，提升绍兴老字号品牌价值，传承弘扬优秀传统文化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb72ebc40a63_1 : Rule :=
  ⟨"保护与发展绍兴老字号", "提升绍兴老字号品牌价值", ["传承弘扬优秀传统文化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bb72ebc40a63_1 (e : Evidence) :
    review check_bb72ebc40a63_1 e = .allSupported ↔ aligned check_bb72ebc40a63_1 e :=
  allSupported_iff check_bb72ebc40a63_1 e
example : tests check_bb72ebc40a63_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第一条（节选）　为了弘扬绍兴黄酒历史文化，传承绍兴黄酒酿制技艺，促进绍兴黄酒产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d4f9e0783da_1 : Rule :=
  ⟨"弘扬绍兴黄酒历史文化", "传承绍兴黄酒酿制技艺", ["促进绍兴黄酒产业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6d4f9e0783da_1 (e : Evidence) :
    review check_6d4f9e0783da_1 e = .allSupported ↔ aligned check_6d4f9e0783da_1 e :=
  allSupported_iff check_6d4f9e0783da_1 e
example : tests check_6d4f9e0783da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
