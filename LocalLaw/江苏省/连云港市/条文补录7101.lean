import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第一条（节选）　为了改善乡村人居环境，建设美丽宜居乡村，实施乡村振兴战略，推进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_93087593f13e_1 : Rule :=
  ⟨"改善乡村人居环境", "建设美丽宜居乡村", ["实施乡村振兴战略", "推进生态文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_93087593f13e_1 (e : Evidence) :
    review check_93087593f13e_1 e = .allSupported ↔ aligned check_93087593f13e_1 e :=
  allSupported_iff check_93087593f13e_1 e
example : tests check_93087593f13e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第一条（节选）　为了完善养老服务体系，满足多样化、多层次养老服务需求，促进养老服务业健康发展，根据《中华人民共和国老年人权益保障法》《江苏省养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa42ff21b7f9_1 : Rule :=
  ⟨"完善养老服务体系", "满足多样化、多层次养老服务需求", ["促进养老服务业健康发展"], (some "根据《中华人民共和国老年人权益保障法》《江苏省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fa42ff21b7f9_1 (e : Evidence) :
    review check_fa42ff21b7f9_1 e = .allSupported ↔ aligned check_fa42ff21b7f9_1 e :=
  allSupported_iff check_fa42ff21b7f9_1 e
example : tests check_fa42ff21b7f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第一条（节选）　为了规范农贸市场管理，维护农贸市场经营秩序，促进农贸市场健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_066b49700ce5_1 : Rule :=
  ⟨"规范农贸市场管理", "维护农贸市场经营秩序", ["促进农贸市场健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_066b49700ce5_1 (e : Evidence) :
    review check_066b49700ce5_1 e = .allSupported ↔ aligned check_066b49700ce5_1 e :=
  allSupported_iff check_066b49700ce5_1 e
example : tests check_066b49700ce5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《江苏省制定和批准地方性法规条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f3d48d5c2350_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", [], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《江苏省制定和批准地方性法规条例》"), (some "结合本市实际")⟩
theorem rule_f3d48d5c2350_1 (e : Evidence) :
    review check_f3d48d5c2350_1 e = .allSupported ↔ aligned check_f3d48d5c2350_1 e :=
  allSupported_iff check_f3d48d5c2350_1 e
example : tests check_f3d48d5c2350_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、优美、文明、宜居的城市环境，促进美丽连云港建设和绿色低碳高质量发展，根据《城市市容和环境卫生管理条例》和《江苏省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0159163edfa0_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、优美、文明、宜居的城市环境", ["促进美丽连云港建设和绿色低碳高质量发展"], (some "根据《城市市容和环境卫生管理条例》和《江苏省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0159163edfa0_1 (e : Evidence) :
    review check_0159163edfa0_1 e = .allSupported ↔ aligned check_0159163edfa0_1 e :=
  allSupported_iff check_0159163edfa0_1 e
example : tests check_0159163edfa0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第一条（节选）　为了有效保护和科学利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》《江苏省旅游条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f5b34e1be37_1 : Rule :=
  ⟨"有效保护和科学利用旅游资源", "促进旅游业持续健康发展", [], (some "根据《中华人民共和国旅游法》《江苏省旅游条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1f5b34e1be37_1 (e : Evidence) :
    review check_1f5b34e1be37_1 e = .allSupported ↔ aligned check_1f5b34e1be37_1 e :=
  allSupported_iff check_1f5b34e1be37_1 e
example : tests check_1f5b34e1be37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第一条（节选）　为了保障河长制有效实施，加强河湖管理保护，推进幸福河湖与生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《江苏省河道管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_57a5cf561ff8_1 : Rule :=
  ⟨"保障河长制有效实施", "加强河湖管理保护", ["推进幸福河湖与生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《江苏省河道管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_57a5cf561ff8_1 (e : Evidence) :
    review check_57a5cf561ff8_1 e = .allSupported ↔ aligned check_57a5cf561ff8_1 e :=
  allSupported_iff check_57a5cf561ff8_1 e
example : tests check_57a5cf561ff8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第一条（节选）　为了加强海岛及其周边海域生态系统的保护，科学合理利用海岛自然资源，促进生态文明建设和经济社会可持续发展，依据《中华人民共和国海岛保护法》《江苏省海洋环境保护条例》《江苏省渔业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6cff3ba4926c_1 : Rule :=
  ⟨"加强海岛及其周边海域生态系统的保护", "科学合理利用海岛自然资源", ["促进生态文明建设和经济社会可持续发展"], (some "依据《中华人民共和国海岛保护法》《江苏省海洋环境保护条例》《江苏省渔业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6cff3ba4926c_1 (e : Evidence) :
    review check_6cff3ba4926c_1 e = .allSupported ↔ aligned check_6cff3ba4926c_1 e :=
  allSupported_iff check_6cff3ba4926c_1 e
example : tests check_6cff3ba4926c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第一条（节选）　为了规范海洋牧场管理，加强海洋生态环境保护，推动海洋经济可持续发展，根据《中华人民共和国海洋环境保护法》、《中华人民共和国渔业法》、《江苏省海域使用管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a6b684cc7f61_1 : Rule :=
  ⟨"规范海洋牧场管理", "加强海洋生态环境保护", ["推动海洋经济可持续发展"], (some "根据《中华人民共和国海洋环境保护法》、《中华人民共和国渔业法》、《江苏省海域使用管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a6b684cc7f61_1 (e : Evidence) :
    review check_a6b684cc7f61_1 e = .allSupported ↔ aligned check_a6b684cc7f61_1 e :=
  allSupported_iff check_a6b684cc7f61_1 e
example : tests check_a6b684cc7f61_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e341f0e8bb79_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e341f0e8bb79_1 (e : Evidence) :
    review check_e341f0e8bb79_1 e = .allSupported ↔ aligned check_e341f0e8bb79_1 e :=
  allSupported_iff check_e341f0e8bb79_1 e
example : tests check_e341f0e8bb79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第一条（节选）　为了加强本市生活垃圾分类管理，改善人居环境，推进生态文明建设，保障经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、《江苏省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27144837d422_1 : Rule :=
  ⟨"加强本市生活垃圾分类管理", "改善人居环境", ["推进生态文明建设", "保障经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》、《江苏省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_27144837d422_1 (e : Evidence) :
    review check_27144837d422_1 e = .allSupported ↔ aligned check_27144837d422_1 e :=
  allSupported_iff check_27144837d422_1 e
example : tests check_27144837d422_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《江苏省特种设备安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27f5de6fba15_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《江苏省特种设备安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_27f5de6fba15_1 (e : Evidence) :
    review check_27f5de6fba15_1 e = .allSupported ↔ aligned check_27f5de6fba15_1 e :=
  allSupported_iff check_27f5de6fba15_1 e
example : tests check_27f5de6fba15_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第一条（节选）　为了加强知识产权全链条保护，激发全社会创新活力，培育和发展新质生产力，推进知识产权强市建设，推动经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a915530506b_1 : Rule :=
  ⟨"加强知识产权全链条保护", "激发全社会创新活力", ["培育和发展新质生产力", "推进知识产权强市建设", "推动经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6a915530506b_1 (e : Evidence) :
    review check_6a915530506b_1 e = .allSupported ↔ aligned check_6a915530506b_1 e :=
  allSupported_iff check_6a915530506b_1 e
example : tests check_6a915530506b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第一条（节选）　为了加强石刻的保护管理，促进石刻合理利用，传承优秀历史文化，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《江苏省文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d82ef973d90_1 : Rule :=
  ⟨"加强石刻的保护管理", "促进石刻合理利用", ["传承优秀历史文化"], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《江苏省文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8d82ef973d90_1 (e : Evidence) :
    review check_8d82ef973d90_1 e = .allSupported ↔ aligned check_8d82ef973d90_1 e :=
  allSupported_iff check_8d82ef973d90_1 e
example : tests check_8d82ef973d90_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第一条（节选）　为了加强集中式饮用水水源保护，保障饮用水安全，维护人民群众身体健康，促进生态文明建设，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《江苏省人民代表大会常务委员会关于加强饮用水源地保护的决定》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52b7c05a78a8_1 : Rule :=
  ⟨"加强集中式饮用水水源保护", "保障饮用水安全", ["维护人民群众身体健康", "促进生态文明建设"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《江苏省人民代表大会常务委员会关于加强饮用水源地保护的决定》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_52b7c05a78a8_1 (e : Evidence) :
    review check_52b7c05a78a8_1 e = .allSupported ↔ aligned check_52b7c05a78a8_1 e :=
  allSupported_iff check_52b7c05a78a8_1 e
example : tests check_52b7c05a78a8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第一条（节选）　为促进和保障连云港石化产业基地高质量发展，建设具有国际影响力和竞争力的一流大型石化产业基地，服务地方经济社会发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b1fcfe8310a3_1 : Rule :=
  ⟨"促进和保障连云港石化产业基地高质量发展", "建设具有国际影响力和竞争力的一流大型石化产业基地", ["服务地方经济社会发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b1fcfe8310a3_1 (e : Evidence) :
    review check_b1fcfe8310a3_1 e = .allSupported ↔ aligned check_b1fcfe8310a3_1 e :=
  allSupported_iff check_b1fcfe8310a3_1 e
example : tests check_b1fcfe8310a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
