import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第一条（节选）　为了加强传统村落保护，传承中华民族优秀历史文化遗产，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_26db3c0682d0_1 : Rule :=
  ⟨"加强传统村落保护", "传承中华民族优秀历史文化遗产", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_26db3c0682d0_1 (e : Evidence) :
    review check_26db3c0682d0_1 e = .allSupported ↔ aligned check_26db3c0682d0_1 e :=
  allSupported_iff check_26db3c0682d0_1 e
example : tests check_26db3c0682d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第一条（节选）　为了加强公园广场的管理，改善生态环境和人居环境，提高人民群众生活质量，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fdcc39418e9d_1 : Rule :=
  ⟨"加强公园广场的管理", "改善生态环境和人居环境", ["提高人民群众生活质量"], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_fdcc39418e9d_1 (e : Evidence) :
    review check_fdcc39418e9d_1 e = .allSupported ↔ aligned check_fdcc39418e9d_1 e :=
  allSupported_iff check_fdcc39418e9d_1 e
example : tests check_fdcc39418e9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第一条（节选）　为了加强农贸市场管理，规范农贸市场秩序，维护农贸市场开办者、经营者和消费者的合法权益，促进农贸市场健康发展，发挥农贸市场服务保障民生功能，根据《中华人民共和国食品安全法》《广西壮族自治区商品交易市场管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6182c57cd7c0_1 : Rule :=
  ⟨"加强农贸市场管理", "规范农贸市场秩序", ["维护农贸市场开办者、经营者和消费者的合法权益", "促进农贸市场健康发展", "发挥农贸市场服务保障民生功能"], (some "根据《中华人民共和国食品安全法》《广西壮族自治区商品交易市场管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6182c57cd7c0_1 (e : Evidence) :
    review check_6182c57cd7c0_1 e = .allSupported ↔ aligned check_6182c57cd7c0_1 e :=
  allSupported_iff check_6182c57cd7c0_1 e
example : tests check_6182c57cd7c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第一条（节选）　为了加强柳州市历史文化名城的保护与管理，继承和弘扬优秀历史文化，增强文化自信，根据《中华人民共和国文物保护法》、《中华人民共和国城乡规划法》、《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9134ee6f3886_1 : Rule :=
  ⟨"加强柳州市历史文化名城的保护与管理", "继承和弘扬优秀历史文化", ["增强文化自信"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国城乡规划法》、《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9134ee6f3886_1 (e : Evidence) :
    review check_9134ee6f3886_1 e = .allSupported ↔ aligned check_9134ee6f3886_1 e :=
  allSupported_iff check_9134ee6f3886_1 e
example : tests check_9134ee6f3886_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第一条（节选）　为了规范新能源汽车充电基础设施的规划建设和运营服务，构建安全、便捷、高效、智能的新能源汽车充电服务保障体系，促进新能源汽车产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d6189a46710_1 : Rule :=
  ⟨"规范新能源汽车充电基础设施的规划建设和运营服务", "构建安全、便捷、高效、智能的新能源汽车充电服务保障体系", ["促进新能源汽车产业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3d6189a46710_1 (e : Evidence) :
    review check_3d6189a46710_1 e = .allSupported ↔ aligned check_3d6189a46710_1 e :=
  allSupported_iff check_3d6189a46710_1 e
example : tests check_3d6189a46710_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文节选
第一条（节选）　为了加强木结构房屋连片的村寨消防工作，预防火灾和减少火灾危害，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《广西壮族自治区实施〈中华人民共和国消防法〉办法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_adef084d0f67_1 : Rule :=
  ⟨"加强木结构房屋连片的村寨消防工作", "预防火灾和减少火灾危害", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《广西壮族自治区实施〈中华人民共和国消防法〉办法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_adef084d0f67_1 (e : Evidence) :
    review check_adef084d0f67_1 e = .allSupported ↔ aligned check_adef084d0f67_1 e :=
  allSupported_iff check_adef084d0f67_1 e
example : tests check_adef084d0f67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第一条（节选）　为了加强本市机动车停车管理，推动停车场建设，规范停车秩序，提升城市交通管理水平，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《广西壮族自治区道路交通安全条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_892e1d1ea7c3_1 : Rule :=
  ⟨"加强本市机动车停车管理", "推动停车场建设", ["规范停车秩序", "提升城市交通管理水平"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《广西壮族自治区道路交通安全条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_892e1d1ea7c3_1 (e : Evidence) :
    review check_892e1d1ea7c3_1 e = .allSupported ↔ aligned check_892e1d1ea7c3_1 e :=
  allSupported_iff check_892e1d1ea7c3_1 e
example : tests check_892e1d1ea7c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第一条（节选）　为了规范柳州螺蛳粉生产经营活动，提升柳州螺蛳粉品质和品牌特色，构建具有独特竞争力的柳州螺蛳粉产业体系，促进柳州螺蛳粉产业高质量发展，根据《中华人民共和国食品安全法》《中华人民共和国商标法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5515cb2c5de3_1 : Rule :=
  ⟨"规范柳州螺蛳粉生产经营活动", "提升柳州螺蛳粉品质和品牌特色", ["构建具有独特竞争力的柳州螺蛳粉产业体系", "促进柳州螺蛳粉产业高质量发展"], (some "根据《中华人民共和国食品安全法》《中华人民共和国商标法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_5515cb2c5de3_1 (e : Evidence) :
    review check_5515cb2c5de3_1 e = .allSupported ↔ aligned check_5515cb2c5de3_1 e :=
  allSupported_iff check_5515cb2c5de3_1 e
example : tests check_5515cb2c5de3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第一条（节选）　为了保护柳江流域生态环境，规范柳江流域资源开发利用和管理，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ced97e37df00_1 : Rule :=
  ⟨"保护柳江流域生态环境", "规范柳江流域资源开发利用和管理", ["促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_ced97e37df00_1 (e : Evidence) :
    review check_ced97e37df00_1 e = .allSupported ↔ aligned check_ced97e37df00_1 e :=
  allSupported_iff check_ced97e37df00_1 e
example : tests check_ced97e37df00_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进法治柳州建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_625dff11d637_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进法治柳州建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_625dff11d637_1 (e : Evidence) :
    review check_625dff11d637_1 e = .allSupported ↔ aligned check_625dff11d637_1 e :=
  allSupported_iff check_625dff11d637_1 e
example : tests check_625dff11d637_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第一条（节选）　为了促进职业教育产教融合，推动教育链、人才链与产业链、创新链有机衔接，发展新质生产力，推进高质量发展，根据《中华人民共和国职业教育法》、《广西壮族自治区职业教育条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e7f245f3fbe7_1 : Rule :=
  ⟨"促进职业教育产教融合", "推动教育链、人才链与产业链、创新链有机衔接", ["发展新质生产力", "推进高质量发展"], (some "根据《中华人民共和国职业教育法》、《广西壮族自治区职业教育条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e7f245f3fbe7_1 (e : Evidence) :
    review check_e7f245f3fbe7_1 e = .allSupported ↔ aligned check_e7f245f3fbe7_1 e :=
  allSupported_iff check_e7f245f3fbe7_1 e
example : tests check_e7f245f3fbe7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第一条（节选）　为了加强莲花山生态环境保护，规范莲花山资源开发利用，推进生态文明建设，促进经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eea38aadb2d2_1 : Rule :=
  ⟨"加强莲花山生态环境保护", "规范莲花山资源开发利用", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_eea38aadb2d2_1 (e : Evidence) :
    review check_eea38aadb2d2_1 e = .allSupported ↔ aligned check_eea38aadb2d2_1 e :=
  allSupported_iff check_eea38aadb2d2_1 e
example : tests check_eea38aadb2d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文节选
第一条（节选）　为了加强餐厨垃圾管理，促进餐厨垃圾的无害化处理和资源化利用，维护城市市容环境卫生，保障食品安全和公众身体健康，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_fc52fb5af7e9_1 : Rule :=
  ⟨"加强餐厨垃圾管理", "促进餐厨垃圾的无害化处理和资源化利用", ["维护城市市容环境卫生", "保障食品安全和公众身体健康"], (some "根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fc52fb5af7e9_1 (e : Evidence) :
    review check_fc52fb5af7e9_1 e = .allSupported ↔ aligned check_fc52fb5af7e9_1 e :=
  allSupported_iff check_fc52fb5af7e9_1 e
example : tests check_fc52fb5af7e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
