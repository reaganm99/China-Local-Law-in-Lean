import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第一条（节选）　为了加强扬州古城保护，继承和保护优秀历史文化遗产，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》、《江苏省历史文化名城名镇保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_234192e19514_1 : Rule :=
  ⟨"加强扬州古城保护", "继承和保护优秀历史文化遗产", [], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》、《江苏省历史文化名城名镇保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_234192e19514_1 (e : Evidence) :
    review check_234192e19514_1 e = .allSupported ↔ aligned check_234192e19514_1 e :=
  allSupported_iff check_234192e19514_1 e
example : tests check_234192e19514_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第一条（节选）　为了深入实施产业强市战略、人才兴市战略和创新驱动发展战略，加快建设产业科创名城，根据《中华人民共和国科学技术进步法》《江苏省科学技术进步条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3dfeb309317_1 : Rule :=
  ⟨"深入实施产业强市战略、人才兴市战略和创新驱动发展战略", "加快建设产业科创名城", [], (some "根据《中华人民共和国科学技术进步法》《江苏省科学技术进步条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a3dfeb309317_1 (e : Evidence) :
    review check_a3dfeb309317_1 e = .allSupported ↔ aligned check_a3dfeb309317_1 e :=
  allSupported_iff check_a3dfeb309317_1 e
example : tests check_a3dfeb309317_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第一条（节选）　为了促进产业与教育深度融合，培育发展新质生产力，根据《中华人民共和国教育法》、《中华人民共和国职业教育法》和《江苏省职业教育校企合作促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff80da77009e_1 : Rule :=
  ⟨"促进产业与教育深度融合", "培育发展新质生产力", [], (some "根据《中华人民共和国教育法》、《中华人民共和国职业教育法》和《江苏省职业教育校企合作促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ff80da77009e_1 (e : Evidence) :
    review check_ff80da77009e_1 e = .allSupported ↔ aligned check_ff80da77009e_1 e :=
  allSupported_iff check_ff80da77009e_1 e
example : tests check_ff80da77009e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场主体发展活力，推进治理体系和治理能力现代化，推动高质量发展，根据国务院《优化营商环境条例》、《江苏省优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e58a39aaac9d_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场主体发展活力", "推进治理体系和治理能力现代化", "推动高质量发展"], (some "根据国务院《优化营商环境条例》、《江苏省优化营商环境条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e58a39aaac9d_1 (e : Evidence) :
    review check_e58a39aaac9d_1 e = .allSupported ↔ aligned check_e58a39aaac9d_1 e :=
  allSupported_iff check_e58a39aaac9d_1 e
example : tests check_e58a39aaac9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市住宅小区电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d888931331a
原文节选
第一条（节选）　为了加强住宅小区电动自行车充电安全管理，预防和减少火灾等事故，保护人身、财产安全，维护社会公共安全，根据《中华人民共和国消防法》《江苏省消防条例》《江苏省电动自行车管理条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_66d0d0cc69d0_1 : Rule :=
  ⟨"加强住宅小区电动自行车充电安全管理", "预防和减少火灾等事故", ["保护人身、财产安全", "维护社会公共安全"], (some "根据《中华人民共和国消防法》《江苏省消防条例》《江苏省电动自行车管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_66d0d0cc69d0_1 (e : Evidence) :
    review check_66d0d0cc69d0_1 e = .allSupported ↔ aligned check_66d0d0cc69d0_1 e :=
  allSupported_iff check_66d0d0cc69d0_1 e
example : tests check_66d0d0cc69d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护业主、物业服务企业的合法权益，推动建设和谐宜居社区，提高人民群众对居住环境的满意度，根据《中华人民共和国民法典》、国务院《物业管理条例》和《江苏省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2d6534afc19_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护业主、物业服务企业的合法权益", ["推动建设和谐宜居社区", "提高人民群众对居住环境的满意度"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《江苏省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e2d6534afc19_1 (e : Evidence) :
    review check_e2d6534afc19_1 e = .allSupported ↔ aligned check_e2d6534afc19_1 e :=
  allSupported_iff check_e2d6534afc19_1 e
example : tests check_e2d6534afc19_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第一条（节选）　为了加强住宅电梯安全管理，预防和减少事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和《江苏省特种设备安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3a0b2eb69ac_1 : Rule :=
  ⟨"加强住宅电梯安全管理", "预防和减少事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和《江苏省特种设备安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a3a0b2eb69ac_1 (e : Evidence) :
    review check_a3a0b2eb69ac_1 e = .allSupported ↔ aligned check_a3a0b2eb69ac_1 e :=
  allSupported_iff check_a3a0b2eb69ac_1 e
example : tests check_a3a0b2eb69ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第一条（节选）　为了促进儿童友好城市建设，推动践行儿童友好理念，实现儿童更好成长目标，根据《中华人民共和国未成年人保护法》、《江苏省未成年人保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f52c6c48e12c_1 : Rule :=
  ⟨"促进儿童友好城市建设", "推动践行儿童友好理念", ["实现儿童更好成长目标"], (some "根据《中华人民共和国未成年人保护法》、《江苏省未成年人保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f52c6c48e12c_1 (e : Evidence) :
    review check_f52c6c48e12c_1 e = .allSupported ↔ aligned check_f52c6c48e12c_1 e :=
  allSupported_iff check_f52c6c48e12c_1 e
example : tests check_f52c6c48e12c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第一条（节选）　为了促进公园事业健康发展，改善生态和人居环境，根据相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8f2a63b7cb35_1 : Rule :=
  ⟨"促进公园事业健康发展", "改善生态和人居环境", [], (some "根据相关法律、法规"), (some "结合本市实际")⟩
theorem rule_8f2a63b7cb35_1 (e : Evidence) :
    review check_8f2a63b7cb35_1 e = .allSupported ↔ aligned check_8f2a63b7cb35_1 e :=
  allSupported_iff check_8f2a63b7cb35_1 e
example : tests check_8f2a63b7cb35_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第一条（节选）　为了规范农贸市场管理，维护农贸市场秩序，促进农贸市场健康发展，依据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_033bdbfc7ceb_1 : Rule :=
  ⟨"规范农贸市场管理", "维护农贸市场秩序", ["促进农贸市场健康发展"], (some "依据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_033bdbfc7ceb_1 (e : Evidence) :
    review check_033bdbfc7ceb_1 e = .allSupported ↔ aligned check_033bdbfc7ceb_1 e :=
  allSupported_iff check_033bdbfc7ceb_1 e
example : tests check_033bdbfc7ceb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第一条（节选）　为了规范制定地方性法规活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3416fc61315e_1 : Rule :=
  ⟨"规范制定地方性法规活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》"), (some "结合本市实际")⟩
theorem rule_3416fc61315e_1 (e : Evidence) :
    review check_3416fc61315e_1 e = .allSupported ↔ aligned check_3416fc61315e_1 e :=
  allSupported_iff check_3416fc61315e_1 e
example : tests check_3416fc61315e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第一条（节选）　为了加强大运河文化遗产的保护、传承和利用，发挥大运河文化遗产在区域经济社会发展中的作用，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《江苏省人民代表大会常务委员会关于促进大运河文化带建设的决定》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf5176a3d232_1 : Rule :=
  ⟨"加强大运河文化遗产的保护、传承和利用", "发挥大运河文化遗产在区域经济社会发展中的作用", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《江苏省人民代表大会常务委员会关于促进大运河文化带建设的决定》等法律、法规"), (some "结合本市实际")⟩
theorem rule_cf5176a3d232_1 (e : Evidence) :
    review check_cf5176a3d232_1 e = .allSupported ↔ aligned check_cf5176a3d232_1 e :=
  allSupported_iff check_cf5176a3d232_1 e
example : tests check_cf5176a3d232_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第一条（节选）　为了规范和促进居家养老服务发展，适应居家老年人养老需求，提高老年人生活质量，根据《中华人民共和国老年人权益保障法》《江苏省养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4c8ef561e37f_1 : Rule :=
  ⟨"规范和促进居家养老服务发展", "适应居家老年人养老需求", ["提高老年人生活质量"], (some "根据《中华人民共和国老年人权益保障法》《江苏省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4c8ef561e37f_1 (e : Evidence) :
    review check_4c8ef561e37f_1 e = .allSupported ↔ aligned check_4c8ef561e37f_1 e :=
  allSupported_iff check_4c8ef561e37f_1 e
example : tests check_4c8ef561e37f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第一条（节选）　为了加强市区停车场规划建设，规范停车场使用管理，提高停车场资源统筹利用水平，维护停车秩序，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0512061ac914_1 : Rule :=
  ⟨"加强市区停车场规划建设", "规范停车场使用管理", ["提高停车场资源统筹利用水平", "维护停车秩序"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0512061ac914_1 (e : Evidence) :
    review check_0512061ac914_1 e = .allSupported ↔ aligned check_0512061ac914_1 e :=
  allSupported_iff check_0512061ac914_1 e
example : tests check_0512061ac914_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》、《江苏省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a78c034ec17_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《江苏省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6a78c034ec17_1 (e : Evidence) :
    review check_6a78c034ec17_1 e = .allSupported ↔ aligned check_6a78c034ec17_1 e :=
  allSupported_iff check_6a78c034ec17_1 e
example : tests check_6a78c034ec17_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第一条（节选）　为了保护和合理利用旅游资源，促进旅游业高质量发展，建设国际文化旅游名城，根据《中华人民共和国旅游法》《江苏省旅游条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b96a6069c042_1 : Rule :=
  ⟨"保护和合理利用旅游资源", "促进旅游业高质量发展", ["建设国际文化旅游名城"], (some "根据《中华人民共和国旅游法》《江苏省旅游条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b96a6069c042_1 (e : Evidence) :
    review check_b96a6069c042_1 e = .allSupported ↔ aligned check_b96a6069c042_1 e :=
  allSupported_iff check_b96a6069c042_1 e
example : tests check_b96a6069c042_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第一条（节选）　为了加强和规范海绵城市建设管理，保护和改善城市水生态、涵养水资源，增强城市防洪排涝能力，促进人与自然和谐发展，根据《中华人民共和国城乡规划法》和国务院《城镇排水与污水处理条例》、《建设工程质量管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1085ac98ba93_1 : Rule :=
  ⟨"加强和规范海绵城市建设管理", "保护和改善城市水生态、涵养水资源", ["增强城市防洪排涝能力", "促进人与自然和谐发展"], (some "根据《中华人民共和国城乡规划法》和国务院《城镇排水与污水处理条例》、《建设工程质量管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1085ac98ba93_1 (e : Evidence) :
    review check_1085ac98ba93_1 e = .allSupported ↔ aligned check_1085ac98ba93_1 e :=
  allSupported_iff check_1085ac98ba93_1 e
example : tests check_1085ac98ba93_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7479e7864e22_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7479e7864e22_1 (e : Evidence) :
    review check_7479e7864e22_1 e = .allSupported ↔ aligned check_7479e7864e22_1 e :=
  allSupported_iff check_7479e7864e22_1 e
example : tests check_7479e7864e22_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，促进可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、国务院《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_de53272b50a8_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["促进可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、国务院《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_de53272b50a8_1 (e : Evidence) :
    review check_de53272b50a8_1 e = .allSupported ↔ aligned check_de53272b50a8_1 e :=
  allSupported_iff check_de53272b50a8_1 e
example : tests check_de53272b50a8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第一条（节选）　为了防治畜禽养殖污染，推进畜禽养殖废弃物的综合利用和无害化处理，保护和改善生态环境，保障公众健康，促进畜禽养殖业持续健康发展，根据《中华人民共和国环境保护法》《中华人民共和国畜牧法》、国务院《畜禽规模养殖污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_71acaa7a4db3_1 : Rule :=
  ⟨"防治畜禽养殖污染", "推进畜禽养殖废弃物的综合利用和无害化处理", ["保护和改善生态环境", "保障公众健康", "促进畜禽养殖业持续健康发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国畜牧法》、国务院《畜禽规模养殖污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_71acaa7a4db3_1 (e : Evidence) :
    review check_71acaa7a4db3_1 e = .allSupported ↔ aligned check_71acaa7a4db3_1 e :=
  allSupported_iff check_71acaa7a4db3_1 e
example : tests check_71acaa7a4db3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
原文节选
第一条（节选）　为了继承和弘扬优秀传统文化，加强对非物质文化遗产的保护，根据《中华人民共和国非物质文化遗产法》《江苏省非物质文化遗产保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c75f1b44cabf_1 : Rule :=
  ⟨"继承和弘扬优秀传统文化", "加强对非物质文化遗产的保护", [], (some "根据《中华人民共和国非物质文化遗产法》《江苏省非物质文化遗产保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c75f1b44cabf_1 (e : Evidence) :
    review check_c75f1b44cabf_1 e = .allSupported ↔ aligned check_c75f1b44cabf_1 e :=
  allSupported_iff check_c75f1b44cabf_1 e
example : tests check_c75f1b44cabf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第一条（节选）　为了加强高技能人才队伍建设，优化高技能人才发展环境，培育发展新质生产力，促进经济社会高质量发展，根据《中华人民共和国职业教育法》、《江苏省就业促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e68fea1272ce_1 : Rule :=
  ⟨"加强高技能人才队伍建设", "优化高技能人才发展环境", ["培育发展新质生产力", "促进经济社会高质量发展"], (some "根据《中华人民共和国职业教育法》、《江苏省就业促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e68fea1272ce_1 (e : Evidence) :
    review check_e68fea1272ce_1 e = .allSupported ↔ aligned check_e68fea1272ce_1 e :=
  allSupported_iff check_e68fea1272ce_1 e
example : tests check_e68fea1272ce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
