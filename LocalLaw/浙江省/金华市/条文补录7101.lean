import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第一条（节选）　为了加强金华两头乌猪种质资源保护和利用，促进金华两头乌猪产业高质量发展，根据《中华人民共和国畜牧法》、《中华人民共和国食品安全法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_97f0a9cbc776_1 : Rule :=
  ⟨"加强金华两头乌猪种质资源保护和利用", "促进金华两头乌猪产业高质量发展", [], (some "根据《中华人民共和国畜牧法》、《中华人民共和国食品安全法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_97f0a9cbc776_1 (e : Evidence) :
    review check_97f0a9cbc776_1 e = .allSupported ↔ aligned check_97f0a9cbc776_1 e :=
  allSupported_iff check_97f0a9cbc776_1 e
example : tests check_97f0a9cbc776_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文节选
第一条（节选）　为了加强对金华双龙风景名胜区的管理，有效保护和合理利用风景名胜资源，根据《风景名胜区条例》《浙江省风景名胜区条例》等有关法律、法规的规定，结合金华双龙风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_acbe2022b5f8_1 : Rule :=
  ⟨"加强对金华双龙风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据《风景名胜区条例》《浙江省风景名胜区条例》等有关法律、法规的规定"), (some "结合金华双龙风景名胜区实际")⟩
theorem rule_acbe2022b5f8_1 (e : Evidence) :
    review check_acbe2022b5f8_1 e = .allSupported ↔ aligned check_acbe2022b5f8_1 e :=
  allSupported_iff check_acbe2022b5f8_1 e
example : tests check_acbe2022b5f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第一条（节选）　为了加强传统村落的保护和利用，维护传统村落风貌，传承优秀历史文化遗产，推进美丽乡村建设，促进乡村振兴，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_caf39de3900f_1 : Rule :=
  ⟨"加强传统村落的保护和利用", "维护传统村落风貌", ["传承优秀历史文化遗产", "推进美丽乡村建设", "促进乡村振兴"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_caf39de3900f_1 (e : Evidence) :
    review check_caf39de3900f_1 e = .allSupported ↔ aligned check_caf39de3900f_1 e :=
  allSupported_iff check_caf39de3900f_1 e
example : tests check_caf39de3900f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第一条（节选）　为了加强农村生活垃圾分类管理，保护和改善农村环境，推进美丽乡村和生态文明建设，根据《中华人民共和国生态环境法典》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d597e9f794cd_1 : Rule :=
  ⟨"加强农村生活垃圾分类管理", "保护和改善农村环境", ["推进美丽乡村和生态文明建设"], (some "根据《中华人民共和国生态环境法典》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_d597e9f794cd_1 (e : Evidence) :
    review check_d597e9f794cd_1 e = .allSupported ↔ aligned check_d597e9f794cd_1 e :=
  allSupported_iff check_d597e9f794cd_1 e
example : tests check_d597e9f794cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第一条（节选）　为了规范地方立法活动，保证地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《浙江省地方立法条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b09218cc756_1 : Rule :=
  ⟨"规范地方立法活动", "保证地方立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《浙江省地方立法条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_9b09218cc756_1 (e : Evidence) :
    review check_9b09218cc756_1 e = .allSupported ↔ aligned check_9b09218cc756_1 e :=
  allSupported_iff check_9b09218cc756_1 e
example : tests check_9b09218cc756_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、有序、和美、宜居的城市环境，根据国务院《城市市容和环境卫生管理条例》《浙江省城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_51bfe6fd98bd_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、有序、和美、宜居的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》《浙江省城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_51bfe6fd98bd_1 (e : Evidence) :
    review check_51bfe6fd98bd_1 e = .allSupported ↔ aligned check_51bfe6fd98bd_1 e :=
  allSupported_iff check_51bfe6fd98bd_1 e
example : tests check_51bfe6fd98bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》《浙江省大气污染防治条例》和有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_ff0cf2901f4f_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《浙江省大气污染防治条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ff0cf2901f4f_1 (e : Evidence) :
    review check_ff0cf2901f4f_1 e = .allSupported ↔ aligned check_ff0cf2901f4f_1 e :=
  allSupported_iff check_ff0cf2901f4f_1 e
example : tests check_ff0cf2901f4f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第一条（节选）　为了加强国家级非物质文化遗产婺剧的保护传承，推动优秀传统文化创造性转化、创新性发展，根据《中华人民共和国非物质文化遗产法》《浙江省非物质文化遗产保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf9ac6fcf076_1 : Rule :=
  ⟨"加强国家级非物质文化遗产婺剧的保护传承", "推动优秀传统文化创造性转化、创新性发展", [], (some "根据《中华人民共和国非物质文化遗产法》《浙江省非物质文化遗产保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cf9ac6fcf076_1 (e : Evidence) :
    review check_cf9ac6fcf076_1 e = .allSupported ↔ aligned check_cf9ac6fcf076_1 e :=
  allSupported_iff check_cf9ac6fcf076_1 e
example : tests check_cf9ac6fcf076_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第一条（节选）　为了规范和促进居家养老服务，满足居家老年人的养老服务需求，保障老年人的生活有质量有尊严有活力，根据《中华人民共和国老年人权益保障法》《浙江省社会养老服务促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c4d12b4644d_1 : Rule :=
  ⟨"规范和促进居家养老服务", "满足居家老年人的养老服务需求", ["保障老年人的生活有质量有尊严有活力"], (some "根据《中华人民共和国老年人权益保障法》《浙江省社会养老服务促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1c4d12b4644d_1 (e : Evidence) :
    review check_1c4d12b4644d_1 e = .allSupported ↔ aligned check_1c4d12b4644d_1 e :=
  allSupported_iff check_1c4d12b4644d_1 e
example : tests check_1c4d12b4644d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华市无偿施救规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a60170603a4
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，弘扬社会正气，鼓励无偿施救，保护无偿施救人合法权益，根据有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_e03528d0807d_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "弘扬社会正气", ["鼓励无偿施救", "保护无偿施救人合法权益"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_e03528d0807d_1 (e : Evidence) :
    review check_e03528d0807d_1 e = .allSupported ↔ aligned check_e03528d0807d_1 e :=
  allSupported_iff check_e03528d0807d_1 e
example : tests check_e03528d0807d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第一条（节选）　为了保护和改善水环境，防治水污染，保障公众健康，推进生态文明建设，促进经济社会全面协调可持续发展，根据《中华人民共和国生态环境法典》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e23f9250b2d_1 : Rule :=
  ⟨"保护和改善水环境", "防治水污染", ["保障公众健康", "推进生态文明建设", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国生态环境法典》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9e23f9250b2d_1 (e : Evidence) :
    review check_9e23f9250b2d_1 e = .allSupported ↔ aligned check_9e23f9250b2d_1 e :=
  allSupported_iff check_9e23f9250b2d_1 e
example : tests check_9e23f9250b2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第一条（节选）　为了传承金华火腿历史文化，保障火腿产品质量安全，推动金华火腿历史经典产业高质量发展，根据《中华人民共和国食品安全法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_35b2ebe6b803_1 : Rule :=
  ⟨"传承金华火腿历史文化", "保障火腿产品质量安全", ["推动金华火腿历史经典产业高质量发展"], (some "根据《中华人民共和国食品安全法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_35b2ebe6b803_1 (e : Evidence) :
    review check_35b2ebe6b803_1 e = .allSupported ↔ aligned check_35b2ebe6b803_1 e :=
  allSupported_iff check_35b2ebe6b803_1 e
example : tests check_35b2ebe6b803_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第一条（节选）　为了规范物业管理活动，保障物业的安全合理使用，维护业主、非业主物业使用人、物业服务人的合法权益，根据《中华人民共和国民法典》《物业管理条例》《浙江省物业管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d30557dfcb1_1 : Rule :=
  ⟨"规范物业管理活动", "保障物业的安全合理使用", ["维护业主、非业主物业使用人、物业服务人的合法权益"], (some "根据《中华人民共和国民法典》《物业管理条例》《浙江省物业管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9d30557dfcb1_1 (e : Evidence) :
    review check_9d30557dfcb1_1 e = .allSupported ↔ aligned check_9d30557dfcb1_1 e :=
  allSupported_iff check_9d30557dfcb1_1 e
example : tests check_9d30557dfcb1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《浙江省特种设备安全管理条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d935fa7b2b65_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《浙江省特种设备安全管理条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_d935fa7b2b65_1 (e : Evidence) :
    review check_d935fa7b2b65_1 e = .allSupported ↔ aligned check_d935fa7b2b65_1 e :=
  allSupported_iff check_d935fa7b2b65_1 e
example : tests check_d935fa7b2b65_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华市租赁厂房消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a9b0d690acb
原文节选
第一条（节选）　为了规范租赁厂房消防安全管理，预防和减少火灾危害，保障人民群众生命和财产安全，根据《中华人民共和国消防法》《浙江省消防条例》和其他有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_742a06ddc224_1 : Rule :=
  ⟨"规范租赁厂房消防安全管理", "预防和减少火灾危害", ["保障人民群众生命和财产安全"], (some "根据《中华人民共和国消防法》《浙江省消防条例》和其他有关法律法规"), (some "结合本市实际")⟩
theorem rule_742a06ddc224_1 (e : Evidence) :
    review check_742a06ddc224_1 e = .allSupported ↔ aligned check_742a06ddc224_1 e :=
  allSupported_iff check_742a06ddc224_1 e
example : tests check_742a06ddc224_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第一条（节选）　为了规范轨道交通运营管理，保障运营安全有序，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0df844969d1_1 : Rule :=
  ⟨"规范轨道交通运营管理", "保障运营安全有序", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f0df844969d1_1 (e : Evidence) :
    review check_f0df844969d1_1 e = .allSupported ↔ aligned check_f0df844969d1_1 e :=
  allSupported_iff check_f0df844969d1_1 e
example : tests check_f0df844969d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
