import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第一条（节选）　为了加强停车场的规划和建设，规范停车秩序，改善城市交通环境，促进城市交通协调发展，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e272a4ac54cd_1 : Rule :=
  ⟨"加强停车场的规划和建设", "规范停车秩序", ["改善城市交通环境", "促进城市交通协调发展"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e272a4ac54cd_1 (e : Evidence) :
    review check_e272a4ac54cd_1 e = .allSupported ↔ aligned check_e272a4ac54cd_1 e :=
  allSupported_iff check_e272a4ac54cd_1 e
example : tests check_e272a4ac54cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第一条（节选）　为了加强公共文化体育设施的开放、服务和管理，充分发挥公共文化体育设施的功能，繁荣文化体育事业，满足人民群众开展文化体育活动的基本需求，根据《中华人民共和国公共文化服务保障法》《公共文化体育设施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_95eacf9f6f5d_1 : Rule :=
  ⟨"加强公共文化体育设施的开放、服务和管理", "充分发挥公共文化体育设施的功能", ["繁荣文化体育事业", "满足人民群众开展文化体育活动的基本需求"], (some "根据《中华人民共和国公共文化服务保障法》《公共文化体育设施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_95eacf9f6f5d_1 (e : Evidence) :
    review check_95eacf9f6f5d_1 e = .allSupported ↔ aligned check_95eacf9f6f5d_1 e :=
  allSupported_iff check_95eacf9f6f5d_1 e
example : tests check_95eacf9f6f5d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第一条（节选）　为了加强农贸市场管理，规范经营秩序，促进农贸市场健康发展，发挥农贸市场服务保障民生功能，根据《中华人民共和国城乡规划法》《广西壮族自治区商品交易市场管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_114f15131365_1 : Rule :=
  ⟨"加强农贸市场管理", "规范经营秩序", ["促进农贸市场健康发展", "发挥农贸市场服务保障民生功能"], (some "根据《中华人民共和国城乡规划法》《广西壮族自治区商品交易市场管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_114f15131365_1 (e : Evidence) :
    review check_114f15131365_1 e = .allSupported ↔ aligned check_114f15131365_1 e :=
  allSupported_iff check_114f15131365_1 e
example : tests check_114f15131365_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第一条（节选）　为了保护北之江流域水资源，规范水资源的利用和管理，保障用水安全，保护水环境，推进生态文明建设，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_657404751534_1 : Rule :=
  ⟨"保护北之江流域水资源", "规范水资源的利用和管理", ["保障用水安全", "保护水环境", "推进生态文明建设"], (some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_657404751534_1 (e : Evidence) :
    review check_657404751534_1 e = .allSupported ↔ aligned check_657404751534_1 e :=
  allSupported_iff check_657404751534_1 e
example : tests check_657404751534_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第一条（节选）　为了加强城市二次供水管理，保障居民生活用水，根据《城市供水条例》《建设工程质量管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e378c312b932_1 : Rule :=
  ⟨"加强城市二次供水管理", "保障居民生活用水", [], (some "根据《城市供水条例》《建设工程质量管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e378c312b932_1 (e : Evidence) :
    review check_e378c312b932_1 e = .allSupported ↔ aligned check_e378c312b932_1 e :=
  allSupported_iff check_e378c312b932_1 e
example : tests check_e378c312b932_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第一条（节选）　为了加强对忻城土司文化遗产的保护，继承中华民族优秀的历史文化，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《广西壮族自治区文物保护条例》《广西壮族自治区非物质文化遗产保护条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d6eb366b492e_1 : Rule :=
  ⟨"加强对忻城土司文化遗产的保护", "继承中华民族优秀的历史文化", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《广西壮族自治区文物保护条例》《广西壮族自治区非物质文化遗产保护条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_d6eb366b492e_1 (e : Evidence) :
    review check_d6eb366b492e_1 e = .allSupported ↔ aligned check_d6eb366b492e_1 e :=
  allSupported_iff check_d6eb366b492e_1 e
example : tests check_d6eb366b492e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第一条（节选）　为了规范本市的立法活动，完善立法制度，提高立法质量和效率，发挥立法的引领和推动作用，全面推进依法治市，建设法治来宾，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7e25c278474b_1 : Rule :=
  ⟨"规范本市的立法活动", "完善立法制度", ["提高立法质量和效率", "发挥立法的引领和推动作用", "全面推进依法治市", "建设法治来宾"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_7e25c278474b_1 (e : Evidence) :
    review check_7e25c278474b_1 e = .allSupported ↔ aligned check_7e25c278474b_1 e :=
  allSupported_iff check_7e25c278474b_1 e
example : tests check_7e25c278474b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第一条（节选）　为了加强高层建筑消防安全管理，预防火灾和减少火灾危害，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《广西壮族自治区实施〈中华人民共和国消防法〉办法》等法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_414f7201db68_1 : Rule :=
  ⟨"加强高层建筑消防安全管理", "预防火灾和减少火灾危害", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《广西壮族自治区实施〈中华人民共和国消防法〉办法》等法律、法规"), (some "结合本市实际情况")⟩
theorem rule_414f7201db68_1 (e : Evidence) :
    review check_414f7201db68_1 e = .allSupported ↔ aligned check_414f7201db68_1 e :=
  allSupported_iff check_414f7201db68_1 e
example : tests check_414f7201db68_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
