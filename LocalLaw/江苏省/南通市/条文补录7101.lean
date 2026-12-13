import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第一条（节选）　为了实施人才优先发展战略，激发人才创新创造创业活力，推动创新型城市建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dc288d5eb02b_1 : Rule :=
  ⟨"实施人才优先发展战略", "激发人才创新创造创业活力", ["推动创新型城市建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dc288d5eb02b_1 (e : Evidence) :
    review check_dc288d5eb02b_1 e = .allSupported ↔ aligned check_dc288d5eb02b_1 e :=
  allSupported_iff check_dc288d5eb02b_1 e
example : tests check_dc288d5eb02b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第一条（节选）　为了保障市人民代表大会代表（以下简称代表）依法行使提出议案的权利，提高代表议案工作质量，发挥代表作用，发展全过程人民民主，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_c2046ba81427_1 : Rule :=
  ⟨"保障市人民代表大会代表（以下简称代表）依法行使提出议案的权利", "提高代表议案工作质量", ["发挥代表作用", "发展全过程人民民主"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c2046ba81427_1 (e : Evidence) :
    review check_c2046ba81427_1 e = .allSupported ↔ aligned check_c2046ba81427_1 e :=
  allSupported_iff check_c2046ba81427_1 e
example : tests check_c2046ba81427_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场主体活力，推进治理体系和治理能力现代化，推动高质量发展，根据国务院《优化营商环境条例》《江苏省优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2def7840c361_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场主体活力", "推进治理体系和治理能力现代化", "推动高质量发展"], (some "根据国务院《优化营商环境条例》《江苏省优化营商环境条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2def7840c361_1 (e : Evidence) :
    review check_2def7840c361_1 e = .allSupported ↔ aligned check_2def7840c361_1 e :=
  allSupported_iff check_2def7840c361_1 e
example : tests check_2def7840c361_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护物业管理各方合法权益，营造良好居住环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和《江苏省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2af68e9d832a_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护物业管理各方合法权益", ["营造良好居住环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《江苏省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2af68e9d832a_1 (e : Evidence) :
    review check_2af68e9d832a_1 e = .allSupported ↔ aligned check_2af68e9d832a_1 e :=
  allSupported_iff check_2af68e9d832a_1 e
example : tests check_2af68e9d832a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第一条（节选）　为了规范制定地方性法规活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_87603b381bc0_1 : Rule :=
  ⟨"规范制定地方性法规活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《江苏省制定和批准地方性法规条例》"), (some "结合本市实际")⟩
theorem rule_87603b381bc0_1 (e : Evidence) :
    review check_87603b381bc0_1 e = .allSupported ↔ aligned check_87603b381bc0_1 e :=
  allSupported_iff check_87603b381bc0_1 e
example : tests check_87603b381bc0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第一条（节选）　为了加强建筑垃圾管理，促进源头减量、分类处理和资源化充分利用，保护和改善生态环境，根据《中华人民共和国生态环境法典》、《江苏省固体废物污染环境防治条例》、《江苏省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3024b1473153_1 : Rule :=
  ⟨"加强建筑垃圾管理", "促进源头减量、分类处理和资源化充分利用", ["保护和改善生态环境"], (some "根据《中华人民共和国生态环境法典》、《江苏省固体废物污染环境防治条例》、《江苏省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3024b1473153_1 (e : Evidence) :
    review check_3024b1473153_1 e = .allSupported ↔ aligned check_3024b1473153_1 e :=
  allSupported_iff check_3024b1473153_1 e
example : tests check_3024b1473153_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第一条（节选）　为了加强房屋安全管理，保障房屋使用安全，维护公共安全和公众利益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2a012d66b7d_1 : Rule :=
  ⟨"加强房屋安全管理", "保障房屋使用安全", ["维护公共安全和公众利益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e2a012d66b7d_1 (e : Evidence) :
    review check_e2a012d66b7d_1 e = .allSupported ↔ aligned check_e2a012d66b7d_1 e :=
  allSupported_iff check_e2a012d66b7d_1 e
example : tests check_e2a012d66b7d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，弘扬中华传统美德，提高公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1aff33edb91e_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "弘扬中华传统美德", ["提高公民文明素养和社会文明程度"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1aff33edb91e_1 (e : Evidence) :
    review check_1aff33edb91e_1 e = .allSupported ↔ aligned check_1aff33edb91e_1 e :=
  allSupported_iff check_1aff33edb91e_1 e
example : tests check_1aff33edb91e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第一条（节选）　为了加强水利工程管理，保障水利工程安全运行，充分发挥水利工程综合效益，根据《中华人民共和国水法》、《江苏省水利工程管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_39f3af7ad3ce_1 : Rule :=
  ⟨"加强水利工程管理", "保障水利工程安全运行", ["充分发挥水利工程综合效益"], (some "根据《中华人民共和国水法》、《江苏省水利工程管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_39f3af7ad3ce_1 (e : Evidence) :
    review check_39f3af7ad3ce_1 e = .allSupported ↔ aligned check_39f3af7ad3ce_1 e :=
  allSupported_iff check_39f3af7ad3ce_1 e
example : tests check_39f3af7ad3ce_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，提高防灾减灾救灾能力，保障人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_499aab650e6e_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["提高防灾减灾救灾能力", "保障人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《江苏省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_499aab650e6e_1 (e : Evidence) :
    review check_499aab650e6e_1 e = .allSupported ↔ aligned check_499aab650e6e_1 e :=
  allSupported_iff check_499aab650e6e_1 e
example : tests check_499aab650e6e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第一条（节选）　为了加强濠河风景名胜区的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》、《江苏省风景名胜区管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3db6795d574_1 : Rule :=
  ⟨"加强濠河风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》、《江苏省风景名胜区管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a3db6795d574_1 (e : Evidence) :
    review check_a3db6795d574_1 e = .allSupported ↔ aligned check_a3db6795d574_1 e :=
  allSupported_iff check_a3db6795d574_1 e
example : tests check_a3db6795d574_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文节选
第一条（节选）　为了规范生态环境损害赔偿案件办理程序，推进生态文明建设，根据《中华人民共和国民法典》、《中华人民共和国生态环境法典》、《江苏省生态环境保护条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_7e454b7ad512_1 : Rule :=
  ⟨"规范生态环境损害赔偿案件办理程序", "推进生态文明建设", [], (some "根据《中华人民共和国民法典》、《中华人民共和国生态环境法典》、《江苏省生态环境保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7e454b7ad512_1 (e : Evidence) :
    review check_7e454b7ad512_1 e = .allSupported ↔ aligned check_7e454b7ad512_1 e :=
  allSupported_iff check_7e454b7ad512_1 e
example : tests check_7e454b7ad512_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
原文节选
第一条（节选）　为了防治畜禽养殖污染，推进畜禽养殖废弃物的综合利用和无害化处理，保护生态环境，保障公众身体健康，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4888f7058ec_1 : Rule :=
  ⟨"防治畜禽养殖污染", "推进畜禽养殖废弃物的综合利用和无害化处理", ["保护生态环境", "保障公众身体健康"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e4888f7058ec_1 (e : Evidence) :
    review check_e4888f7058ec_1 e = .allSupported ↔ aligned check_e4888f7058ec_1 e :=
  allSupported_iff check_e4888f7058ec_1 e
example : tests check_e4888f7058ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第一条（节选）　为了全面加强知识产权保护，激发全社会创新活力，推动知识产权强市建设，促进新质生产力发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d630212b1b1_1 : Rule :=
  ⟨"全面加强知识产权保护", "激发全社会创新活力", ["推动知识产权强市建设", "促进新质生产力发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6d630212b1b1_1 (e : Evidence) :
    review check_6d630212b1b1_1 e = .allSupported ↔ aligned check_6d630212b1b1_1 e :=
  allSupported_iff check_6d630212b1b1_1 e
example : tests check_6d630212b1b1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第一条（节选）　为了全面促进科学技术进步，发挥科技第一生产力、人才第一资源、创新第一动力的作用，推动科技创新支撑和引领经济社会发展，加快建设更高水平国家创新型城市，根据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》《江苏省科学技术进步条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_84f95c50e780_1 : Rule :=
  ⟨"全面促进科学技术进步", "发挥科技第一生产力、人才第一资源、创新第一动力的作用", ["推动科技创新支撑和引领经济社会发展", "加快建设更高水平国家创新型城市"], (some "根据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》《江苏省科学技术进步条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_84f95c50e780_1 (e : Evidence) :
    review check_84f95c50e780_1 e = .allSupported ↔ aligned check_84f95c50e780_1 e :=
  allSupported_iff check_84f95c50e780_1 e
example : tests check_84f95c50e780_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第一条（节选）　为了提升全市质量总体水平，提高生活品质，建设质量强市，促进经济社会高质量发展，根据《中华人民共和国产品质量法》、国务院《建设工程质量管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e331550be6ae_1 : Rule :=
  ⟨"提升全市质量总体水平", "提高生活品质", ["建设质量强市", "促进经济社会高质量发展"], (some "根据《中华人民共和国产品质量法》、国务院《建设工程质量管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e331550be6ae_1 (e : Evidence) :
    review check_e331550be6ae_1 e = .allSupported ↔ aligned check_e331550be6ae_1 e :=
  allSupported_iff check_e331550be6ae_1 e
example : tests check_e331550be6ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第一条（节选）　为了规范轨道交通管理，保障轨道交通安全，维护轨道交通相关主体的合法权益，促进轨道交通健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_512384e65fdf_1 : Rule :=
  ⟨"规范轨道交通管理", "保障轨道交通安全", ["维护轨道交通相关主体的合法权益", "促进轨道交通健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_512384e65fdf_1 (e : Evidence) :
    review check_512384e65fdf_1 e = .allSupported ↔ aligned check_512384e65fdf_1 e :=
  allSupported_iff check_512384e65fdf_1 e
example : tests check_512384e65fdf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
原文节选
第一条（节选）　为了加强江苏南通狼山国家森林公园的管理，保护和合理利用森林资源，促进生态文明建设，根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8ff9306daebf_1 : Rule :=
  ⟨"加强江苏南通狼山国家森林公园的管理", "保护和合理利用森林资源", ["促进生态文明建设"], (some "根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8ff9306daebf_1 (e : Evidence) :
    review check_8ff9306daebf_1 e = .allSupported ↔ aligned check_8ff9306daebf_1 e :=
  allSupported_iff check_8ff9306daebf_1 e
example : tests check_8ff9306daebf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
