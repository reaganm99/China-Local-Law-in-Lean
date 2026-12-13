import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护业主、物业服务人的合法权益，营造和谐、安全、文明、整洁的生活和工作环境，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d79d5dd38fd4_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护业主、物业服务人的合法权益", ["营造和谐、安全、文明、整洁的生活和工作环境"], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_d79d5dd38fd4_1 (e : Evidence) :
    review check_d79d5dd38fd4_1 e = .allSupported ↔ aligned check_d79d5dd38fd4_1 e :=
  allSupported_iff check_d79d5dd38fd4_1 e
example : tests check_d79d5dd38fd4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第一条（节选）　为了积极应对人口老龄化，规范养老服务工作，健全养老服务体系，促进养老服务业高质量发展，根据《中华人民共和国老年人权益保障法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb2e96c044b7_1 : Rule :=
  ⟨"积极应对人口老龄化", "规范养老服务工作", ["健全养老服务体系", "促进养老服务业高质量发展"], (some "根据《中华人民共和国老年人权益保障法》等法律法规"), (some "结合本市实际")⟩
theorem rule_cb2e96c044b7_1 (e : Evidence) :
    review check_cb2e96c044b7_1 e = .allSupported ↔ aligned check_cb2e96c044b7_1 e :=
  allSupported_iff check_cb2e96c044b7_1 e
example : tests check_cb2e96c044b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2dca31dee04a_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》"), (some "结合本市实际")⟩
theorem rule_2dca31dee04a_1 (e : Evidence) :
    review check_2dca31dee04a_1 e = .allSupported ↔ aligned check_2dca31dee04a_1 e :=
  allSupported_iff check_2dca31dee04a_1 e
example : tests check_2dca31dee04a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第一条（节选）　为了加强本市历史文化街区和历史建筑的保护管理，继承和弘扬优秀传统文化，促进城市建设与历史文化协调发展，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》《广东省城乡规划条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_998ca2410280_1 : Rule :=
  ⟨"加强本市历史文化街区和历史建筑的保护管理", "继承和弘扬优秀传统文化", ["促进城市建设与历史文化协调发展"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》《广东省城乡规划条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_998ca2410280_1 (e : Evidence) :
    review check_998ca2410280_1 e = .allSupported ↔ aligned check_998ca2410280_1 e :=
  allSupported_iff check_998ca2410280_1 e
example : tests check_998ca2410280_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第一条（节选）　为了防治工业固体废物污染环境，保障公众健康，合理利用资源，维护生态安全，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_db5909ecc6ec_1 : Rule :=
  ⟨"防治工业固体废物污染环境", "保障公众健康", ["合理利用资源", "维护生态安全", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_db5909ecc6ec_1 (e : Evidence) :
    review check_db5909ecc6ec_1 e = .allSupported ↔ aligned check_db5909ecc6ec_1 e :=
  allSupported_iff check_db5909ecc6ec_1 e
example : tests check_db5909ecc6ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第一条（节选）　为保护市场主体合法权益，提升服务市场主体的能力和水平，激发市场主体活力和创造力，持续优化营商环境，推动经济高质量发展，根据《优化营商环境条例》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_72e00d8bb50e_1 : Rule :=
  ⟨"保护市场主体合法权益", "提升服务市场主体的能力和水平", ["激发市场主体活力和创造力", "持续优化营商环境", "推动经济高质量发展"], (some "根据《优化营商环境条例》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_72e00d8bb50e_1 (e : Evidence) :
    review check_72e00d8bb50e_1 e = .allSupported ↔ aligned check_72e00d8bb50e_1 e :=
  allSupported_iff check_72e00d8bb50e_1 e
example : tests check_72e00d8bb50e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文节选
第一条（节选）　为了弘扬岭南广府菜文化，传承和发展广府菜制作技艺，促进广府菜产业高质量发展，根据相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4ce1ba99966_1 : Rule :=
  ⟨"弘扬岭南广府菜文化", "传承和发展广府菜制作技艺", ["促进广府菜产业高质量发展"], (some "根据相关法律法规"), (some "结合本市实际")⟩
theorem rule_f4ce1ba99966_1 (e : Evidence) :
    review check_f4ce1ba99966_1 e = .allSupported ↔ aligned check_f4ce1ba99966_1 e :=
  allSupported_iff check_f4ce1ba99966_1 e
example : tests check_f4ce1ba99966_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第一条（节选）　为有效防治扬尘污染，改善大气环境质量，保障公众健康，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c1a3000fc9b2_1 : Rule :=
  ⟨"有效防治扬尘污染", "改善大气环境质量", ["保障公众健康"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_c1a3000fc9b2_1 (e : Evidence) :
    review check_c1a3000fc9b2_1 e = .allSupported ↔ aligned check_c1a3000fc9b2_1 e :=
  allSupported_iff check_c1a3000fc9b2_1 e
example : tests check_c1a3000fc9b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第一条（节选）　为了加强批发市场的消防安全管理，落实消防安全管理责任，预防和减少火灾危害，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《中华人民共和国安全生产法》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_19ca93178b8b_1 : Rule :=
  ⟨"加强批发市场的消防安全管理", "落实消防安全管理责任", ["预防和减少火灾危害", "保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《中华人民共和国安全生产法》等法律法规"), (some "结合本市实际")⟩
theorem rule_19ca93178b8b_1 (e : Evidence) :
    review check_19ca93178b8b_1 e = .allSupported ↔ aligned check_19ca93178b8b_1 e :=
  allSupported_iff check_19ca93178b8b_1 e
example : tests check_19ca93178b8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第一条（节选）　为了加强本市排水管理，保障排水设施安全运行，防治水污染和内涝灾害，保障公民生命、财产安全和公共安全，保护生态环境，根据《中华人民共和国生态环境法典》、《城镇排水与污水处理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a285240b510d_1 : Rule :=
  ⟨"加强本市排水管理", "保障排水设施安全运行", ["防治水污染和内涝灾害", "保障公民生命、财产安全和公共安全", "保护生态环境"], (some "根据《中华人民共和国生态环境法典》、《城镇排水与污水处理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_a285240b510d_1 (e : Evidence) :
    review check_a285240b510d_1 e = .allSupported ↔ aligned check_a285240b510d_1 e :=
  allSupported_iff check_a285240b510d_1 e
example : tests check_a285240b510d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第一条（节选）　为了保护和改善环境，防治河涌水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_a0cb29cc9591_1 : Rule :=
  ⟨"保护和改善环境", "防治河涌水污染", ["保护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_a0cb29cc9591_1 (e : Evidence) :
    review check_a0cb29cc9591_1 e = .allSupported ↔ aligned check_a0cb29cc9591_1 e :=
  allSupported_iff check_a0cb29cc9591_1 e
example : tests check_a0cb29cc9591_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第一条（节选）　为了加强对货物运输车辆超限超载的治理，保障公路完好、安全和畅通，预防和减少交通事故，保护人民群众生命和财产安全，根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_55ea5c3b1fac_1 : Rule :=
  ⟨"加强对货物运输车辆超限超载的治理", "保障公路完好、安全和畅通", ["预防和减少交通事故", "保护人民群众生命和财产安全"], (some "根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_55ea5c3b1fac_1 (e : Evidence) :
    review check_55ea5c3b1fac_1 e = .allSupported ↔ aligned check_55ea5c3b1fac_1 e :=
  allSupported_iff check_55ea5c3b1fac_1 e
example : tests check_55ea5c3b1fac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第一条（节选）　为了推进海绵城市建设，规范海绵城市管理，增强城市排水防涝能力，保护和改善城市生态环境，促进人与自然和谐发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8bd2d2edc5cc_1 : Rule :=
  ⟨"推进海绵城市建设", "规范海绵城市管理", ["增强城市排水防涝能力", "保护和改善城市生态环境", "促进人与自然和谐发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_8bd2d2edc5cc_1 (e : Evidence) :
    review check_8bd2d2edc5cc_1 e = .allSupported ↔ aligned check_8bd2d2edc5cc_1 e :=
  allSupported_iff check_8bd2d2edc5cc_1 e
example : tests check_8bd2d2edc5cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第一条（节选）　为了规范矛盾纠纷多元化解工作，弘扬社会主义核心价值观，维护社会和谐稳定，保障公民合法权益，提升市域社会治理现代化水平，根据有关法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c8d2bc94a76_1 : Rule :=
  ⟨"规范矛盾纠纷多元化解工作", "弘扬社会主义核心价值观", ["维护社会和谐稳定", "保障公民合法权益", "提升市域社会治理现代化水平"], (some "根据有关法律法规规定"), (some "结合本市实际")⟩
theorem rule_2c8d2bc94a76_1 (e : Evidence) :
    review check_2c8d2bc94a76_1 e = .allSupported ↔ aligned check_2c8d2bc94a76_1 e :=
  allSupported_iff check_2c8d2bc94a76_1 e
example : tests check_2c8d2bc94a76_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文节选
第一条（节选）　为了加强窨井盖安全管理，维护城乡基础设施完好，保障群众生命财产安全，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_180ad57e456b_1 : Rule :=
  ⟨"加强窨井盖安全管理", "维护城乡基础设施完好", ["保障群众生命财产安全"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_180ad57e456b_1 (e : Evidence) :
    review check_180ad57e456b_1 e = .allSupported ↔ aligned check_180ad57e456b_1 e :=
  allSupported_iff check_180ad57e456b_1 e
example : tests check_180ad57e456b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第一条（节选）　为了加强经营性自建房使用安全管理，保障人民群众生命和财产安全，根据《中华人民共和国建筑法》《建设工程质量管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e9b4d559a1b3_1 : Rule :=
  ⟨"加强经营性自建房使用安全管理", "保障人民群众生命和财产安全", [], (some "根据《中华人民共和国建筑法》《建设工程质量管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_e9b4d559a1b3_1 (e : Evidence) :
    review check_e9b4d559a1b3_1 e = .allSupported ↔ aligned check_e9b4d559a1b3_1 e :=
  allSupported_iff check_e9b4d559a1b3_1 e
example : tests check_e9b4d559a1b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第一条（节选）　为了保障非本市户籍人口合法权益，完善非本市户籍人口居住登记制度，加强非本市户籍人口服务管理，营造共建共治共享社会治理格局，根据《居住证暂行条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f45855cd70b_1 : Rule :=
  ⟨"保障非本市户籍人口合法权益", "完善非本市户籍人口居住登记制度", ["加强非本市户籍人口服务管理", "营造共建共治共享社会治理格局"], (some "根据《居住证暂行条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_3f45855cd70b_1 (e : Evidence) :
    review check_3f45855cd70b_1 e = .allSupported ↔ aligned check_3f45855cd70b_1 e :=
  allSupported_iff check_3f45855cd70b_1 e
example : tests check_3f45855cd70b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
