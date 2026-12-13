import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_db41dffc243e_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", [], (some "根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》"), (some "结合本市实际")⟩
theorem rule_db41dffc243e_1 (e : Evidence) :
    review check_db41dffc243e_1 e = .allSupported ↔ aligned check_db41dffc243e_1 e :=
  allSupported_iff check_db41dffc243e_1 e
example : tests check_db41dffc243e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，维护市场主体合法权益，推动绿色振兴赶超发展，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_48e94eece620_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场主体活力", ["维护市场主体合法权益", "推动绿色振兴赶超发展"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_48e94eece620_1 (e : Evidence) :
    review check_48e94eece620_1 e = .allSupported ↔ aligned check_48e94eece620_1 e :=
  allSupported_iff check_48e94eece620_1 e
example : tests check_48e94eece620_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第一条（节选）　为了促进城市绿化事业发展，保护和改善城市生态环境，根据国务院《城市绿化条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_82f56865cb01_1 : Rule :=
  ⟨"促进城市绿化事业发展", "保护和改善城市生态环境", [], (some "根据国务院《城市绿化条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_82f56865cb01_1 (e : Evidence) :
    review check_82f56865cb01_1 e = .allSupported ↔ aligned check_82f56865cb01_1 e :=
  allSupported_iff check_82f56865cb01_1 e
example : tests check_82f56865cb01_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第一条（节选）　为了规范物业管理活动，提升物业服务水平，维护业主、物业使用人、物业服务企业的合法权益，营造良好的居住和工作环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f884e4c798b8_1 : Rule :=
  ⟨"规范物业管理活动", "提升物业服务水平", ["维护业主、物业使用人、物业服务企业的合法权益", "营造良好的居住和工作环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f884e4c798b8_1 (e : Evidence) :
    review check_f884e4c798b8_1 e = .allSupported ↔ aligned check_f884e4c798b8_1 e :=
  allSupported_iff check_f884e4c798b8_1 e
example : tests check_f884e4c798b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd6373e643ed_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_fd6373e643ed_1 (e : Evidence) :
    review check_fd6373e643ed_1 e = .allSupported ↔ aligned check_fd6373e643ed_1 e :=
  allSupported_iff check_fd6373e643ed_1 e
example : tests check_fd6373e643ed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文节选
第一条（节选）　为了加强电梯使用安全管理，预防电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_20a50979c7ae_1 : Rule :=
  ⟨"加强电梯使用安全管理", "预防电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_20a50979c7ae_1 (e : Evidence) :
    review check_20a50979c7ae_1 e = .allSupported ↔ aligned check_20a50979c7ae_1 e :=
  allSupported_iff check_20a50979c7ae_1 e
example : tests check_20a50979c7ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第一条（节选）　为了加强革命遗址遗迹保护,发挥革命遗址遗迹的爱国主义教育和革命传统教育作用，传承红色基因，培育和践行社会主义核心价值观，弘扬大别山精神，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_11cf1ac2f1c6_1 : Rule :=
  ⟨"加强革命遗址遗迹保护,发挥革命遗址遗迹的爱国主义教育和革命传统教育作用", "传承红色基因", ["培育和践行社会主义核心价值观", "弘扬大别山精神"], (some "根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_11cf1ac2f1c6_1 (e : Evidence) :
    review check_11cf1ac2f1c6_1 e = .allSupported ↔ aligned check_11cf1ac2f1c6_1 e :=
  allSupported_iff check_11cf1ac2f1c6_1 e
example : tests check_11cf1ac2f1c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第一条（节选）　为了加强饮用水水源环境保护，保障饮用水安全，根据《中华人民共和国生态环境法典》和其他有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6db625576631_1 : Rule :=
  ⟨"加强饮用水水源环境保护", "保障饮用水安全", [], (some "根据《中华人民共和国生态环境法典》和其他有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6db625576631_1 (e : Evidence) :
    review check_6db625576631_1 e = .allSupported ↔ aligned check_6db625576631_1 e :=
  allSupported_iff check_6db625576631_1 e
example : tests check_6db625576631_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
