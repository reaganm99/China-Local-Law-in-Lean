import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第一条（节选）　为了加强停车管理，引导文明规范停车，改善道路交通状况，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7604100afbcc_1 : Rule :=
  ⟨"加强停车管理", "引导文明规范停车", ["改善道路交通状况"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_7604100afbcc_1 (e : Evidence) :
    review check_7604100afbcc_1 e = .allSupported ↔ aligned check_7604100afbcc_1 e :=
  allSupported_iff check_7604100afbcc_1 e
example : tests check_7604100afbcc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，推进法治泰安建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《山东省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_deea71102baa_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "推进法治泰安建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《山东省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_deea71102baa_1 (e : Evidence) :
    review check_deea71102baa_1 e = .allSupported ↔ aligned check_deea71102baa_1 e :=
  allSupported_iff check_deea71102baa_1 e
example : tests check_deea71102baa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第一条（节选）　为了加强对大汶口文化遗址的保护，传承优秀历史文化，促进科学研究和合理利用，增强历史自觉、坚定文化自信，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》、《山东省文物保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_99aad82d84eb_1 : Rule :=
  ⟨"加强对大汶口文化遗址的保护", "传承优秀历史文化", ["促进科学研究和合理利用", "增强历史自觉、坚定文化自信"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》、《山东省文物保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_99aad82d84eb_1 (e : Evidence) :
    review check_99aad82d84eb_1 e = .allSupported ↔ aligned check_99aad82d84eb_1 e :=
  allSupported_iff check_99aad82d84eb_1 e
example : tests check_99aad82d84eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第一条（节选）　为了加强大运河文化遗产的保护、传承和利用，发挥大运河文化遗产在区域经济社会发展中的作用，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac8b46ac042b_1 : Rule :=
  ⟨"加强大运河文化遗产的保护、传承和利用", "发挥大运河文化遗产在区域经济社会发展中的作用", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ac8b46ac042b_1 (e : Evidence) :
    review check_ac8b46ac042b_1 e = .allSupported ↔ aligned check_ac8b46ac042b_1 e :=
  allSupported_iff check_ac8b46ac042b_1 e
example : tests check_ac8b46ac042b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第一条（节选）　为了积极应对人口老龄化，规范居家和社区养老服务，满足老年人多样化、多层次养老服务需求，根据《中华人民共和国老年人权益保障法》、《山东省养老服务条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_640fdb30557a_1 : Rule :=
  ⟨"积极应对人口老龄化", "规范居家和社区养老服务", ["满足老年人多样化、多层次养老服务需求"], (some "根据《中华人民共和国老年人权益保障法》、《山东省养老服务条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_640fdb30557a_1 (e : Evidence) :
    review check_640fdb30557a_1 e = .allSupported ↔ aligned check_640fdb30557a_1 e :=
  allSupported_iff check_640fdb30557a_1 e
example : tests check_640fdb30557a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，弘扬志愿服务精神，保障志愿者、志愿服务组织、志愿服务对象的合法权益，促进志愿服务事业发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bac16612ad55_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "弘扬志愿服务精神", ["保障志愿者、志愿服务组织、志愿服务对象的合法权益", "促进志愿服务事业发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_bac16612ad55_1 (e : Evidence) :
    review check_bac16612ad55_1 e = .allSupported ↔ aligned check_bac16612ad55_1 e :=
  allSupported_iff check_bac16612ad55_1 e
example : tests check_bac16612ad55_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第一条（节选）　为加强户外广告设施和招牌设置管理，营造规范有序、整洁优美的城乡环境，促进广告业健康有序发展，根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_95b86cd61084_1 : Rule :=
  ⟨"加强户外广告设施和招牌设置管理", "营造规范有序、整洁优美的城乡环境", ["促进广告业健康有序发展"], (some "根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_95b86cd61084_1 (e : Evidence) :
    review check_95b86cd61084_1 e = .allSupported ↔ aligned check_95b86cd61084_1 e :=
  allSupported_iff check_95b86cd61084_1 e
example : tests check_95b86cd61084_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，继承和发扬中华传统美德，加强新时代公民道德建设，促进和提高公民道德水准、文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b547e52de0d2_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "继承和发扬中华传统美德", ["加强新时代公民道德建设", "促进和提高公民道德水准、文明素养和社会文明程度"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b547e52de0d2_1 (e : Evidence) :
    review check_b547e52de0d2_1 e = .allSupported ↔ aligned check_b547e52de0d2_1 e :=
  allSupported_iff check_b547e52de0d2_1 e
example : tests check_b547e52de0d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第一条（节选）　为推动工业产业高端化、智能化、绿色化融合发展，促进工业体系优化升级，加快推进新型工业化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_54774c10cd03_1 : Rule :=
  ⟨"推动工业产业高端化、智能化、绿色化融合发展", "促进工业体系优化升级", ["加快推进新型工业化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_54774c10cd03_1 (e : Evidence) :
    review check_54774c10cd03_1 e = .allSupported ↔ aligned check_54774c10cd03_1 e :=
  allSupported_iff check_54774c10cd03_1 e
example : tests check_54774c10cd03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第一条（节选）　为了加强水资源保护管理，提高水资源集约节约安全利用水平，促进水生态文明建设，推动黄河流域生态保护和高质量发展，根据《中华人民共和国水法》《中华人民共和国黄河保护法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8bb4b746ed3_1 : Rule :=
  ⟨"加强水资源保护管理", "提高水资源集约节约安全利用水平", ["促进水生态文明建设", "推动黄河流域生态保护和高质量发展"], (some "根据《中华人民共和国水法》《中华人民共和国黄河保护法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f8bb4b746ed3_1 (e : Evidence) :
    review check_f8bb4b746ed3_1 e = .allSupported ↔ aligned check_f8bb4b746ed3_1 e :=
  allSupported_iff check_f8bb4b746ed3_1 e
example : tests check_f8bb4b746ed3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第一条（节选）　为了加强城乡生活垃圾分类管理，保护和改善城乡生态环境，保障公众健康，维护生态安全，实现生活垃圾的源头减量、无害化处理和资源化利用，根据《中华人民共和国生态环境法典》《山东省生活垃圾管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b36fc171dda_1 : Rule :=
  ⟨"加强城乡生活垃圾分类管理", "保护和改善城乡生态环境", ["保障公众健康", "维护生态安全", "实现生活垃圾的源头减量、无害化处理和资源化利用"], (some "根据《中华人民共和国生态环境法典》《山东省生活垃圾管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0b36fc171dda_1 (e : Evidence) :
    review check_0b36fc171dda_1 e = .allSupported ↔ aligned check_0b36fc171dda_1 e :=
  allSupported_iff check_0b36fc171dda_1 e
example : tests check_0b36fc171dda_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第一条（节选）　为加强泰山风景名胜区（以下简称泰山景区）生态保护，推进生态文明建设，实现泰山生态良性循环和可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d28ef99fd9b_1 : Rule :=
  ⟨"加强泰山风景名胜区（以下简称泰山景区）生态保护", "推进生态文明建设", ["实现泰山生态良性循环和可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5d28ef99fd9b_1 (e : Evidence) :
    review check_5d28ef99fd9b_1 e = .allSupported ↔ aligned check_5d28ef99fd9b_1 e :=
  allSupported_iff check_5d28ef99fd9b_1 e
example : tests check_5d28ef99fd9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
