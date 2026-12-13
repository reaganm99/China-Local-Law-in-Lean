import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第一条（节选）　为了加强专利促进与保护，鼓励发明创造，保护专利权人的合法权益，推动专利运用，促进科学技术进步和经济社会高质量发展，根据《中华人民共和国专利法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_732d5ae21aba_1 : Rule :=
  ⟨"加强专利促进与保护", "鼓励发明创造", ["保护专利权人的合法权益", "推动专利运用", "促进科学技术进步和经济社会高质量发展"], (some "根据《中华人民共和国专利法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_732d5ae21aba_1 (e : Evidence) :
    review check_732d5ae21aba_1 e = .allSupported ↔ aligned check_732d5ae21aba_1 e :=
  allSupported_iff check_732d5ae21aba_1 e
example : tests check_732d5ae21aba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第一条（节选）　为了改善中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，促进中小企业健康发展，发挥中小企业在国民经济和社会发展中扩大就业、改善民生、促进创业创新的重要作用，根据《中华人民共和国中小企业促进法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_f5d37619ae8b_1 : Rule :=
  ⟨"改善中小企业经营环境", "保障中小企业公平参与市场竞争", ["维护中小企业合法权益", "促进中小企业健康发展", "发挥中小企业在国民经济和社会发展中扩大就业、改善民生、促进创业创新的重要作用"], (some "根据《中华人民共和国中小企业促进法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_f5d37619ae8b_1 (e : Evidence) :
    review check_f5d37619ae8b_1 e = .allSupported ↔ aligned check_f5d37619ae8b_1 e :=
  allSupported_iff check_f5d37619ae8b_1 e
example : tests check_f5d37619ae8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第一条（节选）　为了推动义务植树活动，增强公民国土绿化意识，保护和改善生态环境，根据国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_8070c128766c_1 : Rule :=
  ⟨"推动义务植树活动", "增强公民国土绿化意识", ["保护和改善生态环境"], (some "根据国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_8070c128766c_1 (e : Evidence) :
    review check_8070c128766c_1 e = .allSupported ↔ aligned check_8070c128766c_1 e :=
  allSupported_iff check_8070c128766c_1 e
example : tests check_8070c128766c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第一条（节选）　为了传承和弘扬乌兰牧骑优良传统，发挥乌兰牧骑红色文艺轻骑兵作用，促进乌兰牧骑事业全面持续健康发展，根据国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_72351ed1f65a_1 : Rule :=
  ⟨"传承和弘扬乌兰牧骑优良传统", "发挥乌兰牧骑红色文艺轻骑兵作用", ["促进乌兰牧骑事业全面持续健康发展"], (some "根据国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_72351ed1f65a_1 (e : Evidence) :
    review check_72351ed1f65a_1 e = .allSupported ↔ aligned check_72351ed1f65a_1 e :=
  allSupported_iff check_72351ed1f65a_1 e
example : tests check_72351ed1f65a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第一条（节选）　为了保护乌海市及周边地区大气环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》和国家有关法律、法规，结合区域实际，制定本条例。
并列立法目的与制定依据
-/
def check_53686dbd0bf8_1 : Rule :=
  ⟨"保护乌海市及周边地区大气环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》和国家有关法律、法规"), (some "结合区域实际")⟩
theorem rule_53686dbd0bf8_1 (e : Evidence) :
    review check_53686dbd0bf8_1 e = .allSupported ↔ aligned check_53686dbd0bf8_1 e :=
  allSupported_iff check_53686dbd0bf8_1 e
example : tests check_53686dbd0bf8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第一条（节选）　为了实施新时代人才强区战略，发挥人才引领驱动作用，激发人才创新创业创造活力，促进人才事业发展，根据国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_1ae0a7d47f2d_1 : Rule :=
  ⟨"实施新时代人才强区战略", "发挥人才引领驱动作用", ["激发人才创新创业创造活力", "促进人才事业发展"], (some "根据国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_1ae0a7d47f2d_1 (e : Evidence) :
    review check_1ae0a7d47f2d_1 e = .allSupported ↔ aligned check_1ae0a7d47f2d_1 e :=
  allSupported_iff check_1ae0a7d47f2d_1 e
example : tests check_1ae0a7d47f2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第一条（节选）　为了保障自治区人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，提高代表建议、批评和意见工作质量，充分发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_9fc243516b90_1 : Rule :=
  ⟨"保障自治区人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "提高代表建议、批评和意见工作质量", ["充分发挥代表作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定"), (some "结合自治区实际")⟩
theorem rule_9fc243516b90_1 (e : Evidence) :
    review check_9fc243516b90_1 e = .allSupported ↔ aligned check_9fc243516b90_1 e :=
  allSupported_iff check_9fc243516b90_1 e
example : tests check_9fc243516b90_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第一条（节选）　为了保证内蒙古自治区人民代表大会代表(以下简称代表)依法开展视察活动，提高视察质量和效果，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律、法规，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_353ec9772371_1 : Rule :=
  ⟨"保证内蒙古自治区人民代表大会代表(以下简称代表)依法开展视察活动", "提高视察质量和效果", [], (some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_353ec9772371_1 (e : Evidence) :
    review check_353ec9772371_1 e = .allSupported ↔ aligned check_353ec9772371_1 e :=
  allSupported_iff check_353ec9772371_1 e
example : tests check_353ec9772371_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第一条（节选）　为了保障自治区人民代表大会代表（以下简称代表）依法行使提出议案的权利，做好代表议案工作，充分发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_6e1a6b7767d7_1 : Rule :=
  ⟨"保障自治区人民代表大会代表（以下简称代表）依法行使提出议案的权利", "做好代表议案工作", ["充分发挥代表作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定"), (some "结合自治区实际")⟩
theorem rule_6e1a6b7767d7_1 (e : Evidence) :
    review check_6e1a6b7767d7_1 e = .allSupported ↔ aligned check_6e1a6b7767d7_1 e :=
  allSupported_iff check_6e1a6b7767d7_1 e
example : tests check_6e1a6b7767d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第一条（节选）　为了规范自治区人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治区，根据《中华人民共和国立法法》等有关法律的规定，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_da16ed88b4cb_1 : Rule :=
  ⟨"规范自治区人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治区"], (some "根据《中华人民共和国立法法》等有关法律的规定"), (some "结合自治区实际")⟩
theorem rule_da16ed88b4cb_1 (e : Evidence) :
    review check_da16ed88b4cb_1 e = .allSupported ↔ aligned check_da16ed88b4cb_1 e :=
  allSupported_iff check_da16ed88b4cb_1 e
example : tests check_da16ed88b4cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第一条（节选）　为了加强内蒙古自治区人民代表大会常务委员会的工作和建设，依法行使职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国民族区域自治法》《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律的有关规定，结合常务委员会的工作实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f6593e7d9cb_1 : Rule :=
  ⟨"加强内蒙古自治区人民代表大会常务委员会的工作和建设", "依法行使职权", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国民族区域自治法》《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律的有关规定"), (some "结合常务委员会的工作实际")⟩
theorem rule_3f6593e7d9cb_1 (e : Evidence) :
    review check_3f6593e7d9cb_1 e = .allSupported ↔ aligned check_3f6593e7d9cb_1 e :=
  allSupported_iff check_3f6593e7d9cb_1 e
example : tests check_3f6593e7d9cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第一条（节选）　为了规范企业国有资产监督管理，推动国有经济布局和结构的战略性调整，实现国有资产保值增值，根据《中华人民共和国企业国有资产法》《中华人民共和国公司法》《企业国有资产监督管理暂行条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_f2e590ff8ada_1 : Rule :=
  ⟨"规范企业国有资产监督管理", "推动国有经济布局和结构的战略性调整", ["实现国有资产保值增值"], (some "根据《中华人民共和国企业国有资产法》《中华人民共和国公司法》《企业国有资产监督管理暂行条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_f2e590ff8ada_1 (e : Evidence) :
    review check_f2e590ff8ada_1 e = .allSupported ↔ aligned check_f2e590ff8ada_1 e :=
  allSupported_iff check_f2e590ff8ada_1 e
example : tests check_f2e590ff8ada_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第一条（节选）　为了完善企业民主管理制度，建立稳定和谐的劳动关系，保障职工民主权利，促进企业健康发展，根据《中华人民共和国劳动法》、《中华人民共和国工会法》、《中华人民共和国公司法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_29dc5e47fe27_1 : Rule :=
  ⟨"完善企业民主管理制度", "建立稳定和谐的劳动关系", ["保障职工民主权利", "促进企业健康发展"], (some "根据《中华人民共和国劳动法》、《中华人民共和国工会法》、《中华人民共和国公司法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_29dc5e47fe27_1 (e : Evidence) :
    review check_29dc5e47fe27_1 e = .allSupported ↔ aligned check_29dc5e47fe27_1 e :=
  allSupported_iff check_29dc5e47fe27_1 e
example : tests check_29dc5e47fe27_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第一条（节选）　为了规范集体合同制度，建立和谐稳定的劳动关系，维护职工和企业的合法权益，促进企业健康发展，根据《中华人民共和国劳动法》、《中华人民共和国工会法》，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_71cb23cbecdd_1 : Rule :=
  ⟨"规范集体合同制度", "建立和谐稳定的劳动关系", ["维护职工和企业的合法权益", "促进企业健康发展"], (some "根据《中华人民共和国劳动法》、《中华人民共和国工会法》"), (some "结合自治区实际")⟩
theorem rule_71cb23cbecdd_1 (e : Evidence) :
    review check_71cb23cbecdd_1 e = .allSupported ↔ aligned check_71cb23cbecdd_1 e :=
  allSupported_iff check_71cb23cbecdd_1 e
example : tests check_71cb23cbecdd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文节选
第一条（节选）　为了加强体育市场的管理，保护经营者和消费者的合法权益，根据《中华人民共和国体育法》《全民健身条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_89fee36667d9_1 : Rule :=
  ⟨"加强体育市场的管理", "保护经营者和消费者的合法权益", [], (some "根据《中华人民共和国体育法》《全民健身条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_89fee36667d9_1 (e : Evidence) :
    review check_89fee36667d9_1 e = .allSupported ↔ aligned check_89fee36667d9_1 e :=
  allSupported_iff check_89fee36667d9_1 e
example : tests check_89fee36667d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第一条（节选）　为了促进科技成果转化为现实生产力，规范科技成果转化活动，加快实施创新驱动发展战略，推动经济建设和社会发展，根据《中华人民共和国促进科技成果转化法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_f430d07044b0_1 : Rule :=
  ⟨"促进科技成果转化为现实生产力", "规范科技成果转化活动", ["加快实施创新驱动发展战略", "推动经济建设和社会发展"], (some "根据《中华人民共和国促进科技成果转化法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_f430d07044b0_1 (e : Evidence) :
    review check_f430d07044b0_1 e = .allSupported ↔ aligned check_f430d07044b0_1 e :=
  allSupported_iff check_f430d07044b0_1 e
example : tests check_f430d07044b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第一条（节选）　为了促进边境地区高质量发展，加强民族团结，巩固祖国边防，维护国家统一，实现共同富裕，根据国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_03e33d7493e5_1 : Rule :=
  ⟨"促进边境地区高质量发展", "加强民族团结", ["巩固祖国边防", "维护国家统一", "实现共同富裕"], (some "根据国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_03e33d7493e5_1 (e : Evidence) :
    review check_03e33d7493e5_1 e = .allSupported ↔ aligned check_03e33d7493e5_1 e :=
  allSupported_iff check_03e33d7493e5_1 e
example : tests check_03e33d7493e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第一条（节选）　为了加强对世界文化遗产元上都遗址的保护，传承人类文明，根据《中华人民共和国文物保护法》等国家有关法律、法规，结合元上都遗址保护实际，制定本条例。
并列立法目的与制定依据
-/
def check_853764cc5acd_1 : Rule :=
  ⟨"加强对世界文化遗产元上都遗址的保护", "传承人类文明", [], (some "根据《中华人民共和国文物保护法》等国家有关法律、法规"), (some "结合元上都遗址保护实际")⟩
theorem rule_853764cc5acd_1 (e : Evidence) :
    review check_853764cc5acd_1 e = .allSupported ↔ aligned check_853764cc5acd_1 e :=
  allSupported_iff check_853764cc5acd_1 e
example : tests check_853764cc5acd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第一条（节选）　为了增强公民体质，保障公民参加体育健身活动的合法权益，根据《中华人民共和国体育法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_1ed447b22618_1 : Rule :=
  ⟨"增强公民体质", "保障公民参加体育健身活动的合法权益", [], (some "根据《中华人民共和国体育法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_1ed447b22618_1 (e : Evidence) :
    review check_1ed447b22618_1 e = .allSupported ↔ aligned check_1ed447b22618_1 e :=
  allSupported_iff check_1ed447b22618_1 e
example : tests check_1ed447b22618_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第一条（节选）　为了规范公共信用信息管理，维护信息主体合法权益，促进社会信用体系建设，优化营商环境，弘扬社会主义核心价值观，构建诚信社会，根据国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_d3c87271b1e8_1 : Rule :=
  ⟨"规范公共信用信息管理", "维护信息主体合法权益", ["促进社会信用体系建设", "优化营商环境", "弘扬社会主义核心价值观", "构建诚信社会"], (some "根据国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_d3c87271b1e8_1 (e : Evidence) :
    review check_d3c87271b1e8_1 e = .allSupported ↔ aligned check_d3c87271b1e8_1 e :=
  allSupported_iff check_d3c87271b1e8_1 e
example : tests check_d3c87271b1e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第一条（节选）　为发展自治区公共图书馆事业，满足全社会对科学文化知识的需求，促进社会主义物质文明和精神文明建设，结合自治区实际，制定本条例。
并列立法目的及地方背景
-/
def check_f58708f0fc6f_1 : Rule :=
  ⟨"发展自治区公共图书馆事业", "满足全社会对科学文化知识的需求", ["促进社会主义物质文明和精神文明建设"], none, (some "结合自治区实际")⟩
theorem rule_f58708f0fc6f_1 (e : Evidence) :
    review check_f58708f0fc6f_1 e = .allSupported ↔ aligned check_f58708f0fc6f_1 e :=
  allSupported_iff check_f58708f0fc6f_1 e
example : tests check_f58708f0fc6f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文节选
第一条（节选）　为了适应建立现代企业制度的需要，规范职工董事、职工监事依法履行职责，维护职工董事、职工监事的合法权益，根据《中华人民共和国公司法》等国家有关法律法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_71d722be9832_1 : Rule :=
  ⟨"适应建立现代企业制度的需要", "规范职工董事、职工监事依法履行职责", ["维护职工董事、职工监事的合法权益"], (some "根据《中华人民共和国公司法》等国家有关法律法规"), (some "结合自治区实际")⟩
theorem rule_71d722be9832_1 (e : Evidence) :
    review check_71d722be9832_1 e = .allSupported ↔ aligned check_71d722be9832_1 e :=
  allSupported_iff check_71d722be9832_1 e
example : tests check_71d722be9832_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第一条（节选）　为了加强公路工程质量监督，保证工程质量，保护人民生命和财产安全，根据《中华人民共和国公路法》、国务院《建设工程质量管理条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_a1c634755d37_1 : Rule :=
  ⟨"加强公路工程质量监督", "保证工程质量", ["保护人民生命和财产安全"], (some "根据《中华人民共和国公路法》、国务院《建设工程质量管理条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_a1c634755d37_1 (e : Evidence) :
    review check_a1c634755d37_1 e = .allSupported ↔ aligned check_a1c634755d37_1 e :=
  allSupported_iff check_a1c634755d37_1 e
example : tests check_a1c634755d37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第一条（节选）　为了实施积极应对人口老龄化国家战略，健全养老服务体系，规范和促进养老服务事业健康发展，根据《中华人民共和国老年人权益保障法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_91f81fe3da07_1 : Rule :=
  ⟨"实施积极应对人口老龄化国家战略", "健全养老服务体系", ["规范和促进养老服务事业健康发展"], (some "根据《中华人民共和国老年人权益保障法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_91f81fe3da07_1 (e : Evidence) :
    review check_91f81fe3da07_1 e = .allSupported ↔ aligned check_91f81fe3da07_1 e :=
  allSupported_iff check_91f81fe3da07_1 e
example : tests check_91f81fe3da07_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第一条（节选）　为了发展节水型农业，提高用水效率，促进水资源可持续利用，根据《中华人民共和国水法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_39abc3102604_1 : Rule :=
  ⟨"发展节水型农业", "提高用水效率", ["促进水资源可持续利用"], (some "根据《中华人民共和国水法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_39abc3102604_1 (e : Evidence) :
    review check_39abc3102604_1 e = .allSupported ↔ aligned check_39abc3102604_1 e :=
  allSupported_iff check_39abc3102604_1 e
example : tests check_39abc3102604_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第一条（节选）　为了建设好、管理好、养护好、运营好农村牧区公路，促进农村牧区公路事业高质量发展，适应农村牧区经济社会发展和人民生活需要，服务和支撑乡村振兴，根据《中华人民共和国公路法》、国务院《公路安全保护条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_96b796410faf_1 : Rule :=
  ⟨"建设好、管理好、养护好、运营好农村牧区公路", "促进农村牧区公路事业高质量发展", ["适应农村牧区经济社会发展和人民生活需要", "服务和支撑乡村振兴"], (some "根据《中华人民共和国公路法》、国务院《公路安全保护条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_96b796410faf_1 (e : Evidence) :
    review check_96b796410faf_1 e = .allSupported ↔ aligned check_96b796410faf_1 e :=
  allSupported_iff check_96b796410faf_1 e
example : tests check_96b796410faf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第一条（节选）　为了加强农村牧区饮用水供水管理，保障农村牧区饮用水安全，维护用水户和供水单位的合法权益，促进农村牧区经济社会发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《供水条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_0448ab8b6778_1 : Rule :=
  ⟨"加强农村牧区饮用水供水管理", "保障农村牧区饮用水安全", ["维护用水户和供水单位的合法权益", "促进农村牧区经济社会发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《供水条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_0448ab8b6778_1 (e : Evidence) :
    review check_0448ab8b6778_1 e = .allSupported ↔ aligned check_0448ab8b6778_1 e :=
  allSupported_iff check_0448ab8b6778_1 e
example : tests check_0448ab8b6778_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第一条（节选）　为了促进农牧业机械化发展，建设现代农牧业，根据《中华人民共和国农业机械化促进法》、《中华人民共和国道路交通安全法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_f030eb92fbd2_1 : Rule :=
  ⟨"促进农牧业机械化发展", "建设现代农牧业", [], (some "根据《中华人民共和国农业机械化促进法》、《中华人民共和国道路交通安全法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_f030eb92fbd2_1 (e : Evidence) :
    review check_f030eb92fbd2_1 e = .allSupported ↔ aligned check_f030eb92fbd2_1 e :=
  allSupported_iff check_f030eb92fbd2_1 e
example : tests check_f030eb92fbd2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第一条（节选）　为了有效防治农用薄膜污染，加强农用薄膜监督管理，保护和改善农业生态环境，促进农业绿色高质量发展，根据《中华人民共和国生态环境法典》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d63519564a1_1 : Rule :=
  ⟨"有效防治农用薄膜污染", "加强农用薄膜监督管理", ["保护和改善农业生态环境", "促进农业绿色高质量发展"], (some "根据《中华人民共和国生态环境法典》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_9d63519564a1_1 (e : Evidence) :
    review check_9d63519564a1_1 e = .allSupported ↔ aligned check_9d63519564a1_1 e :=
  allSupported_iff check_9d63519564a1_1 e
example : tests check_9d63519564a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第一条（节选）　为了加强出生缺陷防治，提高出生人口素质，促进人口高质量发展，推进健康内蒙古建设，根据《中华人民共和国母婴保健法》、《中华人民共和国人口与计划生育法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_196bc935b676_1 : Rule :=
  ⟨"加强出生缺陷防治", "提高出生人口素质", ["促进人口高质量发展", "推进健康内蒙古建设"], (some "根据《中华人民共和国母婴保健法》、《中华人民共和国人口与计划生育法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_196bc935b676_1 (e : Evidence) :
    review check_196bc935b676_1 e = .allSupported ↔ aligned check_196bc935b676_1 e :=
  allSupported_iff check_196bc935b676_1 e
example : tests check_196bc935b676_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第一条（节选）　为维护劳动者的合法权益，规范劳动保障监察工作，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、国务院《劳动保障监察条例》和其他有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_84d842b52e57_1 : Rule :=
  ⟨"维护劳动者的合法权益", "规范劳动保障监察工作", [], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、国务院《劳动保障监察条例》和其他有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_84d842b52e57_1 (e : Evidence) :
    review check_84d842b52e57_1 e = .allSupported ↔ aligned check_84d842b52e57_1 e :=
  allSupported_iff check_84d842b52e57_1 e
example : tests check_84d842b52e57_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第一条（节选）　为了加强司法鉴定管理，规范司法鉴定活动，提高司法鉴定质量，维护当事人合法权益，促进司法公正，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_0db48b5bed72_1 : Rule :=
  ⟨"加强司法鉴定管理", "规范司法鉴定活动", ["提高司法鉴定质量", "维护当事人合法权益", "促进司法公正"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_0db48b5bed72_1 (e : Evidence) :
    review check_0db48b5bed72_1 e = .allSupported ↔ aligned check_0db48b5bed72_1 e :=
  allSupported_iff check_0db48b5bed72_1 e
example : tests check_0db48b5bed72_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第一条（节选）　为了规范各级人民代表大会常务委员会对法律、法规实施情况的检查工作，促进依法行政、公正司法，根据《中华人民共和国各级人民代表大会常务委员会监督法》和国家有关法律，结合自治区实际，制定本规定。
并列立法目的与制定依据
-/
def check_1c0ce60d7837_1 : Rule :=
  ⟨"规范各级人民代表大会常务委员会对法律、法规实施情况的检查工作", "促进依法行政、公正司法", [], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》和国家有关法律"), (some "结合自治区实际")⟩
theorem rule_1c0ce60d7837_1 (e : Evidence) :
    review check_1c0ce60d7837_1 e = .allSupported ↔ aligned check_1c0ce60d7837_1 e :=
  allSupported_iff check_1c0ce60d7837_1 e
example : tests check_1c0ce60d7837_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第一条（节选）　为了防治噪声污染，保障公众健康，保护和改善生活环境，维护社会和谐，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_66d365ca3cf3_1 : Rule :=
  ⟨"防治噪声污染", "保障公众健康", ["保护和改善生活环境", "维护社会和谐", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_66d365ca3cf3_1 (e : Evidence) :
    review check_66d365ca3cf3_1 e = .allSupported ↔ aligned check_66d365ca3cf3_1 e :=
  allSupported_iff check_66d365ca3cf3_1 e
example : tests check_66d365ca3cf3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第一条（节选）　为了保护生态环境，防治固体废物污染，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_36263f3e8730_1 : Rule :=
  ⟨"保护生态环境", "防治固体废物污染", ["保障公众健康", "维护生态安全", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_36263f3e8730_1 (e : Evidence) :
    review check_36263f3e8730_1 e = .allSupported ↔ aligned check_36263f3e8730_1 e :=
  allSupported_iff check_36263f3e8730_1 e
example : tests check_36263f3e8730_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第一条（节选）　为了规范国有土地上房屋征收与补偿活动，维护公共利益，保障被征收房屋所有权人(以下称被征收人)的合法权益，根据国务院《国有土地上房屋征收与补偿条例》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_ffa789dfe62e_1 : Rule :=
  ⟨"规范国有土地上房屋征收与补偿活动", "维护公共利益", ["保障被征收房屋所有权人(以下称被征收人)的合法权益"], (some "根据国务院《国有土地上房屋征收与补偿条例》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_ffa789dfe62e_1 (e : Evidence) :
    review check_ffa789dfe62e_1 e = .allSupported ↔ aligned check_ffa789dfe62e_1 e :=
  allSupported_iff check_ffa789dfe62e_1 e
example : tests check_ffa789dfe62e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第一条（节选）　为了保护生态环境，防治土壤污染，保障公众健康，推动土壤资源永续利用，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e57b1f6a8cd_1 : Rule :=
  ⟨"保护生态环境", "防治土壤污染", ["保障公众健康", "推动土壤资源永续利用", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_9e57b1f6a8cd_1 (e : Evidence) :
    review check_9e57b1f6a8cd_1 e = .allSupported ↔ aligned check_9e57b1f6a8cd_1 e :=
  allSupported_iff check_9e57b1f6a8cd_1 e
example : tests check_9e57b1f6a8cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第一条（节选）　为了加强地下水保护和管理，保障地下水可持续利用，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《地下水管理条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_68fb8c479f28_1 : Rule :=
  ⟨"加强地下水保护和管理", "保障地下水可持续利用", ["推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、国务院《地下水管理条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_68fb8c479f28_1 (e : Evidence) :
    review check_68fb8c479f28_1 e = .allSupported ↔ aligned check_68fb8c479f28_1 e :=
  allSupported_iff check_68fb8c479f28_1 e
example : tests check_68fb8c479f28_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第一条（节选）　为了预防、控制地方病，消除其对人民群众身体健康的危害，保障和促进自治区经济和社会发展，根据国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_d67b3554f5c8_1 : Rule :=
  ⟨"预防、控制地方病", "消除其对人民群众身体健康的危害", ["保障和促进自治区经济和社会发展"], (some "根据国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_d67b3554f5c8_1 (e : Evidence) :
    review check_d67b3554f5c8_1 e = .allSupported ↔ aligned check_d67b3554f5c8_1 e :=
  allSupported_iff check_d67b3554f5c8_1 e
example : tests check_d67b3554f5c8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第一条（节选）　为了加强地方金融监督管理，有效防范和处置地方金融风险，引导地方金融高质量服务实体经济，促进自治区经济社会持续健康发展，根据国家有关法律、法规的规定，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_a9879d8c88d0_1 : Rule :=
  ⟨"加强地方金融监督管理", "有效防范和处置地方金融风险", ["引导地方金融高质量服务实体经济", "促进自治区经济社会持续健康发展"], (some "根据国家有关法律、法规的规定"), (some "结合自治区实际")⟩
theorem rule_a9879d8c88d0_1 (e : Evidence) :
    review check_a9879d8c88d0_1 e = .allSupported ↔ aligned check_a9879d8c88d0_1 e :=
  allSupported_iff check_a9879d8c88d0_1 e
example : tests check_a9879d8c88d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第一条（节选）　为了加强城乡生活垃圾管理，促进生活垃圾减量化、资源化、无害化，改善人居环境，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_e14b1fca1121_1 : Rule :=
  ⟨"加强城乡生活垃圾管理", "促进生活垃圾减量化、资源化、无害化", ["改善人居环境", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_e14b1fca1121_1 (e : Evidence) :
    review check_e14b1fca1121_1 e = .allSupported ↔ aligned check_e14b1fca1121_1 e :=
  allSupported_iff check_e14b1fca1121_1 e
example : tests check_e14b1fca1121_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb61adabdd67_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_cb61adabdd67_1 (e : Evidence) :
    review check_cb61adabdd67_1 e = .allSupported ↔ aligned check_cb61adabdd67_1 e :=
  allSupported_iff check_cb61adabdd67_1 e
example : tests check_cb61adabdd67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第一条（节选）　为了规范城镇供用热管理，维护和保障供热、用热双方的合法权益，根据国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf8296c44935_1 : Rule :=
  ⟨"规范城镇供用热管理", "维护和保障供热、用热双方的合法权益", [], (some "根据国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_bf8296c44935_1 (e : Evidence) :
    review check_bf8296c44935_1 e = .allSupported ↔ aligned check_bf8296c44935_1 e :=
  allSupported_iff check_bf8296c44935_1 e
example : tests check_bf8296c44935_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第一条（节选）　为了加强城镇绿化建设和管理，促进城镇绿化事业高质量发展，保护和改善人居生态环境，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_06852a159302_1 : Rule :=
  ⟨"加强城镇绿化建设和管理", "促进城镇绿化事业高质量发展", ["保护和改善人居生态环境"], (some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_06852a159302_1 (e : Evidence) :
    review check_06852a159302_1 e = .allSupported ↔ aligned check_06852a159302_1 e :=
  allSupported_iff check_06852a159302_1 e
example : tests check_06852a159302_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区基层综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3
原文节选
第一条（节选）　为了规范和保障基层综合行政执法工作，提高行政执法效率和水平，推进基层治理体系和治理能力现代化，根据《中华人民共和国行政处罚法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_498c1b783817_1 : Rule :=
  ⟨"规范和保障基层综合行政执法工作", "提高行政执法效率和水平", ["推进基层治理体系和治理能力现代化"], (some "根据《中华人民共和国行政处罚法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_498c1b783817_1 (e : Evidence) :
    review check_498c1b783817_1 e = .allSupported ↔ aligned check_498c1b783817_1 e :=
  allSupported_iff check_498c1b783817_1 e
example : tests check_498c1b783817_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第一条（节选）　为了保护大气环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_d4b55fb3a4a9_1 : Rule :=
  ⟨"保护大气环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_d4b55fb3a4a9_1 (e : Evidence) :
    review check_d4b55fb3a4a9_1 e = .allSupported ↔ aligned check_d4b55fb3a4a9_1 e :=
  allSupported_iff check_d4b55fb3a4a9_1 e
example : tests check_d4b55fb3a4a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第一条（节选）　为了促进自治区奶业高质量发展，发挥奶业在国家重要农畜产品生产基地建设和自治区经济社会发展中的重要作用，根据《中华人民共和国畜牧法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c16d4a8301a_1 : Rule :=
  ⟨"促进自治区奶业高质量发展", "发挥奶业在国家重要农畜产品生产基地建设和自治区经济社会发展中的重要作用", [], (some "根据《中华人民共和国畜牧法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_2c16d4a8301a_1 (e : Evidence) :
    review check_2c16d4a8301a_1 e = .allSupported ↔ aligned check_2c16d4a8301a_1 e :=
  allSupported_iff check_2c16d4a8301a_1 e
example : tests check_2c16d4a8301a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_fafc701849f9_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_fafc701849f9_1 (e : Evidence) :
    review check_fafc701849f9_1 e = .allSupported ↔ aligned check_fafc701849f9_1 e :=
  allSupported_iff check_fafc701849f9_1 e
example : tests check_fafc701849f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据国务院《宗教事务条例》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e018201071f_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据国务院《宗教事务条例》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_2e018201071f_1 (e : Evidence) :
    review check_2e018201071f_1 e = .allSupported ↔ aligned check_2e018201071f_1 e :=
  allSupported_iff check_2e018201071f_1 e
example : tests check_2e018201071f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第一条（节选）　为了加强土地管理，保护、开发土地资源，合理利用土地，切实保护耕地，促进社会经济的可持续发展，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等国家有关法律、法规，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_6e04ed47fe64_1 : Rule :=
  ⟨"加强土地管理", "保护、开发土地资源", ["合理利用土地", "切实保护耕地", "促进社会经济的可持续发展"], (some "根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_6e04ed47fe64_1 (e : Evidence) :
    review check_6e04ed47fe64_1 e = .allSupported ↔ aligned check_6e04ed47fe64_1 e :=
  allSupported_iff check_6e04ed47fe64_1 e
example : tests check_6e04ed47fe64_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第一条（节选）　为了保障教师的合法权益，加强教师队伍建设，促进教育事业的发展，根据《中华人民共和国教师法》（以下简称教师法），结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_ffca3d5b83f3_1 : Rule :=
  ⟨"保障教师的合法权益", "加强教师队伍建设", ["促进教育事业的发展"], (some "根据《中华人民共和国教师法》（以下简称教师法）"), (some "结合自治区实际")⟩
theorem rule_ffca3d5b83f3_1 (e : Evidence) :
    review check_ffca3d5b83f3_1 e = .allSupported ↔ aligned check_ffca3d5b83f3_1 e :=
  allSupported_iff check_ffca3d5b83f3_1 e
example : tests check_ffca3d5b83f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第一条（节选）　为了保障母亲和婴儿健康，提高出生人口素质，根据《中华人民共和国母婴保健法》，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_1465f11e94df_1 : Rule :=
  ⟨"保障母亲和婴儿健康", "提高出生人口素质", [], (some "根据《中华人民共和国母婴保健法》"), (some "结合自治区实际")⟩
theorem rule_1465f11e94df_1 (e : Evidence) :
    review check_1465f11e94df_1 e = .allSupported ↔ aligned check_1465f11e94df_1 e :=
  allSupported_iff check_1465f11e94df_1 e
example : tests check_1465f11e94df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第一条（节选）　为了促进就业，促进经济发展与扩大就业相协调，促进社会和谐稳定，根据《中华人民共和国就业促进法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_2f69495977ac_1 : Rule :=
  ⟨"促进就业", "促进经济发展与扩大就业相协调", ["促进社会和谐稳定"], (some "根据《中华人民共和国就业促进法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_2f69495977ac_1 (e : Evidence) :
    review check_2f69495977ac_1 e = .allSupported ↔ aligned check_2f69495977ac_1 e :=
  allSupported_iff check_2f69495977ac_1 e
example : tests check_2f69495977ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第一条（节选）　为了加强和规范工会劳动法律监督，维护职工合法权益，推动构建和谐劳动关系，根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_2def0354ec73_1 : Rule :=
  ⟨"加强和规范工会劳动法律监督", "维护职工合法权益", ["推动构建和谐劳动关系"], (some "根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_2def0354ec73_1 (e : Evidence) :
    review check_2def0354ec73_1 e = .allSupported ↔ aligned check_2def0354ec73_1 e :=
  allSupported_iff check_2def0354ec73_1 e
example : tests check_2def0354ec73_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第一条（节选）　为了高质量建设国家重要农畜产品生产基地，促进粮食和重要农畜产品稳定安全供给，根据国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_27724aaca072_1 : Rule :=
  ⟨"高质量建设国家重要农畜产品生产基地", "促进粮食和重要农畜产品稳定安全供给", [], (some "根据国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_27724aaca072_1 (e : Evidence) :
    review check_27724aaca072_1 e = .allSupported ↔ aligned check_27724aaca072_1 e :=
  allSupported_iff check_27724aaca072_1 e
example : tests check_27724aaca072_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第一条（节选）　为了建设国家重要能源和战略资源基地，规范能源和战略资源开发利用，促进能源和战略资源产业高质量发展，保障能源和战略资源安全，根据国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef5c8663406c_1 : Rule :=
  ⟨"建设国家重要能源和战略资源基地", "规范能源和战略资源开发利用", ["促进能源和战略资源产业高质量发展", "保障能源和战略资源安全"], (some "根据国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_ef5c8663406c_1 (e : Evidence) :
    review check_ef5c8663406c_1 e = .allSupported ↔ aligned check_ef5c8663406c_1 e :=
  allSupported_iff check_ef5c8663406c_1 e
example : tests check_ef5c8663406c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第一条（节选）　为了加强引绰济辽工程管理和保护，发挥引绰济辽工程的经济效益、社会效益和生态效益，促进经济社会高质量发展，根据《中华人民共和国水法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_41255d3280e0_1 : Rule :=
  ⟨"加强引绰济辽工程管理和保护", "发挥引绰济辽工程的经济效益、社会效益和生态效益", ["促进经济社会高质量发展"], (some "根据《中华人民共和国水法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_41255d3280e0_1 (e : Evidence) :
    review check_41255d3280e0_1 e = .allSupported ↔ aligned check_41255d3280e0_1 e :=
  allSupported_iff check_41255d3280e0_1 e
example : tests check_41255d3280e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织、志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，弘扬奉献、友爱、互助、进步的志愿服务精神，培育和践行社会主义核心价值观，促进社会文明进步，根据国务院《志愿服务条例》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_14c79919037a_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织、志愿服务对象的合法权益", "鼓励和规范志愿服务", ["发展志愿服务事业", "弘扬奉献、友爱、互助、进步的志愿服务精神", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据国务院《志愿服务条例》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_14c79919037a_1 (e : Evidence) :
    review check_14c79919037a_1 e = .allSupported ↔ aligned check_14c79919037a_1 e :=
  allSupported_iff check_14c79919037a_1 e
example : tests check_14c79919037a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第一条（节选）　为了促进数字经济健康发展，推动数字经济与实体经济深度融合，构建现代化产业体系，培育新质生产力，促进经济社会高质量发展，根据国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_dcd531c30732_1 : Rule :=
  ⟨"促进数字经济健康发展", "推动数字经济与实体经济深度融合", ["构建现代化产业体系", "培育新质生产力", "促进经济社会高质量发展"], (some "根据国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_dcd531c30732_1 (e : Evidence) :
    review check_dcd531c30732_1 e = .allSupported ↔ aligned check_dcd531c30732_1 e :=
  allSupported_iff check_dcd531c30732_1 e
example : tests check_dcd531c30732_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，提升公民文明素养和社会文明程度，推进城乡文明建设，根据国家有关法律、法规的规定，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_65c2a0754ffb_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "传承和弘扬中华民族传统美德", ["提升公民文明素养和社会文明程度", "推进城乡文明建设"], (some "根据国家有关法律、法规的规定"), (some "结合自治区实际")⟩
theorem rule_65c2a0754ffb_1 (e : Evidence) :
    review check_65c2a0754ffb_1 e = .allSupported ↔ aligned check_65c2a0754ffb_1 e :=
  allSupported_iff check_65c2a0754ffb_1 e
example : tests check_65c2a0754ffb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第一条（节选）　为保障旅游者和旅游经营者的合法权益，规范旅游市场秩序，保护和合理开发利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a3696357db0_1 : Rule :=
  ⟨"保障旅游者和旅游经营者的合法权益", "规范旅游市场秩序", ["保护和合理开发利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_0a3696357db0_1 (e : Evidence) :
    review check_0a3696357db0_1 e = .allSupported ↔ aligned check_0a3696357db0_1 e :=
  allSupported_iff check_0a3696357db0_1 e
example : tests check_0a3696357db0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第一条（节选）　为了加强内蒙古自治区旗、自治旗、县、不设区的市、市辖区人民代表大会常务委员会（以下简称常务委员会）的工作，依法行使职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国民族区域自治法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律的有关规定，结合自治区旗县级人民代表大会常务委员会的工作实际，制定本条例。
并列立法目的与制定依据
-/
def check_af4a7468d5b3_1 : Rule :=
  ⟨"加强内蒙古自治区旗、自治旗、县、不设区的市、市辖区人民代表大会常务委员会（以下简称常务委员会）的工作", "依法行使职权", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国民族区域自治法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律的有关规定"), (some "结合自治区旗县级人民代表大会常务委员会的工作实际")⟩
theorem rule_af4a7468d5b3_1 (e : Evidence) :
    review check_af4a7468d5b3_1 e = .allSupported ↔ aligned check_af4a7468d5b3_1 e :=
  allSupported_iff check_af4a7468d5b3_1 e
example : tests check_af4a7468d5b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第一条（节选）　为了保障内蒙古自治区的旗、自治旗、县、不设区的市、市辖区（以下简称旗县级）人民代表大会依法行使职权，提高议事效率，根据《中华人民共和国宪法》《中华人民共和国民族区域自治法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律规定，结合旗县级人民代表大会的工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_b0bcb7d13d80_1 : Rule :=
  ⟨"保障内蒙古自治区的旗、自治旗、县、不设区的市、市辖区（以下简称旗县级）人民代表大会依法行使职权", "提高议事效率", [], (some "根据《中华人民共和国宪法》《中华人民共和国民族区域自治法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律规定"), (some "结合旗县级人民代表大会的工作实际")⟩
theorem rule_b0bcb7d13d80_1 (e : Evidence) :
    review check_b0bcb7d13d80_1 e = .allSupported ↔ aligned check_b0bcb7d13d80_1 e :=
  allSupported_iff check_b0bcb7d13d80_1 e
example : tests check_b0bcb7d13d80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第一条（节选）　为了加强无线电管理，保障国家安全、公民人身财产安全和公共利益，有效利用和保护无线电频谱资源，维护空中电波秩序，促进自治区经济社会发展，根据《中华人民共和国无线电管理条例》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_d214ececace4_1 : Rule :=
  ⟨"加强无线电管理", "保障国家安全、公民人身财产安全和公共利益", ["有效利用和保护无线电频谱资源", "维护空中电波秩序", "促进自治区经济社会发展"], (some "根据《中华人民共和国无线电管理条例》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_d214ececace4_1 (e : Evidence) :
    review check_d214ececace4_1 e = .allSupported ↔ aligned check_d214ececace4_1 e :=
  allSupported_iff check_d214ececace4_1 e
example : tests check_d214ececace4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第一条（节选）　为了加强无障碍环境建设，保障残疾人、老年人平等、充分、便捷地参与和融入社会生活，促进社会全体人员共享经济社会发展成果，弘扬社会主义核心价值观，根据《中华人民共和国无障碍环境建设法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_98fb0441b9e6_1 : Rule :=
  ⟨"加强无障碍环境建设", "保障残疾人、老年人平等、充分、便捷地参与和融入社会生活", ["促进社会全体人员共享经济社会发展成果", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国无障碍环境建设法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_98fb0441b9e6_1 (e : Evidence) :
    review check_98fb0441b9e6_1 e = .allSupported ↔ aligned check_98fb0441b9e6_1 e :=
  allSupported_iff check_98fb0441b9e6_1 e
example : tests check_98fb0441b9e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第一条（节选）　为了加强和规范机关运行保障工作，节约机关运行成本，促进机关高效有序运行，根据国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_aee5d3896f66_1 : Rule :=
  ⟨"加强和规范机关运行保障工作", "节约机关运行成本", ["促进机关高效有序运行"], (some "根据国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_aee5d3896f66_1 (e : Evidence) :
    review check_aee5d3896f66_1 e = .allSupported ↔ aligned check_aee5d3896f66_1 e :=
  allSupported_iff check_aee5d3896f66_1 e
example : tests check_aee5d3896f66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第一条（节选）　为了加强标准化工作，提升产品和服务质量，促进科学进步和技术创新，保障人身健康和生命财产安全,维护国家安全、生态环境安全，推动经济社会高质量发展，根据《中华人民共和国标准化法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_b8d13eb8ca14_1 : Rule :=
  ⟨"加强标准化工作", "提升产品和服务质量", ["促进科学进步和技术创新", "保障人身健康和生命财产安全,维护国家安全、生态环境安全", "推动经济社会高质量发展"], (some "根据《中华人民共和国标准化法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_b8d13eb8ca14_1 (e : Evidence) :
    review check_b8d13eb8ca14_1 e = .allSupported ↔ aligned check_b8d13eb8ca14_1 e :=
  allSupported_iff check_b8d13eb8ca14_1 e
example : tests check_b8d13eb8ca14_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，推进档案治理体系和治理能力现代化，促进自治区经济社会高质量发展，服务中国特色社会主义事业，根据《中华人民共和国档案法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_83290b3f8b79_1 : Rule :=
  ⟨"加强档案管理", "规范档案收集、整理工作", ["有效保护和利用档案", "提高档案信息化建设水平", "推进档案治理体系和治理能力现代化", "促进自治区经济社会高质量发展", "服务中国特色社会主义事业"], (some "根据《中华人民共和国档案法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_83290b3f8b79_1 (e : Evidence) :
    review check_83290b3f8b79_1 e = .allSupported ↔ aligned check_83290b3f8b79_1 e :=
  allSupported_iff check_83290b3f8b79_1 e
example : tests check_83290b3f8b79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第一条（节选）　为了有效预防和扑救森林草原火灾，保障人民生命财产安全，保护森林草原资源，维护生态安全，根据国务院《森林防火条例》和《草原防火条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_462d6246078b_1 : Rule :=
  ⟨"有效预防和扑救森林草原火灾", "保障人民生命财产安全", ["保护森林草原资源", "维护生态安全"], (some "根据国务院《森林防火条例》和《草原防火条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_462d6246078b_1 (e : Evidence) :
    review check_462d6246078b_1 e = .allSupported ↔ aligned check_462d6246078b_1 e :=
  allSupported_iff check_462d6246078b_1 e
example : tests check_462d6246078b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第一条（节选）　为了加强民用建筑节能管理，推进绿色建筑发展，提高人居环境质量，保护和改善环境，根据《中华人民共和国节约能源法》《民用建筑节能条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_10b765ff0dd5_1 : Rule :=
  ⟨"加强民用建筑节能管理", "推进绿色建筑发展", ["提高人居环境质量", "保护和改善环境"], (some "根据《中华人民共和国节约能源法》《民用建筑节能条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_10b765ff0dd5_1 (e : Evidence) :
    review check_10b765ff0dd5_1 e = .allSupported ↔ aligned check_10b765ff0dd5_1 e :=
  allSupported_iff check_10b765ff0dd5_1 e
example : tests check_10b765ff0dd5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第一条（节选）　为了优化民营经济发展环境，保证各类经济组织公平参与市场竞争，激发民营经济活力和创造力，促进民营经济健康发展和民营经济人士健康成长，构建高水平社会主义市场经济体制，发挥民营经济在国民经济和社会发展中的重要作用，根据《中华人民共和国民营经济促进法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_0905180b55ea_1 : Rule :=
  ⟨"优化民营经济发展环境", "保证各类经济组织公平参与市场竞争", ["激发民营经济活力和创造力", "促进民营经济健康发展和民营经济人士健康成长", "构建高水平社会主义市场经济体制", "发挥民营经济在国民经济和社会发展中的重要作用"], (some "根据《中华人民共和国民营经济促进法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_0905180b55ea_1 (e : Evidence) :
    review check_0905180b55ea_1 e = .allSupported ↔ aligned check_0905180b55ea_1 e :=
  allSupported_iff check_0905180b55ea_1 e
example : tests check_0905180b55ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第一条（节选）　为了防御气象灾害，保障人民生命财产安全，促进经济社会发展，根据《中华人民共和国气象法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_4fe28eddcb00_1 : Rule :=
  ⟨"防御气象灾害", "保障人民生命财产安全", ["促进经济社会发展"], (some "根据《中华人民共和国气象法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_4fe28eddcb00_1 (e : Evidence) :
    review check_4fe28eddcb00_1 e = .allSupported ↔ aligned check_4fe28eddcb00_1 e :=
  allSupported_iff check_4fe28eddcb00_1 e
example : tests check_4fe28eddcb00_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，改善生态环境，促进生态文明建设，保障经济社会高质量发展，根据《中华人民共和国水土保持法》《中华人民共和国黄河保护法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_5119914f213f_1 : Rule :=
  ⟨"预防和治理水土流失", "保护和合理利用水土资源", ["改善生态环境", "促进生态文明建设", "保障经济社会高质量发展"], (some "根据《中华人民共和国水土保持法》《中华人民共和国黄河保护法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_5119914f213f_1 (e : Evidence) :
    review check_5119914f213f_1 e = .allSupported ↔ aligned check_5119914f213f_1 e :=
  allSupported_iff check_5119914f213f_1 e
example : tests check_5119914f213f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文节选
第一条（节选）　为了加强水工程的管理保护，充分发挥其国民经济基础设施的作用，促进自治区经济和社会发展，根据《中华人民共和国水法》和有关法律、法规的规定，结合自治区实际，制定本办法。
并列立法目的与制定依据
-/
def check_8611bd47808c_1 : Rule :=
  ⟨"加强水工程的管理保护", "充分发挥其国民经济基础设施的作用", ["促进自治区经济和社会发展"], (some "根据《中华人民共和国水法》和有关法律、法规的规定"), (some "结合自治区实际")⟩
theorem rule_8611bd47808c_1 (e : Evidence) :
    review check_8611bd47808c_1 e = .allSupported ↔ aligned check_8611bd47808c_1 e :=
  allSupported_iff check_8611bd47808c_1 e
example : tests check_8611bd47808c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第一条（节选）　为了保护生态环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e405dbf05f4_1 : Rule :=
  ⟨"保护生态环境", "防治水污染", ["保护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_1e405dbf05f4_1 (e : Evidence) :
    review check_1e405dbf05f4_1 e = .allSupported ↔ aligned check_1e405dbf05f4_1 e :=
  allSupported_iff check_1e405dbf05f4_1 e
example : tests check_1e405dbf05f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第一条（节选）　为了加强河湖保护和管理，改善河湖生态环境，发挥河湖综合功能，推进生态文明建设，根据《中华人民共和国水法》《中华人民共和国河道管理条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e9a8bd937d9_1 : Rule :=
  ⟨"加强河湖保护和管理", "改善河湖生态环境", ["发挥河湖综合功能", "推进生态文明建设"], (some "根据《中华人民共和国水法》《中华人民共和国河道管理条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_9e9a8bd937d9_1 (e : Evidence) :
    review check_9e9a8bd937d9_1 e = .allSupported ↔ aligned check_9e9a8bd937d9_1 e :=
  allSupported_iff check_9e9a8bd937d9_1 e
example : tests check_9e9a8bd937d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第一条（节选）　为了加强法治宣传教育，增强全民法治观念和法律素质，弘扬社会主义法治精神，建设社会主义法治文化，提高社会治理法治化水平，全面推进法治内蒙古建设，根据宪法和有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_b811b8fb2bad_1 : Rule :=
  ⟨"加强法治宣传教育", "增强全民法治观念和法律素质", ["弘扬社会主义法治精神", "建设社会主义法治文化", "提高社会治理法治化水平", "全面推进法治内蒙古建设"], (some "根据宪法和有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_b811b8fb2bad_1 (e : Evidence) :
    review check_b811b8fb2bad_1 e = .allSupported ↔ aligned check_b811b8fb2bad_1 e :=
  allSupported_iff check_b811b8fb2bad_1 e
example : tests check_b811b8fb2bad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_f1006d1b24f5_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》"), (some "结合自治区实际")⟩
theorem rule_f1006d1b24f5_1 (e : Evidence) :
    review check_f1006d1b24f5_1 e = .allSupported ↔ aligned check_f1006d1b24f5_1 e :=
  allSupported_iff check_f1006d1b24f5_1 e
example : tests check_f1006d1b24f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第一条（节选）　为了合理开发利用和保护煤炭资源，规范煤炭生产、经营、清洁高效利用及相关活动，促进和保障煤炭产业高质量发展，根据《中华人民共和国煤炭法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_907ec407a9dd_1 : Rule :=
  ⟨"合理开发利用和保护煤炭资源", "规范煤炭生产、经营、清洁高效利用及相关活动", ["促进和保障煤炭产业高质量发展"], (some "根据《中华人民共和国煤炭法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_907ec407a9dd_1 (e : Evidence) :
    review check_907ec407a9dd_1 e = .allSupported ↔ aligned check_907ec407a9dd_1 e :=
  allSupported_iff check_907ec407a9dd_1 e
example : tests check_907ec407a9dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第一条（节选）　为了加强燃气管理，保障社会公共安全和人民生命财产安全，维护燃气用户和燃气经营者的合法权益，促进燃气事业健康发展，根据国务院《城镇燃气管理条例》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef5ac17367ca_1 : Rule :=
  ⟨"加强燃气管理", "保障社会公共安全和人民生命财产安全", ["维护燃气用户和燃气经营者的合法权益", "促进燃气事业健康发展"], (some "根据国务院《城镇燃气管理条例》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_ef5ac17367ca_1 (e : Evidence) :
    review check_ef5ac17367ca_1 e = .allSupported ↔ aligned check_ef5ac17367ca_1 e :=
  allSupported_iff check_ef5ac17367ca_1 e
example : tests check_ef5ac17367ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务人的合法权益，营造良好的生活和工作环境，根据《中华人民共和国民法典》和国务院《物业管理条例》等有关法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_3a4804a65aff_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务人的合法权益", ["营造良好的生活和工作环境"], (some "根据《中华人民共和国民法典》和国务院《物业管理条例》等有关法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_3a4804a65aff_1 (e : Evidence) :
    review check_3a4804a65aff_1 e = .allSupported ↔ aligned check_3a4804a65aff_1 e :=
  allSupported_iff check_3a4804a65aff_1 e
example : tests check_3a4804a65aff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第一条（节选）　为了加强特种设备安全监察，预防和减少事故，保障人民群众生命和财产安全，促进经济社会发展，根据《中华人民共和国安全生产法》《中华人民共和国特种设备安全法》和国务院《特种设备安全监察条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e1afc177b30_1 : Rule :=
  ⟨"加强特种设备安全监察", "预防和减少事故", ["保障人民群众生命和财产安全", "促进经济社会发展"], (some "根据《中华人民共和国安全生产法》《中华人民共和国特种设备安全法》和国务院《特种设备安全监察条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_9e1afc177b30_1 (e : Evidence) :
    review check_9e1afc177b30_1 e = .allSupported ↔ aligned check_9e1afc177b30_1 e :=
  allSupported_iff check_9e1afc177b30_1 e
example : tests check_9e1afc177b30_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第一条（节选）　为了加强电信设施的建设和保护，保障电信设施和信息安全，促进电信业健康发展，维护电信用户和电信业务经营者的合法权益，根据《中华人民共和国电信条例》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ec95f7c3ceb_1 : Rule :=
  ⟨"加强电信设施的建设和保护", "保障电信设施和信息安全", ["促进电信业健康发展", "维护电信用户和电信业务经营者的合法权益"], (some "根据《中华人民共和国电信条例》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_4ec95f7c3ceb_1 (e : Evidence) :
    review check_4ec95f7c3ceb_1 e = .allSupported ↔ aligned check_4ec95f7c3ceb_1 e :=
  allSupported_iff check_4ec95f7c3ceb_1 e
example : tests check_4ec95f7c3ceb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第一条（节选）　为加强电力设施的保护，保障电力生产、供应和建设的顺利进行，维护公共安全，根据国家有关法律、法规的规定，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf1ce8b61574_1 : Rule :=
  ⟨"加强电力设施的保护", "保障电力生产、供应和建设的顺利进行", ["维护公共安全"], (some "根据国家有关法律、法规的规定"), (some "结合自治区实际")⟩
theorem rule_cf1ce8b61574_1 (e : Evidence) :
    review check_cf1ce8b61574_1 e = .allSupported ↔ aligned check_cf1ce8b61574_1 e :=
  allSupported_iff check_cf1ce8b61574_1 e
example : tests check_cf1ce8b61574_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，预防、减少交通事故和火灾事故，保护公民人身和财产安全，根据《中华人民共和国道路交通安全法》、《中华人民共和国消防法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_9139632c2e46_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["预防、减少交通事故和火灾事故", "保护公民人身和财产安全"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国消防法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_9139632c2e46_1 (e : Evidence) :
    review check_9139632c2e46_1 e = .allSupported ↔ aligned check_9139632c2e46_1 e :=
  allSupported_iff check_9139632c2e46_1 e
example : tests check_9139632c2e46_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第一条（节选）　为了促进矿产资源合理开发利用，加强矿产资源和生态环境保护，维护矿产资源国家所有者权益和矿业权人合法权益，推动自治区矿业高质量发展，保障国家矿产资源安全，根据《中华人民共和国矿产资源法》、《中华人民共和国矿产资源法实施条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b2c6d067d90_1 : Rule :=
  ⟨"促进矿产资源合理开发利用", "加强矿产资源和生态环境保护", ["维护矿产资源国家所有者权益和矿业权人合法权益", "推动自治区矿业高质量发展", "保障国家矿产资源安全"], (some "根据《中华人民共和国矿产资源法》、《中华人民共和国矿产资源法实施条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_4b2c6d067d90_1 (e : Evidence) :
    review check_4b2c6d067d90_1 e = .allSupported ↔ aligned check_4b2c6d067d90_1 e :=
  allSupported_iff check_4b2c6d067d90_1 e
example : tests check_4b2c6d067d90_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第一条（节选）　为了提升社会诚信意识和信用水平，促进和规范社会信用体系建设，保护社会信用主体合法权益，优化营商环境，弘扬社会主义核心价值观，根据国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5e4a3629762_1 : Rule :=
  ⟨"提升社会诚信意识和信用水平", "促进和规范社会信用体系建设", ["保护社会信用主体合法权益", "优化营商环境", "弘扬社会主义核心价值观"], (some "根据国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_e5e4a3629762_1 (e : Evidence) :
    review check_e5e4a3629762_1 e = .allSupported ↔ aligned check_e5e4a3629762_1 e :=
  allSupported_iff check_e5e4a3629762_1 e
example : tests check_e5e4a3629762_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第一条（节选）　为了促进科学技术普及工作，提高公民的科学文化素质，推动自治区经济发展和社会进步，根据《中华人民共和国科学技术普及法》和有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_f6e0eb5eba3b_1 : Rule :=
  ⟨"促进科学技术普及工作", "提高公民的科学文化素质", ["推动自治区经济发展和社会进步"], (some "根据《中华人民共和国科学技术普及法》和有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_f6e0eb5eba3b_1 (e : Evidence) :
    review check_f6e0eb5eba3b_1 e = .allSupported ↔ aligned check_f6e0eb5eba3b_1 e :=
  allSupported_iff check_f6e0eb5eba3b_1 e
example : tests check_f6e0eb5eba3b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第一条（节选）　为了保障粮食有效供给，确保国家粮食安全，提高防范和抵御粮食安全风险能力，维护经济社会稳定和国家安全，根据《中华人民共和国粮食安全保障法》、国务院《粮食流通管理条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_feef28811da8_1 : Rule :=
  ⟨"保障粮食有效供给", "确保国家粮食安全", ["提高防范和抵御粮食安全风险能力", "维护经济社会稳定和国家安全"], (some "根据《中华人民共和国粮食安全保障法》、国务院《粮食流通管理条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_feef28811da8_1 (e : Evidence) :
    review check_feef28811da8_1 e = .allSupported ↔ aligned check_feef28811da8_1 e :=
  allSupported_iff check_feef28811da8_1 e
example : tests check_feef28811da8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第一条（节选）　为了发展精神卫生事业，规范精神卫生服务，促进公民心理健康，维护精神障碍患者的合法权益，根据《中华人民共和国精神卫生法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_b498fa8ea938_1 : Rule :=
  ⟨"发展精神卫生事业", "规范精神卫生服务", ["促进公民心理健康", "维护精神障碍患者的合法权益"], (some "根据《中华人民共和国精神卫生法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_b498fa8ea938_1 (e : Evidence) :
    review check_b498fa8ea938_1 e = .allSupported ↔ aligned check_b498fa8ea938_1 e :=
  allSupported_iff check_b498fa8ea938_1 e
example : tests check_b498fa8ea938_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第一条（节选）　为了保护人的生命和健康，维护人的尊严，发扬人道主义精神，培育和践行社会主义核心价值观，保障和规范红十字会依法履行职责，根据《中华人民共和国红十字会法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d56e5c5938b_1 : Rule :=
  ⟨"保护人的生命和健康", "维护人的尊严", ["发扬人道主义精神", "培育和践行社会主义核心价值观", "保障和规范红十字会依法履行职责"], (some "根据《中华人民共和国红十字会法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_6d56e5c5938b_1 (e : Evidence) :
    review check_6d56e5c5938b_1 e = .allSupported ↔ aligned check_6d56e5c5938b_1 e :=
  allSupported_iff check_6d56e5c5938b_1 e
example : tests check_6d56e5c5938b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第一条（节选）　为加强统计工作的管理和监督，保障统计资料的准确、及时，根据《中华人民共和国统计法》及有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_1ff5b670963e_1 : Rule :=
  ⟨"加强统计工作的管理和监督", "保障统计资料的准确、及时", [], (some "根据《中华人民共和国统计法》及有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_1ff5b670963e_1 (e : Evidence) :
    review check_1ff5b670963e_1 e = .allSupported ↔ aligned check_1ff5b670963e_1 e :=
  allSupported_iff check_1ff5b670963e_1 e
example : tests check_1ff5b670963e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第一条（节选）　为了保障老年人合法权益，弘扬中华民族养老、孝老、敬老、助老的美德，根据《中华人民共和国老年人权益保障法》等法律法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_bbafc62abd6b_1 : Rule :=
  ⟨"保障老年人合法权益", "弘扬中华民族养老、孝老、敬老、助老的美德", [], (some "根据《中华人民共和国老年人权益保障法》等法律法规"), (some "结合自治区实际")⟩
theorem rule_bbafc62abd6b_1 (e : Evidence) :
    review check_bbafc62abd6b_1 e = .allSupported ↔ aligned check_bbafc62abd6b_1 e :=
  allSupported_iff check_bbafc62abd6b_1 e
example : tests check_bbafc62abd6b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第一条（节选）　为了加强水资源节约集约利用，保障水安全，推动生态文明建设和经济社会高质量发展，根据《中华人民共和国水法》、《中华人民共和国黄河保护法》和国务院《节约用水条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_ca4ab8dafed7_1 : Rule :=
  ⟨"加强水资源节约集约利用", "保障水安全", ["推动生态文明建设和经济社会高质量发展"], (some "根据《中华人民共和国水法》、《中华人民共和国黄河保护法》和国务院《节约用水条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_ca4ab8dafed7_1 (e : Evidence) :
    review check_ca4ab8dafed7_1 e = .allSupported ↔ aligned check_ca4ab8dafed7_1 e :=
  allSupported_iff check_ca4ab8dafed7_1 e
example : tests check_ca4ab8dafed7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第一条（节选）　为完善人民代表大会制度，加强苏木、乡、民族乡、镇人民代表大会工作，根据《中华人民共和国宪法》、《中华人民共和国民族区域自治法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定，结合自治区的实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f6b287f57d4_1 : Rule :=
  ⟨"完善人民代表大会制度", "加强苏木、乡、民族乡、镇人民代表大会工作", [], (some "根据《中华人民共和国宪法》、《中华人民共和国民族区域自治法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定"), (some "结合自治区的实际")⟩
theorem rule_5f6b287f57d4_1 (e : Evidence) :
    review check_5f6b287f57d4_1 e = .allSupported ↔ aligned check_5f6b287f57d4_1 e :=
  allSupported_iff check_5f6b287f57d4_1 e
example : tests check_5f6b287f57d4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第一条（节选）　为了保护、建设和合理利用草原，促进人与自然和谐共生，建设我国北方重要生态安全屏障和国家重要农畜产品生产基地，保障经济和社会可持续发展，根据《中华人民共和国草原法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a9b6a3c3d84_1 : Rule :=
  ⟨"保护、建设和合理利用草原", "促进人与自然和谐共生", ["建设我国北方重要生态安全屏障和国家重要农畜产品生产基地", "保障经济和社会可持续发展"], (some "根据《中华人民共和国草原法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_0a9b6a3c3d84_1 (e : Evidence) :
    review check_0a9b6a3c3d84_1 e = .allSupported ↔ aligned check_0a9b6a3c3d84_1 e :=
  allSupported_iff check_0a9b6a3c3d84_1 e
example : tests check_0a9b6a3c3d84_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第一条（节选）　为了依法保护草原、维护生态安全，实现草原资源永续利用，推动草原畜牧业发展与草原生态保护相协调，根据《中华人民共和国草原法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8399a4da9b8_1 : Rule :=
  ⟨"依法保护草原、维护生态安全", "实现草原资源永续利用", ["推动草原畜牧业发展与草原生态保护相协调"], (some "根据《中华人民共和国草原法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_f8399a4da9b8_1 (e : Evidence) :
    review check_f8399a4da9b8_1 e = .allSupported ↔ aligned check_f8399a4da9b8_1 e :=
  allSupported_iff check_f8399a4da9b8_1 e
example : tests check_f8399a4da9b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第一条（节选）　为加强计量监督管理，保障国家计量单位制的统一和量值准确可靠，保护生产者、经营者、消费者的合法权益，根据《中华人民共和国计量法》等有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_67c8054eef66_1 : Rule :=
  ⟨"加强计量监督管理", "保障国家计量单位制的统一和量值准确可靠", ["保护生产者、经营者、消费者的合法权益"], (some "根据《中华人民共和国计量法》等有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_67c8054eef66_1 (e : Evidence) :
    review check_67c8054eef66_1 e = .allSupported ↔ aligned check_67c8054eef66_1 e :=
  allSupported_iff check_67c8054eef66_1 e
example : tests check_67c8054eef66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护用户合法权益，促进邮政业健康发展，适应经济社会发展和人民生活需要，根据《中华人民共和国邮政法》和国家有关法律、法规的规定，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_af706742a885_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护用户合法权益", "促进邮政业健康发展", "适应经济社会发展和人民生活需要"], (some "根据《中华人民共和国邮政法》和国家有关法律、法规的规定"), (some "结合自治区实际")⟩
theorem rule_af706742a885_1 (e : Evidence) :
    review check_af706742a885_1 e = .allSupported ↔ aligned check_af706742a885_1 e :=
  allSupported_iff check_af706742a885_1 e
example : tests check_af706742a885_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第一条（节选）　为了继承和弘扬中华优秀传统文化，加强非物质文化遗产保护工作，根据《中华人民共和国非物质文化遗产法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_6aff1fe5dfaf_1 : Rule :=
  ⟨"继承和弘扬中华优秀传统文化", "加强非物质文化遗产保护工作", [], (some "根据《中华人民共和国非物质文化遗产法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_6aff1fe5dfaf_1 (e : Evidence) :
    review check_6aff1fe5dfaf_1 e = .allSupported ↔ aligned check_6aff1fe5dfaf_1 e :=
  allSupported_iff check_6aff1fe5dfaf_1 e
example : tests check_6aff1fe5dfaf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第一条（节选）　为了加强革命文物保护利用，弘扬革命文化，传承红色基因，充分发挥革命文物在开展爱国主义教育、培育社会主义核心价值观、全面推进中华民族伟大复兴中的重要作用，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_2076cf565ee9_1 : Rule :=
  ⟨"加强革命文物保护利用", "弘扬革命文化", ["传承红色基因", "充分发挥革命文物在开展爱国主义教育、培育社会主义核心价值观、全面推进中华民族伟大复兴中的重要作用"], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_2076cf565ee9_1 (e : Evidence) :
    review check_2076cf565ee9_1 e = .allSupported ↔ aligned check_2076cf565ee9_1 e :=
  allSupported_iff check_2076cf565ee9_1 e
example : tests check_2076cf565ee9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第一条（节选）　为了规范预算绩效管理，健全预算制度，提高财政资源配置效率和使用效益，提高预算管理水平，提升公共服务质量，根据《中华人民共和国预算法》、《中华人民共和国预算法实施条例》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_dab818efd14d_1 : Rule :=
  ⟨"规范预算绩效管理", "健全预算制度", ["提高财政资源配置效率和使用效益", "提高预算管理水平", "提升公共服务质量"], (some "根据《中华人民共和国预算法》、《中华人民共和国预算法实施条例》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_dab818efd14d_1 (e : Evidence) :
    review check_dab818efd14d_1 e = .allSupported ↔ aligned check_dab818efd14d_1 e :=
  allSupported_iff check_dab818efd14d_1 e
example : tests check_dab818efd14d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，维护公众身体健康，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_c8d78feeb680_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", ["维护公众身体健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_c8d78feeb680_1 (e : Evidence) :
    review check_c8d78feeb680_1 e = .allSupported ↔ aligned check_c8d78feeb680_1 e :=
  allSupported_iff check_c8d78feeb680_1 e
example : tests check_c8d78feeb680_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第一条（节选）　为了促进高速公路事业的发展，保障高速公路完好、安全和畅通，根据《中华人民共和国公路法》和国家有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_3e52f676acb8_1 : Rule :=
  ⟨"促进高速公路事业的发展", "保障高速公路完好、安全和畅通", [], (some "根据《中华人民共和国公路法》和国家有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_3e52f676acb8_1 (e : Evidence) :
    review check_3e52f676acb8_1 e = .allSupported ↔ aligned check_3e52f676acb8_1 e :=
  allSupported_iff check_3e52f676acb8_1 e
example : tests check_3e52f676acb8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
