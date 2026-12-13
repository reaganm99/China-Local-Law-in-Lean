import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第一条（节选）　为了加强传统村落的保护和利用，维护传统村落风貌，传承优秀历史文化遗产，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef7065c37e97_1 : Rule :=
  ⟨"加强传统村落的保护和利用", "维护传统村落风貌", ["传承优秀历史文化遗产"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ef7065c37e97_1 (e : Evidence) :
    review check_ef7065c37e97_1 e = .allSupported ↔ aligned check_ef7065c37e97_1 e :=
  allSupported_iff check_ef7065c37e97_1 e
example : tests check_ef7065c37e97_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第一条（节选）　为了规范住宅小区物业管理活动，维护业主、物业服务人以及相关主体的合法权益，营造安全、文明、和谐、美好的人居环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和《河南省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f56bef3f9b7c_1 : Rule :=
  ⟨"规范住宅小区物业管理活动", "维护业主、物业服务人以及相关主体的合法权益", ["营造安全、文明、和谐、美好的人居环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《河南省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f56bef3f9b7c_1 (e : Evidence) :
    review check_f56bef3f9b7c_1 e = .allSupported ↔ aligned check_f56bef3f9b7c_1 e :=
  allSupported_iff check_f56bef3f9b7c_1 e
example : tests check_f56bef3f9b7c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第一条（节选）　为了提升信阳毛尖茶品质，加强信阳毛尖茶品牌保护，促进信阳毛尖茶产业高质量发展，传承信阳毛尖茶文化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7aa218003b2_1 : Rule :=
  ⟨"提升信阳毛尖茶品质", "加强信阳毛尖茶品牌保护", ["促进信阳毛尖茶产业高质量发展", "传承信阳毛尖茶文化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c7aa218003b2_1 (e : Evidence) :
    review check_c7aa218003b2_1 e = .allSupported ↔ aligned check_c7aa218003b2_1 e :=
  allSupported_iff check_c7aa218003b2_1 e
example : tests check_c7aa218003b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第一条（节选）　为了规范停车场建设和管理，优化停车秩序，改善城市人居环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_878f8b2750ab_1 : Rule :=
  ⟨"规范停车场建设和管理", "优化停车秩序", ["改善城市人居环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_878f8b2750ab_1 (e : Evidence) :
    review check_878f8b2750ab_1 e = .allSupported ↔ aligned check_878f8b2750ab_1 e :=
  allSupported_iff check_878f8b2750ab_1 e
example : tests check_878f8b2750ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第一条（节选）　为了创造和保持整洁、优美、文明的城乡人居环境，提高生活品质，促进经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_37343e54f7f2_1 : Rule :=
  ⟨"创造和保持整洁、优美、文明的城乡人居环境", "提高生活品质", ["促进经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_37343e54f7f2_1 (e : Evidence) :
    review check_37343e54f7f2_1 e = .allSupported ↔ aligned check_37343e54f7f2_1 e :=
  allSupported_iff check_37343e54f7f2_1 e
example : tests check_37343e54f7f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第一条（节选）　为了提高城乡社区治理水平，推进基层治理体系和治理能力现代化，建设平安和谐法治信阳，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dc728825f41d_1 : Rule :=
  ⟨"提高城乡社区治理水平", "推进基层治理体系和治理能力现代化", ["建设平安和谐法治信阳"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dc728825f41d_1 (e : Evidence) :
    review check_dc728825f41d_1 e = .allSupported ↔ aligned check_dc728825f41d_1 e :=
  allSupported_iff check_dc728825f41d_1 e
example : tests check_dc728825f41d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第一条（节选）　为了加强和规范城市市容和环境卫生管理，创造整洁、优美、文明、宜居的城市环境，根据国务院《城市市容和环境卫生管理条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e96b4b3ef705_1 : Rule :=
  ⟨"加强和规范城市市容和环境卫生管理", "创造整洁、优美、文明、宜居的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e96b4b3ef705_1 (e : Evidence) :
    review check_e96b4b3ef705_1 e = .allSupported ↔ aligned check_e96b4b3ef705_1 e :=
  allSupported_iff check_e96b4b3ef705_1 e
example : tests check_e96b4b3ef705_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第一条（节选）　为了保障城市排水设施安全运行，防治洪涝灾害，保护和改善生态环境，推进海绵城市建设，促进经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_667813961dc9_1 : Rule :=
  ⟨"保障城市排水设施安全运行", "防治洪涝灾害", ["保护和改善生态环境", "推进海绵城市建设", "促进经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_667813961dc9_1 (e : Evidence) :
    review check_667813961dc9_1 e = .allSupported ↔ aligned check_667813961dc9_1 e :=
  allSupported_iff check_667813961dc9_1 e
example : tests check_667813961dc9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第一条（节选）　为了加强城市道路交通安全设施建设、管理，预防和减少道路交通事故，保障道路交通安全、有序、畅通，根据《中华人民共和国道路交通安全法》、国务院《城市道路管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_946462194ae8_1 : Rule :=
  ⟨"加强城市道路交通安全设施建设、管理", "预防和减少道路交通事故", ["保障道路交通安全、有序、畅通"], (some "根据《中华人民共和国道路交通安全法》、国务院《城市道路管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_946462194ae8_1 (e : Evidence) :
    review check_946462194ae8_1 e = .allSupported ↔ aligned check_946462194ae8_1 e :=
  allSupported_iff check_946462194ae8_1 e
example : tests check_946462194ae8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，全面推进美丽信阳建设，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ea33ca1693db_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "建设生态文明", "全面推进美丽信阳建设", "加快推进人与自然和谐共生的现代化"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ea33ca1693db_1 (e : Evidence) :
    review check_ea33ca1693db_1 e = .allSupported ↔ aligned check_ea33ca1693db_1 e :=
  allSupported_iff check_ea33ca1693db_1 e
example : tests check_ea33ca1693db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第一条（节选）　为了加强对鲇鱼山水库饮用水水源的保护和管理，防治水污染，保障饮用水安全，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d080b10cadfd_1 : Rule :=
  ⟨"加强对鲇鱼山水库饮用水水源的保护和管理", "防治水污染", ["保障饮用水安全"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d080b10cadfd_1 (e : Evidence) :
    review check_d080b10cadfd_1 e = .allSupported ↔ aligned check_d080b10cadfd_1 e :=
  allSupported_iff check_d080b10cadfd_1 e
example : tests check_d080b10cadfd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
