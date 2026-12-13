import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第一条（节选）　为鼓励发明创造，促进专利运用，加强专利保护和管理，提高创新能力，加快实施创新驱动发展战略，推动经济发展方式转变，促进科学技术进步和经济社会发展，根据《中华人民共和国专利法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_51601a62dbff_1 : Rule :=
  ⟨"鼓励发明创造", "促进专利运用", ["加强专利保护和管理", "提高创新能力", "加快实施创新驱动发展战略", "推动经济发展方式转变", "促进科学技术进步和经济社会发展"], (some "根据《中华人民共和国专利法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_51601a62dbff_1 (e : Evidence) :
    review check_51601a62dbff_1 e = .allSupported ↔ aligned check_51601a62dbff_1 e :=
  allSupported_iff check_51601a62dbff_1 e
example : tests check_51601a62dbff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第一条（节选）　为了保障适龄儿童、少年平等接受义务教育的权利，巩固提高义务教育质量，根据《中华人民共和国义务教育法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3325c4dc336_1 : Rule :=
  ⟨"保障适龄儿童、少年平等接受义务教育的权利", "巩固提高义务教育质量", [], (some "根据《中华人民共和国义务教育法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_a3325c4dc336_1 (e : Evidence) :
    review check_a3325c4dc336_1 e = .allSupported ↔ aligned check_a3325c4dc336_1 e :=
  allSupported_iff check_a3325c4dc336_1 e
example : tests check_a3325c4dc336_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第一条（节选）　为增强公民绿化意识，推动义务植树活动，保护和改善生态环境，根据《中华人民共和国森林法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2893ef6bba5b_1 : Rule :=
  ⟨"增强公民绿化意识", "推动义务植树活动", ["保护和改善生态环境"], (some "根据《中华人民共和国森林法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_2893ef6bba5b_1 (e : Evidence) :
    review check_2893ef6bba5b_1 e = .allSupported ↔ aligned check_2893ef6bba5b_1 e :=
  allSupported_iff check_2893ef6bba5b_1 e
example : tests check_2893ef6bba5b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第一条（节选）　为了加强在本省境内的乌江流域生态环境保护和修复，促进资源合理高效利用，保障生态安全，实现人与自然和谐共生，根据《中华人民共和国长江保护法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_560d0390d2af_1 : Rule :=
  ⟨"加强在本省境内的乌江流域生态环境保护和修复", "促进资源合理高效利用", ["保障生态安全", "实现人与自然和谐共生"], (some "根据《中华人民共和国长江保护法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_560d0390d2af_1 (e : Evidence) :
    review check_560d0390d2af_1 e = .allSupported ↔ aligned check_560d0390d2af_1 e :=
  allSupported_iff check_560d0390d2af_1 e
example : tests check_560d0390d2af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第一条（节选）　为加强产品质量监督管理，提高我省产品质量，保护用户、消费者的合法权益，维护社会经济秩序，促进社会主义市场经济发展，根据《中华人民共和国产品质量法》（以下简称《产品质量法》）和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa7ebbb6ff91_1 : Rule :=
  ⟨"加强产品质量监督管理", "提高我省产品质量", ["保护用户、消费者的合法权益", "维护社会经济秩序", "促进社会主义市场经济发展"], (some "根据《中华人民共和国产品质量法》（以下简称《产品质量法》）和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_aa7ebbb6ff91_1 (e : Evidence) :
    review check_aa7ebbb6ff91_1 e = .allSupported ↔ aligned check_aa7ebbb6ff91_1 e :=
  allSupported_iff check_aa7ebbb6ff91_1 e
example : tests check_aa7ebbb6ff91_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第一条（节选）　为促进人力资源的合理配置，规范人力资源市场活动，维护劳动者、用人单位和人力资源服务机构的合法权益，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b19ec6605ac_1 : Rule :=
  ⟨"促进人力资源的合理配置", "规范人力资源市场活动", ["维护劳动者、用人单位和人力资源服务机构的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_2b19ec6605ac_1 (e : Evidence) :
    review check_2b19ec6605ac_1 e = .allSupported ↔ aligned check_2b19ec6605ac_1 e :=
  allSupported_iff check_2b19ec6605ac_1 e
example : tests check_2b19ec6605ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第一条（节选）　为了规范和加强人民调解工作，有效预防、及时化解民间纠纷，维护社会和谐稳定，根据《中华人民共和国人民调解法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b073536c1d8f_1 : Rule :=
  ⟨"规范和加强人民调解工作", "有效预防、及时化解民间纠纷", ["维护社会和谐稳定"], (some "根据《中华人民共和国人民调解法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_b073536c1d8f_1 (e : Evidence) :
    review check_b073536c1d8f_1 e = .allSupported ↔ aligned check_b073536c1d8f_1 e :=
  allSupported_iff check_b073536c1d8f_1 e
example : tests check_b073536c1d8f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第一条（节选）　为规范企业工资集体协商，维护劳动关系双方的合法权益，促进劳动关系和谐稳定，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》等法律、法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b1ba96c0783_1 : Rule :=
  ⟨"规范企业工资集体协商", "维护劳动关系双方的合法权益", ["促进劳动关系和谐稳定"], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》等法律、法规规定"), (some "结合本省实际")⟩
theorem rule_4b1ba96c0783_1 (e : Evidence) :
    review check_4b1ba96c0783_1 e = .allSupported ↔ aligned check_4b1ba96c0783_1 e :=
  allSupported_iff check_4b1ba96c0783_1 e
example : tests check_4b1ba96c0783_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第一条（节选）　为了保障企业职工依法行使民主管理权利，推进企业民主管理，维护职工合法权益，构建和谐劳动关系，促进企业健康发展，根据宪法和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4217b32fbe9f_1 : Rule :=
  ⟨"保障企业职工依法行使民主管理权利", "推进企业民主管理", ["维护职工合法权益", "构建和谐劳动关系", "促进企业健康发展"], (some "根据宪法和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_4217b32fbe9f_1 (e : Evidence) :
    review check_4217b32fbe9f_1 e = .allSupported ↔ aligned check_4217b32fbe9f_1 e :=
  allSupported_iff check_4217b32fbe9f_1 e
example : tests check_4217b32fbe9f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第一条（节选）　为了维护职工和企业的合法权益，建立稳定和谐的劳动关系，促进企业发展，根据《中华人民共和国劳动法》、《中华人民共和国工会法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b718a41a3f5_1 : Rule :=
  ⟨"维护职工和企业的合法权益", "建立稳定和谐的劳动关系", ["促进企业发展"], (some "根据《中华人民共和国劳动法》、《中华人民共和国工会法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_6b718a41a3f5_1 (e : Evidence) :
    review check_6b718a41a3f5_1 e = .allSupported ↔ aligned check_6b718a41a3f5_1 e :=
  allSupported_iff check_6b718a41a3f5_1 e
example : tests check_6b718a41a3f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第一条（节选）　为持续优化营商环境，维护市场主体合法权益，激发市场活力和社会创造力，推动经济高质量发展，根据《优化营商环境条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_dfdc5c01499e_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场活力和社会创造力", "推动经济高质量发展"], (some "根据《优化营商环境条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_dfdc5c01499e_1 (e : Evidence) :
    review check_dfdc5c01499e_1 e = .allSupported ↔ aligned check_dfdc5c01499e_1 e :=
  allSupported_iff check_dfdc5c01499e_1 e
example : tests check_dfdc5c01499e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第一条（节选）　为了促进体育事业，发展体育运动，增强人民体质，根据《中华人民共和国体育法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c455b91e5b79_1 : Rule :=
  ⟨"促进体育事业", "发展体育运动", ["增强人民体质"], (some "根据《中华人民共和国体育法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_c455b91e5b79_1 (e : Evidence) :
    review check_c455b91e5b79_1 e = .allSupported ↔ aligned check_c455b91e5b79_1 e :=
  allSupported_iff check_c455b91e5b79_1 e
example : tests check_c455b91e5b79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第一条（节选）　为规范科技成果转化活动，维护科技成果转化各方合法权益，促进科技成果转化为现实生产力，推动经济社会发展，根据《中华人民共和国促进科技成果转化法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cbe903034ad2_1 : Rule :=
  ⟨"规范科技成果转化活动", "维护科技成果转化各方合法权益", ["促进科技成果转化为现实生产力", "推动经济社会发展"], (some "根据《中华人民共和国促进科技成果转化法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_cbe903034ad2_1 (e : Evidence) :
    review check_cbe903034ad2_1 e = .allSupported ↔ aligned check_cbe903034ad2_1 e :=
  allSupported_iff check_cbe903034ad2_1 e
example : tests check_cbe903034ad2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第一条（节选）　为加强保健用品的监督管理，规范和促进保健用品行业发展，维护消费者合法权益，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a61d605622df_1 : Rule :=
  ⟨"加强保健用品的监督管理", "规范和促进保健用品行业发展", ["维护消费者合法权益"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_a61d605622df_1 (e : Evidence) :
    review check_a61d605622df_1 e = .allSupported ↔ aligned check_a61d605622df_1 e :=
  allSupported_iff check_a61d605622df_1 e
example : tests check_a61d605622df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第一条（节选）　为了规范信息化管理，加快信息化建设，促进经济发展和社会进步，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad01ba2e01b0_1 : Rule :=
  ⟨"规范信息化管理", "加快信息化建设", ["促进经济发展和社会进步"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_ad01ba2e01b0_1 (e : Evidence) :
    review check_ad01ba2e01b0_1 e = .allSupported ↔ aligned check_ad01ba2e01b0_1 e :=
  allSupported_iff check_ad01ba2e01b0_1 e
example : tests check_ad01ba2e01b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第一条（节选）　为了加强信息基础设施建设，保障信息基础设施安全，加快新一代信息技术与实体经济融合，推进数字经济发展创新区建设，促进经济社会高质量发展，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ab2b47c563df_1 : Rule :=
  ⟨"加强信息基础设施建设", "保障信息基础设施安全", ["加快新一代信息技术与实体经济融合", "推进数字经济发展创新区建设", "促进经济社会高质量发展"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_ab2b47c563df_1 (e : Evidence) :
    review check_ab2b47c563df_1 e = .allSupported ↔ aligned check_ab2b47c563df_1 e :=
  allSupported_iff check_ab2b47c563df_1 e
example : tests check_ab2b47c563df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第一条（节选）　为了促进全民阅读，保障公民阅读权益，培育和践行社会主义核心价值观，提高社会文明程度，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7fc973665ef2_1 : Rule :=
  ⟨"促进全民阅读", "保障公民阅读权益", ["培育和践行社会主义核心价值观", "提高社会文明程度"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_7fc973665ef2_1 (e : Evidence) :
    review check_7fc973665ef2_1 e = .allSupported ↔ aligned check_7fc973665ef2_1 e :=
  allSupported_iff check_7fc973665ef2_1 e
example : tests check_7fc973665ef2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第一条（节选）　为了促进公共图书馆事业发展，发挥公共图书馆功能，保障公民基本文化权益，传承人类文明和多彩贵州文化，坚定文化自信，根据《中华人民共和国公共文化服务保障法》《中华人民共和国公共图书馆法》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b1abaed1961_1 : Rule :=
  ⟨"促进公共图书馆事业发展", "发挥公共图书馆功能", ["保障公民基本文化权益", "传承人类文明和多彩贵州文化", "坚定文化自信"], (some "根据《中华人民共和国公共文化服务保障法》《中华人民共和国公共图书馆法》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_3b1abaed1961_1 (e : Evidence) :
    review check_3b1abaed1961_1 e = .allSupported ↔ aligned check_3b1abaed1961_1 e :=
  allSupported_iff check_3b1abaed1961_1 e
example : tests check_3b1abaed1961_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第一条（节选）　为了加强现代公共文化服务体系建设，保障人民群众基本文化权益，传承优秀传统文化，弘扬社会主义核心价值观，增强文化自信，促进文化繁荣，根据《中华人民共和国公共文化服务保障法》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e8339ab0789_1 : Rule :=
  ⟨"加强现代公共文化服务体系建设", "保障人民群众基本文化权益", ["传承优秀传统文化", "弘扬社会主义核心价值观", "增强文化自信", "促进文化繁荣"], (some "根据《中华人民共和国公共文化服务保障法》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_9e8339ab0789_1 (e : Evidence) :
    review check_9e8339ab0789_1 e = .allSupported ↔ aligned check_9e8339ab0789_1 e :=
  allSupported_iff check_9e8339ab0789_1 e
example : tests check_9e8339ab0789_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第一条（节选）　为了适应社会经济发展的需要，发挥公证服务、沟通、证明、监督作用，保护国家利益和公民、法人及其他组织的合法权益，预防纠纷，减少诉讼，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a9b8c7ab3dbf_1 : Rule :=
  ⟨"适应社会经济发展的需要", "发挥公证服务、沟通、证明、监督作用", ["保护国家利益和公民、法人及其他组织的合法权益", "预防纠纷", "减少诉讼"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_a9b8c7ab3dbf_1 (e : Evidence) :
    review check_a9b8c7ab3dbf_1 e = .allSupported ↔ aligned check_a9b8c7ab3dbf_1 e :=
  allSupported_iff check_a9b8c7ab3dbf_1 e
example : tests check_a9b8c7ab3dbf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第一条（节选）　为加强公路建设、养护和管理，促进公路事业发展，适应经济社会发展和人民生活需要，根据《中华人民共和国公路法》、《公路安全保护条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe13ece2359a_1 : Rule :=
  ⟨"加强公路建设、养护和管理", "促进公路事业发展", ["适应经济社会发展和人民生活需要"], (some "根据《中华人民共和国公路法》、《公路安全保护条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_fe13ece2359a_1 (e : Evidence) :
    review check_fe13ece2359a_1 e = .allSupported ↔ aligned check_fe13ece2359a_1 e :=
  allSupported_iff check_fe13ece2359a_1 e
example : tests check_fe13ece2359a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第一条（节选）　为了实施积极应对人口老龄化国家战略，推动养老事业和养老产业协同发展，完善养老服务体系，根据《中华人民共和国老年人权益保障法》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_452161a4cf5b_1 : Rule :=
  ⟨"实施积极应对人口老龄化国家战略", "推动养老事业和养老产业协同发展", ["完善养老服务体系"], (some "根据《中华人民共和国老年人权益保障法》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_452161a4cf5b_1 (e : Evidence) :
    review check_452161a4cf5b_1 e = .allSupported ↔ aligned check_452161a4cf5b_1 e :=
  allSupported_iff check_452161a4cf5b_1 e
example : tests check_452161a4cf5b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第一条（节选）　为了加强农业技术推广工作，促进科研成果和实用技术应用于农业生产，实现农业现代化，根据《中华人民共和国农业技术推广法》和有关法律、法规的规定，结合我省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_84fb2e1917f4_1 : Rule :=
  ⟨"加强农业技术推广工作", "促进科研成果和实用技术应用于农业生产", ["实现农业现代化"], (some "根据《中华人民共和国农业技术推广法》和有关法律、法规的规定"), (some "结合我省实际情况")⟩
theorem rule_84fb2e1917f4_1 (e : Evidence) :
    review check_84fb2e1917f4_1 e = .allSupported ↔ aligned check_84fb2e1917f4_1 e :=
  allSupported_iff check_84fb2e1917f4_1 e
example : tests check_84fb2e1917f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第一条（节选）　为保障农产品质量安全，维护公众身体健康和生命安全，促进农业和农村经济发展，根据《中华人民共和国农业法》《中华人民共和国农产品质量安全法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3e277fbdb6ae_1 : Rule :=
  ⟨"保障农产品质量安全", "维护公众身体健康和生命安全", ["促进农业和农村经济发展"], (some "根据《中华人民共和国农业法》《中华人民共和国农产品质量安全法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_3e277fbdb6ae_1 (e : Evidence) :
    review check_3e277fbdb6ae_1 e = .allSupported ↔ aligned check_3e277fbdb6ae_1 e :=
  allSupported_iff check_3e277fbdb6ae_1 e
example : tests check_3e277fbdb6ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第一条（节选）　为了加强农村供水管理，规范农村供水活动，保障农村供水安全，维护供水单位和用水户的合法权益，根据《中华人民共和国水法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d1bfafba0a0_1 : Rule :=
  ⟨"加强农村供水管理", "规范农村供水活动", ["保障农村供水安全", "维护供水单位和用水户的合法权益"], (some "根据《中华人民共和国水法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_3d1bfafba0a0_1 (e : Evidence) :
    review check_3d1bfafba0a0_1 e = .allSupported ↔ aligned check_3d1bfafba0a0_1 e :=
  allSupported_iff check_3d1bfafba0a0_1 e
example : tests check_3d1bfafba0a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第一条（节选）　为了加强农村集体资产管理，保护集体资产所有者、经营者的合法权益，巩固和发展农村集体经济，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_32375b969118_1 : Rule :=
  ⟨"加强农村集体资产管理", "保护集体资产所有者、经营者的合法权益", ["巩固和发展农村集体经济"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_32375b969118_1 (e : Evidence) :
    review check_32375b969118_1 e = .allSupported ↔ aligned check_32375b969118_1 e :=
  allSupported_iff check_32375b969118_1 e
example : tests check_32375b969118_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第一条（节选）　为了保护华侨的合法权益，发挥华侨在本省经济社会发展中的作用，根据宪法和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e438a91b81e_1 : Rule :=
  ⟨"保护华侨的合法权益", "发挥华侨在本省经济社会发展中的作用", [], (some "根据宪法和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_4e438a91b81e_1 (e : Evidence) :
    review check_4e438a91b81e_1 e = .allSupported ↔ aligned check_4e438a91b81e_1 e :=
  allSupported_iff check_4e438a91b81e_1 e
example : tests check_4e438a91b81e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第一条（节选）　为加强古树名木大树保护，促进生态文明建设，根据《中华人民共和国森林法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e79eae5b1b8a_1 : Rule :=
  ⟨"加强古树名木大树保护", "促进生态文明建设", [], (some "根据《中华人民共和国森林法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_e79eae5b1b8a_1 (e : Evidence) :
    review check_e79eae5b1b8a_1 e = .allSupported ↔ aligned check_e79eae5b1b8a_1 e :=
  allSupported_iff check_e79eae5b1b8a_1 e
example : tests check_e79eae5b1b8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第一条（节选）　为了加强古茶树保护管理，促进古茶树资源合理开发利用，根据《中华人民共和国森林法》《古树名木保护条例》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ef9cc845d8f_1 : Rule :=
  ⟨"加强古茶树保护管理", "促进古茶树资源合理开发利用", [], (some "根据《中华人民共和国森林法》《古树名木保护条例》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_6ef9cc845d8f_1 (e : Evidence) :
    review check_6ef9cc845d8f_1 e = .allSupported ↔ aligned check_6ef9cc845d8f_1 e :=
  allSupported_iff check_6ef9cc845d8f_1 e
example : tests check_6ef9cc845d8f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第一条（节选）　为了规范司法鉴定活动，维护当事人的合法权益，保障诉讼活动的顺利进行，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c4598d5db53_1 : Rule :=
  ⟨"规范司法鉴定活动", "维护当事人的合法权益", ["保障诉讼活动的顺利进行"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_7c4598d5db53_1 (e : Evidence) :
    review check_7c4598d5db53_1 e = .allSupported ↔ aligned check_7c4598d5db53_1 e :=
  allSupported_iff check_7c4598d5db53_1 e
example : tests check_7c4598d5db53_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第一条（节选）　为了保障本省各级人民代表大会常务委员会依法行使监督职权，坚持好、完善好、运行好人民代表大会制度，发展社会主义民主政治，根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_dd21c7ed0347_1 : Rule :=
  ⟨"保障本省各级人民代表大会常务委员会依法行使监督职权", "坚持好、完善好、运行好人民代表大会制度", ["发展社会主义民主政治"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律的规定"), (some "结合本省实际")⟩
theorem rule_dd21c7ed0347_1 (e : Evidence) :
    review check_dd21c7ed0347_1 e = .allSupported ↔ aligned check_dd21c7ed0347_1 e :=
  allSupported_iff check_dd21c7ed0347_1 e
example : tests check_dd21c7ed0347_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第一条（节选）　为了规范本省县级以上人民代表大会常务委员会规范性文件备案审查工作，加强对规范性文件的监督，提高规范性文件质量，维护宪法、法律权威，根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_934a29169caa_1 : Rule :=
  ⟨"规范本省县级以上人民代表大会常务委员会规范性文件备案审查工作", "加强对规范性文件的监督", ["提高规范性文件质量", "维护宪法、法律权威"], (some "根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》的规定"), (some "结合本省实际")⟩
theorem rule_934a29169caa_1 (e : Evidence) :
    review check_934a29169caa_1 e = .allSupported ↔ aligned check_934a29169caa_1 e :=
  allSupported_iff check_934a29169caa_1 e
example : tests check_934a29169caa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第一条（节选）　为了防治噪声污染，保障公众健康，保护和改善生活环境，维护社会和谐，促进经济社会可持续发展，推进生态文明建设，根据《中华人民共和国生态环境法典》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b581e6e7ef0b_1 : Rule :=
  ⟨"防治噪声污染", "保障公众健康", ["保护和改善生活环境", "维护社会和谐", "促进经济社会可持续发展", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_b581e6e7ef0b_1 (e : Evidence) :
    review check_b581e6e7ef0b_1 e = .allSupported ↔ aligned check_b581e6e7ef0b_1 e :=
  allSupported_iff check_b581e6e7ef0b_1 e
example : tests check_b581e6e7ef0b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第一条（节选）　为了防治固体废物污染环境，保障公众健康，维护生态环境安全，合理利用资源，推进生态文明建设，根据《中华人民共和国生态环境法典》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8be41f09ca4b_1 : Rule :=
  ⟨"防治固体废物污染环境", "保障公众健康", ["维护生态环境安全", "合理利用资源", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_8be41f09ca4b_1 (e : Evidence) :
    review check_8be41f09ca4b_1 e = .allSupported ↔ aligned check_8be41f09ca4b_1 e :=
  allSupported_iff check_8be41f09ca4b_1 e
example : tests check_8be41f09ca4b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第一条（节选）　为推动国家通用语言文字的规范化、标准化，发挥其在经济社会交流中的作用，根据《中华人民共和国国家通用语言文字法》等有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_16e2b46b2076_1 : Rule :=
  ⟨"推动国家通用语言文字的规范化、标准化", "发挥其在经济社会交流中的作用", [], (some "根据《中华人民共和国国家通用语言文字法》等有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_16e2b46b2076_1 (e : Evidence) :
    review check_16e2b46b2076_1 e = .allSupported ↔ aligned check_16e2b46b2076_1 e :=
  allSupported_iff check_16e2b46b2076_1 e
example : tests check_16e2b46b2076_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第一条（节选）　为了促进和规范土地整治工作，实现耕地占补平衡，提高耕地质量，保障土地资源的可持续利用，根据《中华人民共和国土地管理法》及相关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_02ae5f3ccc9d_1 : Rule :=
  ⟨"促进和规范土地整治工作", "实现耕地占补平衡", ["提高耕地质量", "保障土地资源的可持续利用"], (some "根据《中华人民共和国土地管理法》及相关法律、法规"), (some "结合本省实际")⟩
theorem rule_02ae5f3ccc9d_1 (e : Evidence) :
    review check_02ae5f3ccc9d_1 e = .allSupported ↔ aligned check_02ae5f3ccc9d_1 e :=
  allSupported_iff check_02ae5f3ccc9d_1 e
example : tests check_02ae5f3ccc9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第一条（节选）　为了加强土地管理，保护、开发土地资源，合理利用土地，切实保护耕地，促进经济社会高质量发展、可持续发展，根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8fb18be3bb51_1 : Rule :=
  ⟨"加强土地管理", "保护、开发土地资源", ["合理利用土地", "切实保护耕地", "促进经济社会高质量发展、可持续发展"], (some "根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_8fb18be3bb51_1 (e : Evidence) :
    review check_8fb18be3bb51_1 e = .allSupported ↔ aligned check_8fb18be3bb51_1 e :=
  allSupported_iff check_8fb18be3bb51_1 e
example : tests check_8fb18be3bb51_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第一条（节选）　为了规范地方立法活动，适应经济社会发展和全面深化改革的要求，发挥立法的引领和推动作用，全面推进依法治省，维护法制统一，提高立法质量，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f94a88eb82f_1 : Rule :=
  ⟨"规范地方立法活动", "适应经济社会发展和全面深化改革的要求", ["发挥立法的引领和推动作用", "全面推进依法治省", "维护法制统一", "提高立法质量"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》"), (some "结合本省实际")⟩
theorem rule_3f94a88eb82f_1 (e : Evidence) :
    review check_3f94a88eb82f_1 e = .allSupported ↔ aligned check_3f94a88eb82f_1 e :=
  allSupported_iff check_3f94a88eb82f_1 e
example : tests check_3f94a88eb82f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第一条（节选）　为了保护和合理利用地质环境，防治地质灾害，保护公共财产和公民生命财产安全，促进经济和社会的可持续发展，根据《中华人民共和国矿产资源法》、《地质灾害防治条例》等有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fcf593e694bf_1 : Rule :=
  ⟨"保护和合理利用地质环境", "防治地质灾害", ["保护公共财产和公民生命财产安全", "促进经济和社会的可持续发展"], (some "根据《中华人民共和国矿产资源法》、《地质灾害防治条例》等有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_fcf593e694bf_1 (e : Evidence) :
    review check_fcf593e694bf_1 e = .allSupported ↔ aligned check_fcf593e694bf_1 e :=
  allSupported_iff check_fcf593e694bf_1 e
example : tests check_fcf593e694bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第一条（节选）　为加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_92bb440979f4_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_92bb440979f4_1 (e : Evidence) :
    review check_92bb440979f4_1 e = .allSupported ↔ aligned check_92bb440979f4_1 e :=
  allSupported_iff check_92bb440979f4_1 e
example : tests check_92bb440979f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第一条（节选）　为了规范城市公共交通秩序，保障公众出行需要，维护乘客、经营者和从业人员的合法权益，发挥城市公共交通对经济社会协调和可持续发展的促进作用，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_92abd2f60118_1 : Rule :=
  ⟨"规范城市公共交通秩序", "保障公众出行需要", ["维护乘客、经营者和从业人员的合法权益", "发挥城市公共交通对经济社会协调和可持续发展的促进作用"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_92abd2f60118_1 (e : Evidence) :
    review check_92abd2f60118_1 e = .allSupported ↔ aligned check_92abd2f60118_1 e :=
  allSupported_iff check_92abd2f60118_1 e
example : tests check_92abd2f60118_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第一条（节选）　为了保障居民依法行使民主权利，规范居民委员会的选举工作，根据《中华人民共和国城市居民委员会组织法》和有关法律、法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_4b702b7d787b_1 : Rule :=
  ⟨"保障居民依法行使民主权利", "规范居民委员会的选举工作", [], (some "根据《中华人民共和国城市居民委员会组织法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_4b702b7d787b_1 (e : Evidence) :
    review check_4b702b7d787b_1 e = .allSupported ↔ aligned check_4b702b7d787b_1 e :=
  allSupported_iff check_4b702b7d787b_1 e
example : tests check_4b702b7d787b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第一条（节选）　为了加强城镇燃气管理，保障燃气供应，防止和减少燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气用户和燃气经营者的合法权益，促进燃气事业健康发展，根据《城镇燃气管理条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd9490a6d090_1 : Rule :=
  ⟨"加强城镇燃气管理", "保障燃气供应", ["防止和减少燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气用户和燃气经营者的合法权益", "促进燃气事业健康发展"], (some "根据《城镇燃气管理条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_fd9490a6d090_1 (e : Evidence) :
    review check_fd9490a6d090_1 e = .allSupported ↔ aligned check_fd9490a6d090_1 e :=
  allSupported_iff check_fd9490a6d090_1 e
example : tests check_fd9490a6d090_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第一条（节选）　为了加强对基本农田的特殊保护，促进农业生产和国民经济稳定发展，根据《中华人民共和国农业法》、《中华人民共和国土地管理法》和国务院《基本农田保护条例》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a5f4787c5811_1 : Rule :=
  ⟨"加强对基本农田的特殊保护", "促进农业生产和国民经济稳定发展", [], (some "根据《中华人民共和国农业法》、《中华人民共和国土地管理法》和国务院《基本农田保护条例》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_a5f4787c5811_1 (e : Evidence) :
    review check_a5f4787c5811_1 e = .allSupported ↔ aligned check_a5f4787c5811_1 e :=
  allSupported_iff check_a5f4787c5811_1 e
example : tests check_a5f4787c5811_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第一条（节选）　为保护和合理利用夜郎湖水资源，保障人民生活和生产需要，促进经济和社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》和有关法律、法规的规定，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_af61c35e1ea6_1 : Rule :=
  ⟨"保护和合理利用夜郎湖水资源", "保障人民生活和生产需要", ["促进经济和社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》和有关法律、法规的规定"), (some "结合实际")⟩
theorem rule_af61c35e1ea6_1 (e : Evidence) :
    review check_af61c35e1ea6_1 e = .allSupported ↔ aligned check_af61c35e1ea6_1 e :=
  allSupported_iff check_af61c35e1ea6_1 e
example : tests check_af61c35e1ea6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第一条（节选）　为了落实国家脱贫攻坚规划，推动大扶贫战略行动，促进科学治贫、精准扶贫、有效脱贫，加快贫困地区经济社会发展，实现与全国同步全面建成小康社会，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fbfe4831ebdb_1 : Rule :=
  ⟨"落实国家脱贫攻坚规划", "推动大扶贫战略行动", ["促进科学治贫、精准扶贫、有效脱贫", "加快贫困地区经济社会发展", "实现与全国同步全面建成小康社会"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_fbfe4831ebdb_1 (e : Evidence) :
    review check_fbfe4831ebdb_1 e = .allSupported ↔ aligned check_fbfe4831ebdb_1 e :=
  allSupported_iff check_fbfe4831ebdb_1 e
example : tests check_fbfe4831ebdb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第一条（节选）　为防治大气污染，保护和改善大气环境质量，保障公众健康，推进生态文明建设，促进经济社会全面协调可持续发展，根据《中华人民共和国生态环境法典》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_af8aece8f9ad_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境质量", ["保障公众健康", "推进生态文明建设", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国生态环境法典》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_af8aece8f9ad_1 (e : Evidence) :
    review check_af8aece8f9ad_1 e = .allSupported ↔ aligned check_af8aece8f9ad_1 e :=
  allSupported_iff check_af8aece8f9ad_1 e
example : tests check_af8aece8f9ad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第一条（节选）　为了保障适龄儿童接受学前教育，规范学前教育实施，促进学前教育普及普惠安全优质发展，实现幼有善育，根据《中华人民共和国教育法》《中华人民共和国学前教育法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a8eee119388_1 : Rule :=
  ⟨"保障适龄儿童接受学前教育", "规范学前教育实施", ["促进学前教育普及普惠安全优质发展", "实现幼有善育"], (some "根据《中华人民共和国教育法》《中华人民共和国学前教育法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_6a8eee119388_1 (e : Evidence) :
    review check_6a8eee119388_1 e = .allSupported ↔ aligned check_6a8eee119388_1 e :=
  allSupported_iff check_6a8eee119388_1 e
example : tests check_6a8eee119388_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，预防职业病，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》《中华人民共和国职业病防治法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_440172a91365_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "预防职业病", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》《中华人民共和国职业病防治法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_440172a91365_1 (e : Evidence) :
    review check_440172a91365_1 e = .allSupported ↔ aligned check_440172a91365_1 e :=
  allSupported_iff check_440172a91365_1 e
example : tests check_440172a91365_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据《宗教事务条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ca8e990f689_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据《宗教事务条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_5ca8e990f689_1 (e : Evidence) :
    review check_5ca8e990f689_1 e = .allSupported ↔ aligned check_5ca8e990f689_1 e :=
  allSupported_iff check_5ca8e990f689_1 e
example : tests check_5ca8e990f689_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等和妇女全面发展，充分发挥妇女在全面建设社会主义现代化国家中的作用，弘扬社会主义核心价值观，根据《中华人民共和国妇女权益保障法》和有关法律、行政法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_8c87335f528a_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等和妇女全面发展", ["充分发挥妇女在全面建设社会主义现代化国家中的作用", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国妇女权益保障法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_8c87335f528a_1 (e : Evidence) :
    review check_8c87335f528a_1 e = .allSupported ↔ aligned check_8c87335f528a_1 e :=
  allSupported_iff check_8c87335f528a_1 e
example : tests check_8c87335f528a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第一条（节选）　为了实现水资源的可持续利用，适应经济、社会发展的需要，根据《中华人民共和国水法》及有关法律、法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_76fa98a93921_1 : Rule :=
  ⟨"实现水资源的可持续利用", "适应经济、社会发展的需要", [], (some "根据《中华人民共和国水法》及有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_76fa98a93921_1 (e : Evidence) :
    review check_76fa98a93921_1 e = .allSupported ↔ aligned check_76fa98a93921_1 e :=
  allSupported_iff check_76fa98a93921_1 e
example : tests check_76fa98a93921_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第一条（节选）　为了保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序，根据《中华人民共和国集会游行示威法》的规定，结合本省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_e270f298d61e_1 : Rule :=
  ⟨"保障公民依法行使集会、游行、示威的权利", "维护社会安定和公共秩序", [], (some "根据《中华人民共和国集会游行示威法》的规定"), (some "结合本省实际情况")⟩
theorem rule_e270f298d61e_1 (e : Evidence) :
    review check_e270f298d61e_1 e = .allSupported ↔ aligned check_e270f298d61e_1 e :=
  allSupported_iff check_e270f298d61e_1 e
example : tests check_e270f298d61e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第一条（节选）　为了促进就业，促进经济发展与扩大就业相协调，促进社会和谐稳定，根据《中华人民共和国就业促进法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4517c8e3a9c4_1 : Rule :=
  ⟨"促进就业", "促进经济发展与扩大就业相协调", ["促进社会和谐稳定"], (some "根据《中华人民共和国就业促进法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_4517c8e3a9c4_1 (e : Evidence) :
    review check_4517c8e3a9c4_1 e = .allSupported ↔ aligned check_4517c8e3a9c4_1 e :=
  allSupported_iff check_4517c8e3a9c4_1 e
example : tests check_4517c8e3a9c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第一条（节选）　为了保障工会依法行使权利和履行义务，发挥工会在推进中国式现代化贵州实践中的作用，根据《中华人民共和国工会法》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_43176c0f8570_1 : Rule :=
  ⟨"保障工会依法行使权利和履行义务", "发挥工会在推进中国式现代化贵州实践中的作用", [], (some "根据《中华人民共和国工会法》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_43176c0f8570_1 (e : Evidence) :
    review check_43176c0f8570_1 e = .allSupported ↔ aligned check_43176c0f8570_1 e :=
  allSupported_iff check_43176c0f8570_1 e
example : tests check_43176c0f8570_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第一条（节选）　为规范市政公用事业特许经营活动，保障公共利益及特许经营者的合法权益，促进市政公用事业发展，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_68dfe638cb55_1 : Rule :=
  ⟨"规范市政公用事业特许经营活动", "保障公共利益及特许经营者的合法权益", ["促进市政公用事业发展"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_68dfe638cb55_1 (e : Evidence) :
    review check_68dfe638cb55_1 e = .allSupported ↔ aligned check_68dfe638cb55_1 e :=
  allSupported_iff check_68dfe638cb55_1 e
example : tests check_68dfe638cb55_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第一条（节选）　为了加强广播电视管理，发展和繁荣广播电视事业，发挥广播电视在社会主义物质文明和精神文明建设中的作用，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_375899f30040_1 : Rule :=
  ⟨"加强广播电视管理", "发展和繁荣广播电视事业", ["发挥广播电视在社会主义物质文明和精神文明建设中的作用"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_375899f30040_1 (e : Evidence) :
    review check_375899f30040_1 e = .allSupported ↔ aligned check_375899f30040_1 e :=
  allSupported_iff check_375899f30040_1 e
example : tests check_375899f30040_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第一条（节选）　为规范建筑市场秩序，加强对建筑活动的监督管理，促进建筑业健康发展，根据《中华人民共和国建筑法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_314e16b7b217_1 : Rule :=
  ⟨"规范建筑市场秩序", "加强对建筑活动的监督管理", ["促进建筑业健康发展"], (some "根据《中华人民共和国建筑法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_314e16b7b217_1 (e : Evidence) :
    review check_314e16b7b217_1 e = .allSupported ↔ aligned check_314e16b7b217_1 e :=
  allSupported_iff check_314e16b7b217_1 e
example : tests check_314e16b7b217_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第一条（节选）　为实施工业强省和城镇化带动战略，加快开发区建设与发展，规范开发区管理和服务，促进全省经济社会发展，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a3fa4418af9_1 : Rule :=
  ⟨"实施工业强省和城镇化带动战略", "加快开发区建设与发展", ["规范开发区管理和服务", "促进全省经济社会发展"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_0a3fa4418af9_1 (e : Evidence) :
    review check_0a3fa4418af9_1 e = .allSupported ↔ aligned check_0a3fa4418af9_1 e :=
  allSupported_iff check_0a3fa4418af9_1 e
example : tests check_0a3fa4418af9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第一条（节选）　为了推动政府数据共享开放，加快政府数据汇聚、融通、应用，培育发展数据要素市场，提升政府社会治理能力和公共服务水平，促进经济社会发展，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_edf5d9e01731_1 : Rule :=
  ⟨"推动政府数据共享开放", "加快政府数据汇聚、融通、应用", ["培育发展数据要素市场", "提升政府社会治理能力和公共服务水平", "促进经济社会发展"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_edf5d9e01731_1 (e : Evidence) :
    review check_edf5d9e01731_1 e = .allSupported ↔ aligned check_edf5d9e01731_1 e :=
  allSupported_iff check_edf5d9e01731_1 e
example : tests check_edf5d9e01731_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第一条（节选）　为了加强教师队伍建设，保障教师的合法权益，促进教育事业发展，根据《中华人民共和国教育法》、《中华人民共和国教师法》（以下简称《教法》）和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_94309a0da2f0_1 : Rule :=
  ⟨"加强教师队伍建设", "保障教师的合法权益", ["促进教育事业发展"], (some "根据《中华人民共和国教育法》、《中华人民共和国教师法》（以下简称《教法》）和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_94309a0da2f0_1 (e : Evidence) :
    review check_94309a0da2f0_1 e = .allSupported ↔ aligned check_94309a0da2f0_1 e :=
  allSupported_iff check_94309a0da2f0_1 e
example : tests check_94309a0da2f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第一条（节选）　为促进新型墙体材料发展，保护土地资源和生态环境，节约能源，提高资源综合利用效率，根据《中华人民共和国循环经济促进法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a6f1fae5f98_1 : Rule :=
  ⟨"促进新型墙体材料发展", "保护土地资源和生态环境", ["节约能源", "提高资源综合利用效率"], (some "根据《中华人民共和国循环经济促进法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_4a6f1fae5f98_1 (e : Evidence) :
    review check_4a6f1fae5f98_1 e = .allSupported ↔ aligned check_4a6f1fae5f98_1 e :=
  allSupported_iff check_4a6f1fae5f98_1 e
example : tests check_4a6f1fae5f98_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第一条（节选）　为了保护和合理开发利用旅游资源，规范旅游市场秩序，保障旅游者和旅游经营者的合法权益，促进旅游业高质量发展，根据《中华人民共和国旅游法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c368abf7ef45_1 : Rule :=
  ⟨"保护和合理开发利用旅游资源", "规范旅游市场秩序", ["保障旅游者和旅游经营者的合法权益", "促进旅游业高质量发展"], (some "根据《中华人民共和国旅游法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_c368abf7ef45_1 (e : Evidence) :
    review check_c368abf7ef45_1 e = .allSupported ↔ aligned check_c368abf7ef45_1 e :=
  allSupported_iff check_c368abf7ef45_1 e
example : tests check_c368abf7ef45_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第一条（节选）　为了加强无线电管理，维护空中电波秩序和保护电磁环境，有效利用无线电频谱资源，保障无线电业务的正常进行，根据《中华人民共和国无线电管理条例》和有关法律、行政法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_930d5c4b7697_1 : Rule :=
  ⟨"加强无线电管理", "维护空中电波秩序和保护电磁环境", ["有效利用无线电频谱资源", "保障无线电业务的正常进行"], (some "根据《中华人民共和国无线电管理条例》和有关法律、行政法规规定"), (some "结合本省实际")⟩
theorem rule_930d5c4b7697_1 (e : Evidence) :
    review check_930d5c4b7697_1 e = .allSupported ↔ aligned check_930d5c4b7697_1 e :=
  allSupported_iff check_930d5c4b7697_1 e
example : tests check_930d5c4b7697_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第一条（节选）　为了保护未成年人的身心健康，保障未成年人的合法权益，促进未成年人全面发展，根据《中华人民共和国未成年人保护法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_89d8fa268aac_1 : Rule :=
  ⟨"保护未成年人的身心健康", "保障未成年人的合法权益", ["促进未成年人全面发展"], (some "根据《中华人民共和国未成年人保护法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_89d8fa268aac_1 (e : Evidence) :
    review check_89d8fa268aac_1 e = .allSupported ↔ aligned check_89d8fa268aac_1 e :=
  allSupported_iff check_89d8fa268aac_1 e
example : tests check_89d8fa268aac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第一条（节选）　为了保障村民依法行使民主权利，规范村民委员会的选举工作，根据《中华人民共和国村民委员会组织法》和有关法律、法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_62ffca8ef43f_1 : Rule :=
  ⟨"保障村民依法行使民主权利", "规范村民委员会的选举工作", [], (some "根据《中华人民共和国村民委员会组织法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_62ffca8ef43f_1 (e : Evidence) :
    review check_62ffca8ef43f_1 e = .allSupported ↔ aligned check_62ffca8ef43f_1 e :=
  allSupported_iff check_62ffca8ef43f_1 e
example : tests check_62ffca8ef43f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第一条（节选）　为改善乡村人居环境，建设美丽宜居乡村，促进生态文明建设，推动乡村振兴战略实施，弘扬社会主义核心价值观，根据有关法律法规，结合本州实际，制定本条例。
并列立法目的与制定依据
-/
def check_11dd5901e280_1 : Rule :=
  ⟨"改善乡村人居环境", "建设美丽宜居乡村", ["促进生态文明建设", "推动乡村振兴战略实施", "弘扬社会主义核心价值观"], (some "根据有关法律法规"), (some "结合本州实际")⟩
theorem rule_11dd5901e280_1 (e : Evidence) :
    review check_11dd5901e280_1 e = .allSupported ↔ aligned check_11dd5901e280_1 e :=
  allSupported_iff check_11dd5901e280_1 e
example : tests check_11dd5901e280_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第一条（节选）　为加强林地的保护和管理，合理利用林地资源，建设良好生态环境，促进经济社会可持续发展，根据《中华人民共和国森林法》《中华人民共和国农村土地承包法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c6fef6b2cdb_1 : Rule :=
  ⟨"加强林地的保护和管理", "合理利用林地资源", ["建设良好生态环境", "促进经济社会可持续发展"], (some "根据《中华人民共和国森林法》《中华人民共和国农村土地承包法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_8c6fef6b2cdb_1 (e : Evidence) :
    review check_8c6fef6b2cdb_1 e = .allSupported ↔ aligned check_8c6fef6b2cdb_1 e :=
  allSupported_iff check_8c6fef6b2cdb_1 e
example : tests check_8c6fef6b2cdb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第一条（节选）　为了保护和合理利用林木种质资源，规范林木种苗生产经营和管理，维护林木种苗生产经营者和使用者的合法权益，提高林木种苗质量，推动林木种苗产业化，促进林业可持续发展，保障生态安全，根据《中华人民共和国种子法》《中华人民共和国森林法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf9b91065aed_1 : Rule :=
  ⟨"保护和合理利用林木种质资源", "规范林木种苗生产经营和管理", ["维护林木种苗生产经营者和使用者的合法权益", "提高林木种苗质量", "推动林木种苗产业化", "促进林业可持续发展", "保障生态安全"], (some "根据《中华人民共和国种子法》《中华人民共和国森林法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_bf9b91065aed_1 (e : Evidence) :
    review check_bf9b91065aed_1 e = .allSupported ↔ aligned check_bf9b91065aed_1 e :=
  allSupported_iff check_bf9b91065aed_1 e
example : tests check_bf9b91065aed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，推进档案事业现代化，服务保障经济社会高质量发展，根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_97a7792f7b11_1 : Rule :=
  ⟨"加强档案管理", "规范档案收集、整理工作", ["有效保护和利用档案", "提高档案信息化建设水平", "推进档案事业现代化", "服务保障经济社会高质量发展"], (some "根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_97a7792f7b11_1 (e : Evidence) :
    review check_97a7792f7b11_1 e = .allSupported ↔ aligned check_97a7792f7b11_1 e :=
  allSupported_iff check_97a7792f7b11_1 e
example : tests check_97a7792f7b11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第一条（节选）　为了规范森林公园的建设、管理，保护和合理利用森林资源，发展森林旅游业，建设生态文明，根据《中华人民共和国森林法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3449659e2555_1 : Rule :=
  ⟨"规范森林公园的建设、管理", "保护和合理利用森林资源", ["发展森林旅游业", "建设生态文明"], (some "根据《中华人民共和国森林法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_3449659e2555_1 (e : Evidence) :
    review check_3449659e2555_1 e = .allSupported ↔ aligned check_3449659e2555_1 e :=
  allSupported_iff check_3449659e2555_1 e
example : tests check_3449659e2555_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第一条（节选）　为了培育、保护和合理利用森林资源，建设良好的生态环境，根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b2061f3dfb25_1 : Rule :=
  ⟨"培育、保护和合理利用森林资源", "建设良好的生态环境", [], (some "根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_b2061f3dfb25_1 (e : Evidence) :
    review check_b2061f3dfb25_1 e = .allSupported ↔ aligned check_b2061f3dfb25_1 e :=
  allSupported_iff check_b2061f3dfb25_1 e
example : tests check_b2061f3dfb25_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第一条（节选）　为有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，维护生态安全，根据《中华人民共和国森林法》《森林防火条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac5a545a3520_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保障人民生命财产安全", ["保护森林资源", "维护生态安全"], (some "根据《中华人民共和国森林法》《森林防火条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_ac5a545a3520_1 (e : Evidence) :
    review check_ac5a545a3520_1 e = .allSupported ↔ aligned check_ac5a545a3520_1 e :=
  allSupported_iff check_ac5a545a3520_1 e
example : tests check_ac5a545a3520_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，规范丧葬活动，促进社会主义精神文明建设，根据国务院《殡葬管理条例》及有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d2ece5196b79_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["规范丧葬活动", "促进社会主义精神文明建设"], (some "根据国务院《殡葬管理条例》及有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_d2ece5196b79_1 (e : Evidence) :
    review check_d2ece5196b79_1 e = .allSupported ↔ aligned check_d2ece5196b79_1 e :=
  allSupported_iff check_d2ece5196b79_1 e
example : tests check_d2ece5196b79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第一条（节选）　为了保障母亲和婴幼儿健康，提高出生人口质量，根据《中华人民共和国母婴保健法》（以下简称《母婴保健法》）和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2cdefc8ea881_1 : Rule :=
  ⟨"保障母亲和婴幼儿健康", "提高出生人口质量", [], (some "根据《中华人民共和国母婴保健法》（以下简称《母婴保健法》）和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_2cdefc8ea881_1 (e : Evidence) :
    review check_2cdefc8ea881_1 e = .allSupported ↔ aligned check_2cdefc8ea881_1 e :=
  allSupported_iff check_2cdefc8ea881_1 e
example : tests check_2cdefc8ea881_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第一条（节选）　为了维护民办学校和受教育者的合法权益，促进民办教育事业健康发展，根据《中华人民共和国民办教育促进法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eaf112ff735c_1 : Rule :=
  ⟨"维护民办学校和受教育者的合法权益", "促进民办教育事业健康发展", [], (some "根据《中华人民共和国民办教育促进法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_eaf112ff735c_1 (e : Evidence) :
    review check_eaf112ff735c_1 e = .allSupported ↔ aligned check_eaf112ff735c_1 e :=
  allSupported_iff check_eaf112ff735c_1 e
example : tests check_eaf112ff735c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第一条（节选）　为加强民用建筑节能管理，倡导和促进绿色建筑发展，提升生态文明建设水平，根据《中华人民共和国节约能源法》、《中华人民共和国可再生能源法》、《民用建筑节能条例》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0149c14be79d_1 : Rule :=
  ⟨"加强民用建筑节能管理", "倡导和促进绿色建筑发展", ["提升生态文明建设水平"], (some "根据《中华人民共和国节约能源法》、《中华人民共和国可再生能源法》、《民用建筑节能条例》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_0149c14be79d_1 (e : Evidence) :
    review check_0149c14be79d_1 e = .allSupported ↔ aligned check_0149c14be79d_1 e :=
  allSupported_iff check_0149c14be79d_1 e
example : tests check_0149c14be79d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第一条（节选）　为规范本省民用运输机场建设与管理，促进机场发展，保障机场安全和有序运营，维护有关当事人的合法权益，根据《中华人民共和国民用航空法》、《民用机场管理条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c16980c9bd82_1 : Rule :=
  ⟨"规范本省民用运输机场建设与管理", "促进机场发展", ["保障机场安全和有序运营", "维护有关当事人的合法权益"], (some "根据《中华人民共和国民用航空法》、《民用机场管理条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_c16980c9bd82_1 (e : Evidence) :
    review check_c16980c9bd82_1 e = .allSupported ↔ aligned check_c16980c9bd82_1 e :=
  allSupported_iff check_c16980c9bd82_1 e
example : tests check_c16980c9bd82_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第一条（节选）　为了优化民营经济发展环境，保证各类经济组织公平参与市场竞争，促进民营经济健康发展和民营经济人士健康成长，发挥民营经济在国民经济和社会发展中的重要作用，根据《中华人民共和国民营经济促进法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8717252db81a_1 : Rule :=
  ⟨"优化民营经济发展环境", "保证各类经济组织公平参与市场竞争", ["促进民营经济健康发展和民营经济人士健康成长", "发挥民营经济在国民经济和社会发展中的重要作用"], (some "根据《中华人民共和国民营经济促进法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_8717252db81a_1 (e : Evidence) :
    review check_8717252db81a_1 e = .allSupported ↔ aligned check_8717252db81a_1 e :=
  allSupported_iff check_8717252db81a_1 e
example : tests check_8717252db81a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文节选
第一条（节选）　为合理开发利用和保护气候资源，加强气候资源管理，促进经济社会全面协调可持续发展，根据《中华人民共和国气象法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d084b077a4f8_1 : Rule :=
  ⟨"合理开发利用和保护气候资源", "加强气候资源管理", ["促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国气象法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_d084b077a4f8_1 (e : Evidence) :
    review check_d084b077a4f8_1 e = .allSupported ↔ aligned check_d084b077a4f8_1 e :=
  allSupported_iff check_d084b077a4f8_1 e
example : tests check_d084b077a4f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第一条（节选）　为加强气象工作，提高防御气象灾害和应对气候变化能力，保护和合理开发利用气候资源，促进气象事业更好地为经济社会发展和人民生产、生活服务，根据《中华人民共和国气象法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f284913e1242_1 : Rule :=
  ⟨"加强气象工作", "提高防御气象灾害和应对气候变化能力", ["保护和合理开发利用气候资源", "促进气象事业更好地为经济社会发展和人民生产、生活服务"], (some "根据《中华人民共和国气象法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_f284913e1242_1 (e : Evidence) :
    review check_f284913e1242_1 e = .allSupported ↔ aligned check_f284913e1242_1 e :=
  allSupported_iff check_f284913e1242_1 e
example : tests check_f284913e1242_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第一条（节选）　为了防御气象灾害，保障人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国气象法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b4f544c5e69_1 : Rule :=
  ⟨"防御气象灾害", "保障人民生命和财产安全", ["促进经济社会可持续发展"], (some "根据《中华人民共和国气象法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_4b4f544c5e69_1 (e : Evidence) :
    review check_4b4f544c5e69_1 e = .allSupported ↔ aligned check_4b4f544c5e69_1 e :=
  allSupported_iff check_4b4f544c5e69_1 e
example : tests check_4b4f544c5e69_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第一条（节选）　为加强水利工程管理，保障水利工程安全运行，发挥水利工程的功能和效益，促进经济社会可持续发展，根据《中华人民共和国水法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a1225cc6167_1 : Rule :=
  ⟨"加强水利工程管理", "保障水利工程安全运行", ["发挥水利工程的功能和效益", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_7a1225cc6167_1 (e : Evidence) :
    review check_7a1225cc6167_1 e = .allSupported ↔ aligned check_7a1225cc6167_1 e :=
  allSupported_iff check_7a1225cc6167_1 e
example : tests check_7a1225cc6167_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第一条（节选）　为了防治水污染，保护和改善水环境，保护水生态，保障用水安全，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_065fd24002b8_1 : Rule :=
  ⟨"防治水污染", "保护和改善水环境", ["保护水生态", "保障用水安全", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_065fd24002b8_1 (e : Evidence) :
    review check_065fd24002b8_1 e = .allSupported ↔ aligned check_065fd24002b8_1 e :=
  allSupported_iff check_065fd24002b8_1 e
example : tests check_065fd24002b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第一条（节选）　为了合理保护、节约、开发和利用水资源，保障水安全，改善水环境，促进生态文明建设，根据《中华人民共和国水法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f2bc661ef49_1 : Rule :=
  ⟨"合理保护、节约、开发和利用水资源", "保障水安全", ["改善水环境", "促进生态文明建设"], (some "根据《中华人民共和国水法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_1f2bc661ef49_1 (e : Evidence) :
    review check_1f2bc661ef49_1 e = .allSupported ↔ aligned check_1f2bc661ef49_1 e :=
  allSupported_iff check_1f2bc661ef49_1 e
example : tests check_1f2bc661ef49_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第一条（节选）　为了加强水路交通管理，维护水路交通秩序，保障水路交通安全畅通，保护和合理利用水运资源，促进水路交通事业高质量发展，根据《中华人民共和国航道法》、《中华人民共和国港口法》、《中华人民共和国内河交通安全管理条例》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b4121f8d584_1 : Rule :=
  ⟨"加强水路交通管理", "维护水路交通秩序", ["保障水路交通安全畅通", "保护和合理利用水运资源", "促进水路交通事业高质量发展"], (some "根据《中华人民共和国航道法》、《中华人民共和国港口法》、《中华人民共和国内河交通安全管理条例》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_0b4121f8d584_1 (e : Evidence) :
    review check_0b4121f8d584_1 e = .allSupported ↔ aligned check_0b4121f8d584_1 e :=
  allSupported_iff check_0b4121f8d584_1 e
example : tests check_0b4121f8d584_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第一条（节选）　为了加强河道保护与管理，保障防洪安全，防止水质污染，促进生态文明建设，根据《中华人民共和国水法》、《中华人民共和国河道管理条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e26f067e61cc_1 : Rule :=
  ⟨"加强河道保护与管理", "保障防洪安全", ["防止水质污染", "促进生态文明建设"], (some "根据《中华人民共和国水法》、《中华人民共和国河道管理条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_e26f067e61cc_1 (e : Evidence) :
    review check_e26f067e61cc_1 e = .allSupported ↔ aligned check_e26f067e61cc_1 e :=
  allSupported_iff check_e26f067e61cc_1 e
example : tests check_e26f067e61cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，维护社会公平正义，根据《中华人民共和国法律援助法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_be512f61fbd4_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["维护社会公平正义"], (some "根据《中华人民共和国法律援助法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_be512f61fbd4_1 (e : Evidence) :
    review check_be512f61fbd4_1 e = .allSupported ↔ aligned check_be512f61fbd4_1 e :=
  allSupported_iff check_be512f61fbd4_1 e
example : tests check_be512f61fbd4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第一条（节选）　为了加强法治宣传教育，提高全民法治素养和社会治理法治化水平，建设中国特色社会主义法治体系，培育社会主义法治文化，弘扬社会主义法治精神，推进法治贵州建设，适应国家治理体系和治理能力现代化要求，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5b26eb0e5cc7_1 : Rule :=
  ⟨"加强法治宣传教育", "提高全民法治素养和社会治理法治化水平", ["建设中国特色社会主义法治体系", "培育社会主义法治文化", "弘扬社会主义法治精神", "推进法治贵州建设", "适应国家治理体系和治理能力现代化要求"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_5b26eb0e5cc7_1 (e : Evidence) :
    review check_5b26eb0e5cc7_1 e = .allSupported ↔ aligned check_5b26eb0e5cc7_1 e :=
  allSupported_iff check_5b26eb0e5cc7_1 e
example : tests check_5b26eb0e5cc7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第一条（节选）　为了保护消费者的合法权益，维护社会经济秩序，促进社会主义市场经济健康发展，根据《中华人民共和国消费者权益保护法》、《中华人民共和国消费者权益保护法实施条例》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e89378e5bdcf_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", ["促进社会主义市场经济健康发展"], (some "根据《中华人民共和国消费者权益保护法》、《中华人民共和国消费者权益保护法实施条例》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_e89378e5bdcf_1 (e : Evidence) :
    review check_e89378e5bdcf_1 e = .allSupported ↔ aligned check_e89378e5bdcf_1 e :=
  allSupported_iff check_e89378e5bdcf_1 e
example : tests check_e89378e5bdcf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第一条（节选）　为了加强消防安全，预防火灾和减少火灾危害，增强应急救援工作，保护人身、财产安全，维护公共安全和社会稳定，根据《中华人民共和国消防法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_662daf1c56b6_1 : Rule :=
  ⟨"加强消防安全", "预防火灾和减少火灾危害", ["增强应急救援工作", "保护人身、财产安全", "维护公共安全和社会稳定"], (some "根据《中华人民共和国消防法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_662daf1c56b6_1 (e : Evidence) :
    review check_662daf1c56b6_1 e = .allSupported ↔ aligned check_662daf1c56b6_1 e :=
  allSupported_iff check_662daf1c56b6_1 e
example : tests check_662daf1c56b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第一条（节选）　为加强渔业资源的保护、增殖、开发和合理利用，发展人工养殖，保障渔业生产者的合法权益，促进渔业生产的发展，适应社会主义建设和人民生活的需要，根据《中华人民共和国渔业法》及有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b1f26de35566_1 : Rule :=
  ⟨"加强渔业资源的保护、增殖、开发和合理利用", "发展人工养殖", ["保障渔业生产者的合法权益", "促进渔业生产的发展", "适应社会主义建设和人民生活的需要"], (some "根据《中华人民共和国渔业法》及有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_b1f26de35566_1 (e : Evidence) :
    review check_b1f26de35566_1 e = .allSupported ↔ aligned check_b1f26de35566_1 e :=
  allSupported_iff check_b1f26de35566_1 e
example : tests check_b1f26de35566_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第一条（节选）　为了加强爱国卫生工作，改善城乡卫生状况，提高人民卫生素质，促进社会主义精神文明和物质文明建设，根据国家有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_75633743746a_1 : Rule :=
  ⟨"加强爱国卫生工作", "改善城乡卫生状况", ["提高人民卫生素质", "促进社会主义精神文明和物质文明建设"], (some "根据国家有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_75633743746a_1 (e : Evidence) :
    review check_75633743746a_1 e = .allSupported ↔ aligned check_75633743746a_1 e :=
  allSupported_iff check_75633743746a_1 e
example : tests check_75633743746a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务人和其他相关主体的合法权益，营造和谐有序的生活和工作环境，构建共建共治共享的基层社会治理体系，根据《中华人民共和国民法典》《物业管理条例》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6294190bf7d2_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业服务人和其他相关主体的合法权益", ["营造和谐有序的生活和工作环境", "构建共建共治共享的基层社会治理体系"], (some "根据《中华人民共和国民法典》《物业管理条例》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_6294190bf7d2_1 (e : Evidence) :
    review check_6294190bf7d2_1 e = .allSupported ↔ aligned check_6294190bf7d2_1 e :=
  allSupported_iff check_6294190bf7d2_1 e
example : tests check_6294190bf7d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第一条（节选）　为了促进生态文明建设，推进经济社会绿色发展、循环发展、低碳发展，促进人与自然和谐共生，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7dcdcdea39ef_1 : Rule :=
  ⟨"促进生态文明建设", "推进经济社会绿色发展、循环发展、低碳发展", ["促进人与自然和谐共生"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_7dcdcdea39ef_1 (e : Evidence) :
    review check_7dcdcdea39ef_1 e = .allSupported ↔ aligned check_7dcdcdea39ef_1 e :=
  allSupported_iff check_7dcdcdea39ef_1 e
example : tests check_7dcdcdea39ef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第一条（节选）　为了保护和改善生态环境，防治污染和其他公害，保障公众健康和生态环境安全，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_99ecb89ee271_1 : Rule :=
  ⟨"保护和改善生态环境", "防治污染和其他公害", ["保障公众健康和生态环境安全", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_99ecb89ee271_1 (e : Evidence) :
    review check_99ecb89ee271_1 e = .allSupported ↔ aligned check_99ecb89ee271_1 e :=
  allSupported_iff check_99ecb89ee271_1 e
example : tests check_99ecb89ee271_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第一条（节选）　为了加强电梯管理，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《物业管理条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_66b9ba44518c_1 : Rule :=
  ⟨"加强电梯管理", "保障人身和财产安全", [], (some "根据《中华人民共和国特种设备安全法》《物业管理条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_66b9ba44518c_1 (e : Evidence) :
    review check_66b9ba44518c_1 e = .allSupported ↔ aligned check_66b9ba44518c_1 e :=
  allSupported_iff check_66b9ba44518c_1 e
example : tests check_66b9ba44518c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第一条（节选）　为了加强畜禽屠宰管理，保证畜禽产品质量安全，保障公众身体健康，根据《中华人民共和国畜牧法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a05095de9da9_1 : Rule :=
  ⟨"加强畜禽屠宰管理", "保证畜禽产品质量安全", ["保障公众身体健康"], (some "根据《中华人民共和国畜牧法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_a05095de9da9_1 (e : Evidence) :
    review check_a05095de9da9_1 e = .allSupported ↔ aligned check_a05095de9da9_1 e :=
  allSupported_iff check_a05095de9da9_1 e
example : tests check_a05095de9da9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第一条（节选）　为了规范和促进矛盾纠纷多元化解工作，加强矛盾纠纷的源头预防和及时化解，保障人民群众合法权益，维护社会和谐稳定，健全共建共治共享的社会治理制度，推进社会治理体系和治理能力现代化，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c30ecbae853_1 : Rule :=
  ⟨"规范和促进矛盾纠纷多元化解工作", "加强矛盾纠纷的源头预防和及时化解", ["保障人民群众合法权益", "维护社会和谐稳定", "健全共建共治共享的社会治理制度", "推进社会治理体系和治理能力现代化"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_5c30ecbae853_1 (e : Evidence) :
    review check_5c30ecbae853_1 e = .allSupported ↔ aligned check_5c30ecbae853_1 e :=
  allSupported_iff check_5c30ecbae853_1 e
example : tests check_5c30ecbae853_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第一条（节选）　为了保障石油、天然气管道建设，保护石油、天然气管道运行安全，维护能源安全和公共安全，根据《中华人民共和国石油天然气管道保护法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6e85c9b5517a_1 : Rule :=
  ⟨"保障石油、天然气管道建设", "保护石油、天然气管道运行安全", ["维护能源安全和公共安全"], (some "根据《中华人民共和国石油天然气管道保护法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_6e85c9b5517a_1 (e : Evidence) :
    review check_6e85c9b5517a_1 e = .allSupported ↔ aligned check_6e85c9b5517a_1 e :=
  allSupported_iff check_6e85c9b5517a_1 e
example : tests check_6e85c9b5517a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第一条（节选）　为了促进矿产资源合理开发利用，加强矿产资源和生态环境保护，维护矿产资源国家所有者权益和矿业权人合法权益，推动矿业高质量发展，保障国家矿产资源安全，根据《中华人民共和国矿产资源法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7d8b127ab40a_1 : Rule :=
  ⟨"促进矿产资源合理开发利用", "加强矿产资源和生态环境保护", ["维护矿产资源国家所有者权益和矿业权人合法权益", "推动矿业高质量发展", "保障国家矿产资源安全"], (some "根据《中华人民共和国矿产资源法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_7d8b127ab40a_1 (e : Evidence) :
    review check_7d8b127ab40a_1 e = .allSupported ↔ aligned check_7d8b127ab40a_1 e :=
  allSupported_iff check_7d8b127ab40a_1 e
example : tests check_7d8b127ab40a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第一条（节选）　为了保障科学技术协会依法开展活动，进一步发挥科学技术协会在经济社会高质量发展中的作用，根据《中华人民共和国科学技术进步法》《中华人民共和国科学技术普及法》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd5939e331e1_1 : Rule :=
  ⟨"保障科学技术协会依法开展活动", "进一步发挥科学技术协会在经济社会高质量发展中的作用", [], (some "根据《中华人民共和国科学技术进步法》《中华人民共和国科学技术普及法》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_bd5939e331e1_1 (e : Evidence) :
    review check_bd5939e331e1_1 e = .allSupported ↔ aligned check_bd5939e331e1_1 e :=
  allSupported_iff check_bd5939e331e1_1 e
example : tests check_bd5939e331e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第一条（节选）　为了实施科教兴黔战略，加强科学技术普及工作，提高公民的科学文化素质，根据《中华人民共和国科学技术进步法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6256590e2fc5_1 : Rule :=
  ⟨"实施科教兴黔战略", "加强科学技术普及工作", ["提高公民的科学文化素质"], (some "根据《中华人民共和国科学技术进步法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_6256590e2fc5_1 (e : Evidence) :
    review check_6256590e2fc5_1 e = .allSupported ↔ aligned check_6256590e2fc5_1 e :=
  allSupported_iff check_6256590e2fc5_1 e
example : tests check_6256590e2fc5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第一条（节选）　为了保障科学技术资金的投入（以下简称科技资金投入），规范科技资金的管理，加快科教兴黔战略的实施，根据《中华人民共和国科学技术进步法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f9d5559754f_1 : Rule :=
  ⟨"保障科学技术资金的投入（以下简称科技资金投入）", "规范科技资金的管理", ["加快科教兴黔战略的实施"], (some "根据《中华人民共和国科学技术进步法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_4f9d5559754f_1 (e : Evidence) :
    review check_4f9d5559754f_1 e = .allSupported ↔ aligned check_4f9d5559754f_1 e :=
  allSupported_iff check_4f9d5559754f_1 e
example : tests check_4f9d5559754f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第一条（节选）　为了全面促进科学技术进步，发展新质生产力，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，促进科技成果向现实生产力转化，推动科技创新支撑和引领经济社会高质量发展，建设特色科技强省，根据《中华人民共和国科学技术进步法》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_48c96caf5639_1 : Rule :=
  ⟨"全面促进科学技术进步", "发展新质生产力", ["发挥科学技术第一生产力、创新第一动力、人才第一资源的作用", "促进科技成果向现实生产力转化", "推动科技创新支撑和引领经济社会高质量发展", "建设特色科技强省"], (some "根据《中华人民共和国科学技术进步法》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_48c96caf5639_1 (e : Evidence) :
    review check_48c96caf5639_1 e = .allSupported ↔ aligned check_48c96caf5639_1 e :=
  allSupported_iff check_48c96caf5639_1 e
example : tests check_48c96caf5639_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第一条（节选）　为了保障粮食安全，确保粮食有效供给，规范粮食流通秩序，维护社会稳定，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4955515a8833_1 : Rule :=
  ⟨"保障粮食安全", "确保粮食有效供给", ["规范粮食流通秩序", "维护社会稳定"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_4955515a8833_1 (e : Evidence) :
    review check_4955515a8833_1 e = .allSupported ↔ aligned check_4955515a8833_1 e :=
  allSupported_iff check_4955515a8833_1 e
example : tests check_4955515a8833_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第一条（节选）　为了发展精神卫生事业，规范精神卫生服务，促进公民心理健康，维护精神障碍患者的合法权益，根据《中华人民共和国精神卫生法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5022c4c628c6_1 : Rule :=
  ⟨"发展精神卫生事业", "规范精神卫生服务", ["促进公民心理健康", "维护精神障碍患者的合法权益"], (some "根据《中华人民共和国精神卫生法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_5022c4c628c6_1 (e : Evidence) :
    review check_5022c4c628c6_1 e = .allSupported ↔ aligned check_5022c4c628c6_1 e :=
  allSupported_iff check_5022c4c628c6_1 e
example : tests check_5022c4c628c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第一条（节选）　为了保护人的生命和健康，促进红十字事业的发展，保障红十字会依法履行职责，根据《中华人民共和国红十字会法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f23b75b7416_1 : Rule :=
  ⟨"保护人的生命和健康", "促进红十字事业的发展", ["保障红十字会依法履行职责"], (some "根据《中华人民共和国红十字会法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_3f23b75b7416_1 (e : Evidence) :
    review check_3f23b75b7416_1 e = .allSupported ↔ aligned check_3f23b75b7416_1 e :=
  allSupported_iff check_3f23b75b7416_1 e
example : tests check_3f23b75b7416_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第一条（节选）　为保护红枫湖、百花湖（以下简称两湖）水资源环境，保障饮用水安全，合理利用水资源，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc8208665eda_1 : Rule :=
  ⟨"保护红枫湖、百花湖（以下简称两湖）水资源环境", "保障饮用水安全", ["合理利用水资源"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_cc8208665eda_1 (e : Evidence) :
    review check_cc8208665eda_1 e = .allSupported ↔ aligned check_cc8208665eda_1 e :=
  allSupported_iff check_cc8208665eda_1 e
example : tests check_cc8208665eda_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，弘扬中华民族敬老、养老、助老的美德，促进社会和谐，根据《中华人民共和国老年人权益保障法》等法律法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf0eaed83d48_1 : Rule :=
  ⟨"保障老年人合法权益", "发展老龄事业", ["弘扬中华民族敬老、养老、助老的美德", "促进社会和谐"], (some "根据《中华人民共和国老年人权益保障法》等法律法规的规定"), (some "结合本省实际")⟩
theorem rule_cf0eaed83d48_1 (e : Evidence) :
    review check_cf0eaed83d48_1 e = .allSupported ↔ aligned check_cf0eaed83d48_1 e :=
  allSupported_iff check_cf0eaed83d48_1 e
example : tests check_cf0eaed83d48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第一条（节选）　为了积极应对人口老龄化，健全终身教育体系，促进老年教育事业发展，根据《中华人民共和国教育法》《中华人民共和国老年人权益保障法》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ea27cbe79a97_1 : Rule :=
  ⟨"积极应对人口老龄化", "健全终身教育体系", ["促进老年教育事业发展"], (some "根据《中华人民共和国教育法》《中华人民共和国老年人权益保障法》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_ea27cbe79a97_1 (e : Evidence) :
    review check_ea27cbe79a97_1 e = .allSupported ↔ aligned check_ea27cbe79a97_1 e :=
  allSupported_iff check_ea27cbe79a97_1 e
example : tests check_ea27cbe79a97_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第一条（节选）　为了推动职业教育高质量发展，提高劳动者素质和技术技能水平，促进就业创业，建设特色教育强省、人才强省和技能型社会，服务经济社会发展，根据《中华人民共和国职业教育法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9955a6bf07c3_1 : Rule :=
  ⟨"推动职业教育高质量发展", "提高劳动者素质和技术技能水平", ["促进就业创业", "建设特色教育强省、人才强省和技能型社会", "服务经济社会发展"], (some "根据《中华人民共和国职业教育法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_9955a6bf07c3_1 (e : Evidence) :
    review check_9955a6bf07c3_1 e = .allSupported ↔ aligned check_9955a6bf07c3_1 e :=
  allSupported_iff check_9955a6bf07c3_1 e
example : tests check_9955a6bf07c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第一条（节选）　为了珍惜水资源，节约用水，提高用水效率，促进经济社会可持续发展，根据《中华人民共和国水法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee156d4894e9_1 : Rule :=
  ⟨"珍惜水资源", "节约用水", ["提高用水效率", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_ee156d4894e9_1 (e : Evidence) :
    review check_ee156d4894e9_1 e = .allSupported ↔ aligned check_ee156d4894e9_1 e :=
  allSupported_iff check_ee156d4894e9_1 e
example : tests check_ee156d4894e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第一条（节选）　为推动节约能源，提高能源利用效率和经济效益，建设节约型社会，保护和改善环境，促进经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》及有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff441e9bcb99_1 : Rule :=
  ⟨"推动节约能源", "提高能源利用效率和经济效益", ["建设节约型社会", "保护和改善环境", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》及有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_ff441e9bcb99_1 (e : Evidence) :
    review check_ff441e9bcb99_1 e = .allSupported ↔ aligned check_ff441e9bcb99_1 e :=
  allSupported_iff check_ff441e9bcb99_1 e
example : tests check_ff441e9bcb99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第一条（节选）　为了保障茶产业持续健康发展，促进茶产业提质增效，根据《中华人民共和国农产品质量安全法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4d625032bfb3_1 : Rule :=
  ⟨"保障茶产业持续健康发展", "促进茶产业提质增效", [], (some "根据《中华人民共和国农产品质量安全法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_4d625032bfb3_1 (e : Evidence) :
    review check_4d625032bfb3_1 e = .allSupported ↔ aligned check_4d625032bfb3_1 e :=
  allSupported_iff check_4d625032bfb3_1 e
example : tests check_4d625032bfb3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第一条（节选）　为了加强赤水河流域保护，规范流域治理、利用等活动，改善流域生态环境，促进绿色发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_346715be7abf_1 : Rule :=
  ⟨"加强赤水河流域保护", "规范流域治理、利用等活动", ["改善流域生态环境", "促进绿色发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_346715be7abf_1 (e : Evidence) :
    review check_346715be7abf_1 e = .allSupported ↔ aligned check_346715be7abf_1 e :=
  allSupported_iff check_346715be7abf_1 e
example : tests check_346715be7abf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第一条（节选）　为了加强赤水河流域酱香型白酒生产环境保护，发挥赤水河流域酱香型白酒原产地和主产区优势，建设全国重要的白酒生产基地，推进酱香型白酒产业高质量发展，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d2333d41077_1 : Rule :=
  ⟨"加强赤水河流域酱香型白酒生产环境保护", "发挥赤水河流域酱香型白酒原产地和主产区优势", ["建设全国重要的白酒生产基地", "推进酱香型白酒产业高质量发展"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_8d2333d41077_1 (e : Evidence) :
    review check_8d2333d41077_1 e = .allSupported ↔ aligned check_8d2333d41077_1 e :=
  allSupported_iff check_8d2333d41077_1 e
example : tests check_8d2333d41077_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输当事人的合法权益，促进道路运输业的持续健康发展，根据《中华人民共和国道路运输条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_af7c70afe5e8_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护道路运输当事人的合法权益", "促进道路运输业的持续健康发展"], (some "根据《中华人民共和国道路运输条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_af7c70afe5e8_1 (e : Evidence) :
    review check_af7c70afe5e8_1 e = .allSupported ↔ aligned check_af7c70afe5e8_1 e :=
  allSupported_iff check_af7c70afe5e8_1 e
example : tests check_af7c70afe5e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全，保护通信自由和通信秘密，保护用户合法权益，促进邮政业健康发展，适应经济社会发展和人民生活需要，根据《中华人民共和国邮政法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9f258ebe6e1e_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护邮政通信与信息安全", "保护通信自由和通信秘密", "保护用户合法权益", "促进邮政业健康发展", "适应经济社会发展和人民生活需要"], (some "根据《中华人民共和国邮政法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_9f258ebe6e1e_1 (e : Evidence) :
    review check_9f258ebe6e1e_1 e = .allSupported ↔ aligned check_9f258ebe6e1e_1 e :=
  allSupported_iff check_9f258ebe6e1e_1 e
example : tests check_9f258ebe6e1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第一条（节选）　为了加强贵州省长征国家文化公园的保护、建设、利用和管理，弘扬长征精神和遵义会议精神，传承红色基因，坚定理想信念，增强文化自信，培育社会主义核心价值观，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_19b0f537fac5_1 : Rule :=
  ⟨"加强贵州省长征国家文化公园的保护、建设、利用和管理", "弘扬长征精神和遵义会议精神", ["传承红色基因", "坚定理想信念", "增强文化自信", "培育社会主义核心价值观"], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_19b0f537fac5_1 (e : Evidence) :
    review check_19b0f537fac5_1 e = .allSupported ↔ aligned check_19b0f537fac5_1 e :=
  allSupported_iff check_19b0f537fac5_1 e
example : tests check_19b0f537fac5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第一条（节选）　为了继承和弘扬优秀传统文化，推动社会主义文化大发展大繁荣，促进社会主义精神文明建设，加强对非物质文化遗产的保护，根据《中华人民共和国非物质文化遗产法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7fb59c48724e_1 : Rule :=
  ⟨"继承和弘扬优秀传统文化", "推动社会主义文化大发展大繁荣", ["促进社会主义精神文明建设", "加强对非物质文化遗产的保护"], (some "根据《中华人民共和国非物质文化遗产法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_7fb59c48724e_1 (e : Evidence) :
    review check_7fb59c48724e_1 e = .allSupported ↔ aligned check_7fb59c48724e_1 e :=
  allSupported_iff check_7fb59c48724e_1 e
example : tests check_7fb59c48724e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第一条（节选）　为了加强对风景名胜区的管理，有效保护和合理利用风景名胜资源，促进经济社会的可持续发展，根据《风景名胜区条例》和有关法律、法规的规定，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5398ec2875e1_1 : Rule :=
  ⟨"加强对风景名胜区的管理", "有效保护和合理利用风景名胜资源", ["促进经济社会的可持续发展"], (some "根据《风景名胜区条例》和有关法律、法规的规定"), (some "结合我省实际")⟩
theorem rule_5398ec2875e1_1 (e : Evidence) :
    review check_5398ec2875e1_1 e = .allSupported ↔ aligned check_5398ec2875e1_1 e :=
  allSupported_iff check_5398ec2875e1_1 e
example : tests check_5398ec2875e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第一条（节选）　为了保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》《中华人民共和国食品安全法实施条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe71c29d6ed8_1 : Rule :=
  ⟨"保证食品安全", "保障公众身体健康和生命安全", [], (some "根据《中华人民共和国食品安全法》《中华人民共和国食品安全法实施条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_fe71c29d6ed8_1 (e : Evidence) :
    review check_fe71c29d6ed8_1 e = .allSupported ↔ aligned check_fe71c29d6ed8_1 e :=
  allSupported_iff check_fe71c29d6ed8_1 e
example : tests check_fe71c29d6ed8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第一条（节选）　为了加强食盐管理，确保食盐质量和供应安全，保护公民身体健康，根据《中华人民共和国食品安全法》《食盐专营办法》《食盐加碘消除碘缺乏危害管理条例》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_573fc46674df_1 : Rule :=
  ⟨"加强食盐管理", "确保食盐质量和供应安全", ["保护公民身体健康"], (some "根据《中华人民共和国食品安全法》《食盐专营办法》《食盐加碘消除碘缺乏危害管理条例》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_573fc46674df_1 (e : Evidence) :
    review check_573fc46674df_1 e = .allSupported ↔ aligned check_573fc46674df_1 e :=
  allSupported_iff check_573fc46674df_1 e
example : tests check_573fc46674df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第一条（节选）　为加强高速公路管理，保障高速公路完好、安全、畅通和高效营运，维护高速公路经营者、使用者的合法权益，根据《中华人民共和国公路法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_286b61528f3a_1 : Rule :=
  ⟨"加强高速公路管理", "保障高速公路完好、安全、畅通和高效营运", ["维护高速公路经营者、使用者的合法权益"], (some "根据《中华人民共和国公路法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_286b61528f3a_1 (e : Evidence) :
    review check_286b61528f3a_1 e = .allSupported ↔ aligned check_286b61528f3a_1 e :=
  allSupported_iff check_286b61528f3a_1 e
example : tests check_286b61528f3a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第一条（节选）　为加强黔中水利枢纽工程管理，优化配置水资源，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_707974229dac_1 : Rule :=
  ⟨"加强黔中水利枢纽工程管理", "优化配置水资源", ["促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_707974229dac_1 (e : Evidence) :
    review check_707974229dac_1 e = .allSupported ↔ aligned check_707974229dac_1 e :=
  allSupported_iff check_707974229dac_1 e
example : tests check_707974229dac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
