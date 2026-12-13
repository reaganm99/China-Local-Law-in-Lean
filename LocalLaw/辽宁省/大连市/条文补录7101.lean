import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第一条（节选）　为了贯彻实施建设大连东北亚国际物流中心的国家战略，加快推动本市现代物流业转型升级，营造具有国际竞争力的物流发展环境，建设具有国际影响力和辐射力的东北亚物流中心，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a847682e649c_1 : Rule :=
  ⟨"贯彻实施建设大连东北亚国际物流中心的国家战略", "加快推动本市现代物流业转型升级", ["营造具有国际竞争力的物流发展环境", "建设具有国际影响力和辐射力的东北亚物流中心"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a847682e649c_1 (e : Evidence) :
    review check_a847682e649c_1 e = .allSupported ↔ aligned check_a847682e649c_1 e :=
  allSupported_iff check_a847682e649c_1 e
example : tests check_a847682e649c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第一条（节选）　为了促进大连区域性金融中心建设，优化金融发展环境，推动金融业持续健康发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_69e62f032dd4_1 : Rule :=
  ⟨"促进大连区域性金融中心建设", "优化金融发展环境", ["推动金融业持续健康发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_69e62f032dd4_1 (e : Evidence) :
    review check_69e62f032dd4_1 e = .allSupported ↔ aligned check_69e62f032dd4_1 e :=
  allSupported_iff check_69e62f032dd4_1 e
example : tests check_69e62f032dd4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第一条（节选）　为了保障和促进大连太平湾合作创新区（以下简称合作创新区）开发建设，发挥合作创新区示范和带动作用，实现高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_45c98f39f27d_1 : Rule :=
  ⟨"保障和促进大连太平湾合作创新区（以下简称合作创新区）开发建设", "发挥合作创新区示范和带动作用", ["实现高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_45c98f39f27d_1 (e : Evidence) :
    review check_45c98f39f27d_1 e = .allSupported ↔ aligned check_45c98f39f27d_1 e :=
  allSupported_iff check_45c98f39f27d_1 e
example : tests check_45c98f39f27d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第一条（节选）　为了加强对不可移动文物的保护，继承优秀的历史文化遗产，根据《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d93b3acc809_1 : Rule :=
  ⟨"加强对不可移动文物的保护", "继承优秀的历史文化遗产", [], (some "根据《中华人民共和国文物保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6d93b3acc809_1 (e : Evidence) :
    review check_6d93b3acc809_1 e = .allSupported ↔ aligned check_6d93b3acc809_1 e :=
  allSupported_iff check_6d93b3acc809_1 e
example : tests check_6d93b3acc809_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第一条（节选）　为了规范地方立法活动，完善立法程序，提高立法质量，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《辽宁省人民代表大会及其常务委员会立法条例》等规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_36c6976a8d08_1 : Rule :=
  ⟨"规范地方立法活动", "完善立法程序", ["提高立法质量"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《辽宁省人民代表大会及其常务委员会立法条例》等规定"), (some "结合本市实际")⟩
theorem rule_36c6976a8d08_1 (e : Evidence) :
    review check_36c6976a8d08_1 e = .allSupported ↔ aligned check_36c6976a8d08_1 e :=
  allSupported_iff check_36c6976a8d08_1 e
example : tests check_36c6976a8d08_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第一条（节选）　为了加强住房公积金管理，维护住房公积金所有者的合法权益，提高城镇居民居住水平，根据国务院《住房公积金管理条例》，结合本市实际情况，制定本规定。
并列立法目的与制定依据
-/
def check_13fe8609b061_1 : Rule :=
  ⟨"加强住房公积金管理", "维护住房公积金所有者的合法权益", ["提高城镇居民居住水平"], (some "根据国务院《住房公积金管理条例》"), (some "结合本市实际情况")⟩
theorem rule_13fe8609b061_1 (e : Evidence) :
    review check_13fe8609b061_1 e = .allSupported ↔ aligned check_13fe8609b061_1 e :=
  allSupported_iff check_13fe8609b061_1 e
example : tests check_13fe8609b061_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第一条（节选）　为了规范体育经营活动，维护消费者的合法权益，促进体育产业的发展，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_94c101192deb_1 : Rule :=
  ⟨"规范体育经营活动", "维护消费者的合法权益", ["促进体育产业的发展"], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_94c101192deb_1 (e : Evidence) :
    review check_94c101192deb_1 e = .allSupported ↔ aligned check_94c101192deb_1 e :=
  allSupported_iff check_94c101192deb_1 e
example : tests check_94c101192deb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第一条（节选）　为促进科技中介服务发展，增强自主创新能力，加快科技成果转化，推动科技进步和经济增长，根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》等有关法律，结合大连市实际，制定本条例。
并列立法目的与制定依据
-/
def check_48f4f5e7cbf3_1 : Rule :=
  ⟨"促进科技中介服务发展", "增强自主创新能力", ["加快科技成果转化", "推动科技进步和经济增长"], (some "根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》等有关法律"), (some "结合大连市实际")⟩
theorem rule_48f4f5e7cbf3_1 (e : Evidence) :
    review check_48f4f5e7cbf3_1 e = .allSupported ↔ aligned check_48f4f5e7cbf3_1 e :=
  allSupported_iff check_48f4f5e7cbf3_1 e
example : tests check_48f4f5e7cbf3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第一条（节选）　为了保护华侨合法权益，发挥华侨在本市经济社会发展中的作用，根据宪法和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_54ae7fbd9045_1 : Rule :=
  ⟨"保护华侨合法权益", "发挥华侨在本市经济社会发展中的作用", [], (some "根据宪法和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_54ae7fbd9045_1 (e : Evidence) :
    review check_54ae7fbd9045_1 e = .allSupported ↔ aligned check_54ae7fbd9045_1 e :=
  allSupported_iff check_54ae7fbd9045_1 e
example : tests check_54ae7fbd9045_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第一条（节选）　为了加强本市历史文化名城的保护与管理，继承和弘扬优秀历史文化，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2028b2c6187d_1 : Rule :=
  ⟨"加强本市历史文化名城的保护与管理", "继承和弘扬优秀历史文化", [], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_2028b2c6187d_1 (e : Evidence) :
    review check_2028b2c6187d_1 e = .allSupported ↔ aligned check_2028b2c6187d_1 e :=
  allSupported_iff check_2028b2c6187d_1 e
example : tests check_2028b2c6187d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第一条（节选）　为维护商品交易市场秩序，保护市场开办者、场内经营者和消费者的合法权益，促进商品交易市场的健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba7d9dd75abb_1 : Rule :=
  ⟨"维护商品交易市场秩序", "保护市场开办者、场内经营者和消费者的合法权益", ["促进商品交易市场的健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ba7d9dd75abb_1 (e : Evidence) :
    review check_ba7d9dd75abb_1 e = .allSupported ↔ aligned check_ba7d9dd75abb_1 e :=
  allSupported_iff check_ba7d9dd75abb_1 e
example : tests check_ba7d9dd75abb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第一条（节选）　为了加强本市国土空间规划工作，优化国土空间布局，推进生态文明建设，促进经济、社会、人口、资源、环境全面协调和可持续发展，根据《中华人民共和国城乡规划法》、《中华人民共和国土地管理法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a10de80f26eb_1 : Rule :=
  ⟨"加强本市国土空间规划工作", "优化国土空间布局", ["推进生态文明建设", "促进经济、社会、人口、资源、环境全面协调和可持续发展"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国土地管理法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a10de80f26eb_1 (e : Evidence) :
    review check_a10de80f26eb_1 e = .allSupported ↔ aligned check_a10de80f26eb_1 e :=
  allSupported_iff check_a10de80f26eb_1 e
example : tests check_a10de80f26eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第一条（节选）　为促进大连市经济发展、社会进步和商业繁荣，合理进行商业网点规划、建设、管理，增强城市综合服务功能，满足消费需求，提高生活质量，根据法律、法规和有关规定，制定本条例。
并列立法目的与制定依据
-/
def check_fbce7f0e6a3a_1 : Rule :=
  ⟨"促进大连市经济发展、社会进步和商业繁荣", "合理进行商业网点规划、建设、管理", ["增强城市综合服务功能", "满足消费需求", "提高生活质量"], (some "根据法律、法规和有关规定"), none⟩
theorem rule_fbce7f0e6a3a_1 (e : Evidence) :
    review check_fbce7f0e6a3a_1 e = .allSupported ↔ aligned check_fbce7f0e6a3a_1 e :=
  allSupported_iff check_fbce7f0e6a3a_1 e
example : tests check_fbce7f0e6a3a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第一条（节选）　为了加强城市市容管理，建设整洁、优美、文明的现代化城市，根据《城市市容和环境卫生管理条例》以及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9298c057eda6_1 : Rule :=
  ⟨"加强城市市容管理", "建设整洁、优美、文明的现代化城市", [], (some "根据《城市市容和环境卫生管理条例》以及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9298c057eda6_1 (e : Evidence) :
    review check_9298c057eda6_1 e = .allSupported ↔ aligned check_9298c057eda6_1 e :=
  allSupported_iff check_9298c057eda6_1 e
example : tests check_9298c057eda6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第一条（节选）　为加强城市环境卫生管理，创造整洁、优美、文明的工作、生活环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_48e1b85af5a7_1 : Rule :=
  ⟨"加强城市环境卫生管理", "创造整洁、优美、文明的工作、生活环境", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_48e1b85af5a7_1 (e : Evidence) :
    review check_48e1b85af5a7_1 e = .allSupported ↔ aligned check_48e1b85af5a7_1 e :=
  allSupported_iff check_48e1b85af5a7_1 e
example : tests check_48e1b85af5a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第一条（节选）　为了加强城镇燃气管理，保障燃气供应，防止和减少燃气安全事故，保障生命财产安全和公共安全，促进燃气事业健康发展，根据国务院《城镇燃气管理条例》和《辽宁省城镇燃气管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f04f24adbbb_1 : Rule :=
  ⟨"加强城镇燃气管理", "保障燃气供应", ["防止和减少燃气安全事故", "保障生命财产安全和公共安全", "促进燃气事业健康发展"], (some "根据国务院《城镇燃气管理条例》和《辽宁省城镇燃气管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5f04f24adbbb_1 (e : Evidence) :
    review check_5f04f24adbbb_1 e = .allSupported ↔ aligned check_5f04f24adbbb_1 e :=
  allSupported_iff check_5f04f24adbbb_1 e
example : tests check_5f04f24adbbb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第一条（节选）　为了加强和创新基层社会治理，构建共建共治共享的社会治理格局，提升基层治理体系和治理能力现代化水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_39094a5725f9_1 : Rule :=
  ⟨"加强和创新基层社会治理", "构建共建共治共享的社会治理格局", ["提升基层治理体系和治理能力现代化水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_39094a5725f9_1 (e : Evidence) :
    review check_39094a5725f9_1 e = .allSupported ↔ aligned check_39094a5725f9_1 e :=
  allSupported_iff check_39094a5725f9_1 e
example : tests check_39094a5725f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第一条（节选）　为了促进外商投资，推动本市更高水平对外开放，实现高质量发展，根据《中华人民共和国外商投资法》《中华人民共和国外商投资法实施条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f976b1814a85_1 : Rule :=
  ⟨"促进外商投资", "推动本市更高水平对外开放", ["实现高质量发展"], (some "根据《中华人民共和国外商投资法》《中华人民共和国外商投资法实施条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f976b1814a85_1 (e : Evidence) :
    review check_f976b1814a85_1 e = .allSupported ↔ aligned check_f976b1814a85_1 e :=
  allSupported_iff check_f976b1814a85_1 e
example : tests check_f976b1814a85_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康和高质量发展，根据《中华人民共和国安全生产法》和《辽宁省安全生产条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a35407d43299_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会持续健康和高质量发展"], (some "根据《中华人民共和国安全生产法》和《辽宁省安全生产条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a35407d43299_1 (e : Evidence) :
    review check_a35407d43299_1 e = .allSupported ↔ aligned check_a35407d43299_1 e :=
  allSupported_iff check_a35407d43299_1 e
example : tests check_a35407d43299_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第一条（节选）　为了加强客运出租汽车管理，提高服务质量，保障乘客、驾驶员和经营者的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_968474dd1085_1 : Rule :=
  ⟨"加强客运出租汽车管理", "提高服务质量", ["保障乘客、驾驶员和经营者的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_968474dd1085_1 (e : Evidence) :
    review check_968474dd1085_1 e = .allSupported ↔ aligned check_968474dd1085_1 e :=
  allSupported_iff check_968474dd1085_1 e
example : tests check_968474dd1085_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第一条（节选）　为加强引水供水工程设施的保护，确保供水安全，保证城市经济发展和人民生活的用水需求，根据《中华人民共和国水法》和《辽宁省实施〈中华人民共和国水法〉办法》等法律、法规，结合大连市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f432d589e71f_1 : Rule :=
  ⟨"加强引水供水工程设施的保护", "确保供水安全", ["保证城市经济发展和人民生活的用水需求"], (some "根据《中华人民共和国水法》和《辽宁省实施〈中华人民共和国水法〉办法》等法律、法规"), (some "结合大连市实际")⟩
theorem rule_f432d589e71f_1 (e : Evidence) :
    review check_f432d589e71f_1 e = .allSupported ↔ aligned check_f432d589e71f_1 e :=
  allSupported_iff check_f432d589e71f_1 e
example : tests check_f432d589e71f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第一条（节选）　为了促进循环经济发展，提高资源利用效率，保护和改善环境，实现可持续发展，根据《中华人民共和国循环经济促进法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_97356cbeecd9_1 : Rule :=
  ⟨"促进循环经济发展", "提高资源利用效率", ["保护和改善环境", "实现可持续发展"], (some "根据《中华人民共和国循环经济促进法》"), (some "结合本市实际")⟩
theorem rule_97356cbeecd9_1 (e : Evidence) :
    review check_97356cbeecd9_1 e = .allSupported ↔ aligned check_97356cbeecd9_1 e :=
  allSupported_iff check_97356cbeecd9_1 e
example : tests check_97356cbeecd9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第一条（节选）　为了弘扬奉献、友爱、互助、进步的志愿服务精神，规范志愿服务活动，保障志愿者、志愿服务组织和志愿服务对象的合法权益，促进志愿服务事业发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_674908747713_1 : Rule :=
  ⟨"弘扬奉献、友爱、互助、进步的志愿服务精神", "规范志愿服务活动", ["保障志愿者、志愿服务组织和志愿服务对象的合法权益", "促进志愿服务事业发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_674908747713_1 (e : Evidence) :
    review check_674908747713_1 e = .allSupported ↔ aligned check_674908747713_1 e :=
  allSupported_iff check_674908747713_1 e
example : tests check_674908747713_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第一条（节选）　为了减少和消除烟草烟雾的危害，保障公众健康，创造良好的公共环境，建设健康大连、文明大连，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5201e509f8de_1 : Rule :=
  ⟨"减少和消除烟草烟雾的危害", "保障公众健康", ["创造良好的公共环境", "建设健康大连、文明大连"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5201e509f8de_1 (e : Evidence) :
    review check_5201e509f8de_1 e = .allSupported ↔ aligned check_5201e509f8de_1 e :=
  allSupported_iff check_5201e509f8de_1 e
example : tests check_5201e509f8de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第一条（节选）　为了加强教育督导工作，保障教育法律、法规实施和教育目标的实现，促进教育事业发展，根据《中华人民共和国教育法》及有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d7e5847b1a5c_1 : Rule :=
  ⟨"加强教育督导工作", "保障教育法律、法规实施和教育目标的实现", ["促进教育事业发展"], (some "根据《中华人民共和国教育法》及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d7e5847b1a5c_1 (e : Evidence) :
    review check_d7e5847b1a5c_1 e = .allSupported ↔ aligned check_d7e5847b1a5c_1 e :=
  allSupported_iff check_d7e5847b1a5c_1 e
example : tests check_d7e5847b1a5c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第一条（节选）　为了保障旅游者和旅游经营者的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》《辽宁省旅游条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fbac4d2b03b2_1 : Rule :=
  ⟨"保障旅游者和旅游经营者的合法权益", "规范旅游市场秩序", ["保护和合理利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》《辽宁省旅游条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fbac4d2b03b2_1 (e : Evidence) :
    review check_fbac4d2b03b2_1 e = .allSupported ↔ aligned check_fbac4d2b03b2_1 e :=
  allSupported_iff check_fbac4d2b03b2_1 e
example : tests check_fbac4d2b03b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，促进社会主义精神文明和生态文明建设，根据国务院《殡葬管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2dbbb55ca39_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["促进社会主义精神文明和生态文明建设"], (some "根据国务院《殡葬管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e2dbbb55ca39_1 (e : Evidence) :
    review check_e2dbbb55ca39_1 e = .allSupported ↔ aligned check_e2dbbb55ca39_1 e :=
  allSupported_iff check_e2dbbb55ca39_1 e
example : tests check_e2dbbb55ca39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第一条（节选）　为了贯彻习近平生态文明思想，预防和治理水土流失，保护和合理利用水土资源，改善生态环境，保障经济社会可持续发展，根据《中华人民共和国水土保持法》、《辽宁省水土保持条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe93f5db987d_1 : Rule :=
  ⟨"贯彻习近平生态文明思想", "预防和治理水土流失", ["保护和合理利用水土资源", "改善生态环境", "保障经济社会可持续发展"], (some "根据《中华人民共和国水土保持法》、《辽宁省水土保持条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fe93f5db987d_1 (e : Evidence) :
    review check_fe93f5db987d_1 e = .allSupported ↔ aligned check_fe93f5db987d_1 e :=
  allSupported_iff check_fe93f5db987d_1 e
example : tests check_fe93f5db987d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第一条（节选）　为了合理开发、利用、节约和保护水资源，实现水资源的可持续利用，适应国民经济和社会发展的需要，根据《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e48293ea89e_1 : Rule :=
  ⟨"合理开发、利用、节约和保护水资源", "实现水资源的可持续利用", ["适应国民经济和社会发展的需要"], (some "根据《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0e48293ea89e_1 (e : Evidence) :
    review check_0e48293ea89e_1 e = .allSupported ↔ aligned check_0e48293ea89e_1 e :=
  allSupported_iff check_0e48293ea89e_1 e
example : tests check_0e48293ea89e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第一条（节选）　为了保障经济困难和其他符合法定条件的公民获得必要的法律服务，规范和促进法律援助工作，根据国务院《法律援助条例》以及有关法律、法规的规定，结合大连市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba7f9f4980ba_1 : Rule :=
  ⟨"保障经济困难和其他符合法定条件的公民获得必要的法律服务", "规范和促进法律援助工作", [], (some "根据国务院《法律援助条例》以及有关法律、法规的规定"), (some "结合大连市实际")⟩
theorem rule_ba7f9f4980ba_1 (e : Evidence) :
    review check_ba7f9f4980ba_1 e = .allSupported ↔ aligned check_ba7f9f4980ba_1 e :=
  allSupported_iff check_ba7f9f4980ba_1 e
example : tests check_ba7f9f4980ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第一条（节选）　为了加强海域使用管理，维护国家海域所有权和海域使用秩序，保护海域使用权人的合法权益，促进海域的合理开发和可持续利用，根据《中华人民共和国海域使用管理法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b0d9c219fc9c_1 : Rule :=
  ⟨"加强海域使用管理", "维护国家海域所有权和海域使用秩序", ["保护海域使用权人的合法权益", "促进海域的合理开发和可持续利用"], (some "根据《中华人民共和国海域使用管理法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b0d9c219fc9c_1 (e : Evidence) :
    review check_b0d9c219fc9c_1 e = .allSupported ↔ aligned check_b0d9c219fc9c_1 e :=
  allSupported_iff check_b0d9c219fc9c_1 e
example : tests check_b0d9c219fc9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第一条（节选）　为了保护和改善海洋环境，保护海洋资源，防治污染损害，维护生态平衡，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国海洋环境保护法》《防治船舶污染海洋环境管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5dad91f0e2d5_1 : Rule :=
  ⟨"保护和改善海洋环境", "保护海洋资源", ["防治污染损害", "维护生态平衡", "保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国海洋环境保护法》《防治船舶污染海洋环境管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5dad91f0e2d5_1 (e : Evidence) :
    review check_5dad91f0e2d5_1 e = .allSupported ↔ aligned check_5dad91f0e2d5_1 e :=
  allSupported_iff check_5dad91f0e2d5_1 e
example : tests check_5dad91f0e2d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《辽宁省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8dcfaf8042b_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《辽宁省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f8dcfaf8042b_1 (e : Evidence) :
    review check_f8dcfaf8042b_1 e = .allSupported ↔ aligned check_f8dcfaf8042b_1 e :=
  allSupported_iff check_f8dcfaf8042b_1 e
example : tests check_f8dcfaf8042b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人、物业服务人的合法权益，营造良好的生活和工作环境，根据《中华人民共和国民法典》《物业管理条例》《辽宁省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_588eaf6617b7_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人、物业服务人的合法权益", ["营造良好的生活和工作环境"], (some "根据《中华人民共和国民法典》《物业管理条例》《辽宁省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_588eaf6617b7_1 (e : Evidence) :
    review check_588eaf6617b7_1 e = .allSupported ↔ aligned check_588eaf6617b7_1 e :=
  allSupported_iff check_588eaf6617b7_1 e
example : tests check_588eaf6617b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第一条（节选）　为了加强特种海产品资源的保护和合理开发利用，促进渔业可持续发展，根据《中华人民共和国渔业法》和有关法律、法规，结合大连市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dd30426d3c99_1 : Rule :=
  ⟨"加强特种海产品资源的保护和合理开发利用", "促进渔业可持续发展", [], (some "根据《中华人民共和国渔业法》和有关法律、法规"), (some "结合大连市实际")⟩
theorem rule_dd30426d3c99_1 (e : Evidence) :
    review check_dd30426d3c99_1 e = .allSupported ↔ aligned check_dd30426d3c99_1 e :=
  allSupported_iff check_dd30426d3c99_1 e
example : tests check_dd30426d3c99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第一条（节选）　为了保护和改善环境，防治污染和其他公害，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《辽宁省环境保护条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_320925f3caed_1 : Rule :=
  ⟨"保护和改善环境", "防治污染和其他公害", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《辽宁省环境保护条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_320925f3caed_1 (e : Evidence) :
    review check_320925f3caed_1 e = .allSupported ↔ aligned check_320925f3caed_1 e :=
  allSupported_iff check_320925f3caed_1 e
example : tests check_320925f3caed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善城乡环境，推进生态文明建设，建设美丽大连，促进本市经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》、《中华人民共和国循环经济促进法》、《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f9a76a581cd_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善城乡环境", ["推进生态文明建设", "建设美丽大连", "促进本市经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》、《中华人民共和国循环经济促进法》、《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4f9a76a581cd_1 (e : Evidence) :
    review check_4f9a76a581cd_1 e = .allSupported ↔ aligned check_4f9a76a581cd_1 e :=
  allSupported_iff check_4f9a76a581cd_1 e
example : tests check_4f9a76a581cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第一条（节选）　为了防治畜禽养殖污染，加强畜禽养殖废弃物的综合利用和无害化处理，保护和改善生态环境，保障公众健康，促进畜牧业持续健康发展，推进乡村振兴，根据《中华人民共和国环境保护法》、《中华人民共和国畜牧法》、《畜禽规模养殖污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2ee7efad73e6_1 : Rule :=
  ⟨"防治畜禽养殖污染", "加强畜禽养殖废弃物的综合利用和无害化处理", ["保护和改善生态环境", "保障公众健康", "促进畜牧业持续健康发展", "推进乡村振兴"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国畜牧法》、《畜禽规模养殖污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2ee7efad73e6_1 (e : Evidence) :
    review check_2ee7efad73e6_1 e = .allSupported ↔ aligned check_2ee7efad73e6_1 e :=
  allSupported_iff check_2ee7efad73e6_1 e
example : tests check_2ee7efad73e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文节选
第一条（节选）　为了加强知识产权保护，促进知识产权创造与运用，激发创新活力，加快发展新质生产力，推进知识产权强市建设，推动高质量发展，根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》和《辽宁省知识产权保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c7a67370032_1 : Rule :=
  ⟨"加强知识产权保护", "促进知识产权创造与运用", ["激发创新活力", "加快发展新质生产力", "推进知识产权强市建设", "推动高质量发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》和《辽宁省知识产权保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_7c7a67370032_1 (e : Evidence) :
    review check_7c7a67370032_1 e = .allSupported ↔ aligned check_7c7a67370032_1 e :=
  allSupported_iff check_7c7a67370032_1 e
example : tests check_7c7a67370032_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第一条（节选）　为了提升服务经营主体的能力和水平，保护经营主体合法权益，激发经营主体发展活力，持续优化营商环境，推动高质量发展，根据《优化营商环境条例》、《辽宁省优化营商环境条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ac28435bc4a_1 : Rule :=
  ⟨"提升服务经营主体的能力和水平", "保护经营主体合法权益", ["激发经营主体发展活力", "持续优化营商环境", "推动高质量发展"], (some "根据《优化营商环境条例》、《辽宁省优化营商环境条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7ac28435bc4a_1 (e : Evidence) :
    review check_7ac28435bc4a_1 e = .allSupported ↔ aligned check_7ac28435bc4a_1 e :=
  allSupported_iff check_7ac28435bc4a_1 e
example : tests check_7ac28435bc4a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第一条（节选）　为了加强轨道交通管理，促进轨道交通建设，保障安全运营，维护乘客、运营者的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_146540e08c10_1 : Rule :=
  ⟨"加强轨道交通管理", "促进轨道交通建设", ["保障安全运营", "维护乘客、运营者的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_146540e08c10_1 (e : Evidence) :
    review check_146540e08c10_1 e = .allSupported ↔ aligned check_146540e08c10_1 e :=
  allSupported_iff check_146540e08c10_1 e
example : tests check_146540e08c10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第一条（节选）　为了规范通信基础设施建设，保障通信基础设施安全和信息通畅，维护电信用户和电信业务经营者的合法权益，促进高质量发展，根据《中华人民共和国电信条例》、《辽宁省电信管理条例》和其他有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b27b22a96bca_1 : Rule :=
  ⟨"规范通信基础设施建设", "保障通信基础设施安全和信息通畅", ["维护电信用户和电信业务经营者的合法权益", "促进高质量发展"], (some "根据《中华人民共和国电信条例》、《辽宁省电信管理条例》和其他有关法律法规"), (some "结合本市实际")⟩
theorem rule_b27b22a96bca_1 (e : Evidence) :
    review check_b27b22a96bca_1 e = .allSupported ↔ aligned check_b27b22a96bca_1 e :=
  allSupported_iff check_b27b22a96bca_1 e
example : tests check_b27b22a96bca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全，保护通信自由和通信秘密，保护用户合法权益，促进本市邮政业健康发展，适应经济社会发展和人民生活需要，根据《中华人民共和国邮政法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_282d85aeb833_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护邮政通信与信息安全", "保护通信自由和通信秘密", "保护用户合法权益", "促进本市邮政业健康发展", "适应经济社会发展和人民生活需要"], (some "根据《中华人民共和国邮政法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_282d85aeb833_1 (e : Evidence) :
    review check_282d85aeb833_1 e = .allSupported ↔ aligned check_282d85aeb833_1 e :=
  allSupported_iff check_282d85aeb833_1 e
example : tests check_282d85aeb833_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第一条（节选）　为加强风景名胜区管理，依法保护、利用和开发风景名胜资源，根据国务院《风景名胜区条例》及国家有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5dda7c4c56ac_1 : Rule :=
  ⟨"加强风景名胜区管理", "依法保护、利用和开发风景名胜资源", [], (some "根据国务院《风景名胜区条例》及国家有关规定"), (some "结合本市实际")⟩
theorem rule_5dda7c4c56ac_1 (e : Evidence) :
    review check_5dda7c4c56ac_1 e = .allSupported ↔ aligned check_5dda7c4c56ac_1 e :=
  allSupported_iff check_5dda7c4c56ac_1 e
example : tests check_5dda7c4c56ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第一条（节选）　为了加强港口管理，维护港口安全与经营秩序，保护当事人的合法权益，促进港口建设与发展，根据《中华人民共和国港口法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_073d63c669fb_1 : Rule :=
  ⟨"加强港口管理", "维护港口安全与经营秩序", ["保护当事人的合法权益", "促进港口建设与发展"], (some "根据《中华人民共和国港口法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_073d63c669fb_1 (e : Evidence) :
    review check_073d63c669fb_1 e = .allSupported ↔ aligned check_073d63c669fb_1 e :=
  allSupported_iff check_073d63c669fb_1 e
example : tests check_073d63c669fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连金石滩国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa58327a07133
原文节选
第一条（节选）　为了推动大连金石滩国家旅游度假区体制机制创新，不断丰富旅游供给，满足人民日益增长的旅游度假休闲需求，实现可持续、高质量发展，根据法律、法规及有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_457948a6f076_1 : Rule :=
  ⟨"推动大连金石滩国家旅游度假区体制机制创新", "不断丰富旅游供给", ["满足人民日益增长的旅游度假休闲需求", "实现可持续、高质量发展"], (some "根据法律、法规及有关规定"), (some "结合本市实际")⟩
theorem rule_457948a6f076_1 (e : Evidence) :
    review check_457948a6f076_1 e = .allSupported ↔ aligned check_457948a6f076_1 e :=
  allSupported_iff check_457948a6f076_1 e
example : tests check_457948a6f076_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第一条（节选）　为了促进、保障大连高新技术产业园区建设和发展，规范管理，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a15cea3ea74_1 : Rule :=
  ⟨"促进、保障大连高新技术产业园区建设和发展", "规范管理", [], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_6a15cea3ea74_1 (e : Evidence) :
    review check_6a15cea3ea74_1 e = .allSupported ↔ aligned check_6a15cea3ea74_1 e :=
  allSupported_iff check_6a15cea3ea74_1 e
example : tests check_6a15cea3ea74_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
