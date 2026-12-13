import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场主体活力，推动经济社会高质量发展，根据国务院《优化营商环境条例》《广西壮族自治区优化营商环境条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_cca7a7a95ac1_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场主体活力", "推动经济社会高质量发展"], (some "根据国务院《优化营商环境条例》《广西壮族自治区优化营商环境条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_cca7a7a95ac1_1 (e : Evidence) :
    review check_cca7a7a95ac1_1 e = .allSupported ↔ aligned check_cca7a7a95ac1_1 e :=
  allSupported_iff check_cca7a7a95ac1_1 e
example : tests check_cca7a7a95ac1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文节选
第一条（节选）　为了规范农贸市场建设和管理，提高农贸市场服务水平，促进农贸市场健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c26643a69b90_1 : Rule :=
  ⟨"规范农贸市场建设和管理", "提高农贸市场服务水平", ["促进农贸市场健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c26643a69b90_1 (e : Evidence) :
    review check_c26643a69b90_1 e = .allSupported ↔ aligned check_c26643a69b90_1 e :=
  allSupported_iff check_c26643a69b90_1 e
example : tests check_c26643a69b90_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第一条（节选）　为了加强城市建筑垃圾管理，维护城市市容环境卫生，保护和改善生态环境，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f7b2673f39b_1 : Rule :=
  ⟨"加强城市建筑垃圾管理", "维护城市市容环境卫生", ["保护和改善生态环境"], (some "根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7f7b2673f39b_1 (e : Evidence) :
    review check_7f7b2673f39b_1 e = .allSupported ↔ aligned check_7f7b2673f39b_1 e :=
  allSupported_iff check_7f7b2673f39b_1 e
example : tests check_7f7b2673f39b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第一条（节选）　为了加强世界遗产左江花山岩画文化景观的保护和管理，合理利用景观资源，确保世界遗产左江花山岩画文化景观的真实性和完整性，根据《中华人民共和国文物保护法》《风景名胜区条例》和《广西壮族自治区文物保护条例》等法律、法规的规定，制定本条例。
并列立法目的与制定依据
-/
def check_99fabc6ed951_1 : Rule :=
  ⟨"加强世界遗产左江花山岩画文化景观的保护和管理", "合理利用景观资源", ["确保世界遗产左江花山岩画文化景观的真实性和完整性"], (some "根据《中华人民共和国文物保护法》《风景名胜区条例》和《广西壮族自治区文物保护条例》等法律、法规的规定"), none⟩
theorem rule_99fabc6ed951_1 (e : Evidence) :
    review check_99fabc6ed951_1 e = .allSupported ↔ aligned check_99fabc6ed951_1 e :=
  allSupported_iff check_99fabc6ed951_1 e
example : tests check_99fabc6ed951_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第一条（节选）　为了促进旅游民宿高质量发展，维护经营者和消费者的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d97705d184e_1 : Rule :=
  ⟨"促进旅游民宿高质量发展", "维护经营者和消费者的合法权益", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9d97705d184e_1 (e : Evidence) :
    review check_9d97705d184e_1 e = .allSupported ↔ aligned check_9d97705d184e_1 e :=
  allSupported_iff check_9d97705d184e_1 e
example : tests check_9d97705d184e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第一条（节选）　为了加强对白头叶猴栖息地的保护，推进生态文明建设，促进人与自然和谐共生，构建人与自然生命共同体，根据《中华人民共和国野生动物保护法》《中华人民共和国自然保护区条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_719c4c6a3d9c_1 : Rule :=
  ⟨"加强对白头叶猴栖息地的保护", "推进生态文明建设", ["促进人与自然和谐共生", "构建人与自然生命共同体"], (some "根据《中华人民共和国野生动物保护法》《中华人民共和国自然保护区条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_719c4c6a3d9c_1 (e : Evidence) :
    review check_719c4c6a3d9c_1 e = .allSupported ↔ aligned check_719c4c6a3d9c_1 e :=
  allSupported_iff check_719c4c6a3d9c_1 e
example : tests check_719c4c6a3d9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进法治崇左建设，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_95b01c94bf01_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进法治崇左建设"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_95b01c94bf01_1 (e : Evidence) :
    review check_95b01c94bf01_1 e = .allSupported ↔ aligned check_95b01c94bf01_1 e :=
  allSupported_iff check_95b01c94bf01_1 e
example : tests check_95b01c94bf01_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《崇左市经营性露天烧烤管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec018210797e991cf3
原文节选
第一条（节选）　为规范经营性露天烧烤管理，防治大气污染，维护城市市容环境卫生，根据《中华人民共和国大气污染防治法》《城市市容和环境卫生管理条例》《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f55dc3b3a093_1 : Rule :=
  ⟨"规范经营性露天烧烤管理", "防治大气污染", ["维护城市市容环境卫生"], (some "根据《中华人民共和国大气污染防治法》《城市市容和环境卫生管理条例》《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f55dc3b3a093_1 (e : Evidence) :
    review check_f55dc3b3a093_1 e = .allSupported ↔ aligned check_f55dc3b3a093_1 e :=
  allSupported_iff check_f55dc3b3a093_1 e
example : tests check_f55dc3b3a093_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文节选
第一条（节选）　为了保护龙峡山生态环境，合理利用龙峡山自然资源，促进生态文明建设，根据《中华人民共和国森林法》《中华人民共和国环境保护法》等法律法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_775a4520fdea_1 : Rule :=
  ⟨"保护龙峡山生态环境", "合理利用龙峡山自然资源", ["促进生态文明建设"], (some "根据《中华人民共和国森林法》《中华人民共和国环境保护法》等法律法规"), (some "结合本市实际情况")⟩
theorem rule_775a4520fdea_1 (e : Evidence) :
    review check_775a4520fdea_1 e = .allSupported ↔ aligned check_775a4520fdea_1 e :=
  allSupported_iff check_775a4520fdea_1 e
example : tests check_775a4520fdea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
