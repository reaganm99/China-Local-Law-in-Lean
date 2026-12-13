import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第一条（节选）　为了全面实施乡村振兴战略，加强乡村环境卫生管理，优化乡村人居环境，提高乡村居民生产生活质量，推进美丽乡村建设，根据《中华人民共和国生态环境法典》、《中华人民共和国乡村振兴促进法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a2992bc77491_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "加强乡村环境卫生管理", ["优化乡村人居环境", "提高乡村居民生产生活质量", "推进美丽乡村建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国乡村振兴促进法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a2992bc77491_1 (e : Evidence) :
    review check_a2992bc77491_1 e = .allSupported ↔ aligned check_a2992bc77491_1 e :=
  allSupported_iff check_a2992bc77491_1 e
example : tests check_a2992bc77491_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《毕节市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
原文节选
第一条（节选）　为了持续优化本市营商环境，维护各类市场主体的合法权益，激发市场活力，加快发展生产力，推动经济社会高质量发展，根据《优化营商环境条例》《贵州省优化营商环境条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ec73b1adfc24_1 : Rule :=
  ⟨"持续优化本市营商环境", "维护各类市场主体的合法权益", ["激发市场活力", "加快发展生产力", "推动经济社会高质量发展"], (some "根据《优化营商环境条例》《贵州省优化营商环境条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ec73b1adfc24_1 (e : Evidence) :
    review check_ec73b1adfc24_1 e = .allSupported ↔ aligned check_ec73b1adfc24_1 e :=
  allSupported_iff check_ec73b1adfc24_1 e
example : tests check_ec73b1adfc24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第一条（节选）　为了加强体育设施建设和管理，保障人民群众健身需求和健身安全，促进体育事业发展，建设体育强市，根据《中华人民共和国体育法》《贵州省体育条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_00e1b4ab477f_1 : Rule :=
  ⟨"加强体育设施建设和管理", "保障人民群众健身需求和健身安全", ["促进体育事业发展", "建设体育强市"], (some "根据《中华人民共和国体育法》《贵州省体育条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_00e1b4ab477f_1 (e : Evidence) :
    review check_00e1b4ab477f_1 e = .allSupported ↔ aligned check_00e1b4ab477f_1 e :=
  allSupported_iff check_00e1b4ab477f_1 e
example : tests check_00e1b4ab477f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第一条（节选）　为了规范地方立法活动，发挥立法的引领和推动作用，提高立法质量，维护法制统一，全面推进依法治市，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《贵州省地方立法条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_637dda4ef60e_1 : Rule :=
  ⟨"规范地方立法活动", "发挥立法的引领和推动作用", ["提高立法质量", "维护法制统一", "全面推进依法治市"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《贵州省地方立法条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_637dda4ef60e_1 (e : Evidence) :
    review check_637dda4ef60e_1 e = .allSupported ↔ aligned check_637dda4ef60e_1 e :=
  allSupported_iff check_637dda4ef60e_1 e
example : tests check_637dda4ef60e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第一条（节选）　为了加强城市公园和广场的建设与管理，改善生态环境和人居环境，提升人民群众生活品质，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_04dc8b47d38f_1 : Rule :=
  ⟨"加强城市公园和广场的建设与管理", "改善生态环境和人居环境", ["提升人民群众生活品质"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_04dc8b47d38f_1 (e : Evidence) :
    review check_04dc8b47d38f_1 e = .allSupported ↔ aligned check_04dc8b47d38f_1 e :=
  allSupported_iff check_04dc8b47d38f_1 e
example : tests check_04dc8b47d38f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第一条（节选）　为了加强城市园林绿化的建设和管理，保护和改善生态环境，建设宜居、宜游、宜业的山水园林城市，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ffff0f50957_1 : Rule :=
  ⟨"加强城市园林绿化的建设和管理", "保护和改善生态环境", ["建设宜居、宜游、宜业的山水园林城市"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_5ffff0f50957_1 (e : Evidence) :
    review check_5ffff0f50957_1 e = .allSupported ↔ aligned check_5ffff0f50957_1 e :=
  allSupported_iff check_5ffff0f50957_1 e
example : tests check_5ffff0f50957_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第一条（节选）　为了规范和促进多元化解纠纷工作，加强纠纷源头预防和及时化解，依法保障当事人合法权益，弘扬社会主义核心价值观，维护社会和谐稳定，推进社会治理体系和治理能力现代化，推动毕节贯彻新发展理念示范区建设，根据《贵州省矛盾纠纷多元化解条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8818c79ee13a_1 : Rule :=
  ⟨"规范和促进多元化解纠纷工作", "加强纠纷源头预防和及时化解", ["依法保障当事人合法权益", "弘扬社会主义核心价值观", "维护社会和谐稳定", "推进社会治理体系和治理能力现代化", "推动毕节贯彻新发展理念示范区建设"], (some "根据《贵州省矛盾纠纷多元化解条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8818c79ee13a_1 (e : Evidence) :
    review check_8818c79ee13a_1 e = .allSupported ↔ aligned check_8818c79ee13a_1 e :=
  allSupported_iff check_8818c79ee13a_1 e
example : tests check_8818c79ee13a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文节选
第一条（节选）　为了规范海绵城市建设管理工作，保护和改善城市生态环境，修复城市水生态、涵养水资源，增强城市防洪排涝能力，促进人与自然和谐发展，推动毕节贯彻新发展理念示范区建设，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa3347508eea_1 : Rule :=
  ⟨"规范海绵城市建设管理工作", "保护和改善城市生态环境", ["修复城市水生态、涵养水资源", "增强城市防洪排涝能力", "促进人与自然和谐发展", "推动毕节贯彻新发展理念示范区建设"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_fa3347508eea_1 (e : Evidence) :
    review check_fa3347508eea_1 e = .allSupported ↔ aligned check_fa3347508eea_1 e :=
  allSupported_iff check_fa3347508eea_1 e
example : tests check_fa3347508eea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务人和其他相关主体的合法权益，营造和谐有序的生活和工作环境，构建共建共治共享的基层社会治理体系，根据《中华人民共和国民法典》《物业管理条例》《贵州省物业管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b1a783e046e3_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业服务人和其他相关主体的合法权益", ["营造和谐有序的生活和工作环境", "构建共建共治共享的基层社会治理体系"], (some "根据《中华人民共和国民法典》《物业管理条例》《贵州省物业管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b1a783e046e3_1 (e : Evidence) :
    review check_b1a783e046e3_1 e = .allSupported ↔ aligned check_b1a783e046e3_1 e :=
  allSupported_iff check_b1a783e046e3_1 e
example : tests check_b1a783e046e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第一条（节选）　为了加强百里杜鹃风景名胜区保护和管理，合理利用风景名胜资源，促进人与自然和谐共生，推进生态文明建设，根据国务院《风景名胜区条例》、《贵州省风景名胜区条例》等法律、法规的规定，结合风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_8682d7e20e7c_1 : Rule :=
  ⟨"加强百里杜鹃风景名胜区保护和管理", "合理利用风景名胜资源", ["促进人与自然和谐共生", "推进生态文明建设"], (some "根据国务院《风景名胜区条例》、《贵州省风景名胜区条例》等法律、法规的规定"), (some "结合风景名胜区实际")⟩
theorem rule_8682d7e20e7c_1 (e : Evidence) :
    review check_8682d7e20e7c_1 e = .allSupported ↔ aligned check_8682d7e20e7c_1 e :=
  allSupported_iff check_8682d7e20e7c_1 e
example : tests check_8682d7e20e7c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第一条（节选）　为了加强织金古城的保护，传承优秀传统文化，根据《中华人民共和国文物保护法》等法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ce9f09745cc_1 : Rule :=
  ⟨"加强织金古城的保护", "传承优秀传统文化", [], (some "根据《中华人民共和国文物保护法》等法律、法规"), (some "结合实际")⟩
theorem rule_3ce9f09745cc_1 (e : Evidence) :
    review check_3ce9f09745cc_1 e = .allSupported ↔ aligned check_3ce9f09745cc_1 e :=
  allSupported_iff check_3ce9f09745cc_1 e
example : tests check_3ce9f09745cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文节选
第一条（节选）　为了加强城市餐厨垃圾管理，保障食品卫生安全和人民群众身体健康，改善人居环境，促进资源循环利用，根据《中华人民共和国生态环境法典》、《中华人民共和国食品安全法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b7b60aeb3e06_1 : Rule :=
  ⟨"加强城市餐厨垃圾管理", "保障食品卫生安全和人民群众身体健康", ["改善人居环境", "促进资源循环利用"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国食品安全法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b7b60aeb3e06_1 (e : Evidence) :
    review check_b7b60aeb3e06_1 e = .allSupported ↔ aligned check_b7b60aeb3e06_1 e :=
  allSupported_iff check_b7b60aeb3e06_1 e
example : tests check_b7b60aeb3e06_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第一条（节选）　为合理利用水资源，加强饮用水水源保护，保障饮用水安全，维护人民群众身体健康，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c65d18a93cf7_1 : Rule :=
  ⟨"合理利用水资源", "加强饮用水水源保护", ["保障饮用水安全", "维护人民群众身体健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_c65d18a93cf7_1 (e : Evidence) :
    review check_c65d18a93cf7_1 e = .allSupported ↔ aligned check_c65d18a93cf7_1 e :=
  allSupported_iff check_c65d18a93cf7_1 e
example : tests check_c65d18a93cf7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
