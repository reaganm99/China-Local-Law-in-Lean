import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第一条（节选）　为了持续改善乡村人居环境，统筹城乡发展，促进人与自然协调发展，推进生态文明建设，根据国家有关法律法规，结合本自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_72bb4eca39cd_1 : Rule :=
  ⟨"持续改善乡村人居环境", "统筹城乡发展", ["促进人与自然协调发展", "推进生态文明建设"], (some "根据国家有关法律法规"), (some "结合本自治区实际")⟩
theorem rule_72bb4eca39cd_1 (e : Evidence) :
    review check_72bb4eca39cd_1 e = .allSupported ↔ aligned check_72bb4eca39cd_1 e :=
  allSupported_iff check_72bb4eca39cd_1 e
example : tests check_72bb4eca39cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第一条（节选）　为了保护和改善环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国水污染防治法》等有关法律、行政法规，结合本自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d2ad24e5d8b_1 : Rule :=
  ⟨"保护和改善环境", "防治水污染", ["保护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国水污染防治法》等有关法律、行政法规"), (some "结合本自治区实际")⟩
theorem rule_3d2ad24e5d8b_1 (e : Evidence) :
    review check_3d2ad24e5d8b_1 e = .allSupported ↔ aligned check_3d2ad24e5d8b_1 e :=
  allSupported_iff check_3d2ad24e5d8b_1 e
example : tests check_3d2ad24e5d8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第一条（节选）　为了规范本自治区的立法活动，完善地方立法制度，提高立法质量和效率，发挥立法的引领和推动作用，全面推进法治广西建设，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律的规定，结合本自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c4bde179be1_1 : Rule :=
  ⟨"规范本自治区的立法活动", "完善地方立法制度", ["提高立法质量和效率", "发挥立法的引领和推动作用", "全面推进法治广西建设"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律的规定"), (some "结合本自治区实际")⟩
theorem rule_0c4bde179be1_1 (e : Evidence) :
    review check_0c4bde179be1_1 e = .allSupported ↔ aligned check_0c4bde179be1_1 e :=
  allSupported_iff check_0c4bde179be1_1 e
example : tests check_0c4bde179be1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第一条（节选）　为了保障粮食有效供给，提高防范和抵御粮食安全风险能力，促进粮食产业高质量发展，维护经济社会稳定，根据《中华人民共和国粮食安全保障法》等有关法律、行政法规，结合本自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_81ffe1dcd294_1 : Rule :=
  ⟨"保障粮食有效供给", "提高防范和抵御粮食安全风险能力", ["促进粮食产业高质量发展", "维护经济社会稳定"], (some "根据《中华人民共和国粮食安全保障法》等有关法律、行政法规"), (some "结合本自治区实际")⟩
theorem rule_81ffe1dcd294_1 (e : Evidence) :
    review check_81ffe1dcd294_1 e = .allSupported ↔ aligned check_81ffe1dcd294_1 e :=
  allSupported_iff check_81ffe1dcd294_1 e
example : tests check_81ffe1dcd294_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第一条（节选）　为了保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》《中华人民共和国农产品质量安全法》等有关法律，结合本自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_17b6ffb4d880_1 : Rule :=
  ⟨"保证食品安全", "保障公众身体健康和生命安全", [], (some "根据《中华人民共和国食品安全法》《中华人民共和国农产品质量安全法》等有关法律"), (some "结合本自治区实际")⟩
theorem rule_17b6ffb4d880_1 (e : Evidence) :
    review check_17b6ffb4d880_1 e = .allSupported ↔ aligned check_17b6ffb4d880_1 e :=
  allSupported_iff check_17b6ffb4d880_1 e
example : tests check_17b6ffb4d880_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮水安全，维护人民群众生命安全和身体健康，推进生态文明建设，促进经济社会持续、健康、协调发展，根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、行政法规，结合本自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_7196138b4e4e_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮水安全", ["维护人民群众生命安全和身体健康", "推进生态文明建设", "促进经济社会持续、健康、协调发展"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、行政法规"), (some "结合本自治区实际")⟩
theorem rule_7196138b4e4e_1 (e : Evidence) :
    review check_7196138b4e4e_1 e = .allSupported ↔ aligned check_7196138b4e4e_1 e :=
  allSupported_iff check_7196138b4e4e_1 e
example : tests check_7196138b4e4e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
