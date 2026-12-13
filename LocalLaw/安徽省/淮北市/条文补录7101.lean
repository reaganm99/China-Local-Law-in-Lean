import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_fd452a2f425b_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", [], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》"), (some "结合本市实际")⟩
theorem rule_fd452a2f425b_1 (e : Evidence) :
    review check_fd452a2f425b_1 e = .allSupported ↔ aligned check_fd452a2f425b_1 e :=
  allSupported_iff check_fd452a2f425b_1 e
example : tests check_fd452a2f425b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，保护市场主体合法权益，推动高质量转型发展，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_10063d1d9c6d_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场主体活力", ["保护市场主体合法权益", "推动高质量转型发展"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_10063d1d9c6d_1 (e : Evidence) :
    review check_10063d1d9c6d_1 e = .allSupported ↔ aligned check_10063d1d9c6d_1 e :=
  allSupported_iff check_10063d1d9c6d_1 e
example : tests check_10063d1d9c6d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第一条（节选）　为了规范住宅小区物业管理活动，提升物业服务水平，维护业主、物业使用人、物业服务人等物业管理相关主体合法权益，营造良好的居住环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_edf1389b5a53_1 : Rule :=
  ⟨"规范住宅小区物业管理活动", "提升物业服务水平", ["维护业主、物业使用人、物业服务人等物业管理相关主体合法权益", "营造良好的居住环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_edf1389b5a53_1 (e : Evidence) :
    review check_edf1389b5a53_1 e = .allSupported ↔ aligned check_edf1389b5a53_1 e :=
  allSupported_iff check_edf1389b5a53_1 e
example : tests check_edf1389b5a53_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第一条（节选）　为了加强城镇排水管理，保障排水设施安全运行，防治水污染和内涝灾害，保障公民生命、财产安全和公共安全，推进生态文明建设，根据《中华人民共和国水污染防治法》、国务院《城镇排水与污水处理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2a9b5e9f7e0f_1 : Rule :=
  ⟨"加强城镇排水管理", "保障排水设施安全运行", ["防治水污染和内涝灾害", "保障公民生命、财产安全和公共安全", "推进生态文明建设"], (some "根据《中华人民共和国水污染防治法》、国务院《城镇排水与污水处理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_2a9b5e9f7e0f_1 (e : Evidence) :
    review check_2a9b5e9f7e0f_1 e = .allSupported ↔ aligned check_2a9b5e9f7e0f_1 e :=
  allSupported_iff check_2a9b5e9f7e0f_1 e
example : tests check_2a9b5e9f7e0f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第一条（节选）　为了满足老年人居家养老服务需求，促进和规范居家养老服务健康发展，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ac151d1dd43_1 : Rule :=
  ⟨"满足老年人居家养老服务需求", "促进和规范居家养老服务健康发展", [], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3ac151d1dd43_1 (e : Evidence) :
    review check_3ac151d1dd43_1 e = .allSupported ↔ aligned check_3ac151d1dd43_1 e :=
  allSupported_iff check_3ac151d1dd43_1 e
example : tests check_3ac151d1dd43_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第一条（节选）　为了加强建筑装饰装修活动管理，保障建筑装饰装修工程质量和公共安全，规范建筑装饰装修市场秩序，维护当事人合法权益，根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ce9a52758d8_1 : Rule :=
  ⟨"加强建筑装饰装修活动管理", "保障建筑装饰装修工程质量和公共安全", ["规范建筑装饰装修市场秩序", "维护当事人合法权益"], (some "根据《中华人民共和国建筑法》、国务院《建设工程质量管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0ce9a52758d8_1 (e : Evidence) :
    review check_0ce9a52758d8_1 e = .allSupported ↔ aligned check_0ce9a52758d8_1 e :=
  allSupported_iff check_0ce9a52758d8_1 e
example : tests check_0ce9a52758d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第一条（节选）　为了规范户外广告和牌匾标识管理，维护市容环境，保障公共安全，根据《中华人民共和国广告法》、国务院《城市市容和环境卫生管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ccb4ed885ae_1 : Rule :=
  ⟨"规范户外广告和牌匾标识管理", "维护市容环境", ["保障公共安全"], (some "根据《中华人民共和国广告法》、国务院《城市市容和环境卫生管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_5ccb4ed885ae_1 (e : Evidence) :
    review check_5ccb4ed885ae_1 e = .allSupported ↔ aligned check_5ccb4ed885ae_1 e :=
  allSupported_iff check_5ccb4ed885ae_1 e
example : tests check_5ccb4ed885ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第一条（节选）　为了提升公民文明素质和社会文明水平，培育和践行社会主义核心价值观，推进城乡文明建设，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b46706248e9c_1 : Rule :=
  ⟨"提升公民文明素质和社会文明水平", "培育和践行社会主义核心价值观", ["推进城乡文明建设"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b46706248e9c_1 (e : Evidence) :
    review check_b46706248e9c_1 e = .allSupported ↔ aligned check_b46706248e9c_1 e :=
  allSupported_iff check_b46706248e9c_1 e
example : tests check_b46706248e9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第一条（节选）　为了加强淮海战役红色资源保护，传承红色基因，弘扬红色文化，培育和践行社会主义核心价值观，根据《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d47625cdd606_1 : Rule :=
  ⟨"加强淮海战役红色资源保护", "传承红色基因", ["弘扬红色文化", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d47625cdd606_1 (e : Evidence) :
    review check_d47625cdd606_1 e = .allSupported ↔ aligned check_d47625cdd606_1 e :=
  allSupported_iff check_d47625cdd606_1 e
example : tests check_d47625cdd606_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_daae9d32e122_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_daae9d32e122_1 (e : Evidence) :
    review check_daae9d32e122_1 e = .allSupported ↔ aligned check_daae9d32e122_1 e :=
  allSupported_iff check_daae9d32e122_1 e
example : tests check_daae9d32e122_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第一条（节选）　为了深入实施创新驱动发展战略，大力发展新质生产力，加快建设高水平创新型城市，推动经济社会高质量转型发展，根据《中华人民共和国科学技术进步法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d14acd4ec34f_1 : Rule :=
  ⟨"深入实施创新驱动发展战略", "大力发展新质生产力", ["加快建设高水平创新型城市", "推动经济社会高质量转型发展"], (some "根据《中华人民共和国科学技术进步法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d14acd4ec34f_1 (e : Evidence) :
    review check_d14acd4ec34f_1 e = .allSupported ↔ aligned check_d14acd4ec34f_1 e :=
  allSupported_iff check_d14acd4ec34f_1 e
example : tests check_d14acd4ec34f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第一条（节选）　为了促进绿化事业发展，保护和改善生态环境，推进生态文明建设，根据《中华人民共和国森林法》、国务院《城市绿化条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_846c0842bf23_1 : Rule :=
  ⟨"促进绿化事业发展", "保护和改善生态环境", ["推进生态文明建设"], (some "根据《中华人民共和国森林法》、国务院《城市绿化条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_846c0842bf23_1 (e : Evidence) :
    review check_846c0842bf23_1 e = .allSupported ↔ aligned check_846c0842bf23_1 e :=
  allSupported_iff check_846c0842bf23_1 e
example : tests check_846c0842bf23_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第一条（节选）　为了加强非机动车管理，维护道路交通秩序，预防和减少道路交通事故，保护人身和财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b6fb4ffae0f5_1 : Rule :=
  ⟨"加强非机动车管理", "维护道路交通秩序", ["预防和减少道路交通事故", "保护人身和财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b6fb4ffae0f5_1 (e : Evidence) :
    review check_b6fb4ffae0f5_1 e = .allSupported ↔ aligned check_b6fb4ffae0f5_1 e :=
  allSupported_iff check_b6fb4ffae0f5_1 e
example : tests check_b6fb4ffae0f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
