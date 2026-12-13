import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，完善地方立法程序，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《辽宁省人民代表大会及其常务委员会立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ec78885903d_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "完善地方立法程序", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《辽宁省人民代表大会及其常务委员会立法条例》"), (some "结合本市实际")⟩
theorem rule_7ec78885903d_1 (e : Evidence) :
    review check_7ec78885903d_1 e = .allSupported ↔ aligned check_7ec78885903d_1 e :=
  allSupported_iff check_7ec78885903d_1 e
example : tests check_7ec78885903d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第一条（节选）　为了加强和规范农村生活垃圾分类及资源化利用工作，改善农村人居环境，提高农民生活质量和健康水平，促进美丽宜居乡村和生态文明建设，根据《中华人民共和国生态环境法典》《中华人民共和国循环经济促进法》《中华人民共和国乡村振兴促进法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_50c6c4896d6c_1 : Rule :=
  ⟨"加强和规范农村生活垃圾分类及资源化利用工作", "改善农村人居环境", ["提高农民生活质量和健康水平", "促进美丽宜居乡村和生态文明建设"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国循环经济促进法》《中华人民共和国乡村振兴促进法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_50c6c4896d6c_1 (e : Evidence) :
    review check_50c6c4896d6c_1 e = .allSupported ↔ aligned check_50c6c4896d6c_1 e :=
  allSupported_iff check_50c6c4896d6c_1 e
example : tests check_50c6c4896d6c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，创造整洁、优美、文明的城市环境，根据《中华人民共和国生态环境法典》《城市市容和环境卫生管理条例》等法律、法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_833ce8ac83b0_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明的城市环境", [], (some "根据《中华人民共和国生态环境法典》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合我市实际")⟩
theorem rule_833ce8ac83b0_1 (e : Evidence) :
    review check_833ce8ac83b0_1 e = .allSupported ↔ aligned check_833ce8ac83b0_1 e :=
  allSupported_iff check_833ce8ac83b0_1 e
example : tests check_833ce8ac83b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第一条（节选）　为了有效防御气象灾害，保障人民生命财产安全，促进经济社会发展，根据《中华人民共和国气象法》《气象灾害防御条例》《辽宁省气象灾害防御条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fb081004fcea_1 : Rule :=
  ⟨"有效防御气象灾害", "保障人民生命财产安全", ["促进经济社会发展"], (some "根据《中华人民共和国气象法》《气象灾害防御条例》《辽宁省气象灾害防御条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fb081004fcea_1 (e : Evidence) :
    review check_fb081004fcea_1 e = .allSupported ↔ aligned check_fb081004fcea_1 e :=
  allSupported_iff check_fb081004fcea_1 e
example : tests check_fb081004fcea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造安全、舒适、和谐的居住环境，构建共建共治共享的基层社会治理体系，根据《中华人民共和国民法典》《物业管理条例》《辽宁省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_834934156f6d_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造安全、舒适、和谐的居住环境", "构建共建共治共享的基层社会治理体系"], (some "根据《中华人民共和国民法典》《物业管理条例》《辽宁省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_834934156f6d_1 (e : Evidence) :
    review check_834934156f6d_1 e = .allSupported ↔ aligned check_834934156f6d_1 e :=
  allSupported_iff check_834934156f6d_1 e
example : tests check_834934156f6d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第一条（节选）　为加强电动车管理，维护道路交通秩序，保障交通安全畅通，保护交通参与者的合法权益，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9eb4f95aee79_1 : Rule :=
  ⟨"加强电动车管理", "维护道路交通秩序", ["保障交通安全畅通", "保护交通参与者的合法权益"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_9eb4f95aee79_1 (e : Evidence) :
    review check_9eb4f95aee79_1 e = .allSupported ↔ aligned check_9eb4f95aee79_1 e :=
  allSupported_iff check_9eb4f95aee79_1 e
example : tests check_9eb4f95aee79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《铁岭市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
原文节选
第一条（节选）　为了防治畜禽养殖污染，加强畜禽养殖废弃物的综合利用和无害化处理，保护和改善生态环境，促进畜禽养殖业绿色健康发展，推进乡村振兴，根据《中华人民共和国生态环境法典》《中华人民共和国畜牧法》和《畜禽规模养殖污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_94e0c61a0ba0_1 : Rule :=
  ⟨"防治畜禽养殖污染", "加强畜禽养殖废弃物的综合利用和无害化处理", ["保护和改善生态环境", "促进畜禽养殖业绿色健康发展", "推进乡村振兴"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国畜牧法》和《畜禽规模养殖污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_94e0c61a0ba0_1 (e : Evidence) :
    review check_94e0c61a0ba0_1 e = .allSupported ↔ aligned check_94e0c61a0ba0_1 e :=
  allSupported_iff check_94e0c61a0ba0_1 e
example : tests check_94e0c61a0ba0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
