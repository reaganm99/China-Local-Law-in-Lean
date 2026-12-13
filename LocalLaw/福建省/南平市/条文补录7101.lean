import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，维护国家法制统一，全面推进依法治市，根据《中华人民共和国立法法》《福建省人民代表大会及其常务委员会立法条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_650a97aa7304_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "维护国家法制统一", "全面推进依法治市"], (some "根据《中华人民共和国立法法》《福建省人民代表大会及其常务委员会立法条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_650a97aa7304_1 (e : Evidence) :
    review check_650a97aa7304_1 e = .allSupported ↔ aligned check_650a97aa7304_1 e :=
  allSupported_iff check_650a97aa7304_1 e
example : tests check_650a97aa7304_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第一条（节选）　为了完善、巩固和坚持科技特派员制度，促进科技成果转化，发展农业新质生产力，服务乡村全面振兴，根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》、《中华人民共和国农业技术推广法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1337f75b0e61_1 : Rule :=
  ⟨"完善、巩固和坚持科技特派员制度", "促进科技成果转化", ["发展农业新质生产力", "服务乡村全面振兴"], (some "根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》、《中华人民共和国农业技术推广法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1337f75b0e61_1 (e : Evidence) :
    review check_1337f75b0e61_1 e = .allSupported ↔ aligned check_1337f75b0e61_1 e :=
  allSupported_iff check_1337f75b0e61_1 e
example : tests check_1337f75b0e61_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第一条（节选）　为了加强停车场的规划、建设、使用和管理，改善停车环境和道路通行状况，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_c885bab9d078_1 : Rule :=
  ⟨"加强停车场的规划、建设、使用和管理", "改善停车环境和道路通行状况", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_c885bab9d078_1 (e : Evidence) :
    review check_c885bab9d078_1 e = .allSupported ↔ aligned check_c885bab9d078_1 e :=
  allSupported_iff check_c885bab9d078_1 e
example : tests check_c885bab9d078_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、优美、文明、和谐的城市生活和工作环境，根据国务院《城市市容和环境卫生管理条例》、《福建省城市市容和环境卫生管理办法》和有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_0d5594b6f57e_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、优美、文明、和谐的城市生活和工作环境", [], (some "根据国务院《城市市容和环境卫生管理条例》、《福建省城市市容和环境卫生管理办法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0d5594b6f57e_1 (e : Evidence) :
    review check_0d5594b6f57e_1 e = .allSupported ↔ aligned check_0d5594b6f57e_1 e :=
  allSupported_iff check_0d5594b6f57e_1 e
example : tests check_0d5594b6f57e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第一条（节选）　为了加强对廊桥的保护与管理，促进廊桥传统营造技艺的传承和发展，根据《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》和《福建省历史文化名城名镇名村和传统村落保护条例》、《福建省传统风貌建筑保护条例》等有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_9abaa1212eef_1 : Rule :=
  ⟨"加强对廊桥的保护与管理", "促进廊桥传统营造技艺的传承和发展", [], (some "根据《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》和《福建省历史文化名城名镇名村和传统村落保护条例》、《福建省传统风貌建筑保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9abaa1212eef_1 (e : Evidence) :
    review check_9abaa1212eef_1 e = .allSupported ↔ aligned check_9abaa1212eef_1 e :=
  allSupported_iff check_9abaa1212eef_1 e
example : tests check_9abaa1212eef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第一条（节选）　为了加强建瓯历史文化名城保护，传承和弘扬优秀历史文化，统筹协调历史文化遗产保护利用与城乡建设发展，根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》和《福建省历史文化名城名镇名村和传统村落保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9db674fea313_1 : Rule :=
  ⟨"加强建瓯历史文化名城保护", "传承和弘扬优秀历史文化", ["统筹协调历史文化遗产保护利用与城乡建设发展"], (some "根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》和《福建省历史文化名城名镇名村和传统村落保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9db674fea313_1 (e : Evidence) :
    review check_9db674fea313_1 e = .allSupported ↔ aligned check_9db674fea313_1 e :=
  allSupported_iff check_9db674fea313_1 e
example : tests check_9db674fea313_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第一条（节选）　为了加强户外广告设施和招牌设置管理，营造规范有序、整洁优美的城乡环境，根据《中华人民共和国城乡规划法》《中华人民共和国广告法》、国务院《城市市容和环境卫生管理条例》和《福建省城市市容和环境卫生管理办法》等有关法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_2d0f699c5cce_1 : Rule :=
  ⟨"加强户外广告设施和招牌设置管理", "营造规范有序、整洁优美的城乡环境", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国广告法》、国务院《城市市容和环境卫生管理条例》和《福建省城市市容和环境卫生管理办法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2d0f699c5cce_1 (e : Evidence) :
    review check_2d0f699c5cce_1 e = .allSupported ↔ aligned check_2d0f699c5cce_1 e :=
  allSupported_iff check_2d0f699c5cce_1 e
example : tests check_2d0f699c5cce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第一条（节选）　为了加强对朱子文化遗存的保护，传承和弘扬中华民族优秀传统文化，根据《中华人民共和国文物保护法》《福建省文物保护管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2baa7a7ae66_1 : Rule :=
  ⟨"加强对朱子文化遗存的保护", "传承和弘扬中华民族优秀传统文化", [], (some "根据《中华人民共和国文物保护法》《福建省文物保护管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e2baa7a7ae66_1 (e : Evidence) :
    review check_e2baa7a7ae66_1 e = .allSupported ↔ aligned check_e2baa7a7ae66_1 e :=
  allSupported_iff check_e2baa7a7ae66_1 e
example : tests check_e2baa7a7ae66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文节选
第一条（节选）　为了加强河岸生态地的保护和管理，发展水美经济，加快绿色发展，推进生态文明建设，根据《福建省河道保护管理条例》和有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_bbaf48241c89_1 : Rule :=
  ⟨"加强河岸生态地的保护和管理", "发展水美经济", ["加快绿色发展", "推进生态文明建设"], (some "根据《福建省河道保护管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bbaf48241c89_1 (e : Evidence) :
    review check_bbaf48241c89_1 e = .allSupported ↔ aligned check_bbaf48241c89_1 e :=
  allSupported_iff check_bbaf48241c89_1 e
example : tests check_bbaf48241c89_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第一条（节选）　为了规范海绵城市建设和管理，保护和改善城市生态环境，促进城市建设与生态系统和谐发展，根据《中华人民共和国城乡规划法》《建设工程质量管理条例》《城镇排水与污水处理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe51e9f285c0_1 : Rule :=
  ⟨"规范海绵城市建设和管理", "保护和改善城市生态环境", ["促进城市建设与生态系统和谐发展"], (some "根据《中华人民共和国城乡规划法》《建设工程质量管理条例》《城镇排水与污水处理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_fe51e9f285c0_1 (e : Evidence) :
    review check_fe51e9f285c0_1 e = .allSupported ↔ aligned check_fe51e9f285c0_1 e :=
  allSupported_iff check_fe51e9f285c0_1 e
example : tests check_fe51e9f285c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全和公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《福建省水资源条例》、《福建省城乡供水条例》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_a11bec652210_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全和公众健康", ["推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《福建省水资源条例》、《福建省城乡供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a11bec652210_1 (e : Evidence) :
    review check_a11bec652210_1 e = .allSupported ↔ aligned check_a11bec652210_1 e :=
  allSupported_iff check_a11bec652210_1 e
example : tests check_a11bec652210_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
