import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第一条（节选）　为了优化人才发展环境，激发人才创新创业活力，构建人才友好型城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_39923fbda589_1 : Rule :=
  ⟨"优化人才发展环境", "激发人才创新创业活力", ["构建人才友好型城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_39923fbda589_1 (e : Evidence) :
    review check_39923fbda589_1 e = .allSupported ↔ aligned check_39923fbda589_1 e :=
  allSupported_iff check_39923fbda589_1 e
example : tests check_39923fbda589_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第一条（节选）　为了优化营商环境，提高政府政务服务水平，维护市场主体合法权益，激发市场主体活力，推动高质量发展，根据国务院《优化营商环境条例》《河北省优化营商环境条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc0a9c3d7703_1 : Rule :=
  ⟨"优化营商环境", "提高政府政务服务水平", ["维护市场主体合法权益", "激发市场主体活力", "推动高质量发展"], (some "根据国务院《优化营商环境条例》《河北省优化营商环境条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_cc0a9c3d7703_1 (e : Evidence) :
    review check_cc0a9c3d7703_1 e = .allSupported ↔ aligned check_cc0a9c3d7703_1 e :=
  allSupported_iff check_cc0a9c3d7703_1 e
example : tests check_cc0a9c3d7703_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第一条（节选）　为了加强停车管理，规范停车秩序，提升停车服务水平，推进宜居宜业城市建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b966712276a8_1 : Rule :=
  ⟨"加强停车管理", "规范停车秩序", ["提升停车服务水平", "推进宜居宜业城市建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b966712276a8_1 (e : Evidence) :
    review check_b966712276a8_1 e = .allSupported ↔ aligned check_b966712276a8_1 e :=
  allSupported_iff check_b966712276a8_1 e
example : tests check_b966712276a8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第一条（节选）　为了促进全民健身活动的开展，提高公民身体素质和健康水平，保障公民在全民健身活动中的合法权益，推进体育强市建设，根据《中华人民共和国体育法》《全民健身条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_538ab0144956_1 : Rule :=
  ⟨"促进全民健身活动的开展", "提高公民身体素质和健康水平", ["保障公民在全民健身活动中的合法权益", "推进体育强市建设"], (some "根据《中华人民共和国体育法》《全民健身条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_538ab0144956_1 (e : Evidence) :
    review check_538ab0144956_1 e = .allSupported ↔ aligned check_538ab0144956_1 e :=
  allSupported_iff check_538ab0144956_1 e
example : tests check_538ab0144956_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801
原文节选
第一条（节选）　为弘扬社会公德，减少吸烟造成的危害，保障公民身体健康，提高生存环境的质量，根据有关法律法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_454495fa6375_1 : Rule :=
  ⟨"弘扬社会公德", "减少吸烟造成的危害", ["保障公民身体健康", "提高生存环境的质量"], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_454495fa6375_1 (e : Evidence) :
    review check_454495fa6375_1 e = .allSupported ↔ aligned check_454495fa6375_1 e :=
  allSupported_iff check_454495fa6375_1 e
example : tests check_454495fa6375_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第一条（节选）　为了促进公园事业健康发展，改善城市生态和人居环境，建设宜居宜业城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_89b2e074d9b3_1 : Rule :=
  ⟨"促进公园事业健康发展", "改善城市生态和人居环境", ["建设宜居宜业城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_89b2e074d9b3_1 (e : Evidence) :
    review check_89b2e074d9b3_1 e = .allSupported ↔ aligned check_89b2e074d9b3_1 e :=
  allSupported_iff check_89b2e074d9b3_1 e
example : tests check_89b2e074d9b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第一条（节选）　为了加强再生资源回收利用管理，节约资源，保护环境，推动经济社会绿色低碳循环发展，根据《中华人民共和国循环经济促进法》、《中华人民共和国固体废物污染环境防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ec3a1caf3f7f_1 : Rule :=
  ⟨"加强再生资源回收利用管理", "节约资源", ["保护环境", "推动经济社会绿色低碳循环发展"], (some "根据《中华人民共和国循环经济促进法》、《中华人民共和国固体废物污染环境防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ec3a1caf3f7f_1 (e : Evidence) :
    review check_ec3a1caf3f7f_1 e = .allSupported ↔ aligned check_ec3a1caf3f7f_1 e :=
  allSupported_iff check_ec3a1caf3f7f_1 e
example : tests check_ec3a1caf3f7f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第一条（节选）　为加强出租汽车管理，维护出租汽车市场秩序，保障乘客、出租汽车经营者及其从业人员的合法权益，适应经济社会发展和人民生活需要，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f130a964b2d_1 : Rule :=
  ⟨"加强出租汽车管理", "维护出租汽车市场秩序", ["保障乘客、出租汽车经营者及其从业人员的合法权益", "适应经济社会发展和人民生活需要"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4f130a964b2d_1 (e : Evidence) :
    review check_4f130a964b2d_1 e = .allSupported ↔ aligned check_4f130a964b2d_1 e :=
  allSupported_iff check_4f130a964b2d_1 e
example : tests check_4f130a964b2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第一条（节选）　为了规范立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市进程，根据《中华人民共和国立法法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9c707c404940_1 : Rule :=
  ⟨"规范立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市进程"], (some "根据《中华人民共和国立法法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9c707c404940_1 (e : Evidence) :
    review check_9c707c404940_1 e = .allSupported ↔ aligned check_9c707c404940_1 e :=
  allSupported_iff check_9c707c404940_1 e
example : tests check_9c707c404940_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第一条（节选）　为了加强规范性文件的备案审查工作，维护国家法制统一，根据《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_70986d3f0121_1 : Rule :=
  ⟨"加强规范性文件的备案审查工作", "维护国家法制统一", [], (some "根据《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_70986d3f0121_1 (e : Evidence) :
    review check_70986d3f0121_1 e = .allSupported ↔ aligned check_70986d3f0121_1 e :=
  allSupported_iff check_70986d3f0121_1 e
example : tests check_70986d3f0121_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第一条（节选）　为了加强城市供水用水管理，保障城市供水用水安全和供水单位、用户的合法权益，根据《中华人民共和国水法》、《城市供水条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b8c23510926_1 : Rule :=
  ⟨"加强城市供水用水管理", "保障城市供水用水安全和供水单位、用户的合法权益", [], (some "根据《中华人民共和国水法》、《城市供水条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_6b8c23510926_1 (e : Evidence) :
    review check_6b8c23510926_1 e = .allSupported ↔ aligned check_6b8c23510926_1 e :=
  allSupported_iff check_6b8c23510926_1 e
example : tests check_6b8c23510926_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第一条（节选）　为了加强生态文明建设，保护和改善生态环境，促进城市园林绿化事业发展，建设美丽宜居的公园城市，根据《城市绿化条例》、《河北省绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e413a032353_1 : Rule :=
  ⟨"加强生态文明建设", "保护和改善生态环境", ["促进城市园林绿化事业发展", "建设美丽宜居的公园城市"], (some "根据《城市绿化条例》、《河北省绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0e413a032353_1 (e : Evidence) :
    review check_0e413a032353_1 e = .allSupported ↔ aligned check_0e413a032353_1 e :=
  allSupported_iff check_0e413a032353_1 e
example : tests check_0e413a032353_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明、宜居的城市环境，加快推动城市治理体系和治理能力现代化，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8483990dde02_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明、宜居的城市环境", ["加快推动城市治理体系和治理能力现代化"], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_8483990dde02_1 (e : Evidence) :
    review check_8483990dde02_1 e = .allSupported ↔ aligned check_8483990dde02_1 e :=
  allSupported_iff check_8483990dde02_1 e
example : tests check_8483990dde02_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第一条（节选）　为了加强市政工程设施管理，保障市政工程设施完好，方便群众生活，促进经济和社会发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_58a254635a00_1 : Rule :=
  ⟨"加强市政工程设施管理", "保障市政工程设施完好", ["方便群众生活", "促进经济和社会发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_58a254635a00_1 (e : Evidence) :
    review check_58a254635a00_1 e = .allSupported ↔ aligned check_58a254635a00_1 e :=
  allSupported_iff check_58a254635a00_1 e
example : tests check_58a254635a00_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第一条（节选）　为了规范城市更新活动，完善城市功能，提升城市品质，改善人居环境，保护传承历史文化，促进城市高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f15c3b689913_1 : Rule :=
  ⟨"规范城市更新活动", "完善城市功能", ["提升城市品质", "改善人居环境", "保护传承历史文化", "促进城市高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f15c3b689913_1 (e : Evidence) :
    review check_f15c3b689913_1 e = .allSupported ↔ aligned check_f15c3b689913_1 e :=
  allSupported_iff check_f15c3b689913_1 e
example : tests check_f15c3b689913_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第一条（节选）　为防治大气污染，改善大气环境质量，保障公众安全，推进生态文明建设，促进经济和社会全面可持续发展，根据《中华人民共和国大气污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_685506ab50f3_1 : Rule :=
  ⟨"防治大气污染", "改善大气环境质量", ["保障公众安全", "推进生态文明建设", "促进经济和社会全面可持续发展"], (some "根据《中华人民共和国大气污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_685506ab50f3_1 (e : Evidence) :
    review check_685506ab50f3_1 e = .allSupported ↔ aligned check_685506ab50f3_1 e :=
  allSupported_iff check_685506ab50f3_1 e
example : tests check_685506ab50f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第一条（节选）　为了实施《中华人民共和国工会法》，发挥工会在社会主义现代化建设事业中的作用，结合本市实际，制定本办法。
并列立法目的及地方背景
-/
def check_43637c5b48e4_1 : Rule :=
  ⟨"实施《中华人民共和国工会法》", "发挥工会在社会主义现代化建设事业中的作用", [], none, (some "结合本市实际")⟩
theorem rule_43637c5b48e4_1 (e : Evidence) :
    review check_43637c5b48e4_1 e = .allSupported ↔ aligned check_43637c5b48e4_1 e :=
  allSupported_iff check_43637c5b48e4_1 e
example : tests check_43637c5b48e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第一条（节选）　为防治岗南、黄壁庄水库（以下简称两库）饮用水水源污染，保护和改善饮用水水质，保障人体健康，促进经济与环境协调发展，根据《中华人民共和国水污染防治法》、《河北省水污染防治条例》及有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4af2a121340d_1 : Rule :=
  ⟨"防治岗南、黄壁庄水库（以下简称两库）饮用水水源污染", "保护和改善饮用水水质", ["保障人体健康", "促进经济与环境协调发展"], (some "根据《中华人民共和国水污染防治法》、《河北省水污染防治条例》及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_4af2a121340d_1 (e : Evidence) :
    review check_4af2a121340d_1 e = .allSupported ↔ aligned check_4af2a121340d_1 e :=
  allSupported_iff check_4af2a121340d_1 e
example : tests check_4af2a121340d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第一条（节选）　为了加强教育设施规划建设管理，保障教育设施规划建设与社会发展、人口变化相适应，促进全市教育事业优先、均衡发展，根据《中华人民共和国教育法》、《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf6832bcf45d_1 : Rule :=
  ⟨"加强教育设施规划建设管理", "保障教育设施规划建设与社会发展、人口变化相适应", ["促进全市教育事业优先、均衡发展"], (some "根据《中华人民共和国教育法》、《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cf6832bcf45d_1 (e : Evidence) :
    review check_cf6832bcf45d_1 e = .allSupported ↔ aligned check_cf6832bcf45d_1 e :=
  allSupported_iff check_cf6832bcf45d_1 e
example : tests check_cf6832bcf45d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第一条（节选）　为了促进数字经济发展，培育经济增长新动能，建设数字强市，推动经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc1a52ed38b8_1 : Rule :=
  ⟨"促进数字经济发展", "培育经济增长新动能", ["建设数字强市", "推动经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fc1a52ed38b8_1 (e : Evidence) :
    review check_fc1a52ed38b8_1 e = .allSupported ↔ aligned check_fc1a52ed38b8_1 e :=
  allSupported_iff check_fc1a52ed38b8_1 e
example : tests check_fc1a52ed38b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第一条（节选）　为了加强正定古城保护，继承和弘扬优秀历史文化，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《历史文化名城名镇名村保护条例》等法律、法规，结合正定古城实际，制定本条例。
并列立法目的与制定依据
-/
def check_705e708effef_1 : Rule :=
  ⟨"加强正定古城保护", "继承和弘扬优秀历史文化", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合正定古城实际")⟩
theorem rule_705e708effef_1 (e : Evidence) :
    review check_705e708effef_1 e = .allSupported ↔ aligned check_705e708effef_1 e :=
  allSupported_iff check_705e708effef_1 e
example : tests check_705e708effef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第一条（节选）　为加强殡葬管理，促进社会主义物质文明和精神文明建设，根据国家有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dca72305f2b7_1 : Rule :=
  ⟨"加强殡葬管理", "促进社会主义物质文明和精神文明建设", [], (some "根据国家有关规定"), (some "结合本市实际")⟩
theorem rule_dca72305f2b7_1 (e : Evidence) :
    review check_dca72305f2b7_1 e = .allSupported ↔ aligned check_dca72305f2b7_1 e :=
  allSupported_iff check_dca72305f2b7_1 e
example : tests check_dca72305f2b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第一条（节选）　为了加强水资源管理，合理开发、利用、节约和保护水资源，发挥水资源综合效益，促进经济和社会可持续发展，根据《中华人民共和国水法》、《地下水管理条例》、《节约用水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c434f227a4e4_1 : Rule :=
  ⟨"加强水资源管理", "合理开发、利用、节约和保护水资源", ["发挥水资源综合效益", "促进经济和社会可持续发展"], (some "根据《中华人民共和国水法》、《地下水管理条例》、《节约用水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c434f227a4e4_1 (e : Evidence) :
    review check_c434f227a4e4_1 e = .allSupported ↔ aligned check_c434f227a4e4_1 e :=
  allSupported_iff check_c434f227a4e4_1 e
example : tests check_c434f227a4e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第一条（节选）　为了加强河道管理，保障防洪安全，保护河道生态环境,发挥河道的综合效益，根据《中华人民共和国水法》《中华人民共和国水污染防治法》和《中华人民共和国河道管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9f9076951686_1 : Rule :=
  ⟨"加强河道管理", "保障防洪安全", ["保护河道生态环境,发挥河道的综合效益"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》和《中华人民共和国河道管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9f9076951686_1 (e : Evidence) :
    review check_9f9076951686_1 e = .allSupported ↔ aligned check_9f9076951686_1 e :=
  allSupported_iff check_9f9076951686_1 e
example : tests check_9f9076951686_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善城乡环境，推进生态文明建设和经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_675c1008128c_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善城乡环境", ["推进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_675c1008128c_1 (e : Evidence) :
    review check_675c1008128c_1 e = .allSupported ↔ aligned check_675c1008128c_1 e :=
  allSupported_iff check_675c1008128c_1 e
example : tests check_675c1008128c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第一条（节选）　为了促进知识产权创造与运用，加强知识产权保护，加快发展新质生产力，推动经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5e48f562cb68_1 : Rule :=
  ⟨"促进知识产权创造与运用", "加强知识产权保护", ["加快发展新质生产力", "推动经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5e48f562cb68_1 (e : Evidence) :
    review check_5e48f562cb68_1 e = .allSupported ↔ aligned check_5e48f562cb68_1 e :=
  allSupported_iff check_5e48f562cb68_1 e
example : tests check_5e48f562cb68_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文节选
第一条（节选）　为了加强窨井盖安全管理，保障城市公共设施安全运行和人民群众生命财产安全，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_3ebe4c897f91_1 : Rule :=
  ⟨"加强窨井盖安全管理", "保障城市公共设施安全运行和人民群众生命财产安全", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3ebe4c897f91_1 (e : Evidence) :
    review check_3ebe4c897f91_1 e = .allSupported ↔ aligned check_3ebe4c897f91_1 e :=
  allSupported_iff check_3ebe4c897f91_1 e
example : tests check_3ebe4c897f91_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第一条（节选）　为了推进绿色建筑高质量发展，节约资源，改善人居环境，促进城乡建设方式绿色低碳转型，根据《中华人民共和国建筑法》、《中华人民共和国节约能源法》、《河北省促进绿色建筑发展条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_28825b784aff_1 : Rule :=
  ⟨"推进绿色建筑高质量发展", "节约资源", ["改善人居环境", "促进城乡建设方式绿色低碳转型"], (some "根据《中华人民共和国建筑法》、《中华人民共和国节约能源法》、《河北省促进绿色建筑发展条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_28825b784aff_1 (e : Evidence) :
    review check_28825b784aff_1 e = .allSupported ↔ aligned check_28825b784aff_1 e :=
  allSupported_iff check_28825b784aff_1 e
example : tests check_28825b784aff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第一条（节选）　为了推动轨道交通建设，加强轨道交通管理，保障运营安全，维护各方合法权益，促进轨道交通高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a4c2352d23d0_1 : Rule :=
  ⟨"推动轨道交通建设", "加强轨道交通管理", ["保障运营安全", "维护各方合法权益", "促进轨道交通高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a4c2352d23d0_1 (e : Evidence) :
    review check_a4c2352d23d0_1 e = .allSupported ↔ aligned check_a4c2352d23d0_1 e :=
  allSupported_iff check_a4c2352d23d0_1 e
example : tests check_a4c2352d23d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文节选
第一条（节选）　为了加快高新技术产业开发区建设，促进全市高新技术产业和经济的发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cddf7c614ada_1 : Rule :=
  ⟨"加快高新技术产业开发区建设", "促进全市高新技术产业和经济的发展", [], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_cddf7c614ada_1 (e : Evidence) :
    review check_cddf7c614ada_1 e = .allSupported ↔ aligned check_cddf7c614ada_1 e :=
  allSupported_iff check_cddf7c614ada_1 e
example : tests check_cddf7c614ada_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
