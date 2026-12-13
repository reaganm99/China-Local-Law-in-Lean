import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第一条（节选）　为了加强本市中心城区机动车停车管理，严格规范停车秩序，合理满足停车需求，改善市容和交通环境，提升城市文明形象，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》及《湖北省实施〈中华人民共和国道路交通安全法〉办法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e7e4a3396f0b_1 : Rule :=
  ⟨"加强本市中心城区机动车停车管理", "严格规范停车秩序", ["合理满足停车需求", "改善市容和交通环境", "提升城市文明形象"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》及《湖北省实施〈中华人民共和国道路交通安全法〉办法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e7e4a3396f0b_1 (e : Evidence) :
    review check_e7e4a3396f0b_1 e = .allSupported ↔ aligned check_e7e4a3396f0b_1 e :=
  allSupported_iff check_e7e4a3396f0b_1 e
example : tests check_e7e4a3396f0b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第一条（节选）　为了规范荆州市人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进法治荆州建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《湖北省人民代表大会及其常务委员会立法条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_76a43f957cc2_1 : Rule :=
  ⟨"规范荆州市人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进法治荆州建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《湖北省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_76a43f957cc2_1 (e : Evidence) :
    review check_76a43f957cc2_1 e = .allSupported ↔ aligned check_76a43f957cc2_1 e :=
  allSupported_iff check_76a43f957cc2_1 e
example : tests check_76a43f957cc2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第一条（节选）　为了有效防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《湖北省大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c25b2964ba1_1 : Rule :=
  ⟨"有效防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《湖北省大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_7c25b2964ba1_1 (e : Evidence) :
    review check_7c25b2964ba1_1 e = .allSupported ↔ aligned check_7c25b2964ba1_1 e :=
  allSupported_iff check_7c25b2964ba1_1 e
example : tests check_7c25b2964ba1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第一条（节选）　为了保护和改善沮漳河流域生态环境，推进流域综合治理和统筹发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eec162da5149_1 : Rule :=
  ⟨"保护和改善沮漳河流域生态环境", "推进流域综合治理和统筹发展", ["实现人与自然和谐共生"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_eec162da5149_1 (e : Evidence) :
    review check_eec162da5149_1 e = .allSupported ↔ aligned check_eec162da5149_1 e :=
  allSupported_iff check_eec162da5149_1 e
example : tests check_eec162da5149_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第一条（节选）　为了加强长湖流域的水资源保护和水污染防治，保护与修复生态环境，推进长湖流域综合治理和统筹发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《中华人民共和国河道管理条例》、《湖北省湖泊保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_da85bf6c716e_1 : Rule :=
  ⟨"加强长湖流域的水资源保护和水污染防治", "保护与修复生态环境", ["推进长湖流域综合治理和统筹发展", "实现人与自然和谐共生"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《中华人民共和国河道管理条例》、《湖北省湖泊保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_da85bf6c716e_1 (e : Evidence) :
    review check_da85bf6c716e_1 e = .allSupported ↔ aligned check_da85bf6c716e_1 e :=
  allSupported_iff check_da85bf6c716e_1 e
example : tests check_da85bf6c716e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文节选
第一条（节选）　为了加强餐饮服务业油烟污染防治，改善大气环境质量，保障公众健康，促进餐饮服务业健康发展，推进生态文明建设，根据《中华人民共和国生态环境法典》、《湖北省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_de020c3de45f_1 : Rule :=
  ⟨"加强餐饮服务业油烟污染防治", "改善大气环境质量", ["保障公众健康", "促进餐饮服务业健康发展", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《湖北省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_de020c3de45f_1 (e : Evidence) :
    review check_de020c3de45f_1 e = .allSupported ↔ aligned check_de020c3de45f_1 e :=
  allSupported_iff check_de020c3de45f_1 e
example : tests check_de020c3de45f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
