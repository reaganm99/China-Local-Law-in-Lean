import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场主体活力和创造力，推动高质量发展，根据《优化营商环境条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b25e04c884f_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场主体活力和创造力", "推动高质量发展"], (some "根据《优化营商环境条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_1b25e04c884f_1 (e : Evidence) :
    review check_1b25e04c884f_1 e = .allSupported ↔ aligned check_1b25e04c884f_1 e :=
  allSupported_iff check_1b25e04c884f_1 e
example : tests check_1b25e04c884f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第一条（节选）　为了规范地方立法活动，健全本市立法制度，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_77da23ff9927_1 : Rule :=
  ⟨"规范地方立法活动", "健全本市立法制度", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_77da23ff9927_1 (e : Evidence) :
    review check_77da23ff9927_1 e = .allSupported ↔ aligned check_77da23ff9927_1 e :=
  allSupported_iff check_77da23ff9927_1 e
example : tests check_77da23ff9927_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第一条（节选）　为了满足公共利益需要，推进和规范城中村改造，推进低效用地再开发，优化城市空间格局，改善人居环境，推动城市高质量发展，根据《中华人民共和国土地管理法》、《中华人民共和国城乡规划法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6f9e7ad19338_1 : Rule :=
  ⟨"满足公共利益需要", "推进和规范城中村改造", ["推进低效用地再开发", "优化城市空间格局", "改善人居环境", "推动城市高质量发展"], (some "根据《中华人民共和国土地管理法》、《中华人民共和国城乡规划法》等法律法规"), (some "结合本市实际")⟩
theorem rule_6f9e7ad19338_1 (e : Evidence) :
    review check_6f9e7ad19338_1 e = .allSupported ↔ aligned check_6f9e7ad19338_1 e :=
  allSupported_iff check_6f9e7ad19338_1 e
example : tests check_6f9e7ad19338_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，推动城市品质和人民生活品质综合提升，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa0e74f8f417_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市", ["推动城市品质和人民生活品质综合提升"], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fa0e74f8f417_1 (e : Evidence) :
    review check_fa0e74f8f417_1 e = .allSupported ↔ aligned check_fa0e74f8f417_1 e :=
  allSupported_iff check_fa0e74f8f417_1 e
example : tests check_fa0e74f8f417_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第一条（节选）　为了加强建筑垃圾管理，促进建筑垃圾减量化、资源化、无害化，推进无废城市建设，保护和改善生态环境，推动经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc5fd54fd3b5_1 : Rule :=
  ⟨"加强建筑垃圾管理", "促进建筑垃圾减量化、资源化、无害化", ["推进无废城市建设", "保护和改善生态环境", "推动经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cc5fd54fd3b5_1 (e : Evidence) :
    review check_cc5fd54fd3b5_1 e = .allSupported ↔ aligned check_cc5fd54fd3b5_1 e :=
  allSupported_iff check_cc5fd54fd3b5_1 e
example : tests check_cc5fd54fd3b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第一条（节选）　为规范户外广告设施和招牌设置管理，创造整洁、优美、安全的市容环境，根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》《公路安全保护条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e484efeb2e1_1 : Rule :=
  ⟨"规范户外广告设施和招牌设置管理", "创造整洁、优美、安全的市容环境", [], (some "根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》《公路安全保护条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_4e484efeb2e1_1 (e : Evidence) :
    review check_4e484efeb2e1_1 e = .allSupported ↔ aligned check_4e484efeb2e1_1 e :=
  allSupported_iff check_4e484efeb2e1_1 e
example : tests check_4e484efeb2e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第一条（节选）　为了防治挥发性有机物污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f323c20a92b8_1 : Rule :=
  ⟨"防治挥发性有机物污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f323c20a92b8_1 (e : Evidence) :
    review check_f323c20a92b8_1 e = .allSupported ↔ aligned check_f323c20a92b8_1 e :=
  allSupported_iff check_f323c20a92b8_1 e
example : tests check_f323c20a92b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第一条（节选）　为了规范本市水土保持活动，预防和治理水土流失，促进全市经济社会可持续发展，根据《中华人民共和国水土保持法》《中华人民共和国水土保持法实施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_de37a1221e66_1 : Rule :=
  ⟨"规范本市水土保持活动", "预防和治理水土流失", ["促进全市经济社会可持续发展"], (some "根据《中华人民共和国水土保持法》《中华人民共和国水土保持法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_de37a1221e66_1 (e : Evidence) :
    review check_de37a1221e66_1 e = .allSupported ↔ aligned check_de37a1221e66_1 e :=
  allSupported_iff check_de37a1221e66_1 e
example : tests check_de37a1221e66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人和物业服务人的合法权益，营造和谐、安全、文明、整洁的居住和工作环境，根据《中华人民共和国民法典》《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c0536d35958_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人和物业服务人的合法权益", ["营造和谐、安全、文明、整洁的居住和工作环境"], (some "根据《中华人民共和国民法典》《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0c0536d35958_1 (e : Evidence) :
    review check_0c0536d35958_1 e = .allSupported ↔ aligned check_0c0536d35958_1 e :=
  allSupported_iff check_0c0536d35958_1 e
example : tests check_0c0536d35958_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第一条（节选）　为了加强生态文明建设，促进人与自然和谐共生，推动经济社会可持续发展，建设美丽东莞，根据《中华人民共和国生态环境法典》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_01c1ef5b7e52_1 : Rule :=
  ⟨"加强生态文明建设", "促进人与自然和谐共生", ["推动经济社会可持续发展", "建设美丽东莞"], (some "根据《中华人民共和国生态环境法典》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_01c1ef5b7e52_1 (e : Evidence) :
    review check_01c1ef5b7e52_1 e = .allSupported ↔ aligned check_01c1ef5b7e52_1 e :=
  allSupported_iff check_01c1ef5b7e52_1 e
example : tests check_01c1ef5b7e52_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第一条（节选）　为规范电动自行车管理，维护道路交通秩序，预防和减少交通事故、火灾事故，保护人民生命财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国消防法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_005da758baf8_1 : Rule :=
  ⟨"规范电动自行车管理", "维护道路交通秩序", ["预防和减少交通事故、火灾事故", "保护人民生命财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国消防法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_005da758baf8_1 (e : Evidence) :
    review check_005da758baf8_1 e = .allSupported ↔ aligned check_005da758baf8_1 e :=
  allSupported_iff check_005da758baf8_1 e
example : tests check_005da758baf8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第一条（节选）　为保护生态环境，防治零散工业废水污染环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规规定，制定本条例。
并列立法目的与制定依据
-/
def check_5075cc15ef91_1 : Rule :=
  ⟨"保护生态环境", "防治零散工业废水污染环境", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规规定"), none⟩
theorem rule_5075cc15ef91_1 (e : Evidence) :
    review check_5075cc15ef91_1 e = .allSupported ↔ aligned check_5075cc15ef91_1 e :=
  allSupported_iff check_5075cc15ef91_1 e
example : tests check_5075cc15ef91_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第一条（节选）　为加强对非物质文化遗产的保护，继承和弘扬优秀传统文化，根据《中华人民共和国非物质文化遗产法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3dc571c50201_1 : Rule :=
  ⟨"加强对非物质文化遗产的保护", "继承和弘扬优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3dc571c50201_1 (e : Evidence) :
    review check_3dc571c50201_1 e = .allSupported ↔ aligned check_3dc571c50201_1 e :=
  allSupported_iff check_3dc571c50201_1 e
example : tests check_3dc571c50201_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第一条（节选）　为了保护本市饮用水源水质安全，维护公众健康，根据《中华人民共和国水污染防治法》《中华人民共和国水法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e981f3d65a4_1 : Rule :=
  ⟨"保护本市饮用水源水质安全", "维护公众健康", [], (some "根据《中华人民共和国水污染防治法》《中华人民共和国水法》等法律法规"), (some "结合本市实际")⟩
theorem rule_9e981f3d65a4_1 (e : Evidence) :
    review check_9e981f3d65a4_1 e = .allSupported ↔ aligned check_9e981f3d65a4_1 e :=
  allSupported_iff check_9e981f3d65a4_1 e
example : tests check_9e981f3d65a4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
