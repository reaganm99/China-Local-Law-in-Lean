import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第一条（节选）　为了加强和规范农村公路的管理养护，保障农村公路安全畅通，服务和支撑乡村振兴，推进农业农村现代化，根据《中华人民共和国公路法》、《公路安全保护条例》、《贵州省公路条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_be816bd445be_1 : Rule :=
  ⟨"加强和规范农村公路的管理养护", "保障农村公路安全畅通", ["服务和支撑乡村振兴", "推进农业农村现代化"], (some "根据《中华人民共和国公路法》、《公路安全保护条例》、《贵州省公路条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_be816bd445be_1 (e : Evidence) :
    review check_be816bd445be_1 e = .allSupported ↔ aligned check_be816bd445be_1 e :=
  allSupported_iff check_be816bd445be_1 e
example : tests check_be816bd445be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第一条（节选）　为了加强遵义市凤凰山国家森林公园(以下简称凤凰山公园)的保护与管理，促进生态文明建设，保护与传承红色文化，根据《中华人民共和国森林法》《中华人民共和国英雄烈士保护法》等法律、法规的规定，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f17e2c29315_1 : Rule :=
  ⟨"加强遵义市凤凰山国家森林公园(以下简称凤凰山公园)的保护与管理", "促进生态文明建设", ["保护与传承红色文化"], (some "根据《中华人民共和国森林法》《中华人民共和国英雄烈士保护法》等法律、法规的规定"), (some "结合实际")⟩
theorem rule_7f17e2c29315_1 (e : Evidence) :
    review check_7f17e2c29315_1 e = .allSupported ↔ aligned check_7f17e2c29315_1 e :=
  allSupported_iff check_7f17e2c29315_1 e
example : tests check_7f17e2c29315_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《贵州省地方立法条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_125278d274f5_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《贵州省地方立法条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_125278d274f5_1 (e : Evidence) :
    review check_125278d274f5_1 e = .allSupported ↔ aligned check_125278d274f5_1 e :=
  allSupported_iff check_125278d274f5_1 e
example : tests check_125278d274f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第一条（节选）　为了加强城镇燃气安全管理，预防燃气事故，保障公民生命、财产安全和公共安全，根据《城镇燃气管理条例》《贵州省城镇燃气管理条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4d130ce14541_1 : Rule :=
  ⟨"加强城镇燃气安全管理", "预防燃气事故", ["保障公民生命、财产安全和公共安全"], (some "根据《城镇燃气管理条例》《贵州省城镇燃气管理条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_4d130ce14541_1 (e : Evidence) :
    review check_4d130ce14541_1 e = .allSupported ↔ aligned check_4d130ce14541_1 e :=
  allSupported_iff check_4d130ce14541_1 e
example : tests check_4d130ce14541_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第一条（节选）　为了加强本市市辖区集中式饮用水水源保护，保障饮用水水源安全，维护人民群众身体健康，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《贵州省水污染防治条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_45ea263bbe27_1 : Rule :=
  ⟨"加强本市市辖区集中式饮用水水源保护", "保障饮用水水源安全", ["维护人民群众身体健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《贵州省水污染防治条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_45ea263bbe27_1 (e : Evidence) :
    review check_45ea263bbe27_1 e = .allSupported ↔ aligned check_45ea263bbe27_1 e :=
  allSupported_iff check_45ea263bbe27_1 e
example : tests check_45ea263bbe27_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第一条（节选）　为了促进本市现代山地特色高效农业高质量发展，推进乡村全面振兴，加快农业农村现代化，根据《中华人民共和国农业法》、《中华人民共和国乡村振兴促进法》、《贵州省乡村振兴促进条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6e353f3c5383_1 : Rule :=
  ⟨"促进本市现代山地特色高效农业高质量发展", "推进乡村全面振兴", ["加快农业农村现代化"], (some "根据《中华人民共和国农业法》、《中华人民共和国乡村振兴促进法》、《贵州省乡村振兴促进条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_6e353f3c5383_1 (e : Evidence) :
    review check_6e353f3c5383_1 e = .allSupported ↔ aligned check_6e353f3c5383_1 e :=
  allSupported_iff check_6e353f3c5383_1 e
example : tests check_6e353f3c5383_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第一条（节选）　为了保护本市红高粱生产环境，提升红高粱品质，促进地方名优白酒产业高质量发展，保障粮食安全，根据有关法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_784c67c78cf2_1 : Rule :=
  ⟨"保护本市红高粱生产环境", "提升红高粱品质", ["促进地方名优白酒产业高质量发展", "保障粮食安全"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_784c67c78cf2_1 (e : Evidence) :
    review check_784c67c78cf2_1 e = .allSupported ↔ aligned check_784c67c78cf2_1 e :=
  allSupported_iff check_784c67c78cf2_1 e
example : tests check_784c67c78cf2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第一条（节选）　为了加强城乡规划管理，依法治理违法建设，维护公共利益，促进城乡健康发展，根据《中华人民共和国城乡规划法》《贵州省城乡规划条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a47651b214d0_1 : Rule :=
  ⟨"加强城乡规划管理", "依法治理违法建设", ["维护公共利益", "促进城乡健康发展"], (some "根据《中华人民共和国城乡规划法》《贵州省城乡规划条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a47651b214d0_1 (e : Evidence) :
    review check_a47651b214d0_1 e = .allSupported ↔ aligned check_a47651b214d0_1 e :=
  allSupported_iff check_a47651b214d0_1 e
example : tests check_a47651b214d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
