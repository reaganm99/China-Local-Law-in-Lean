import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，提高地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f406f8e72cc4_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["提高地方立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_f406f8e72cc4_1 (e : Evidence) :
    review check_f406f8e72cc4_1 e = .allSupported ↔ aligned check_f406f8e72cc4_1 e :=
  allSupported_iff check_f406f8e72cc4_1 e
example : tests check_f406f8e72cc4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第一条（节选）　为了促进城市绿化事业发展，改善城市生态环境，提升城市生活品质，推进海上花园城市建设，根据《城市绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4dc3e24eb88_1 : Rule :=
  ⟨"促进城市绿化事业发展", "改善城市生态环境", ["提升城市生活品质", "推进海上花园城市建设"], (some "根据《城市绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c4dc3e24eb88_1 (e : Evidence) :
    review check_c4dc3e24eb88_1 e = .allSupported ↔ aligned check_c4dc3e24eb88_1 e :=
  allSupported_iff check_c4dc3e24eb88_1 e
example : tests check_c4dc3e24eb88_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第一条（节选）　为了规范户外广告和招牌的设置，提升城市品质，根据《中华人民共和国城乡规划法》《中华人民共和国广告法》、国务院《城市市容和环境卫生管理条例》和《浙江省城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac2e5769b9c7_1 : Rule :=
  ⟨"规范户外广告和招牌的设置", "提升城市品质", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国广告法》、国务院《城市市容和环境卫生管理条例》和《浙江省城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ac2e5769b9c7_1 (e : Evidence) :
    review check_ac2e5769b9c7_1 e = .allSupported ↔ aligned check_ac2e5769b9c7_1 e :=
  allSupported_iff check_ac2e5769b9c7_1 e
example : tests check_ac2e5769b9c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《舟山市海岛民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
原文节选
第一条（节选）　为了促进海岛民宿业高质量发展，改善海岛旅游环境，推进海岛共同富裕，根据《中华人民共和国乡村振兴促进法》、《浙江省旅游条例》等相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c5f88ec1d8a_1 : Rule :=
  ⟨"促进海岛民宿业高质量发展", "改善海岛旅游环境", ["推进海岛共同富裕"], (some "根据《中华人民共和国乡村振兴促进法》、《浙江省旅游条例》等相关法律法规"), (some "结合本市实际")⟩
theorem rule_2c5f88ec1d8a_1 (e : Evidence) :
    review check_2c5f88ec1d8a_1 e = .allSupported ↔ aligned check_2c5f88ec1d8a_1 e :=
  allSupported_iff check_2c5f88ec1d8a_1 e
example : tests check_2c5f88ec1d8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第一条（节选）　为了加强港口船舶污染物管理，保护和改善生态环境，维护生态安全，保障公众健康，根据《中华人民共和国生态环境法典》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_490b523c692c_1 : Rule :=
  ⟨"加强港口船舶污染物管理", "保护和改善生态环境", ["维护生态安全", "保障公众健康"], (some "根据《中华人民共和国生态环境法典》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_490b523c692c_1 (e : Evidence) :
    review check_490b523c692c_1 e = .allSupported ↔ aligned check_490b523c692c_1 e :=
  allSupported_iff check_490b523c692c_1 e
example : tests check_490b523c692c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造良好的人居环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和《浙江省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_74c4a0b62f43_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造良好的人居环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《浙江省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_74c4a0b62f43_1 (e : Evidence) :
    review check_74c4a0b62f43_1 e = .allSupported ↔ aligned check_74c4a0b62f43_1 e :=
  allSupported_iff check_74c4a0b62f43_1 e
example : tests check_74c4a0b62f43_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第一条（节选）　为了加强瓶装燃气运输与配送管理，预防瓶装燃气安全事故，推进城乡公共服务一体化，促进共同富裕，根据《城镇燃气管理条例》《浙江省燃气管理条例》和其他法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d280b65c46e7_1 : Rule :=
  ⟨"加强瓶装燃气运输与配送管理", "预防瓶装燃气安全事故", ["推进城乡公共服务一体化", "促进共同富裕"], (some "根据《城镇燃气管理条例》《浙江省燃气管理条例》和其他法律、法规"), (some "结合本市实际")⟩
theorem rule_d280b65c46e7_1 (e : Evidence) :
    review check_d280b65c46e7_1 e = .allSupported ↔ aligned check_d280b65c46e7_1 e :=
  allSupported_iff check_d280b65c46e7_1 e
example : tests check_d280b65c46e7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第一条（节选）　为了加强电梯安全管理，预防和处置电梯安全事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》《浙江省特种设备安全管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c08b5b96b71b_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和处置电梯安全事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》《浙江省特种设备安全管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c08b5b96b71b_1 (e : Evidence) :
    review check_c08b5b96b71b_1 e = .allSupported ↔ aligned check_c08b5b96b71b_1 e :=
  allSupported_iff check_c08b5b96b71b_1 e
example : tests check_c08b5b96b71b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第一条（节选）　为了促进科技创新，推进科技成果转化，推动经济和社会发展，根据《中华人民共和国科学技术进步法》《浙江省科学技术进步条例》《浙江省促进科技成果转化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f721f1f9ba54_1 : Rule :=
  ⟨"促进科技创新", "推进科技成果转化", ["推动经济和社会发展"], (some "根据《中华人民共和国科学技术进步法》《浙江省科学技术进步条例》《浙江省促进科技成果转化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f721f1f9ba54_1 (e : Evidence) :
    review check_f721f1f9ba54_1 e = .allSupported ↔ aligned check_f721f1f9ba54_1 e :=
  allSupported_iff check_f721f1f9ba54_1 e
example : tests check_f721f1f9ba54_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《舟山市陆源污水间接排放海洋管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7dd9271340
原文节选
第一条（节选）　为了加强对陆源污水间接排放海洋的监督管理，防治陆源污水污染海洋环境，保障生态安全和公众健康，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_46095584ded9_1 : Rule :=
  ⟨"加强对陆源污水间接排放海洋的监督管理", "防治陆源污水污染海洋环境", ["保障生态安全和公众健康"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_46095584ded9_1 (e : Evidence) :
    review check_46095584ded9_1 e = .allSupported ↔ aligned check_46095584ded9_1 e :=
  allSupported_iff check_46095584ded9_1 e
example : tests check_46095584ded9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
