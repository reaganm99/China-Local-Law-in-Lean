import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第一条（节选）　为了保障城市绿化事业发展，保护和改善城市生态环境，建设和谐宜居城市和生态园林城市，促进生态文明建设和城市高质量发展，根据国务院《城市绿化条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2f3a3e84ee96_1 : Rule :=
  ⟨"保障城市绿化事业发展", "保护和改善城市生态环境", ["建设和谐宜居城市和生态园林城市", "促进生态文明建设和城市高质量发展"], (some "根据国务院《城市绿化条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2f3a3e84ee96_1 (e : Evidence) :
    review check_2f3a3e84ee96_1 e = .allSupported ↔ aligned check_2f3a3e84ee96_1 e :=
  allSupported_iff check_2f3a3e84ee96_1 e
example : tests check_2f3a3e84ee96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第一条（节选）　为了加强停车场的规划、建设、使用和管理，规范机动车停放和停车场服务活动，保障城市道路交通安全畅通，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》《广西壮族自治区道路交通安全条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7425016024ba_1 : Rule :=
  ⟨"加强停车场的规划、建设、使用和管理", "规范机动车停放和停车场服务活动", ["保障城市道路交通安全畅通"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》《广西壮族自治区道路交通安全条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_7425016024ba_1 (e : Evidence) :
    review check_7425016024ba_1 e = .allSupported ↔ aligned check_7425016024ba_1 e :=
  allSupported_iff check_7425016024ba_1 e
example : tests check_7425016024ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第一条（节选）　为了保护和传承六堡茶文化，提升六堡茶文化品牌价值，促进六堡茶文化可持续发展，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_679791455ea8_1 : Rule :=
  ⟨"保护和传承六堡茶文化", "提升六堡茶文化品牌价值", ["促进六堡茶文化可持续发展"], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等法律法规"), (some "结合本市实际")⟩
theorem rule_679791455ea8_1 (e : Evidence) :
    review check_679791455ea8_1 e = .allSupported ↔ aligned check_679791455ea8_1 e :=
  allSupported_iff check_679791455ea8_1 e
example : tests check_679791455ea8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第一条（节选）　为了规范农贸市场经营秩序，保护农贸市场开办者、经营者和消费者的合法权益，加强农贸市场的规划建设和监督管理，促进农贸市场的健康发展，根据《中华人民共和国城乡规划法》《广西壮族自治区商品交易市场管理条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ea75464c5aa_1 : Rule :=
  ⟨"规范农贸市场经营秩序", "保护农贸市场开办者、经营者和消费者的合法权益", ["加强农贸市场的规划建设和监督管理", "促进农贸市场的健康发展"], (some "根据《中华人民共和国城乡规划法》《广西壮族自治区商品交易市场管理条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_9ea75464c5aa_1 (e : Evidence) :
    review check_9ea75464c5aa_1 e = .allSupported ↔ aligned check_9ea75464c5aa_1 e :=
  allSupported_iff check_9ea75464c5aa_1 e
example : tests check_9ea75464c5aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造和维护整洁、优美、文明的环境，根据《城市市容和环境卫生管理条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_51a243f639ad_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造和维护整洁、优美、文明的环境", [], (some "根据《城市市容和环境卫生管理条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_51a243f639ad_1 (e : Evidence) :
    review check_51a243f639ad_1 e = .allSupported ↔ aligned check_51a243f639ad_1 e :=
  allSupported_iff check_51a243f639ad_1 e
example : tests check_51a243f639ad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第一条（节选）　为了防治宝石加工环境污染，保护和改善生态环境，保障公众健康权益，促进宝石产业可持续发展，根据《中华人民共和国生态环境法典》、《广西壮族自治区环境保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eced47e0f1b6_1 : Rule :=
  ⟨"防治宝石加工环境污染", "保护和改善生态环境", ["保障公众健康权益", "促进宝石产业可持续发展"], (some "根据《中华人民共和国生态环境法典》、《广西壮族自治区环境保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_eced47e0f1b6_1 (e : Evidence) :
    review check_eced47e0f1b6_1 e = .allSupported ↔ aligned check_eced47e0f1b6_1 e :=
  allSupported_iff check_eced47e0f1b6_1 e
example : tests check_eced47e0f1b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第一条（节选）　为了促进文化和旅游深度融合，建设岭南历史文化名城，推动经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_45404e6a94eb_1 : Rule :=
  ⟨"促进文化和旅游深度融合", "建设岭南历史文化名城", ["推动经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_45404e6a94eb_1 (e : Evidence) :
    review check_45404e6a94eb_1 e = .allSupported ↔ aligned check_45404e6a94eb_1 e :=
  allSupported_iff check_45404e6a94eb_1 e
example : tests check_45404e6a94eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梧州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147
原文节选
第一条（节选）　为了规范电动车停放、充电消防安全管理，预防和减少火灾事故发生，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《广西壮族自治区实施〈中华人民共和国消防法〉办法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_7bceff74030e_1 : Rule :=
  ⟨"规范电动车停放、充电消防安全管理", "预防和减少火灾事故发生", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《广西壮族自治区实施〈中华人民共和国消防法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7bceff74030e_1 (e : Evidence) :
    review check_7bceff74030e_1 e = .allSupported ↔ aligned check_7bceff74030e_1 e :=
  allSupported_iff check_7bceff74030e_1 e
example : tests check_7bceff74030e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量和效率，发挥立法的引领和推动作用，全面推进法治梧州建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_611093d40eb6_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量和效率", ["发挥立法的引领和推动作用", "全面推进法治梧州建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_611093d40eb6_1 (e : Evidence) :
    review check_611093d40eb6_1 e = .allSupported ↔ aligned check_611093d40eb6_1 e :=
  allSupported_iff check_611093d40eb6_1 e
example : tests check_611093d40eb6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梧州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2bd9a874f7a
原文节选
第一条（节选）　为了加强餐厨垃圾管理，促进餐厨垃圾无害化处理和资源化利用，维护城市市容环境卫生，保障公众身体健康和生命安全，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_5656dd855527_1 : Rule :=
  ⟨"加强餐厨垃圾管理", "促进餐厨垃圾无害化处理和资源化利用", ["维护城市市容环境卫生", "保障公众身体健康和生命安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5656dd855527_1 (e : Evidence) :
    review check_5656dd855527_1 e = .allSupported ↔ aligned check_5656dd855527_1 e :=
  allSupported_iff check_5656dd855527_1 e
example : tests check_5656dd855527_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
