import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第一条（节选）　为了加强中心城区水系的保护，建设高原生态宜居城市，根据《中华人民共和国水法》《中华人民共和国青藏高原生态保护法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_235a1e614333_1 : Rule :=
  ⟨"加强中心城区水系的保护", "建设高原生态宜居城市", [], (some "根据《中华人民共和国水法》《中华人民共和国青藏高原生态保护法》等法律法规"), (some "结合本市实际")⟩
theorem rule_235a1e614333_1 (e : Evidence) :
    review check_235a1e614333_1 e = .allSupported ↔ aligned check_235a1e614333_1 e :=
  allSupported_iff check_235a1e614333_1 e
example : tests check_235a1e614333_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第一条（节选）　为了保障拉萨市人民代表大会常务委员会（以下简称常务委员会）依法有序行使职权，规范常务委员会会议程序，提高议事效率，充分发挥地方国家权力机关作用，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》《西藏自治区人民代表大会常务委员会议事规则》等有关法律法规，结合工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_53f650789672_1 : Rule :=
  ⟨"保障拉萨市人民代表大会常务委员会（以下简称常务委员会）依法有序行使职权", "规范常务委员会会议程序", ["提高议事效率", "充分发挥地方国家权力机关作用"], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》《西藏自治区人民代表大会常务委员会议事规则》等有关法律法规"), (some "结合工作实际")⟩
theorem rule_53f650789672_1 (e : Evidence) :
    review check_53f650789672_1 e = .allSupported ↔ aligned check_53f650789672_1 e :=
  allSupported_iff check_53f650789672_1 e
example : tests check_53f650789672_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第一条（节选）　为了保障市人民代表大会依法行使职权，规范议事程序，提高议事质量和效率，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》等有关法律法规，结合市人民代表大会工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_ebd26707a46a_1 : Rule :=
  ⟨"保障市人民代表大会依法行使职权", "规范议事程序", ["提高议事质量和效率"], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》等有关法律法规"), (some "结合市人民代表大会工作实际")⟩
theorem rule_ebd26707a46a_1 (e : Evidence) :
    review check_ebd26707a46a_1 e = .allSupported ↔ aligned check_ebd26707a46a_1 e :=
  allSupported_iff check_ebd26707a46a_1 e
example : tests check_ebd26707a46a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，创造更加公平、更有活力的市场环境，促进经济社会高质量发展，根据《中华人民共和国民营经济促进法》、《优化营商环境条例》、《西藏自治区优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d487ee24f5d7_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["创造更加公平、更有活力的市场环境", "促进经济社会高质量发展"], (some "根据《中华人民共和国民营经济促进法》、《优化营商环境条例》、《西藏自治区优化营商环境条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d487ee24f5d7_1 (e : Evidence) :
    review check_d487ee24f5d7_1 e = .allSupported ↔ aligned check_d487ee24f5d7_1 e :=
  allSupported_iff check_d487ee24f5d7_1 e
example : tests check_d487ee24f5d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第一条（节选）　为了促进全域旅游高质量发展，推动建设重要的世界旅游目的地，根据《中华人民共和国旅游法》、《西藏自治区旅游条例》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f15b0f499e32_1 : Rule :=
  ⟨"促进全域旅游高质量发展", "推动建设重要的世界旅游目的地", [], (some "根据《中华人民共和国旅游法》、《西藏自治区旅游条例》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_f15b0f499e32_1 (e : Evidence) :
    review check_f15b0f499e32_1 e = .allSupported ↔ aligned check_f15b0f499e32_1 e :=
  allSupported_iff check_f15b0f499e32_1 e
example : tests check_f15b0f499e32_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据宪法、《中华人民共和国立法法》和《西藏自治区立法条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_44fe35306cd6_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据宪法、《中华人民共和国立法法》和《西藏自治区立法条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_44fe35306cd6_1 (e : Evidence) :
    review check_44fe35306cd6_1 e = .allSupported ↔ aligned check_44fe35306cd6_1 e :=
  allSupported_iff check_44fe35306cd6_1 e
example : tests check_44fe35306cd6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第一条（节选）　为了加强古村落保护，维护古村落传统风貌，传承优秀历史文化遗产，合理利用古村落资源，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_726544264685_1 : Rule :=
  ⟨"加强古村落保护", "维护古村落传统风貌", ["传承优秀历史文化遗产", "合理利用古村落资源"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_726544264685_1 (e : Evidence) :
    review check_726544264685_1 e = .allSupported ↔ aligned check_726544264685_1 e :=
  allSupported_iff check_726544264685_1 e
example : tests check_726544264685_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第一条（节选）　为加强城乡规划管理，协调城乡空间布局，保护生态资源，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e7117aa80d4e_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["保护生态资源", "改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》"), (some "结合本市实际")⟩
theorem rule_e7117aa80d4e_1 (e : Evidence) :
    review check_e7117aa80d4e_1 e = .allSupported ↔ aligned check_e7117aa80d4e_1 e :=
  allSupported_iff check_e7117aa80d4e_1 e
example : tests check_e7117aa80d4e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第一条（节选）　为了加强城市供水用水管理，保障城市供水用水安全，根据《中华人民共和国水法》《城市供水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5dca7e863091_1 : Rule :=
  ⟨"加强城市供水用水管理", "保障城市供水用水安全", [], (some "根据《中华人民共和国水法》《城市供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5dca7e863091_1 (e : Evidence) :
    review check_5dca7e863091_1 e = .allSupported ↔ aligned check_5dca7e863091_1 e :=
  allSupported_iff check_5dca7e863091_1 e
example : tests check_5dca7e863091_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第一条（节选）　为了规范和加强城市管理，提高城市管理和公共服务水平，建设创新、宜居、美丽、韧性、文明、智慧的高原特色城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4cba56d63f79_1 : Rule :=
  ⟨"规范和加强城市管理", "提高城市管理和公共服务水平", ["建设创新、宜居、美丽、韧性、文明、智慧的高原特色城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4cba56d63f79_1 (e : Evidence) :
    review check_4cba56d63f79_1 e = .allSupported ↔ aligned check_4cba56d63f79_1 e :=
  allSupported_iff check_4cba56d63f79_1 e
example : tests check_4cba56d63f79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第一条（节选）　为了保护和改善生态环境，节约资源，防治塑料购物袋废弃后造成环境污染，根据《中华人民共和国环境保护法》《中华人民共和国行政处罚法》《中华人民共和国产品质量法》《西藏自治区环境保护条例》及有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d1ca9f2a705_1 : Rule :=
  ⟨"保护和改善生态环境", "节约资源", ["防治塑料购物袋废弃后造成环境污染"], (some "根据《中华人民共和国环境保护法》《中华人民共和国行政处罚法》《中华人民共和国产品质量法》《西藏自治区环境保护条例》及有关规定"), (some "结合本市实际")⟩
theorem rule_2d1ca9f2a705_1 (e : Evidence) :
    review check_2d1ca9f2a705_1 e = .allSupported ↔ aligned check_2d1ca9f2a705_1 e :=
  allSupported_iff check_2d1ca9f2a705_1 e
example : tests check_2d1ca9f2a705_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第一条（节选）　为了保障公民依法行使集会、游行、示威的权利，维护自治区首府的社会安定和公共秩序，根据《中华人民共和国集会游行示威法》和《西藏自治区实施〈中华人民共和国集会游行示威法〉办法》（以下简称西藏自治区实施办法），结合本市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_4ea976024e74_1 : Rule :=
  ⟨"保障公民依法行使集会、游行、示威的权利", "维护自治区首府的社会安定和公共秩序", [], (some "根据《中华人民共和国集会游行示威法》和《西藏自治区实施〈中华人民共和国集会游行示威法〉办法》（以下简称西藏自治区实施办法）"), (some "结合本市实际情况")⟩
theorem rule_4ea976024e74_1 (e : Evidence) :
    review check_4ea976024e74_1 e = .allSupported ↔ aligned check_4ea976024e74_1 e :=
  allSupported_iff check_4ea976024e74_1 e
example : tests check_4ea976024e74_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第一条（节选）　为了加强市容环境卫生管理，创造整洁、美观的城市环境，保障人民身体健康，根据国务院《城市市容和环境卫生管理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd5b83cfad63_1 : Rule :=
  ⟨"加强市容环境卫生管理", "创造整洁、美观的城市环境", ["保障人民身体健康"], (some "根据国务院《城市市容和环境卫生管理条例》"), (some "结合本市实际")⟩
theorem rule_bd5b83cfad63_1 (e : Evidence) :
    review check_bd5b83cfad63_1 e = .allSupported ↔ aligned check_bd5b83cfad63_1 e :=
  allSupported_iff check_bd5b83cfad63_1 e
example : tests check_bd5b83cfad63_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第一条（节选）　为了加强建筑垃圾管理，促进建筑垃圾综合利用，推进生态文明高地建设，根据《中华人民共和国固体废物污染环境防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d62f32ccbf35_1 : Rule :=
  ⟨"加强建筑垃圾管理", "促进建筑垃圾综合利用", ["推进生态文明高地建设"], (some "根据《中华人民共和国固体废物污染环境防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_d62f32ccbf35_1 (e : Evidence) :
    review check_d62f32ccbf35_1 e = .allSupported ↔ aligned check_d62f32ccbf35_1 e :=
  allSupported_iff check_d62f32ccbf35_1 e
example : tests check_d62f32ccbf35_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第一条（节选）　为了加强对拉鲁湿地国家级自然保护区的保护和管理，维护生态平衡，促进湿地资源可持续利用，根据《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》等法律法规，结合自然保护区实际，制定本条例。
并列立法目的与制定依据
-/
def check_debea8418514_1 : Rule :=
  ⟨"加强对拉鲁湿地国家级自然保护区的保护和管理", "维护生态平衡", ["促进湿地资源可持续利用"], (some "根据《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》等法律法规"), (some "结合自然保护区实际")⟩
theorem rule_debea8418514_1 (e : Evidence) :
    review check_debea8418514_1 e = .allSupported ↔ aligned check_debea8418514_1 e :=
  allSupported_iff check_debea8418514_1 e
example : tests check_debea8418514_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，提升公民文明素质，促进社会文明进步，根据宪法和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f8c9b50beff_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "传承和弘扬中华传统美德", ["提升公民文明素质", "促进社会文明进步"], (some "根据宪法和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_4f8c9b50beff_1 (e : Evidence) :
    review check_4f8c9b50beff_1 e = .allSupported ↔ aligned check_4f8c9b50beff_1 e :=
  allSupported_iff check_4f8c9b50beff_1 e
example : tests check_4f8c9b50beff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第一条（节选）　为加强水利工程管理，充分发挥水利工程的综合效益，保障国家财产和人民生命财产的安全，根据《中华人民共和国水法》及有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_f6f1d07f3e52_1 : Rule :=
  ⟨"加强水利工程管理", "充分发挥水利工程的综合效益", ["保障国家财产和人民生命财产的安全"], (some "根据《中华人民共和国水法》及有关法律、法规"), (some "结合实际")⟩
theorem rule_f6f1d07f3e52_1 (e : Evidence) :
    review check_f6f1d07f3e52_1 e = .allSupported ↔ aligned check_f6f1d07f3e52_1 e :=
  allSupported_iff check_f6f1d07f3e52_1 e
example : tests check_f6f1d07f3e52_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第一条（节选）　为了合理开发、利用、保护和节约水资源，防治水害，实现水资源的可持续利用，根据《中华人民共和国水法》及相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3f1b09438f5_1 : Rule :=
  ⟨"合理开发、利用、保护和节约水资源", "防治水害", ["实现水资源的可持续利用"], (some "根据《中华人民共和国水法》及相关法律法规"), (some "结合本市实际")⟩
theorem rule_d3f1b09438f5_1 (e : Evidence) :
    review check_d3f1b09438f5_1 e = .allSupported ↔ aligned check_d3f1b09438f5_1 e :=
  allSupported_iff check_d3f1b09438f5_1 e
example : tests check_d3f1b09438f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第一条（节选）　为了推进海绵城市建设，规范海绵城市管理，保护和改善城市水生态环境，增强抵御自然灾害能力，促进人与自然和谐发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4b7430b8971_1 : Rule :=
  ⟨"推进海绵城市建设", "规范海绵城市管理", ["保护和改善城市水生态环境", "增强抵御自然灾害能力", "促进人与自然和谐发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_f4b7430b8971_1 (e : Evidence) :
    review check_f4b7430b8971_1 e = .allSupported ↔ aligned check_f4b7430b8971_1 e :=
  allSupported_iff check_f4b7430b8971_1 e
example : tests check_f4b7430b8971_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务人的合法权益，根据《中华人民共和国民法典》《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ce3c5d2fad8_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业服务人的合法权益", [], (some "根据《中华人民共和国民法典》《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6ce3c5d2fad8_1 (e : Evidence) :
    review check_6ce3c5d2fad8_1 e = .allSupported ↔ aligned check_6ce3c5d2fad8_1 e :=
  allSupported_iff check_6ce3c5d2fad8_1 e
example : tests check_6ce3c5d2fad8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第一条（节选）　为了规范网格化服务管理工作，完善基层社会治理机制，构建共建共治共享的社会治理格局，不断提升基层社会治理体系和治理能力现代化水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_03d3aea62d63_1 : Rule :=
  ⟨"规范网格化服务管理工作", "完善基层社会治理机制", ["构建共建共治共享的社会治理格局", "不断提升基层社会治理体系和治理能力现代化水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_03d3aea62d63_1 (e : Evidence) :
    review check_03d3aea62d63_1 e = .allSupported ↔ aligned check_03d3aea62d63_1 e :=
  allSupported_iff check_03d3aea62d63_1 e
example : tests check_03d3aea62d63_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第一条（节选）　为了加强对拉萨老城区保护，继承民族优秀历史文化遗产，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》等相关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f03be32c6508_1 : Rule :=
  ⟨"加强对拉萨老城区保护", "继承民族优秀历史文化遗产", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》等相关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_f03be32c6508_1 (e : Evidence) :
    review check_f03be32c6508_1 e = .allSupported ↔ aligned check_f03be32c6508_1 e :=
  allSupported_iff check_f03be32c6508_1 e
example : tests check_f03be32c6508_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
