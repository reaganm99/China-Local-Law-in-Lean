import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第一条（节选）　为了促进乡村民宿持续、规范、健康发展，维护经营者和消费者的合法权益，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f379102c28b8_1 : Rule :=
  ⟨"促进乡村民宿持续、规范、健康发展", "维护经营者和消费者的合法权益", [], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f379102c28b8_1 (e : Evidence) :
    review check_f379102c28b8_1 e = .allSupported ↔ aligned check_f379102c28b8_1 e :=
  allSupported_iff check_f379102c28b8_1 e
example : tests check_f379102c28b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力和社会创造力，推动经济社会高质量发展，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cdc6358b6c6_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场主体活力和社会创造力", ["推动经济社会高质量发展"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_7cdc6358b6c6_1 (e : Evidence) :
    review check_7cdc6358b6c6_1 e = .allSupported ↔ aligned check_7cdc6358b6c6_1 e :=
  allSupported_iff check_7cdc6358b6c6_1 e
example : tests check_7cdc6358b6c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第一条（节选）　为了加强传统村落保护，合理利用传统村落资源，传承弘扬中华优秀传统文化，根据有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e79e6de61e2_1 : Rule :=
  ⟨"加强传统村落保护", "合理利用传统村落资源", ["传承弘扬中华优秀传统文化"], (some "根据有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_1e79e6de61e2_1 (e : Evidence) :
    review check_1e79e6de61e2_1 e = .allSupported ↔ aligned check_1e79e6de61e2_1 e :=
  allSupported_iff check_1e79e6de61e2_1 e
example : tests check_1e79e6de61e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第一条（节选）　为了规范住宅小区物业管理活动，维护物业管理中各方主体的合法权益，营造良好的生活环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_469875f9e9c1_1 : Rule :=
  ⟨"规范住宅小区物业管理活动", "维护物业管理中各方主体的合法权益", ["营造良好的生活环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_469875f9e9c1_1 (e : Evidence) :
    review check_469875f9e9c1_1 e = .allSupported ↔ aligned check_469875f9e9c1_1 e :=
  allSupported_iff check_469875f9e9c1_1 e
example : tests check_469875f9e9c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第一条（节选）　为了加强天柱山风景名胜区的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》和有关法律、行政法规，结合天柱山风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_1477b432ceba_1 : Rule :=
  ⟨"加强天柱山风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和有关法律、行政法规"), (some "结合天柱山风景名胜区实际")⟩
theorem rule_1477b432ceba_1 (e : Evidence) :
    review check_1477b432ceba_1 e = .allSupported ↔ aligned check_1477b432ceba_1 e :=
  allSupported_iff check_1477b432ceba_1 e
example : tests check_1477b432ceba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为养成，提升公民文明素养和社会文明程度，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_85609d084b91_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "引导和促进文明行为养成", ["提升公民文明素养和社会文明程度"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_85609d084b91_1 (e : Evidence) :
    review check_85609d084b91_1 e = .allSupported ↔ aligned check_85609d084b91_1 e :=
  allSupported_iff check_85609d084b91_1 e
example : tests check_85609d084b91_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第一条（节选）　为了推进无废城市建设，促进经济社会发展全面绿色转型，建设人与自然和谐共生的现代化美丽安庆，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2460bbe74fb5_1 : Rule :=
  ⟨"推进无废城市建设", "促进经济社会发展全面绿色转型", ["建设人与自然和谐共生的现代化美丽安庆"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_2460bbe74fb5_1 (e : Evidence) :
    review check_2460bbe74fb5_1 e = .allSupported ↔ aligned check_2460bbe74fb5_1 e :=
  allSupported_iff check_2460bbe74fb5_1 e
example : tests check_2460bbe74fb5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第一条（节选）　为了防治机动车船和非道路移动机械排气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国大气污染防治法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_610e69c3c7a6_1 : Rule :=
  ⟨"防治机动车船和非道路移动机械排气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国大气污染防治法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_610e69c3c7a6_1 (e : Evidence) :
    review check_610e69c3c7a6_1 e = .allSupported ↔ aligned check_610e69c3c7a6_1 e :=
  allSupported_iff check_610e69c3c7a6_1 e
example : tests check_610e69c3c7a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第一条（节选）　为了加强花亭湖风景名胜区（以下简称风景区）的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》和有关法律、行政法规，结合花亭湖风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_d08131d3167d_1 : Rule :=
  ⟨"加强花亭湖风景名胜区（以下简称风景区）的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和有关法律、行政法规"), (some "结合花亭湖风景名胜区实际")⟩
theorem rule_d08131d3167d_1 (e : Evidence) :
    review check_d08131d3167d_1 e = .allSupported ↔ aligned check_d08131d3167d_1 e :=
  allSupported_iff check_d08131d3167d_1 e
example : tests check_d08131d3167d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第一条（节选）　为了加强菱湖风景区管理，有效保护和合理利用风景区资源，保护生态环境，根据有关法律、行政法规，结合菱湖风景区实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd76dc0af5b4_1 : Rule :=
  ⟨"加强菱湖风景区管理", "有效保护和合理利用风景区资源", ["保护生态环境"], (some "根据有关法律、行政法规"), (some "结合菱湖风景区实际")⟩
theorem rule_fd76dc0af5b4_1 (e : Evidence) :
    review check_fd76dc0af5b4_1 e = .allSupported ↔ aligned check_fd76dc0af5b4_1 e :=
  allSupported_iff check_fd76dc0af5b4_1 e
example : tests check_fd76dc0af5b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第一条（节选）　为了保护和传承黄梅戏艺术，推动中华优秀传统文化创造性转化、创新性发展，根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_73100aae5da5_1 : Rule :=
  ⟨"保护和传承黄梅戏艺术", "推动中华优秀传统文化创造性转化、创新性发展", [], (some "根据《中华人民共和国非物质文化遗产法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_73100aae5da5_1 (e : Evidence) :
    review check_73100aae5da5_1 e = .allSupported ↔ aligned check_73100aae5da5_1 e :=
  allSupported_iff check_73100aae5da5_1 e
example : tests check_73100aae5da5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
