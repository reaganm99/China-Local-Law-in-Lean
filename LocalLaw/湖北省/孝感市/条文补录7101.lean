import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》、《湖北省人民代表大会及其常务委员会立法条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_94b268257578_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》、《湖北省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_94b268257578_1 (e : Evidence) :
    review check_94b268257578_1 e = .allSupported ↔ aligned check_94b268257578_1 e :=
  allSupported_iff check_94b268257578_1 e
example : tests check_94b268257578_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第一条（节选）　为了规范住宅小区物业管理活动，维护业主和物业服务企业的合法权益，改善居住环境，促进社会和谐，根据《中华人民共和国民法典》、国务院《物业管理条例》和《湖北省物业服务和管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_da7643d3e17b_1 : Rule :=
  ⟨"规范住宅小区物业管理活动", "维护业主和物业服务企业的合法权益", ["改善居住环境", "促进社会和谐"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《湖北省物业服务和管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_da7643d3e17b_1 (e : Evidence) :
    review check_da7643d3e17b_1 e = .allSupported ↔ aligned check_da7643d3e17b_1 e :=
  allSupported_iff check_da7643d3e17b_1 e
example : tests check_da7643d3e17b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第一条（节选）　为了加强停车场的建设和管理，改善停车环境和道路交通状况，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eda5b6702c72_1 : Rule :=
  ⟨"加强停车场的建设和管理", "改善停车环境和道路交通状况", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_eda5b6702c72_1 (e : Evidence) :
    review check_eda5b6702c72_1 e = .allSupported ↔ aligned check_eda5b6702c72_1 e :=
  allSupported_iff check_eda5b6702c72_1 e
example : tests check_eda5b6702c72_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第一条（节选）　为了加强农村公路养护管理，保障农村公路安全畅通，推动农村公路高质量发展，服务乡村振兴、促进农业农村现代化，根据《中华人民共和国公路法》、《农村公路条例》、《湖北省农村公路条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_755d4a1cd18f_1 : Rule :=
  ⟨"加强农村公路养护管理", "保障农村公路安全畅通", ["推动农村公路高质量发展", "服务乡村振兴、促进农业农村现代化"], (some "根据《中华人民共和国公路法》、《农村公路条例》、《湖北省农村公路条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_755d4a1cd18f_1 (e : Evidence) :
    review check_755d4a1cd18f_1 e = .allSupported ↔ aligned check_755d4a1cd18f_1 e :=
  allSupported_iff check_755d4a1cd18f_1 e
example : tests check_755d4a1cd18f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第一条（节选）　为了加强城乡规划管理，统筹城乡建设空间布局，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《湖北省城乡规划条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e8de67a4b4a_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡建设空间布局", ["促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《湖北省城乡规划条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1e8de67a4b4a_1 (e : Evidence) :
    review check_1e8de67a4b4a_1 e = .allSupported ↔ aligned check_1e8de67a4b4a_1 e :=
  allSupported_iff check_1e8de67a4b4a_1 e
example : tests check_1e8de67a4b4a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第一条（节选）　为了加强城市综合管理，提高城市公共服务水平，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_43dd72750018_1 : Rule :=
  ⟨"加强城市综合管理", "提高城市公共服务水平", ["建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_43dd72750018_1 (e : Evidence) :
    review check_43dd72750018_1 e = .allSupported ↔ aligned check_43dd72750018_1 e :=
  allSupported_iff check_43dd72750018_1 e
example : tests check_43dd72750018_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第一条（节选）　为了加强城市绿化工作，保护和改善城市生态环境，提高城市人居环境质量，根据国务院《城市绿化条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a0586dae762_1 : Rule :=
  ⟨"加强城市绿化工作", "保护和改善城市生态环境", ["提高城市人居环境质量"], (some "根据国务院《城市绿化条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9a0586dae762_1 (e : Evidence) :
    review check_9a0586dae762_1 e = .allSupported ↔ aligned check_9a0586dae762_1 e :=
  allSupported_iff check_9a0586dae762_1 e
example : tests check_9a0586dae762_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第一条（节选）　为了加强府澴河流域生态环境保护，推进流域综合治理，促进高质量发展，根据《中华人民共和国长江保护法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8876d6ab3c17_1 : Rule :=
  ⟨"加强府澴河流域生态环境保护", "推进流域综合治理", ["促进高质量发展"], (some "根据《中华人民共和国长江保护法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8876d6ab3c17_1 (e : Evidence) :
    review check_8876d6ab3c17_1 e = .allSupported ↔ aligned check_8876d6ab3c17_1 e :=
  allSupported_iff check_8876d6ab3c17_1 e
example : tests check_8876d6ab3c17_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第一条（节选）　为了规范既有住宅加装电梯工作，完善既有住宅使用功能，改善居住条件，方便居民生活，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_20238084f8b0_1 : Rule :=
  ⟨"规范既有住宅加装电梯工作", "完善既有住宅使用功能", ["改善居住条件", "方便居民生活"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_20238084f8b0_1 (e : Evidence) :
    review check_20238084f8b0_1 e = .allSupported ↔ aligned check_20238084f8b0_1 e :=
  allSupported_iff check_20238084f8b0_1 e
example : tests check_20238084f8b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第一条（节选）　为了加强和规范海绵城市建设管理，修复城市水生态、涵养水资源，增强城市防涝能力，保护和改善城市生态环境，促进人与自然和谐发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f565945dc484_1 : Rule :=
  ⟨"加强和规范海绵城市建设管理", "修复城市水生态、涵养水资源", ["增强城市防涝能力", "保护和改善城市生态环境", "促进人与自然和谐发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f565945dc484_1 (e : Evidence) :
    review check_f565945dc484_1 e = .allSupported ↔ aligned check_f565945dc484_1 e :=
  allSupported_iff check_f565945dc484_1 e
example : tests check_f565945dc484_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，预防和减少交通事故、火灾事故，保护人身和财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《湖北省实施〈中华人民共和国道路交通安全法〉办法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7637e0731276_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["预防和减少交通事故、火灾事故", "保护人身和财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《湖北省实施〈中华人民共和国道路交通安全法〉办法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7637e0731276_1 (e : Evidence) :
    review check_7637e0731276_1 e = .allSupported ↔ aligned check_7637e0731276_1 e :=
  allSupported_iff check_7637e0731276_1 e
example : tests check_7637e0731276_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全和公众健康，根据《中华人民共和国生态环境法典》、《湖北省水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e4efea901d2_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全和公众健康", [], (some "根据《中华人民共和国生态环境法典》、《湖北省水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0e4efea901d2_1 (e : Evidence) :
    review check_0e4efea901d2_1 e = .allSupported ↔ aligned check_0e4efea901d2_1 e :=
  allSupported_iff check_0e4efea901d2_1 e
example : tests check_0e4efea901d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文节选
第一条（节选）　为了弘扬孝感麻糖米酒历史文化，保护孝感麻糖米酒工艺特色和品牌，促进孝感麻糖米酒产业高质量发展，根据《中华人民共和国食品安全法》、《中华人民共和国产品质量法》、《中华人民共和国商标法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a7881f19f3e_1 : Rule :=
  ⟨"弘扬孝感麻糖米酒历史文化", "保护孝感麻糖米酒工艺特色和品牌", ["促进孝感麻糖米酒产业高质量发展"], (some "根据《中华人民共和国食品安全法》、《中华人民共和国产品质量法》、《中华人民共和国商标法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7a7881f19f3e_1 (e : Evidence) :
    review check_7a7881f19f3e_1 e = .allSupported ↔ aligned check_7a7881f19f3e_1 e :=
  allSupported_iff check_7a7881f19f3e_1 e
example : tests check_7a7881f19f3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
