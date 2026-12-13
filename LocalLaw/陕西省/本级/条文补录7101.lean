import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第一条（节选）　为了加强对延安革命遗址的保护，发挥延安革命遗址的爱国主义和革命传统教育作用，根据《中华人民共和国文物保护法》和有关法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_da67c7d32c61_1 : Rule :=
  ⟨"加强对延安革命遗址的保护", "发挥延安革命遗址的爱国主义和革命传统教育作用", [], (some "根据《中华人民共和国文物保护法》和有关法律、法规"), none⟩
theorem rule_da67c7d32c61_1 (e : Evidence) :
    review check_da67c7d32c61_1 e = .allSupported ↔ aligned check_da67c7d32c61_1 e :=
  allSupported_iff check_da67c7d32c61_1 e
example : tests check_da67c7d32c61_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第一条（节选）　为提高专业技术人员素质，发展继续教育事业，适应社会主义现代化建设的需要，根据《中华人民共和国教育法》、《中华人民共和国科学技术进步法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_83f1a18ed8b6_1 : Rule :=
  ⟨"提高专业技术人员素质", "发展继续教育事业", ["适应社会主义现代化建设的需要"], (some "根据《中华人民共和国教育法》、《中华人民共和国科学技术进步法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_83f1a18ed8b6_1 (e : Evidence) :
    review check_83f1a18ed8b6_1 e = .allSupported ↔ aligned check_83f1a18ed8b6_1 e :=
  allSupported_iff check_83f1a18ed8b6_1 e
example : tests check_83f1a18ed8b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第一条（节选）　为了鼓励发明创造，促进技术创新，推动专利应用，加强专利管理和服务，保护专利权人合法权益，根据《中华人民共和国专利法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f7f5119d8a14_1 : Rule :=
  ⟨"鼓励发明创造", "促进技术创新", ["推动专利应用", "加强专利管理和服务", "保护专利权人合法权益"], (some "根据《中华人民共和国专利法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f7f5119d8a14_1 (e : Evidence) :
    review check_f7f5119d8a14_1 e = .allSupported ↔ aligned check_f7f5119d8a14_1 e :=
  allSupported_iff check_f7f5119d8a14_1 e
example : tests check_f7f5119d8a14_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第一条（节选）　为保障中小学教学活动的正常进行，促进社会主义教育事业的发展，根据宪法和有关法律规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ad3348aae31_1 : Rule :=
  ⟨"保障中小学教学活动的正常进行", "促进社会主义教育事业的发展", [], (some "根据宪法和有关法律规定"), (some "结合本省实际")⟩
theorem rule_4ad3348aae31_1 (e : Evidence) :
    review check_4ad3348aae31_1 e = .allSupported ↔ aligned check_4ad3348aae31_1 e :=
  allSupported_iff check_4ad3348aae31_1 e
example : tests check_4ad3348aae31_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第一条（节选）　为了全面实施乡村振兴战略，加快农业农村现代化建设，根据《中华人民共和国乡村振兴促进法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7d7d74c86e4d_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "加快农业农村现代化建设", [], (some "根据《中华人民共和国乡村振兴促进法》等法律法规"), (some "结合本省实际")⟩
theorem rule_7d7d74c86e4d_1 (e : Evidence) :
    review check_7d7d74c86e4d_1 e = .allSupported ↔ aligned check_7d7d74c86e4d_1 e :=
  allSupported_iff check_7d7d74c86e4d_1 e
example : tests check_7d7d74c86e4d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第一条（节选）　为了规范乡村规划的编制实施和村民住宅的建设管理，促进建设生产发展、生活宽裕、乡风文明、村容整洁、管理民主的社会主义新农村，根据《中华人民共和国城乡规划法》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8cf4d2f42fa4_1 : Rule :=
  ⟨"规范乡村规划的编制实施和村民住宅的建设管理", "促进建设生产发展、生活宽裕、乡风文明、村容整洁、管理民主的社会主义新农村", [], (some "根据《中华人民共和国城乡规划法》"), (some "结合本省实际")⟩
theorem rule_8cf4d2f42fa4_1 (e : Evidence) :
    review check_8cf4d2f42fa4_1 e = .allSupported ↔ aligned check_8cf4d2f42fa4_1 e :=
  allSupported_iff check_8cf4d2f42fa4_1 e
example : tests check_8cf4d2f42fa4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第一条（节选）　为了加强对产品质量的监督管理，明确产品质量责任，保护用户和消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e3da6f85d14c_1 : Rule :=
  ⟨"加强对产品质量的监督管理", "明确产品质量责任", ["保护用户和消费者的合法权益", "维护社会经济秩序"], (some "根据《中华人民共和国产品质量法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_e3da6f85d14c_1 (e : Evidence) :
    review check_e3da6f85d14c_1 e = .allSupported ↔ aligned check_e3da6f85d14c_1 e :=
  allSupported_iff check_e3da6f85d14c_1 e
example : tests check_e3da6f85d14c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第一条（节选）　为了规范人力资源市场活动，促进人力资源合理流动和优化配置，建立统一开放、竞争有序的人力资源市场体系，促进就业创业，根据《中华人民共和国就业促进法》、国务院《人力资源市场暂行条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d5e7ec4a0ea_1 : Rule :=
  ⟨"规范人力资源市场活动", "促进人力资源合理流动和优化配置", ["建立统一开放、竞争有序的人力资源市场体系", "促进就业创业"], (some "根据《中华人民共和国就业促进法》、国务院《人力资源市场暂行条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0d5e7ec4a0ea_1 (e : Evidence) :
    review check_0d5e7ec4a0ea_1 e = .allSupported ↔ aligned check_0d5e7ec4a0ea_1 e :=
  allSupported_iff check_0d5e7ec4a0ea_1 e
example : tests check_0d5e7ec4a0ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第一条（节选）　为了加强人民调解工作，维护社会稳定，促进社会和谐发展，根据宪法和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f75d21c9deb_1 : Rule :=
  ⟨"加强人民调解工作", "维护社会稳定", ["促进社会和谐发展"], (some "根据宪法和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_5f75d21c9deb_1 (e : Evidence) :
    review check_5f75d21c9deb_1 e = .allSupported ↔ aligned check_5f75d21c9deb_1 e :=
  allSupported_iff check_5f75d21c9deb_1 e
example : tests check_5f75d21c9deb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第一条（节选）　为了推动和规范企业工资集体协商，促进劳动关系的和谐稳定，维护职工和企业双方合法权益，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_99a20e2e8c05_1 : Rule :=
  ⟨"推动和规范企业工资集体协商", "促进劳动关系的和谐稳定", ["维护职工和企业双方合法权益"], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_99a20e2e8c05_1 (e : Evidence) :
    review check_99a20e2e8c05_1 e = .allSupported ↔ aligned check_99a20e2e8c05_1 e :=
  allSupported_iff check_99a20e2e8c05_1 e
example : tests check_99a20e2e8c05_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第一条（节选）　为了加强体育场馆的管理，发展体育事业，增强人民体质，根据《中华人民共和国体育法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cbecf423e4da_1 : Rule :=
  ⟨"加强体育场馆的管理", "发展体育事业", ["增强人民体质"], (some "根据《中华人民共和国体育法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_cbecf423e4da_1 (e : Evidence) :
    review check_cbecf423e4da_1 e = .allSupported ↔ aligned check_cbecf423e4da_1 e :=
  allSupported_iff check_cbecf423e4da_1 e
example : tests check_cbecf423e4da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第一条（节选）　为了促进科技成果转化为现实生产力，规范科技成果转化活动，加快实施创新驱动发展战略，推动经济建设和社会发展，根据《中华人民共和国促进科技成果转化法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ca6a00e416d_1 : Rule :=
  ⟨"促进科技成果转化为现实生产力", "规范科技成果转化活动", ["加快实施创新驱动发展战略", "推动经济建设和社会发展"], (some "根据《中华人民共和国促进科技成果转化法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5ca6a00e416d_1 (e : Evidence) :
    review check_5ca6a00e416d_1 e = .allSupported ↔ aligned check_5ca6a00e416d_1 e :=
  allSupported_iff check_5ca6a00e416d_1 e
example : tests check_5ca6a00e416d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第一条（节选）　为了保障公民举报国家机关和国家工作人员违法失职行为的权利，保护举报人不被打击报复，促进廉政建设，根据宪法和法律有关规定，制定本条例。
并列立法目的与制定依据
-/
def check_b7a54b5d0b4a_1 : Rule :=
  ⟨"保障公民举报国家机关和国家工作人员违法失职行为的权利", "保护举报人不被打击报复", ["促进廉政建设"], (some "根据宪法和法律有关规定"), none⟩
theorem rule_b7a54b5d0b4a_1 (e : Evidence) :
    review check_b7a54b5d0b4a_1 e = .allSupported ↔ aligned check_b7a54b5d0b4a_1 e :=
  allSupported_iff check_b7a54b5d0b4a_1 e
example : tests check_b7a54b5d0b4a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第一条（节选）　为了促进全民健身活动开展，保障公民参加体育健身活动的合法权益，提高公民身体素质和健康水平，全面实施全民健身国家战略，推进健康陕西建设，根据《中华人民共和国体育法》、国务院《全民健身条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_754ec10b081f_1 : Rule :=
  ⟨"促进全民健身活动开展", "保障公民参加体育健身活动的合法权益", ["提高公民身体素质和健康水平", "全面实施全民健身国家战略", "推进健康陕西建设"], (some "根据《中华人民共和国体育法》、国务院《全民健身条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_754ec10b081f_1 (e : Evidence) :
    review check_754ec10b081f_1 e = .allSupported ↔ aligned check_754ec10b081f_1 e :=
  allSupported_iff check_754ec10b081f_1 e
example : tests check_754ec10b081f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第一条（节选）　为了加强公共文化服务体系建设，保障公民基本文化权益，传承中华优秀传统文化，弘扬社会主义核心价值观，增强文化自信，扎实推进全省文化建设，促进中国特色社会主义文化繁荣发展，根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4856bd18d1e6_1 : Rule :=
  ⟨"加强公共文化服务体系建设", "保障公民基本文化权益", ["传承中华优秀传统文化", "弘扬社会主义核心价值观", "增强文化自信", "扎实推进全省文化建设", "促进中国特色社会主义文化繁荣发展"], (some "根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4856bd18d1e6_1 (e : Evidence) :
    review check_4856bd18d1e6_1 e = .allSupported ↔ aligned check_4856bd18d1e6_1 e :=
  allSupported_iff check_4856bd18d1e6_1 e
example : tests check_4856bd18d1e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第一条（节选）　为了加强公路建设和管理，促进公路事业发展，适应经济社会发展需要，根据《中华人民共和国公路法》、国务院《公路安全保护条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d932bb9df816_1 : Rule :=
  ⟨"加强公路建设和管理", "促进公路事业发展", ["适应经济社会发展需要"], (some "根据《中华人民共和国公路法》、国务院《公路安全保护条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d932bb9df816_1 (e : Evidence) :
    review check_d932bb9df816_1 e = .allSupported ↔ aligned check_d932bb9df816_1 e :=
  allSupported_iff check_d932bb9df816_1 e
example : tests check_d932bb9df816_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第一条（节选）　为了积极应对人口老龄化，健全养老服务体系，满足老年人养老服务需求，促进养老服务健康发展，根据《中华人民共和国老年人权益保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a2b3d4085241_1 : Rule :=
  ⟨"积极应对人口老龄化", "健全养老服务体系", ["满足老年人养老服务需求", "促进养老服务健康发展"], (some "根据《中华人民共和国老年人权益保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a2b3d4085241_1 (e : Evidence) :
    review check_a2b3d4085241_1 e = .allSupported ↔ aligned check_a2b3d4085241_1 e :=
  allSupported_iff check_a2b3d4085241_1 e
example : tests check_a2b3d4085241_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第一条（节选）　为了加强农业机械管理，维护农业机械生产、经营和使用者的合法权益，加快发展农业机械化，促进农业和农村经济发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_711a5c838513_1 : Rule :=
  ⟨"加强农业机械管理", "维护农业机械生产、经营和使用者的合法权益", ["加快发展农业机械化", "促进农业和农村经济发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_711a5c838513_1 (e : Evidence) :
    review check_711a5c838513_1 e = .allSupported ↔ aligned check_711a5c838513_1 e :=
  allSupported_iff check_711a5c838513_1 e
example : tests check_711a5c838513_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第一条（节选）　为了加强华山风景名胜区的管理，有效保护和合理利用风景名胜资源，根据《中华人民共和国生态环境法典》、国务院《风景名胜区条例》等法律、行政法规的规定，结合华山风景名胜区实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4b4f35d218b_1 : Rule :=
  ⟨"加强华山风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据《中华人民共和国生态环境法典》、国务院《风景名胜区条例》等法律、行政法规的规定"), (some "结合华山风景名胜区实际")⟩
theorem rule_c4b4f35d218b_1 (e : Evidence) :
    review check_c4b4f35d218b_1 e = .allSupported ↔ aligned check_c4b4f35d218b_1 e :=
  allSupported_iff check_c4b4f35d218b_1 e
example : tests check_c4b4f35d218b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第一条（节选）　为了加强历史文化名城、名镇、名村的保护利用与管理，传承发展优秀历史文化遗产，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3e0ed22b841_1 : Rule :=
  ⟨"加强历史文化名城、名镇、名村的保护利用与管理", "传承发展优秀历史文化遗产", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d3e0ed22b841_1 (e : Evidence) :
    review check_d3e0ed22b841_1 e = .allSupported ↔ aligned check_d3e0ed22b841_1 e :=
  allSupported_iff check_d3e0ed22b841_1 e
example : tests check_d3e0ed22b841_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文节选
第一条（节选）　为了加强和规范市辖区、不设区的市、县人民代表大会常务委员会（以下简称县级人大常委会）街道工作委员会的工作，发展全过程人民民主，推进基层民主法治建设和基层治理现代化，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_87fbb739f86f_1 : Rule :=
  ⟨"加强和规范市辖区、不设区的市、县人民代表大会常务委员会（以下简称县级人大常委会）街道工作委员会的工作", "发展全过程人民民主", ["推进基层民主法治建设和基层治理现代化"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定"), (some "结合本省实际")⟩
theorem rule_87fbb739f86f_1 (e : Evidence) :
    review check_87fbb739f86f_1 e = .allSupported ↔ aligned check_87fbb739f86f_1 e :=
  allSupported_iff check_87fbb739f86f_1 e
example : tests check_87fbb739f86f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第一条（节选）　为了加强对古树名木的保护，推进生态文明建设，传承中华优秀传统文化，根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、国务院《古树名木保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b81869629ec6_1 : Rule :=
  ⟨"加强对古树名木的保护", "推进生态文明建设", ["传承中华优秀传统文化"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、国务院《古树名木保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b81869629ec6_1 (e : Evidence) :
    review check_b81869629ec6_1 e = .allSupported ↔ aligned check_b81869629ec6_1 e :=
  allSupported_iff check_b81869629ec6_1 e
example : tests check_b81869629ec6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第一条（节选）　为了加强对司法鉴定机构和司法鉴定人的管理，规范司法鉴定活动，促进司法公正，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_081fce7e2528_1 : Rule :=
  ⟨"加强对司法鉴定机构和司法鉴定人的管理", "规范司法鉴定活动", ["促进司法公正"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_081fce7e2528_1 (e : Evidence) :
    review check_081fce7e2528_1 e = .allSupported ↔ aligned check_081fce7e2528_1 e :=
  allSupported_iff check_081fce7e2528_1 e
example : tests check_081fce7e2528_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第一条（节选）　为了加强规范性文件备案审查工作，完善备案审查制度，根据有关法律，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_94ecc577ad9b_1 : Rule :=
  ⟨"加强规范性文件备案审查工作", "完善备案审查制度", [], (some "根据有关法律"), (some "结合本省实际")⟩
theorem rule_94ecc577ad9b_1 (e : Evidence) :
    review check_94ecc577ad9b_1 e = .allSupported ↔ aligned check_94ecc577ad9b_1 e :=
  allSupported_iff check_94ecc577ad9b_1 e
example : tests check_94ecc577ad9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第一条（节选）　为了推动中国特色哲学社会科学事业高质量发展，发挥哲学社会科学认识世界、传承文明、创新理论、咨政育人、服务社会的功能，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e73d1826ba70_1 : Rule :=
  ⟨"推动中国特色哲学社会科学事业高质量发展", "发挥哲学社会科学认识世界、传承文明、创新理论、咨政育人、服务社会的功能", [], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_e73d1826ba70_1 (e : Evidence) :
    review check_e73d1826ba70_1 e = .allSupported ↔ aligned check_e73d1826ba70_1 e :=
  allSupported_iff check_e73d1826ba70_1 e
example : tests check_e73d1826ba70_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第一条（节选）　为了保护和改善生态环境，防治固体废物污染环境，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6f3bf14badb0_1 : Rule :=
  ⟨"保护和改善生态环境", "防治固体废物污染环境", ["保障公众健康", "维护生态安全", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6f3bf14badb0_1 (e : Evidence) :
    review check_6f3bf14badb0_1 e = .allSupported ↔ aligned check_6f3bf14badb0_1 e :=
  allSupported_iff check_6f3bf14badb0_1 e
example : tests check_6f3bf14badb0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第一条（节选）　为了加强国有土地资产管理，维护土地市场秩序，促进经济建设和社会发展，根据《中华人民共和国土地管理法》、《中华人民共和国城镇国有土地使用权出让和转让暂行条例》的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_550fe6edd2e0_1 : Rule :=
  ⟨"加强国有土地资产管理", "维护土地市场秩序", ["促进经济建设和社会发展"], (some "根据《中华人民共和国土地管理法》、《中华人民共和国城镇国有土地使用权出让和转让暂行条例》的规定"), (some "结合本省实际")⟩
theorem rule_550fe6edd2e0_1 (e : Evidence) :
    review check_550fe6edd2e0_1 e = .allSupported ↔ aligned check_550fe6edd2e0_1 e :=
  allSupported_iff check_550fe6edd2e0_1 e
example : tests check_550fe6edd2e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第一条（节选）　为加强地下水保护和管理，科学合理利用地下水，实现地下水安全和可持续利用，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《地下水管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5cbe3c1717c0_1 : Rule :=
  ⟨"加强地下水保护和管理", "科学合理利用地下水", ["实现地下水安全和可持续利用"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《地下水管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5cbe3c1717c0_1 (e : Evidence) :
    review check_5cbe3c1717c0_1 e = .allSupported ↔ aligned check_5cbe3c1717c0_1 e :=
  allSupported_iff check_5cbe3c1717c0_1 e
example : tests check_5cbe3c1717c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，保证宪法、法律和行政法规的实施，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和有关法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_83bf6fcfef56_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "保证宪法、法律和行政法规的实施"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和有关法律"), (some "结合本省实际")⟩
theorem rule_83bf6fcfef56_1 (e : Evidence) :
    review check_83bf6fcfef56_1 e = .allSupported ↔ aligned check_83bf6fcfef56_1 e :=
  allSupported_iff check_83bf6fcfef56_1 e
example : tests check_83bf6fcfef56_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第一条（节选）　为了规范地方金融组织及其业务活动，加强地方金融监督管理，防范化解金融风险，维护区域金融稳定，保护金融消费者、投资者的合法权益，促进地方金融高质量发展，引导地方金融更好服务实体经济，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7c3dff007c0a_1 : Rule :=
  ⟨"规范地方金融组织及其业务活动", "加强地方金融监督管理", ["防范化解金融风险", "维护区域金融稳定", "保护金融消费者、投资者的合法权益", "促进地方金融高质量发展", "引导地方金融更好服务实体经济"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7c3dff007c0a_1 (e : Evidence) :
    review check_7c3dff007c0a_1 e = .allSupported ↔ aligned check_7c3dff007c0a_1 e :=
  allSupported_iff check_7c3dff007c0a_1 e
example : tests check_7c3dff007c0a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第一条（节选）　为了规范城乡供水用水活动，保障供水用水安全，维护供水单位和用水户的合法权益，协调发展城乡供水事业，根据《中华人民共和国水法》、国务院《城市供水条例》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d676c5667999_1 : Rule :=
  ⟨"规范城乡供水用水活动", "保障供水用水安全", ["维护供水单位和用水户的合法权益", "协调发展城乡供水事业"], (some "根据《中华人民共和国水法》、国务院《城市供水条例》"), (some "结合本省实际")⟩
theorem rule_d676c5667999_1 (e : Evidence) :
    review check_d676c5667999_1 e = .allSupported ↔ aligned check_d676c5667999_1 e :=
  allSupported_iff check_d676c5667999_1 e
example : tests check_d676c5667999_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第一条（节选）　为了科学合理地制定城乡规划，保障城乡规划的实施，促进城乡一体化发展，根据《中华人民共和国城乡规划法》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ec7ce2025d74_1 : Rule :=
  ⟨"科学合理地制定城乡规划", "保障城乡规划的实施", ["促进城乡一体化发展"], (some "根据《中华人民共和国城乡规划法》"), (some "结合本省实际")⟩
theorem rule_ec7ce2025d74_1 (e : Evidence) :
    review check_ec7ce2025d74_1 e = .allSupported ↔ aligned check_ec7ce2025d74_1 e :=
  allSupported_iff check_ec7ce2025d74_1 e
example : tests check_ec7ce2025d74_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第一条（节选）　为了加强城市市容环境卫生管理，创造良好的生活和工作环境，促进城市文明建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e08932e9c88_1 : Rule :=
  ⟨"加强城市市容环境卫生管理", "创造良好的生活和工作环境", ["促进城市文明建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2e08932e9c88_1 (e : Evidence) :
    review check_2e08932e9c88_1 e = .allSupported ↔ aligned check_2e08932e9c88_1 e :=
  allSupported_iff check_2e08932e9c88_1 e
example : tests check_2e08932e9c88_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第一条（节选）　为加强城市市政公用设施的保护和管理，发挥市政公用设施的功能，促进城市经济和社会发展，方便群众生产、生活，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_791e915abcf8_1 : Rule :=
  ⟨"加强城市市政公用设施的保护和管理", "发挥市政公用设施的功能", ["促进城市经济和社会发展", "方便群众生产、生活"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_791e915abcf8_1 (e : Evidence) :
    review check_791e915abcf8_1 e = .allSupported ↔ aligned check_791e915abcf8_1 e :=
  allSupported_iff check_791e915abcf8_1 e
example : tests check_791e915abcf8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第一条（节选）　为发展城市房地产市场，加强房地产市场管理，维护房地产权利人的合法权益，根据《中华人民共和国城市房地产管理法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_08a127f5685d_1 : Rule :=
  ⟨"发展城市房地产市场", "加强房地产市场管理", ["维护房地产权利人的合法权益"], (some "根据《中华人民共和国城市房地产管理法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_08a127f5685d_1 (e : Evidence) :
    review check_08a127f5685d_1 e = .allSupported ↔ aligned check_08a127f5685d_1 e :=
  allSupported_iff check_08a127f5685d_1 e
example : tests check_08a127f5685d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第一条（节选）　为了规范城市管理综合执法，提高城市管理和公共服务水平，保障公民、法人和其他组织的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_472d861e4bd9_1 : Rule :=
  ⟨"规范城市管理综合执法", "提高城市管理和公共服务水平", ["保障公民、法人和其他组织的合法权益"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_472d861e4bd9_1 (e : Evidence) :
    review check_472d861e4bd9_1 e = .allSupported ↔ aligned check_472d861e4bd9_1 e :=
  allSupported_iff check_472d861e4bd9_1 e
example : tests check_472d861e4bd9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第一条（节选）　为了加强数据资源管理，规范数据处理活动，保障数据安全，促进大数据在经济发展、民生改善、社会治理中的应用，加快数字陕西建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_81c10b79a073_1 : Rule :=
  ⟨"加强数据资源管理", "规范数据处理活动", ["保障数据安全", "促进大数据在经济发展、民生改善、社会治理中的应用", "加快数字陕西建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_81c10b79a073_1 (e : Evidence) :
    review check_81c10b79a073_1 e = .allSupported ↔ aligned check_81c10b79a073_1 e :=
  allSupported_iff check_81c10b79a073_1 e
example : tests check_81c10b79a073_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第一条（节选）　为防治大气污染，改善大气环境质量，保障公众健康和生态环境权益，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_580eaeaf8397_1 : Rule :=
  ⟨"防治大气污染", "改善大气环境质量", ["保障公众健康和生态环境权益", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_580eaeaf8397_1 (e : Evidence) :
    review check_580eaeaf8397_1 e = .allSupported ↔ aligned check_580eaeaf8397_1 e :=
  allSupported_iff check_580eaeaf8397_1 e
example : tests check_580eaeaf8397_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a97f9804cb12_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a97f9804cb12_1 (e : Evidence) :
    review check_a97f9804cb12_1 e = .allSupported ↔ aligned check_a97f9804cb12_1 e :=
  allSupported_iff check_a97f9804cb12_1 e
example : tests check_a97f9804cb12_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第一条（节选）　为加强农业技术推广工作，加快农业科研成果和实用技术的普及应用，促进农业发展，根据《中华人民共和国农业法》和《中华人民共和国农业技术推广法》的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_62363bf19671_1 : Rule :=
  ⟨"加强农业技术推广工作", "加快农业科研成果和实用技术的普及应用", ["促进农业发展"], (some "根据《中华人民共和国农业法》和《中华人民共和国农业技术推广法》的规定"), (some "结合本省实际")⟩
theorem rule_62363bf19671_1 (e : Evidence) :
    review check_62363bf19671_1 e = .allSupported ↔ aligned check_62363bf19671_1 e :=
  allSupported_iff check_62363bf19671_1 e
example : tests check_62363bf19671_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第一条（节选）　为了加强城市居民委员会的建设，充分发挥居民委员会的自治作用，促进城市基层社会主义民主和城市社会主义物质文明、精神文明建设的发展，根据《中华人民共和国城市居民委员会组织法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_2d59d7ef1b29_1 : Rule :=
  ⟨"加强城市居民委员会的建设", "充分发挥居民委员会的自治作用", ["促进城市基层社会主义民主和城市社会主义物质文明、精神文明建设的发展"], (some "根据《中华人民共和国城市居民委员会组织法》"), (some "结合本省实际")⟩
theorem rule_2d59d7ef1b29_1 (e : Evidence) :
    review check_2d59d7ef1b29_1 e = .allSupported ↔ aligned check_2d59d7ef1b29_1 e :=
  allSupported_iff check_2d59d7ef1b29_1 e
example : tests check_2d59d7ef1b29_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第一条（节选）　为了实施《中华人民共和国慈善法》，规范慈善活动，保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益，结合本省实际，制定本办法。
并列立法目的及地方背景
-/
def check_ede803ddb212_1 : Rule :=
  ⟨"实施《中华人民共和国慈善法》", "规范慈善活动", ["保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益"], none, (some "结合本省实际")⟩
theorem rule_ede803ddb212_1 (e : Evidence) :
    review check_ede803ddb212_1 e = .allSupported ↔ aligned check_ede803ddb212_1 e :=
  allSupported_iff check_ede803ddb212_1 e
example : tests check_ede803ddb212_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第一条（节选）　为了弘扬人道、博爱、奉献的红十字精神，保护人的生命和健康，维护人的尊严，保障和规范红十字会依法履行职责，促进红十字事业发展，根据《中华人民共和国红十字会法》等法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_16098ed68b90_1 : Rule :=
  ⟨"弘扬人道、博爱、奉献的红十字精神", "保护人的生命和健康", ["维护人的尊严", "保障和规范红十字会依法履行职责", "促进红十字事业发展"], (some "根据《中华人民共和国红十字会法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_16098ed68b90_1 (e : Evidence) :
    review check_16098ed68b90_1 e = .allSupported ↔ aligned check_16098ed68b90_1 e :=
  allSupported_iff check_16098ed68b90_1 e
example : tests check_16098ed68b90_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第一条（节选）　为了实施《中华人民共和国集会游行示威法》（以下简称《集会游行示威法》），保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序，结合本省实际情况，制定本办法。
并列立法目的及地方背景
-/
def check_a67d45cffd37_1 : Rule :=
  ⟨"实施《中华人民共和国集会游行示威法》（以下简称《集会游行示威法》）", "保障公民依法行使集会、游行、示威的权利", ["维护社会安定和公共秩序"], none, (some "结合本省实际情况")⟩
theorem rule_a67d45cffd37_1 (e : Evidence) :
    review check_a67d45cffd37_1 e = .allSupported ↔ aligned check_a67d45cffd37_1 e :=
  allSupported_iff check_a67d45cffd37_1 e
example : tests check_a67d45cffd37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第一条（节选）　为了保护和培育林草植被，维护生态安全，实现经济社会和生态环境的持续协调发展，根据《中华人民共和国森林法》《中华人民共和国草原法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_75cde207c4a6_1 : Rule :=
  ⟨"保护和培育林草植被", "维护生态安全", ["实现经济社会和生态环境的持续协调发展"], (some "根据《中华人民共和国森林法》《中华人民共和国草原法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_75cde207c4a6_1 (e : Evidence) :
    review check_75cde207c4a6_1 e = .allSupported ↔ aligned check_75cde207c4a6_1 e :=
  allSupported_iff check_75cde207c4a6_1 e
example : tests check_75cde207c4a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第一条（节选）　为了保障和规范工会劳动法律监督，维护职工合法权益，构建和谐劳动关系，根据《中华人民共和国工会法》、《中华人民共和国劳动法》、《中华人民共和国劳动合同法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_30978083a6d0_1 : Rule :=
  ⟨"保障和规范工会劳动法律监督", "维护职工合法权益", ["构建和谐劳动关系"], (some "根据《中华人民共和国工会法》、《中华人民共和国劳动法》、《中华人民共和国劳动合同法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_30978083a6d0_1 (e : Evidence) :
    review check_30978083a6d0_1 e = .allSupported ↔ aligned check_30978083a6d0_1 e :=
  allSupported_iff check_30978083a6d0_1 e
example : tests check_30978083a6d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第一条（节选）　为了加强延安革命旧址的保护，发挥革命旧址在传承红色基因、弘扬延安精神、培育和践行社会主义核心价值观中的作用，根据《中华人民共和国文物保护法》和有关法律、行政法规，制定本条例。
并列立法目的与制定依据
-/
def check_d3a5f625d69f_1 : Rule :=
  ⟨"加强延安革命旧址的保护", "发挥革命旧址在传承红色基因、弘扬延安精神、培育和践行社会主义核心价值观中的作用", [], (some "根据《中华人民共和国文物保护法》和有关法律、行政法规"), none⟩
theorem rule_d3a5f625d69f_1 (e : Evidence) :
    review check_d3a5f625d69f_1 e = .allSupported ↔ aligned check_d3a5f625d69f_1 e :=
  allSupported_iff check_d3a5f625d69f_1 e
example : tests check_d3a5f625d69f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第一条（节选）　为了发展和规范本省的建筑市场，维护建筑市场秩序，保证建设工程质量，保护建筑产品交易活动当事人的合法权益，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7e62a9b07b49_1 : Rule :=
  ⟨"发展和规范本省的建筑市场", "维护建筑市场秩序", ["保证建设工程质量", "保护建筑产品交易活动当事人的合法权益"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_7e62a9b07b49_1 (e : Evidence) :
    review check_7e62a9b07b49_1 e = .allSupported ↔ aligned check_7e62a9b07b49_1 e :=
  allSupported_iff check_7e62a9b07b49_1 e
example : tests check_7e62a9b07b49_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第一条（节选）　为了保证建设工程质量，加强建设工程安全生产监督管理，保护人民生命和财产安全，根据《中华人民共和国建筑法》和国务院《建设工程质量管理条例》《建设工程安全生产管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_942a65b11222_1 : Rule :=
  ⟨"保证建设工程质量", "加强建设工程安全生产监督管理", ["保护人民生命和财产安全"], (some "根据《中华人民共和国建筑法》和国务院《建设工程质量管理条例》《建设工程安全生产管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_942a65b11222_1 (e : Evidence) :
    review check_942a65b11222_1 e = .allSupported ↔ aligned check_942a65b11222_1 e :=
  allSupported_iff check_942a65b11222_1 e
example : tests check_942a65b11222_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第一条（节选）　为了促进循环经济发展，减少资源消耗和废物产生，提高资源利用效率，保护和改善环境，加快转变经济发展方式，建设资源节约型、环境友好型社会，实现全面协调可持续发展，根据《中华人民共和国循环经济促进法》及有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d8e0b707c23_1 : Rule :=
  ⟨"促进循环经济发展", "减少资源消耗和废物产生", ["提高资源利用效率", "保护和改善环境", "加快转变经济发展方式", "建设资源节约型、环境友好型社会", "实现全面协调可持续发展"], (some "根据《中华人民共和国循环经济促进法》及有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3d8e0b707c23_1 (e : Evidence) :
    review check_3d8e0b707c23_1 e = .allSupported ↔ aligned check_3d8e0b707c23_1 e :=
  allSupported_iff check_3d8e0b707c23_1 e
example : tests check_3d8e0b707c23_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第一条（节选）　为了发展应用新型墙体材料，促进资源综合利用，保护土地资源和生态环境，根据《中华人民共和国循环经济促进法》及相关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0dc05f45e9b9_1 : Rule :=
  ⟨"发展应用新型墙体材料", "促进资源综合利用", ["保护土地资源和生态环境"], (some "根据《中华人民共和国循环经济促进法》及相关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0dc05f45e9b9_1 (e : Evidence) :
    review check_0dc05f45e9b9_1 e = .allSupported ↔ aligned check_0dc05f45e9b9_1 e :=
  allSupported_iff check_0dc05f45e9b9_1 e
example : tests check_0dc05f45e9b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第一条（节选）　为保障旅游者和旅游经营者的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_115f71d614de_1 : Rule :=
  ⟨"保障旅游者和旅游经营者的合法权益", "规范旅游市场秩序", ["保护和合理利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_115f71d614de_1 (e : Evidence) :
    review check_115f71d614de_1 e = .allSupported ↔ aligned check_115f71d614de_1 e :=
  allSupported_iff check_115f71d614de_1 e
example : tests check_115f71d614de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第一条（节选）　为了加强无线电管理，维护空中电波秩序，有效开发、利用和保护无线电频谱资源，保证无线电业务正常进行，服务经济和社会高质量发展，保障国家安全、公共安全和公民生命财产安全，根据《中华人民共和国无线电管理条例》等有关法律和行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b73e7fdc556_1 : Rule :=
  ⟨"加强无线电管理", "维护空中电波秩序", ["有效开发、利用和保护无线电频谱资源", "保证无线电业务正常进行", "服务经济和社会高质量发展", "保障国家安全、公共安全和公民生命财产安全"], (some "根据《中华人民共和国无线电管理条例》等有关法律和行政法规"), (some "结合本省实际")⟩
theorem rule_7b73e7fdc556_1 (e : Evidence) :
    review check_7b73e7fdc556_1 e = .allSupported ↔ aligned check_7b73e7fdc556_1 e :=
  allSupported_iff check_7b73e7fdc556_1 e
example : tests check_7b73e7fdc556_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第一条（节选）　为了规范和加强机关运行保障工作，提升保障服务效能，建设节约型机关，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c400b3f14503_1 : Rule :=
  ⟨"规范和加强机关运行保障工作", "提升保障服务效能", ["建设节约型机关"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c400b3f14503_1 (e : Evidence) :
    review check_c400b3f14503_1 e = .allSupported ↔ aligned check_c400b3f14503_1 e :=
  allSupported_iff check_c400b3f14503_1 e
example : tests check_c400b3f14503_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第一条（节选）　为了规范果业生产及其相关活动，维护果农权益，提高果品质量安全，促进果业可持续发展，根据国家有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b0d0a0fc89a5_1 : Rule :=
  ⟨"规范果业生产及其相关活动", "维护果农权益", ["提高果品质量安全", "促进果业可持续发展"], (some "根据国家有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b0d0a0fc89a5_1 (e : Evidence) :
    review check_b0d0a0fc89a5_1 e = .allSupported ↔ aligned check_b0d0a0fc89a5_1 e :=
  allSupported_iff check_b0d0a0fc89a5_1 e
example : tests check_b0d0a0fc89a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第一条（节选）　为了加强标准化工作，提升产品和服务质量，促进科学技术进步，保障人身健康和生命财产安全，维护国家安全、生态环境安全，推动高质量发展，根据《中华人民共和国标准化法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_68fd06760ad0_1 : Rule :=
  ⟨"加强标准化工作", "提升产品和服务质量", ["促进科学技术进步", "保障人身健康和生命财产安全", "维护国家安全、生态环境安全", "推动高质量发展"], (some "根据《中华人民共和国标准化法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_68fd06760ad0_1 (e : Evidence) :
    review check_68fd06760ad0_1 e = .allSupported ↔ aligned check_68fd06760ad0_1 e :=
  allSupported_iff check_68fd06760ad0_1 e
example : tests check_68fd06760ad0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第一条（节选）　为了规范森林公园管理，保护、培育与合理利用森林风景资源，促进森林生态旅游发展，根据《中华人民共和国森林法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_47c4715ba7f8_1 : Rule :=
  ⟨"规范森林公园管理", "保护、培育与合理利用森林风景资源", ["促进森林生态旅游发展"], (some "根据《中华人民共和国森林法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_47c4715ba7f8_1 (e : Evidence) :
    review check_47c4715ba7f8_1 e = .allSupported ↔ aligned check_47c4715ba7f8_1 e :=
  allSupported_iff check_47c4715ba7f8_1 e
example : tests check_47c4715ba7f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第一条（节选）　为促进民办教育事业的健康发展，维护民办学校和受教育者的合法权益，根据《中华人民共和国民办教育促进法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_87562f6119c7_1 : Rule :=
  ⟨"促进民办教育事业的健康发展", "维护民办学校和受教育者的合法权益", [], (some "根据《中华人民共和国民办教育促进法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_87562f6119c7_1 (e : Evidence) :
    review check_87562f6119c7_1 e = .allSupported ↔ aligned check_87562f6119c7_1 e :=
  allSupported_iff check_87562f6119c7_1 e
example : tests check_87562f6119c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第一条（节选）　为了规范和促进民生实事项目人大代表票决制工作，提升民生实事项目决策的科学性和民主性，保障人民群众的知情权、参与权、监督权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律、法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_5eb254539494_1 : Rule :=
  ⟨"规范和促进民生实事项目人大代表票决制工作", "提升民生实事项目决策的科学性和民主性", ["保障人民群众的知情权、参与权、监督权"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_5eb254539494_1 (e : Evidence) :
    review check_5eb254539494_1 e = .allSupported ↔ aligned check_5eb254539494_1 e :=
  allSupported_iff check_5eb254539494_1 e
example : tests check_5eb254539494_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第一条（节选）　为了推动民用建筑节能与绿色发展，促进建筑领域节能降碳，提升人居环境质量，根据《中华人民共和国建筑法》、《中华人民共和国节约能源法》、国务院《民用建筑节能条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_60dc079f50f2_1 : Rule :=
  ⟨"推动民用建筑节能与绿色发展", "促进建筑领域节能降碳", ["提升人居环境质量"], (some "根据《中华人民共和国建筑法》、《中华人民共和国节约能源法》、国务院《民用建筑节能条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_60dc079f50f2_1 (e : Evidence) :
    review check_60dc079f50f2_1 e = .allSupported ↔ aligned check_60dc079f50f2_1 e :=
  allSupported_iff check_60dc079f50f2_1 e
example : tests check_60dc079f50f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第一条（节选）　为了有效保护和合理利用气候资源，满足公众对优美生态环境的需要，促进生态文明建设和经济高质量发展，根据《中华人民共和国气象法》、《中华人民共和国可再生能源法》、国务院《气象灾害防御条例》等法律、行政法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d97334135891_1 : Rule :=
  ⟨"有效保护和合理利用气候资源", "满足公众对优美生态环境的需要", ["促进生态文明建设和经济高质量发展"], (some "根据《中华人民共和国气象法》、《中华人民共和国可再生能源法》、国务院《气象灾害防御条例》等法律、行政法规规定"), (some "结合本省实际")⟩
theorem rule_d97334135891_1 (e : Evidence) :
    review check_d97334135891_1 e = .allSupported ↔ aligned check_d97334135891_1 e :=
  allSupported_iff check_d97334135891_1 e
example : tests check_d97334135891_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第一条（节选）　为了规范气象探测、预报和服务活动，提高防御气象灾害与合理开发利用和保护气候资源的能力，促进本省气象事业发展，根据《中华人民共和国气象法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b8f78d49542e_1 : Rule :=
  ⟨"规范气象探测、预报和服务活动", "提高防御气象灾害与合理开发利用和保护气候资源的能力", ["促进本省气象事业发展"], (some "根据《中华人民共和国气象法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_b8f78d49542e_1 (e : Evidence) :
    review check_b8f78d49542e_1 e = .allSupported ↔ aligned check_b8f78d49542e_1 e :=
  allSupported_iff check_b8f78d49542e_1 e
example : tests check_b8f78d49542e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第一条（节选）　为了加强水工程管理和保护，保障经济建设和人民生命财产安全，充分发挥水工程的综合效益，根据《中华人民共和国水法》和有关行政法规的规定，制定本条例。
并列立法目的与制定依据
-/
def check_7b5cea3799a4_1 : Rule :=
  ⟨"加强水工程管理和保护", "保障经济建设和人民生命财产安全", ["充分发挥水工程的综合效益"], (some "根据《中华人民共和国水法》和有关行政法规的规定"), none⟩
theorem rule_7b5cea3799a4_1 (e : Evidence) :
    review check_7b5cea3799a4_1 e = .allSupported ↔ aligned check_7b5cea3799a4_1 e :=
  allSupported_iff check_7b5cea3799a4_1 e
example : tests check_7b5cea3799a4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第一条（节选）　为了加强水路交通管理，维护水路交通秩序，保障水路交通运输的安全、畅通，促进水路交通事业的发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a6d80b280cc_1 : Rule :=
  ⟨"加强水路交通管理", "维护水路交通秩序", ["保障水路交通运输的安全、畅通", "促进水路交通事业的发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6a6d80b280cc_1 (e : Evidence) :
    review check_6a6d80b280cc_1 e = .allSupported ↔ aligned check_6a6d80b280cc_1 e :=
  allSupported_iff check_6a6d80b280cc_1 e
example : tests check_6a6d80b280cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第一条（节选）　为了防治汉江、丹江流域水污染，保护和改善水生态、水环境，保障供水水质安全，促进区域经济可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_57107dad1d56_1 : Rule :=
  ⟨"防治汉江、丹江流域水污染", "保护和改善水生态、水环境", ["保障供水水质安全", "促进区域经济可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_57107dad1d56_1 (e : Evidence) :
    review check_57107dad1d56_1 e = .allSupported ↔ aligned check_57107dad1d56_1 e :=
  allSupported_iff check_57107dad1d56_1 e
example : tests check_57107dad1d56_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第一条（节选）　为加强河道管理，确保河道行洪畅通和工程安全完整，发挥河道的综合效益，根据《中华人民共和国水法》、《中华人民共和国河道管理条例》及有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ad3c0fecc48_1 : Rule :=
  ⟨"加强河道管理", "确保河道行洪畅通和工程安全完整", ["发挥河道的综合效益"], (some "根据《中华人民共和国水法》、《中华人民共和国河道管理条例》及有关法律、法规"), (some "结合本省实际")⟩
theorem rule_5ad3c0fecc48_1 (e : Evidence) :
    review check_5ad3c0fecc48_1 e = .allSupported ↔ aligned check_5ad3c0fecc48_1 e :=
  allSupported_iff check_5ad3c0fecc48_1 e
example : tests check_5ad3c0fecc48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第一条（节选）　为了规范法制宣传教育活动，增强公民的法制观念和法律意识，全面推进各项事业的依法治理，根据宪法和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c5a4f7aee71e_1 : Rule :=
  ⟨"规范法制宣传教育活动", "增强公民的法制观念和法律意识", ["全面推进各项事业的依法治理"], (some "根据宪法和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_c5a4f7aee71e_1 (e : Evidence) :
    review check_c5a4f7aee71e_1 e = .allSupported ↔ aligned check_c5a4f7aee71e_1 e :=
  allSupported_iff check_c5a4f7aee71e_1 e
example : tests check_c5a4f7aee71e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2567c2f6331b_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["保障法律正确实施", "维护社会公平正义"], (some "根据《中华人民共和国法律援助法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2567c2f6331b_1 (e : Evidence) :
    review check_2567c2f6331b_1 e = .allSupported ↔ aligned check_2567c2f6331b_1 e :=
  allSupported_iff check_2567c2f6331b_1 e
example : tests check_2567c2f6331b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第一条（节选）　为了保护消费者的合法权益，维护社会经济秩序，根据《中华人民共和国消费者权益保护法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_79513a30ca8f_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", [], (some "根据《中华人民共和国消费者权益保护法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_79513a30ca8f_1 (e : Evidence) :
    review check_79513a30ca8f_1 e = .allSupported ↔ aligned check_79513a30ca8f_1 e :=
  allSupported_iff check_79513a30ca8f_1 e
example : tests check_79513a30ca8f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a983eb2c3aed_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a983eb2c3aed_1 (e : Evidence) :
    review check_a983eb2c3aed_1 e = .allSupported ↔ aligned check_a983eb2c3aed_1 e :=
  allSupported_iff check_a983eb2c3aed_1 e
example : tests check_a983eb2c3aed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第一条（节选）　为了规范涉案财物价格认定工作，保障纪检监察、司法和行政执法等案件办理的顺利进行，维护公共利益，保护自然人、法人和非法人组织的合法权益，根据《中华人民共和国价格法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9667a1721f6c_1 : Rule :=
  ⟨"规范涉案财物价格认定工作", "保障纪检监察、司法和行政执法等案件办理的顺利进行", ["维护公共利益", "保护自然人、法人和非法人组织的合法权益"], (some "根据《中华人民共和国价格法》等有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_9667a1721f6c_1 (e : Evidence) :
    review check_9667a1721f6c_1 e = .allSupported ↔ aligned check_9667a1721f6c_1 e :=
  allSupported_iff check_9667a1721f6c_1 e
example : tests check_9667a1721f6c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第一条（节选）　为了加强渭河流域生态环境保护和治理，防治水灾害和水污染，推进水资源节约集约利用，改善水环境，保障水安全，推动高质量发展，保护传承弘扬渭河流域文化，根据《中华人民共和国生态环境法典》、《中华人民共和国黄河保护法》、《中华人民共和国水法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_872bf1468634_1 : Rule :=
  ⟨"加强渭河流域生态环境保护和治理", "防治水灾害和水污染", ["推进水资源节约集约利用", "改善水环境", "保障水安全", "推动高质量发展", "保护传承弘扬渭河流域文化"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国黄河保护法》、《中华人民共和国水法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_872bf1468634_1 (e : Evidence) :
    review check_872bf1468634_1 e = .allSupported ↔ aligned check_872bf1468634_1 e :=
  allSupported_iff check_872bf1468634_1 e
example : tests check_872bf1468634_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第一条（节选）　为了预防和治理煤炭、石油、天然气开发造成的生态破坏和环境污染，保护和改善生态环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_92a292533651_1 : Rule :=
  ⟨"预防和治理煤炭、石油、天然气开发造成的生态破坏和环境污染", "保护和改善生态环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_92a292533651_1 (e : Evidence) :
    review check_92a292533651_1 e = .allSupported ↔ aligned check_92a292533651_1 e :=
  allSupported_iff check_92a292533651_1 e
example : tests check_92a292533651_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第一条（节选）　为了加强燃气管理，保障公民生命财产安全和社会公共安全，维护燃气用户和燃气企业的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a07a741cbbe_1 : Rule :=
  ⟨"加强燃气管理", "保障公民生命财产安全和社会公共安全", ["维护燃气用户和燃气企业的合法权益"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5a07a741cbbe_1 (e : Evidence) :
    review check_5a07a741cbbe_1 e = .allSupported ↔ aligned check_5a07a741cbbe_1 e :=
  allSupported_iff check_5a07a741cbbe_1 e
example : tests check_5a07a741cbbe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第一条（节选）　为加强爱国卫生工作，提高社会卫生水平，保障人民健康，促进社会主义物质文明和精神文明建设，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac633ebc2004_1 : Rule :=
  ⟨"加强爱国卫生工作", "提高社会卫生水平", ["保障人民健康", "促进社会主义物质文明和精神文明建设"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_ac633ebc2004_1 (e : Evidence) :
    review check_ac633ebc2004_1 e = .allSupported ↔ aligned check_ac633ebc2004_1 e :=
  allSupported_iff check_ac633ebc2004_1 e
example : tests check_ac633ebc2004_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第一条（节选）　为了构建党建引领社区治理框架下的物业服务管理体系，促进和谐社区建设，规范物业服务管理活动，维护业主和物业服务人的合法权益，根据《中华人民共和国民法典》、国务院《物业管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8fbd45f5ed53_1 : Rule :=
  ⟨"构建党建引领社区治理框架下的物业服务管理体系", "促进和谐社区建设", ["规范物业服务管理活动", "维护业主和物业服务人的合法权益"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8fbd45f5ed53_1 (e : Evidence) :
    review check_8fbd45f5ed53_1 e = .allSupported ↔ aligned check_8fbd45f5ed53_1 e :=
  allSupported_iff check_8fbd45f5ed53_1 e
example : tests check_8fbd45f5ed53_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第一条（节选）　为了加强特种设备的安全监察，预防和减少事故，保障人民群众生命财产安全，根据《中华人民共和国特种设备安全法》和国务院《特种设备安全监察条例》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d63188a0bfd_1 : Rule :=
  ⟨"加强特种设备的安全监察", "预防和减少事故", ["保障人民群众生命财产安全"], (some "根据《中华人民共和国特种设备安全法》和国务院《特种设备安全监察条例》"), (some "结合本省实际")⟩
theorem rule_0d63188a0bfd_1 (e : Evidence) :
    review check_0d63188a0bfd_1 e = .allSupported ↔ aligned check_0d63188a0bfd_1 e :=
  allSupported_iff check_0d63188a0bfd_1 e
example : tests check_0d63188a0bfd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第一条（节选）　为了规范和促进现代农业园区科学发展，发挥现代农业园区的示范引领作用，保护和合理利用土地资源,推进农业增效、农民增收、农村繁荣，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_959e08de7261_1 : Rule :=
  ⟨"规范和促进现代农业园区科学发展", "发挥现代农业园区的示范引领作用", ["保护和合理利用土地资源,推进农业增效、农民增收、农村繁荣"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_959e08de7261_1 (e : Evidence) :
    review check_959e08de7261_1 e = .allSupported ↔ aligned check_959e08de7261_1 e :=
  allSupported_iff check_959e08de7261_1 e
example : tests check_959e08de7261_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c4495325ef9_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8c4495325ef9_1 (e : Evidence) :
    review check_8c4495325ef9_1 e = .allSupported ↔ aligned check_8c4495325ef9_1 e :=
  allSupported_iff check_8c4495325ef9_1 e
example : tests check_8c4495325ef9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第一条（节选）　为了保护电力设施,预防和制止窃电行为,保障电力生产和运行安全及正常的供用电秩序，维护电力企业和用户的合法权益，根据《中华人民共和国电力法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4fd6db380f87_1 : Rule :=
  ⟨"保护电力设施,预防和制止窃电行为,保障电力生产和运行安全及正常的供用电秩序", "维护电力企业和用户的合法权益", [], (some "根据《中华人民共和国电力法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4fd6db380f87_1 (e : Evidence) :
    review check_4fd6db380f87_1 e = .allSupported ↔ aligned check_4fd6db380f87_1 e :=
  allSupported_iff check_4fd6db380f87_1 e
example : tests check_4fd6db380f87_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第一条（节选）　为了全面加强知识产权保护，激发社会创新活力，推动知识产权强省建设，促进陕西高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4c67cd539f8b_1 : Rule :=
  ⟨"全面加强知识产权保护", "激发社会创新活力", ["推动知识产权强省建设", "促进陕西高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4c67cd539f8b_1 (e : Evidence) :
    review check_4c67cd539f8b_1 e = .allSupported ↔ aligned check_4c67cd539f8b_1 e :=
  allSupported_iff check_4c67cd539f8b_1 e
example : tests check_4c67cd539f8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第一条（节选）　为了加强矿产资源的勘查、开发利用和保护工作，促进矿业发展，保障经济建设和社会发展的当前和长远的需要，根据《中华人民共和国矿产资源法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eca64a133a9b_1 : Rule :=
  ⟨"加强矿产资源的勘查、开发利用和保护工作", "促进矿业发展", ["保障经济建设和社会发展的当前和长远的需要"], (some "根据《中华人民共和国矿产资源法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_eca64a133a9b_1 (e : Evidence) :
    review check_eca64a133a9b_1 e = .allSupported ↔ aligned check_eca64a133a9b_1 e :=
  allSupported_iff check_eca64a133a9b_1 e
example : tests check_eca64a133a9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第一条（节选）　为了实施科教兴陕战略，加强科学技术普及工作，提高公民科学文化素质，推动经济发展和社会进步，根据《中华人民共和国科学技术进步法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e3264b2340ff_1 : Rule :=
  ⟨"实施科教兴陕战略", "加强科学技术普及工作", ["提高公民科学文化素质", "推动经济发展和社会进步"], (some "根据《中华人民共和国科学技术进步法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_e3264b2340ff_1 (e : Evidence) :
    review check_e3264b2340ff_1 e = .allSupported ↔ aligned check_e3264b2340ff_1 e :=
  allSupported_iff check_e3264b2340ff_1 e
example : tests check_e3264b2340ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第一条（节选）　为了全面促进科学技术进步，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，促进科技成果向现实生产力转化，推动科技创新支撑和引领经济社会发展，全面建设科技强省，根据《中华人民共和国科学技术进步法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_44af9bd304ee_1 : Rule :=
  ⟨"全面促进科学技术进步", "发挥科学技术第一生产力、创新第一动力、人才第一资源的作用", ["促进科技成果向现实生产力转化", "推动科技创新支撑和引领经济社会发展", "全面建设科技强省"], (some "根据《中华人民共和国科学技术进步法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_44af9bd304ee_1 (e : Evidence) :
    review check_44af9bd304ee_1 e = .allSupported ↔ aligned check_44af9bd304ee_1 e :=
  allSupported_iff check_44af9bd304ee_1 e
example : tests check_44af9bd304ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第一条（节选）　为了保护传承发展秦腔艺术，弘扬中华优秀传统文化，服务社会主义精神文明建设，坚定文化自信，根据《中华人民共和国非物质文化遗产法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4bf013a2fbe_1 : Rule :=
  ⟨"保护传承发展秦腔艺术", "弘扬中华优秀传统文化", ["服务社会主义精神文明建设", "坚定文化自信"], (some "根据《中华人民共和国非物质文化遗产法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e4bf013a2fbe_1 (e : Evidence) :
    review check_e4bf013a2fbe_1 e = .allSupported ↔ aligned check_e4bf013a2fbe_1 e :=
  allSupported_iff check_e4bf013a2fbe_1 e
example : tests check_e4bf013a2fbe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第一条（节选）　为了加强水资源节约集约利用，保障水安全，促进生态文明建设和经济社会高质量发展，根据《中华人民共和国水法》、国务院《节约用水条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d0ebfe740a93_1 : Rule :=
  ⟨"加强水资源节约集约利用", "保障水安全", ["促进生态文明建设和经济社会高质量发展"], (some "根据《中华人民共和国水法》、国务院《节约用水条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d0ebfe740a93_1 (e : Evidence) :
    review check_d0ebfe740a93_1 e = .allSupported ↔ aligned check_d0ebfe740a93_1 e :=
  allSupported_iff check_d0ebfe740a93_1 e
example : tests check_d0ebfe740a93_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第一条（节选）　为了推进全社会节约能源，提高能源利用效率，保护和改善环境，促进经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4c1341e9c87e_1 : Rule :=
  ⟨"推进全社会节约能源", "提高能源利用效率", ["保护和改善环境", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4c1341e9c87e_1 (e : Evidence) :
    review check_4c1341e9c87e_1 e = .allSupported ↔ aligned check_4c1341e9c87e_1 e :=
  allSupported_iff check_4c1341e9c87e_1 e
example : tests check_4c1341e9c87e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第一条（节选）　为了加强行政执法监督工作，推进严格规范公正文明执法，保障公民、法人和其他组织的合法权益，促进依法行政和法治政府建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、行政法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a14496b584e_1 : Rule :=
  ⟨"加强行政执法监督工作", "推进严格规范公正文明执法", ["保障公民、法人和其他组织的合法权益", "促进依法行政和法治政府建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、行政法规规定"), (some "结合本省实际")⟩
theorem rule_7a14496b584e_1 (e : Evidence) :
    review check_7a14496b584e_1 e = .allSupported ↔ aligned check_7a14496b584e_1 e :=
  allSupported_iff check_7a14496b584e_1 e
example : tests check_7a14496b584e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第一条（节选）　为加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，维护生产者、经营者、消费者的合法权益，根据《中华人民共和国计量法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8f2b8b2069c3_1 : Rule :=
  ⟨"加强计量监督管理", "保障国家计量单位制的统一和量值的准确可靠", ["维护生产者、经营者、消费者的合法权益"], (some "根据《中华人民共和国计量法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_8f2b8b2069c3_1 (e : Evidence) :
    review check_8f2b8b2069c3_1 e = .allSupported ↔ aligned check_8f2b8b2069c3_1 e :=
  allSupported_iff check_8f2b8b2069c3_1 e
example : tests check_8f2b8b2069c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第一条（节选）　为了加强对质量检验机构和质量检验的监督管理，规范检验市场，提高检验服务水平，根据《中华人民共和国计量法》、《中华人民共和国标准化法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_de5a51cdc7f9_1 : Rule :=
  ⟨"加强对质量检验机构和质量检验的监督管理", "规范检验市场", ["提高检验服务水平"], (some "根据《中华人民共和国计量法》、《中华人民共和国标准化法》等法律法规"), (some "结合本省实际")⟩
theorem rule_de5a51cdc7f9_1 (e : Evidence) :
    review check_de5a51cdc7f9_1 e = .allSupported ↔ aligned check_de5a51cdc7f9_1 e :=
  allSupported_iff check_de5a51cdc7f9_1 e
example : tests check_de5a51cdc7f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全，保护公民通信自由和通信秘密，维护用户和邮政企业、快递企业的合法权益，促进邮政业健康发展，适应经济社会发展和人民生活需要，根据《中华人民共和国邮政法》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1dd78c77459d_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护邮政通信与信息安全", "保护公民通信自由和通信秘密", "维护用户和邮政企业、快递企业的合法权益", "促进邮政业健康发展", "适应经济社会发展和人民生活需要"], (some "根据《中华人民共和国邮政法》"), (some "结合本省实际")⟩
theorem rule_1dd78c77459d_1 (e : Evidence) :
    review check_1dd78c77459d_1 e = .allSupported ↔ aligned check_1dd78c77459d_1 e :=
  allSupported_iff check_1dd78c77459d_1 e
example : tests check_1dd78c77459d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强非物质文化遗产保护、保存工作，根据《中华人民共和国非物质文化遗产法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cd97ca87bbe7_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强非物质文化遗产保护、保存工作", [], (some "根据《中华人民共和国非物质文化遗产法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_cd97ca87bbe7_1 (e : Evidence) :
    review check_cd97ca87bbe7_1 e = .allSupported ↔ aligned check_cd97ca87bbe7_1 e :=
  allSupported_iff check_cd97ca87bbe7_1 e
example : tests check_cd97ca87bbe7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第一条（节选）　为加强风景名胜区管理，有效保护和合理利用风景名胜资源，根据《中华人民共和国生态环境法典》、国务院《风景名胜区条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d47ff023e80b_1 : Rule :=
  ⟨"加强风景名胜区管理", "有效保护和合理利用风景名胜资源", [], (some "根据《中华人民共和国生态环境法典》、国务院《风景名胜区条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d47ff023e80b_1 (e : Evidence) :
    review check_d47ff023e80b_1 e = .allSupported ↔ aligned check_d47ff023e80b_1 e :=
  allSupported_iff check_d47ff023e80b_1 e
example : tests check_d47ff023e80b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全和公众健康，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》及其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d6822fc71dd_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全和公众健康", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》及其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_0d6822fc71dd_1 (e : Evidence) :
    review check_0d6822fc71dd_1 e = .allSupported ↔ aligned check_0d6822fc71dd_1 e :=
  allSupported_iff check_0d6822fc71dd_1 e
example : tests check_0d6822fc71dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第一条（节选）　为了发展高新技术产业，促进调整产业结构和转变经济发展方式，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_28b65dc24aef_1 : Rule :=
  ⟨"发展高新技术产业", "促进调整产业结构和转变经济发展方式", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_28b65dc24aef_1 (e : Evidence) :
    review check_28b65dc24aef_1 e = .allSupported ↔ aligned check_28b65dc24aef_1 e :=
  allSupported_iff check_28b65dc24aef_1 e
example : tests check_28b65dc24aef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
