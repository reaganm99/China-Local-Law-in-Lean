import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第一条（节选）　为了加强漳州古城的保护、管理和利用，传承优秀历史文化遗产，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee2e672cd247_1 : Rule :=
  ⟨"加强漳州古城的保护、管理和利用", "传承优秀历史文化遗产", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ee2e672cd247_1 (e : Evidence) :
    review check_ee2e672cd247_1 e = .allSupported ↔ aligned check_ee2e672cd247_1 e :=
  allSupported_iff check_ee2e672cd247_1 e
example : tests check_ee2e672cd247_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量和效率，发挥立法的引领和推动作用，全面推进依法治市，建设法治漳州，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《福建省人民代表大会及其常务委员会立法条例》等规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a97c2fdcdf8b_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量和效率", ["发挥立法的引领和推动作用", "全面推进依法治市", "建设法治漳州"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《福建省人民代表大会及其常务委员会立法条例》等规定"), (some "结合本市实际")⟩
theorem rule_a97c2fdcdf8b_1 (e : Evidence) :
    review check_a97c2fdcdf8b_1 e = .allSupported ↔ aligned check_a97c2fdcdf8b_1 e :=
  allSupported_iff check_a97c2fdcdf8b_1 e
example : tests check_a97c2fdcdf8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第一条（节选）　为了保护和改善生态环境，防治农用地土壤污染，保障水源安全和公众健康，推动土壤资源永续利用，根据《中华人民共和国生态环境法典》、《福建省土壤污染防治条例》等有关法律法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_14f6752e9731_1 : Rule :=
  ⟨"保护和改善生态环境", "防治农用地土壤污染", ["保障水源安全和公众健康", "推动土壤资源永续利用"], (some "根据《中华人民共和国生态环境法典》、《福建省土壤污染防治条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_14f6752e9731_1 (e : Evidence) :
    review check_14f6752e9731_1 e = .allSupported ↔ aligned check_14f6752e9731_1 e :=
  allSupported_iff check_14f6752e9731_1 e
example : tests check_14f6752e9731_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第一条（节选）　为了加强城市公共停车管理，合理引导停车需求，规范停车秩序，改善城市交通环境，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_9d8a6119fcd8_1 : Rule :=
  ⟨"加强城市公共停车管理", "合理引导停车需求", ["规范停车秩序", "改善城市交通环境"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_9d8a6119fcd8_1 (e : Evidence) :
    review check_9d8a6119fcd8_1 e = .allSupported ↔ aligned check_9d8a6119fcd8_1 e :=
  allSupported_iff check_9d8a6119fcd8_1 e
example : tests check_9d8a6119fcd8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州市城市文明养犬若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2
原文节选
第一条（节选）　为了加强城市养犬管理，引导和促进社会文明，维护社会公共秩序，保障公民身体健康和人身安全，根据有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f3eb0da1cca9_1 : Rule :=
  ⟨"加强城市养犬管理", "引导和促进社会文明", ["维护社会公共秩序", "保障公民身体健康和人身安全"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_f3eb0da1cca9_1 (e : Evidence) :
    review check_f3eb0da1cca9_1 e = .allSupported ↔ aligned check_f3eb0da1cca9_1 e :=
  allSupported_iff check_f3eb0da1cca9_1 e
example : tests check_f3eb0da1cca9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《福建省大气污染防治条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_63f46cd41419_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《福建省大气污染防治条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_63f46cd41419_1 (e : Evidence) :
    review check_63f46cd41419_1 e = .allSupported ↔ aligned check_63f46cd41419_1 e :=
  allSupported_iff check_63f46cd41419_1 e
example : tests check_63f46cd41419_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第一条（节选）　为了加强市区内河管理和保护，规范开发利用，保障排水防涝安全，改善水生态环境，发挥市区内河的综合效益，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《福建省河道保护管理条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f69eb893d04a_1 : Rule :=
  ⟨"加强市区内河管理和保护", "规范开发利用", ["保障排水防涝安全", "改善水生态环境", "发挥市区内河的综合效益"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《福建省河道保护管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f69eb893d04a_1 (e : Evidence) :
    review check_f69eb893d04a_1 e = .allSupported ↔ aligned check_f69eb893d04a_1 e :=
  allSupported_iff check_f69eb893d04a_1 e
example : tests check_f69eb893d04a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、有序、文明的城市环境，根据国务院《城市市容和环境卫生管理条例》、《福建省城市市容和环境卫生管理办法》和相关法律、法规规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_9f76b7a09ac8_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、有序、文明的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》、《福建省城市市容和环境卫生管理办法》和相关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_9f76b7a09ac8_1 (e : Evidence) :
    review check_9f76b7a09ac8_1 e = .allSupported ↔ aligned check_9f76b7a09ac8_1 e :=
  allSupported_iff check_9f76b7a09ac8_1 e
example : tests check_9f76b7a09ac8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第一条（节选）　为了加强建筑垃圾管理，维护和改善市容和环境卫生，促进生态文明建设，根据《中华人民共和国生态环境法典》等有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_06ea1a0f2454_1 : Rule :=
  ⟨"加强建筑垃圾管理", "维护和改善市容和环境卫生", ["促进生态文明建设"], (some "根据《中华人民共和国生态环境法典》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_06ea1a0f2454_1 (e : Evidence) :
    review check_06ea1a0f2454_1 e = .allSupported ↔ aligned check_06ea1a0f2454_1 e :=
  allSupported_iff check_06ea1a0f2454_1 e
example : tests check_06ea1a0f2454_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第一条（节选）　为了规范户外广告和招牌的规划、设置与管理，保障公共安全，提升城市品质，根据《中华人民共和国广告法》《中华人民共和国城乡规划法》和国务院《城市市容和环境卫生管理条例》等有关法律、行政法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_5385b59c8073_1 : Rule :=
  ⟨"规范户外广告和招牌的规划、设置与管理", "保障公共安全", ["提升城市品质"], (some "根据《中华人民共和国广告法》《中华人民共和国城乡规划法》和国务院《城市市容和环境卫生管理条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_5385b59c8073_1 (e : Evidence) :
    review check_5385b59c8073_1 e = .allSupported ↔ aligned check_5385b59c8073_1 e :=
  allSupported_iff check_5385b59c8073_1 e
example : tests check_5385b59c8073_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文节选
第一条（节选）　为了提高行政效能，加快推进政务服务标准化、规范化、便利化，建设人民满意的服务型政府，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_04c9c217521d_1 : Rule :=
  ⟨"提高行政效能", "加快推进政务服务标准化、规范化、便利化", ["建设人民满意的服务型政府"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_04c9c217521d_1 (e : Evidence) :
    review check_04c9c217521d_1 e = .allSupported ↔ aligned check_04c9c217521d_1 e :=
  allSupported_iff check_04c9c217521d_1 e
example : tests check_04c9c217521d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第一条（节选）　为了防治海域养殖污染，保护和改善海洋生态环境，促进海域养殖业绿色高质量发展，根据《中华人民共和国生态环境法典》、《福建省海洋环境保护条例》等法律法规规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_d9b4be4ef8e4_1 : Rule :=
  ⟨"防治海域养殖污染", "保护和改善海洋生态环境", ["促进海域养殖业绿色高质量发展"], (some "根据《中华人民共和国生态环境法典》、《福建省海洋环境保护条例》等法律法规规定"), (some "结合本市实际")⟩
theorem rule_d9b4be4ef8e4_1 (e : Evidence) :
    review check_d9b4be4ef8e4_1 e = .allSupported ↔ aligned check_d9b4be4ef8e4_1 e :=
  allSupported_iff check_d9b4be4ef8e4_1 e
example : tests check_d9b4be4ef8e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第一条（节选）　为了推进海绵城市建设，规范海绵城市管理，保护和改善城市生态环境，促进人与自然和谐共生，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_643663e2c9d1_1 : Rule :=
  ⟨"推进海绵城市建设", "规范海绵城市管理", ["保护和改善城市生态环境", "促进人与自然和谐共生"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_643663e2c9d1_1 (e : Evidence) :
    review check_643663e2c9d1_1 e = .allSupported ↔ aligned check_643663e2c9d1_1 e :=
  allSupported_iff check_643663e2c9d1_1 e
example : tests check_643663e2c9d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第一条（节选）　为了加强生活垃圾管理，改善人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》以及《福建省城乡生活垃圾管理条例》等相关法律法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_cbaa54626751_1 : Rule :=
  ⟨"加强生活垃圾管理", "改善人居环境", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》以及《福建省城乡生活垃圾管理条例》等相关法律法规"), (some "结合本市实际")⟩
theorem rule_cbaa54626751_1 (e : Evidence) :
    review check_cbaa54626751_1 e = .allSupported ↔ aligned check_cbaa54626751_1 e :=
  allSupported_iff check_cbaa54626751_1 e
example : tests check_cbaa54626751_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文节选
第一条（节选）　为了加强对饮用水水源的保护，保障饮用水安全，维护公众身体健康和生命安全，根据《中华人民共和国生态环境法典》、《福建省水污染防治条例》等有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_2b80cc9487a2_1 : Rule :=
  ⟨"加强对饮用水水源的保护", "保障饮用水安全", ["维护公众身体健康和生命安全"], (some "根据《中华人民共和国生态环境法典》、《福建省水污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2b80cc9487a2_1 (e : Evidence) :
    review check_2b80cc9487a2_1 e = .allSupported ↔ aligned check_2b80cc9487a2_1 e :=
  allSupported_iff check_2b80cc9487a2_1 e
example : tests check_2b80cc9487a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《漳州水仙花保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef
原文节选
第一条（节选）　为了加强漳州水仙花保护管理，促进漳州水仙花文化传承，推动漳州水仙花产业可持续发展，根据有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_711183634ab7_1 : Rule :=
  ⟨"加强漳州水仙花保护管理", "促进漳州水仙花文化传承", ["推动漳州水仙花产业可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_711183634ab7_1 (e : Evidence) :
    review check_711183634ab7_1 e = .allSupported ↔ aligned check_711183634ab7_1 e :=
  allSupported_iff check_711183634ab7_1 e
example : tests check_711183634ab7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
