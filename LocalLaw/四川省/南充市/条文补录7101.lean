import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第一条（节选）　为了规范南充市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规，结合南充市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d463517bf8b4_1 : Rule :=
  ⟨"规范南充市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合南充市实际")⟩
theorem rule_d463517bf8b4_1 (e : Evidence) :
    review check_d463517bf8b4_1 e = .allSupported ↔ aligned check_d463517bf8b4_1 e :=
  allSupported_iff check_d463517bf8b4_1 e
example : tests check_d463517bf8b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第一条（节选）　为了保护南充市传统地方戏剧，继承和弘扬本土优秀传统文化，传承忠勇节义、豪放包容、诚信坚韧的精神品质，根据《中华人民共和国非物质文化遗产法》《中华人民共和国公共文化服务保障法》《四川省非物质文化遗产条例》等法律法规，结合南充市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b4f180cab7f_1 : Rule :=
  ⟨"保护南充市传统地方戏剧", "继承和弘扬本土优秀传统文化", ["传承忠勇节义、豪放包容、诚信坚韧的精神品质"], (some "根据《中华人民共和国非物质文化遗产法》《中华人民共和国公共文化服务保障法》《四川省非物质文化遗产条例》等法律法规"), (some "结合南充市实际")⟩
theorem rule_4b4f180cab7f_1 (e : Evidence) :
    review check_4b4f180cab7f_1 e = .allSupported ↔ aligned check_4b4f180cab7f_1 e :=
  allSupported_iff check_4b4f180cab7f_1 e
example : tests check_4b4f180cab7f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第一条（节选）　为了促进城市园林绿化事业的发展，推进生态文明建设，根据《中华人民共和国城乡规划法》、《城市绿化条例》和《四川省城市园林绿化条例》等法律法规，结合南充市实际，制定本条例。
并列立法目的与制定依据
-/
def check_76e0923632b9_1 : Rule :=
  ⟨"促进城市园林绿化事业的发展", "推进生态文明建设", [], (some "根据《中华人民共和国城乡规划法》、《城市绿化条例》和《四川省城市园林绿化条例》等法律法规"), (some "结合南充市实际")⟩
theorem rule_76e0923632b9_1 (e : Evidence) :
    review check_76e0923632b9_1 e = .allSupported ↔ aligned check_76e0923632b9_1 e :=
  allSupported_iff check_76e0923632b9_1 e
example : tests check_76e0923632b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第一条（节选）　为了规范城市道路车辆通行秩序，保障城市道路交通安全、有序、畅通，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《四川省〈中华人民共和国道路交通安全法〉实施办法》等法律法规，结合南充市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6e3f3fc1d996_1 : Rule :=
  ⟨"规范城市道路车辆通行秩序", "保障城市道路交通安全、有序、畅通", [], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《四川省〈中华人民共和国道路交通安全法〉实施办法》等法律法规"), (some "结合南充市实际")⟩
theorem rule_6e3f3fc1d996_1 (e : Evidence) :
    review check_6e3f3fc1d996_1 e = .allSupported ↔ aligned check_6e3f3fc1d996_1 e :=
  allSupported_iff check_6e3f3fc1d996_1 e
example : tests check_6e3f3fc1d996_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第一条（节选）　为了加强城镇环境卫生管理，创造整洁、优美、文明的人居环境，根据《城市市容和环境卫生管理条例》、《四川省城乡环境综合治理条例》等相关法律、法规的规定，结合南充市实际，制定本条例。
并列立法目的与制定依据
-/
def check_421bb1e539e8_1 : Rule :=
  ⟨"加强城镇环境卫生管理", "创造整洁、优美、文明的人居环境", [], (some "根据《城市市容和环境卫生管理条例》、《四川省城乡环境综合治理条例》等相关法律、法规的规定"), (some "结合南充市实际")⟩
theorem rule_421bb1e539e8_1 (e : Evidence) :
    review check_421bb1e539e8_1 e = .allSupported ↔ aligned check_421bb1e539e8_1 e :=
  allSupported_iff check_421bb1e539e8_1 e
example : tests check_421bb1e539e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第一条（节选）　为了加强朱德纪念地的保护，传承弘扬朱德崇高思想和精神风范，根据《中华人民共和国文物保护法》、《中华人民共和国爱国主义教育法》、《四川省红色资源保护传承条例》等法律、法规，结合南充市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e0867b974c7_1 : Rule :=
  ⟨"加强朱德纪念地的保护", "传承弘扬朱德崇高思想和精神风范", [], (some "根据《中华人民共和国文物保护法》、《中华人民共和国爱国主义教育法》、《四川省红色资源保护传承条例》等法律、法规"), (some "结合南充市实际")⟩
theorem rule_2e0867b974c7_1 (e : Evidence) :
    review check_2e0867b974c7_1 e = .allSupported ↔ aligned check_2e0867b974c7_1 e :=
  allSupported_iff check_2e0867b974c7_1 e
example : tests check_2e0867b974c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第一条（节选）　为了推进和规范海绵城市建设管理，促进形成生态、安全、可持续的城市水循环系统，推动城市高质量发展，根据有关法律法规，结合南充市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5e3af66f11c0_1 : Rule :=
  ⟨"推进和规范海绵城市建设管理", "促进形成生态、安全、可持续的城市水循环系统", ["推动城市高质量发展"], (some "根据有关法律法规"), (some "结合南充市实际")⟩
theorem rule_5e3af66f11c0_1 (e : Evidence) :
    review check_5e3af66f11c0_1 e = .allSupported ↔ aligned check_5e3af66f11c0_1 e :=
  allSupported_iff check_5e3af66f11c0_1 e
example : tests check_5e3af66f11c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务人等物业管理各方的合法权益，营造安全、舒适、文明、和谐的居住和工作环境，增强人民群众的获得感、幸福感、安全感，构建共建共治共享的基层社会治理体系，根据《中华人民共和国民法典》、《物业管理条例》、《四川省物业管理条例》等法律、法规，结合南充市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9f4dbcbcf9e2_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业服务人等物业管理各方的合法权益", ["营造安全、舒适、文明、和谐的居住和工作环境", "增强人民群众的获得感、幸福感、安全感", "构建共建共治共享的基层社会治理体系"], (some "根据《中华人民共和国民法典》、《物业管理条例》、《四川省物业管理条例》等法律、法规"), (some "结合南充市实际")⟩
theorem rule_9f4dbcbcf9e2_1 (e : Evidence) :
    review check_9f4dbcbcf9e2_1 e = .allSupported ↔ aligned check_9f4dbcbcf9e2_1 e :=
  allSupported_iff check_9f4dbcbcf9e2_1 e
example : tests check_9f4dbcbcf9e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第一条（节选）　为了加强生活垃圾管理，改善人居环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》、《中华人民共和国循环经济促进法》、国务院《城市市容和环境卫生管理条例》、《四川省城乡环境综合治理条例》等法律、法规，结合南充市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c8363c90964_1 : Rule :=
  ⟨"加强生活垃圾管理", "改善人居环境", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》、《中华人民共和国循环经济促进法》、国务院《城市市容和环境卫生管理条例》、《四川省城乡环境综合治理条例》等法律、法规"), (some "结合南充市实际")⟩
theorem rule_5c8363c90964_1 (e : Evidence) :
    review check_5c8363c90964_1 e = .allSupported ↔ aligned check_5c8363c90964_1 e :=
  allSupported_iff check_5c8363c90964_1 e
example : tests check_5c8363c90964_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
