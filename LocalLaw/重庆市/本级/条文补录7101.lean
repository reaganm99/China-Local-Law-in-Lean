import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第一条（节选）　为保障专业技术人员接受继续教育的权利，促使用人单位履行继续教育责任，提高专业技术人员的综合素质和能力，适应社会发展和经济建设的需要，根据《中华人民共和国教育法》、《中华人民共和国科学技术进步法》等有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a0da3fb73045_1 : Rule :=
  ⟨"保障专业技术人员接受继续教育的权利", "促使用人单位履行继续教育责任", ["提高专业技术人员的综合素质和能力", "适应社会发展和经济建设的需要"], (some "根据《中华人民共和国教育法》、《中华人民共和国科学技术进步法》等有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_a0da3fb73045_1 (e : Evidence) :
    review check_a0da3fb73045_1 e = .allSupported ↔ aligned check_a0da3fb73045_1 e :=
  allSupported_iff check_a0da3fb73045_1 e
example : tests check_a0da3fb73045_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第一条（节选）　为了保护专利权人的合法权益，提升专利管理和服务水平，鼓励发明创造及其应用，促进科学技术创新和进步，加快建设具有全国影响力的科技创新中心，推动经济社会高质量发展，根据《中华人民共和国专利法》《中华人民共和国专利法实施细则》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c490ba76abd3_1 : Rule :=
  ⟨"保护专利权人的合法权益", "提升专利管理和服务水平", ["鼓励发明创造及其应用", "促进科学技术创新和进步", "加快建设具有全国影响力的科技创新中心", "推动经济社会高质量发展"], (some "根据《中华人民共和国专利法》《中华人民共和国专利法实施细则》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c490ba76abd3_1 (e : Evidence) :
    review check_c490ba76abd3_1 e = .allSupported ↔ aligned check_c490ba76abd3_1 e :=
  allSupported_iff check_c490ba76abd3_1 e
example : tests check_c490ba76abd3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第一条（节选）　为了优化中小企业发展环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业高质量发展，发挥中小企业在国民经济和社会发展中的重要作用，根据《中华人民共和国中小企业促进法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_01a011b1d5d0_1 : Rule :=
  ⟨"优化中小企业发展环境", "保障中小企业公平参与市场竞争", ["维护中小企业合法权益", "支持中小企业创业创新", "促进中小企业高质量发展", "发挥中小企业在国民经济和社会发展中的重要作用"], (some "根据《中华人民共和国中小企业促进法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_01a011b1d5d0_1 (e : Evidence) :
    review check_01a011b1d5d0_1 e = .allSupported ↔ aligned check_01a011b1d5d0_1 e :=
  allSupported_iff check_01a011b1d5d0_1 e
example : tests check_01a011b1d5d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第一条（节选）　为了保障适龄儿童、少年接受义务教育的权利，保证义务教育的实施，统筹城乡义务教育发展，根据《中华人民共和国义务教育法》和有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_309203bf7c3a_1 : Rule :=
  ⟨"保障适龄儿童、少年接受义务教育的权利", "保证义务教育的实施", ["统筹城乡义务教育发展"], (some "根据《中华人民共和国义务教育法》和有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_309203bf7c3a_1 (e : Evidence) :
    review check_309203bf7c3a_1 e = .allSupported ↔ aligned check_309203bf7c3a_1 e :=
  allSupported_iff check_309203bf7c3a_1 e
example : tests check_309203bf7c3a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第一条（节选）　为了全面推进乡村振兴，实现产业兴旺、生态宜居、乡风文明、治理有效、生活富裕，加快农业农村现代化，根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_50f12768379e_1 : Rule :=
  ⟨"全面推进乡村振兴", "实现产业兴旺、生态宜居、乡风文明、治理有效、生活富裕", ["加快农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_50f12768379e_1 (e : Evidence) :
    review check_50f12768379e_1 e = .allSupported ↔ aligned check_50f12768379e_1 e :=
  allSupported_iff check_50f12768379e_1 e
example : tests check_50f12768379e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第一条（节选）　为了加强对产品质量的监督管理，提高产品质量水平，明确产品质量责任，保护消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0dd2d8b7571c_1 : Rule :=
  ⟨"加强对产品质量的监督管理", "提高产品质量水平", ["明确产品质量责任", "保护消费者的合法权益", "维护社会经济秩序"], (some "根据《中华人民共和国产品质量法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0dd2d8b7571c_1 (e : Evidence) :
    review check_0dd2d8b7571c_1 e = .allSupported ↔ aligned check_0dd2d8b7571c_1 e :=
  allSupported_iff check_0dd2d8b7571c_1 e
example : tests check_0dd2d8b7571c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第一条（节选）　为了规范人力资源市场活动，培育和发展人力资源市场，推动人力资源合理流动和优化配置，促进就业创业，根据《中华人民共和国就业促进法》、《人力资源市场暂行条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_36aa6ed1d30c_1 : Rule :=
  ⟨"规范人力资源市场活动", "培育和发展人力资源市场", ["推动人力资源合理流动和优化配置", "促进就业创业"], (some "根据《中华人民共和国就业促进法》、《人力资源市场暂行条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_36aa6ed1d30c_1 (e : Evidence) :
    review check_36aa6ed1d30c_1 e = .allSupported ↔ aligned check_36aa6ed1d30c_1 e :=
  allSupported_iff check_36aa6ed1d30c_1 e
example : tests check_36aa6ed1d30c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第一条（节选）　为了保障市人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，做好代表建议、批评和意见的提出、交办、办理、评价和监督工作，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4dde4c1cf394_1 : Rule :=
  ⟨"保障市人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "做好代表建议、批评和意见的提出、交办、办理、评价和监督工作", [], (some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律规定"), (some "结合本市实际")⟩
theorem rule_4dde4c1cf394_1 (e : Evidence) :
    review check_4dde4c1cf394_1 e = .allSupported ↔ aligned check_4dde4c1cf394_1 e :=
  allSupported_iff check_4dde4c1cf394_1 e
example : tests check_4dde4c1cf394_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第一条（节选）　为了保障市人民代表大会代表（以下简称代表）依法行使提出议案的权利，提高代表议案工作质量，发挥代表作用，发展全过程人民民主，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_60e5784da9e6_1 : Rule :=
  ⟨"保障市人民代表大会代表（以下简称代表）依法行使提出议案的权利", "提高代表议案工作质量", ["发挥代表作用", "发展全过程人民民主"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律规定"), (some "结合本市实际")⟩
theorem rule_60e5784da9e6_1 (e : Evidence) :
    review check_60e5784da9e6_1 e = .allSupported ↔ aligned check_60e5784da9e6_1 e :=
  allSupported_iff check_60e5784da9e6_1 e
example : tests check_60e5784da9e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
原文节选
第一条（节选）　为了保障重庆市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论决定重大事项的职权，促进决策科学化、民主化、法治化，根据宪法和有关法律，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_2fd623423ffc_1 : Rule :=
  ⟨"保障重庆市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论决定重大事项的职权", "促进决策科学化、民主化、法治化", [], (some "根据宪法和有关法律"), (some "结合本市实际")⟩
theorem rule_2fd623423ffc_1 (e : Evidence) :
    review check_2fd623423ffc_1 e = .allSupported ↔ aligned check_2fd623423ffc_1 e :=
  allSupported_iff check_2fd623423ffc_1 e
example : tests check_2fd623423ffc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第一条（节选）　为了健全市人民代表大会常务委员会（以下简称常委会）的议事程序，保障和规范其行使职权，提高会议质量和议事效率，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_e4757f3902c2_1 : Rule :=
  ⟨"健全市人民代表大会常务委员会（以下简称常委会）的议事程序", "保障和规范其行使职权", ["提高会议质量和议事效率"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律"), (some "结合本市实际")⟩
theorem rule_e4757f3902c2_1 (e : Evidence) :
    review check_e4757f3902c2_1 e = .allSupported ↔ aligned check_e4757f3902c2_1 e :=
  allSupported_iff check_e4757f3902c2_1 e
example : tests check_e4757f3902c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第一条（节选）　为了保障市人民代表大会依法行使职权，提高议事质量和效率，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_d51fe30272d4_1 : Rule :=
  ⟨"保障市人民代表大会依法行使职权", "提高议事质量和效率", [], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定"), (some "结合本市实际")⟩
theorem rule_d51fe30272d4_1 (e : Evidence) :
    review check_d51fe30272d4_1 e = .allSupported ↔ aligned check_d51fe30272d4_1 e :=
  allSupported_iff check_d51fe30272d4_1 e
example : tests check_d51fe30272d4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第一条（节选）　为促进扩大开放，推动经济社会又好又快发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6021afe05ab6_1 : Rule :=
  ⟨"促进扩大开放", "推动经济社会又好又快发展", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_6021afe05ab6_1 (e : Evidence) :
    review check_6021afe05ab6_1 e = .allSupported ↔ aligned check_6021afe05ab6_1 e :=
  allSupported_iff check_6021afe05ab6_1 e
example : tests check_6021afe05ab6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第一条（节选）　为了促进科技成果转化，规范科技成果转化活动，实施科教兴渝和可持续发展战略，推动经济建设和社会发展，根据《中华人民共和国促进科技成果转化法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a891e7501187_1 : Rule :=
  ⟨"促进科技成果转化", "规范科技成果转化活动", ["实施科教兴渝和可持续发展战略", "推动经济建设和社会发展"], (some "根据《中华人民共和国促进科技成果转化法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a891e7501187_1 (e : Evidence) :
    review check_a891e7501187_1 e = .allSupported ↔ aligned check_a891e7501187_1 e :=
  allSupported_iff check_a891e7501187_1 e
example : tests check_a891e7501187_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第一条（节选）　为了加强本市停车管理，提升停车服务水平，规范停车秩序，改善交通环境，促进城市综合交通体系协调可持续发展，根据《中华人民共和国城乡规划法》、《中华人民共和国道路交通安全法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6771ebc2688f_1 : Rule :=
  ⟨"加强本市停车管理", "提升停车服务水平", ["规范停车秩序", "改善交通环境", "促进城市综合交通体系协调可持续发展"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国道路交通安全法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6771ebc2688f_1 (e : Evidence) :
    review check_6771ebc2688f_1 e = .allSupported ↔ aligned check_6771ebc2688f_1 e :=
  allSupported_iff check_6771ebc2688f_1 e
example : tests check_6771ebc2688f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第一条（节选）　为了促进全民健身活动的开展，保障公民在全民健身活动中的合法权益，提高公民身体素质，推动健康中国战略实施，根据《中华人民共和国体育法》《全民健身条例》《公共文化体育设施条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_324ff434fc20_1 : Rule :=
  ⟨"促进全民健身活动的开展", "保障公民在全民健身活动中的合法权益", ["提高公民身体素质", "推动健康中国战略实施"], (some "根据《中华人民共和国体育法》《全民健身条例》《公共文化体育设施条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_324ff434fc20_1 (e : Evidence) :
    review check_324ff434fc20_1 e = .allSupported ↔ aligned check_324ff434fc20_1 e :=
  allSupported_iff check_324ff434fc20_1 e
example : tests check_324ff434fc20_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第一条（节选）　为了减少吸烟对公众健康的危害，创造良好公共环境，提升社会文明水平，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f803890da3c_1 : Rule :=
  ⟨"减少吸烟对公众健康的危害", "创造良好公共环境", ["提升社会文明水平"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_7f803890da3c_1 (e : Evidence) :
    review check_7f803890da3c_1 e = .allSupported ↔ aligned check_7f803890da3c_1 e :=
  allSupported_iff check_7f803890da3c_1 e
example : tests check_7f803890da3c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第一条（节选）　为了加强公共汽车客运管理，保障运营安全，规范运营秩序，提高运营服务质量，维护乘客和公共汽车客运经营企业及其从业人员的合法权益，促进公共汽车客运优先发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e8bbcef12b25_1 : Rule :=
  ⟨"加强公共汽车客运管理", "保障运营安全", ["规范运营秩序", "提高运营服务质量", "维护乘客和公共汽车客运经营企业及其从业人员的合法权益", "促进公共汽车客运优先发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e8bbcef12b25_1 (e : Evidence) :
    review check_e8bbcef12b25_1 e = .allSupported ↔ aligned check_e8bbcef12b25_1 e :=
  allSupported_iff check_e8bbcef12b25_1 e
example : tests check_e8bbcef12b25_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第一条（节选）　为了加强公路管理，保障公路完好、安全和畅通，提高公路服务水平，促进公路事业发展，根据《中华人民共和国公路法》、《公路安全保护条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd6e978d743a_1 : Rule :=
  ⟨"加强公路管理", "保障公路完好、安全和畅通", ["提高公路服务水平", "促进公路事业发展"], (some "根据《中华人民共和国公路法》、《公路安全保护条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_bd6e978d743a_1 (e : Evidence) :
    review check_bd6e978d743a_1 e = .allSupported ↔ aligned check_bd6e978d743a_1 e :=
  allSupported_iff check_bd6e978d743a_1 e
example : tests check_bd6e978d743a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第一条（节选）　为了积极应对人口老龄化，满足多元化养老服务需求，规范养老服务工作，促进养老服务高质量发展，根据《中华人民共和国老年人权益保障法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d1e863f783fb_1 : Rule :=
  ⟨"积极应对人口老龄化", "满足多元化养老服务需求", ["规范养老服务工作", "促进养老服务高质量发展"], (some "根据《中华人民共和国老年人权益保障法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d1e863f783fb_1 (e : Evidence) :
    review check_d1e863f783fb_1 e = .allSupported ↔ aligned check_d1e863f783fb_1 e :=
  allSupported_iff check_d1e863f783fb_1 e
example : tests check_d1e863f783fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第一条（节选）　为了鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械，促进农业机械化，建设现代农业，根据《中华人民共和国农业机械化促进法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_546193f402a3_1 : Rule :=
  ⟨"鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械", "促进农业机械化", ["建设现代农业"], (some "根据《中华人民共和国农业机械化促进法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_546193f402a3_1 (e : Evidence) :
    review check_546193f402a3_1 e = .allSupported ↔ aligned check_546193f402a3_1 e :=
  allSupported_iff check_546193f402a3_1 e
example : tests check_546193f402a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第一条（节选）　为了保障农村公路安全畅通，推动农村公路高质量发展，服务和支撑乡村全面振兴，促进农业农村现代化，根据《中华人民共和国公路法》、《农村公路条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad3359e67892_1 : Rule :=
  ⟨"保障农村公路安全畅通", "推动农村公路高质量发展", ["服务和支撑乡村全面振兴", "促进农业农村现代化"], (some "根据《中华人民共和国公路法》、《农村公路条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ad3359e67892_1 (e : Evidence) :
    review check_ad3359e67892_1 e = .allSupported ↔ aligned check_ad3359e67892_1 e :=
  allSupported_iff check_ad3359e67892_1 e
example : tests check_ad3359e67892_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第一条（节选）　为了改善农村卫生保健条件，提高农民健康水平，促进农村社会经济发展，根据国家有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d6e6436cdffa_1 : Rule :=
  ⟨"改善农村卫生保健条件", "提高农民健康水平", ["促进农村社会经济发展"], (some "根据国家有关规定"), (some "结合本市实际")⟩
theorem rule_d6e6436cdffa_1 (e : Evidence) :
    review check_d6e6436cdffa_1 e = .allSupported ↔ aligned check_d6e6436cdffa_1 e :=
  allSupported_iff check_d6e6436cdffa_1 e
example : tests check_d6e6436cdffa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第一条（节选）　为了加强农村集体资产管理，维护农村集体经济组织及其成员的合法权益，促进新型农村集体经济高质量发展，推进乡村全面振兴，根据《中华人民共和国农村集体经济组织法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_10fd189dace9_1 : Rule :=
  ⟨"加强农村集体资产管理", "维护农村集体经济组织及其成员的合法权益", ["促进新型农村集体经济高质量发展", "推进乡村全面振兴"], (some "根据《中华人民共和国农村集体经济组织法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_10fd189dace9_1 (e : Evidence) :
    review check_10fd189dace9_1 e = .allSupported ↔ aligned check_10fd189dace9_1 e :=
  allSupported_iff check_10fd189dace9_1 e
example : tests check_10fd189dace9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第一条（节选）　为了保护劳动者的合法权益，规范和加强劳动保障监察工作，促进劳动关系和谐和经济社会发展，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》和《劳动保障监察条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a656ddb1a62_1 : Rule :=
  ⟨"保护劳动者的合法权益", "规范和加强劳动保障监察工作", ["促进劳动关系和谐和经济社会发展"], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》和《劳动保障监察条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_4a656ddb1a62_1 (e : Evidence) :
    review check_4a656ddb1a62_1 e = .allSupported ↔ aligned check_4a656ddb1a62_1 e :=
  allSupported_iff check_4a656ddb1a62_1 e
example : tests check_4a656ddb1a62_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4
原文节选
第一条（节选）　为了加强基层民主政治建设，保障职工依法行使民主权利，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a19c28aa345_1 : Rule :=
  ⟨"加强基层民主政治建设", "保障职工依法行使民主权利", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_1a19c28aa345_1 (e : Evidence) :
    review check_1a19c28aa345_1 e = .allSupported ↔ aligned check_1a19c28aa345_1 e :=
  allSupported_iff check_1a19c28aa345_1 e
example : tests check_1a19c28aa345_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第一条（节选）　为了加强历史文化名城、名镇、名村的保护与利用，继承优秀历史文化遗产，促进城乡建设和社会文化协调发展，根据《中华人民共和国城乡规划法》、《历史文化名城名镇名村保护条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ddf2fb5a196c_1 : Rule :=
  ⟨"加强历史文化名城、名镇、名村的保护与利用", "继承优秀历史文化遗产", ["促进城乡建设和社会文化协调发展"], (some "根据《中华人民共和国城乡规划法》、《历史文化名城名镇名村保护条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ddf2fb5a196c_1 (e : Evidence) :
    review check_ddf2fb5a196c_1 e = .allSupported ↔ aligned check_ddf2fb5a196c_1 e :=
  allSupported_iff check_ddf2fb5a196c_1 e
example : tests check_ddf2fb5a196c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第一条（节选）　为了保护和鼓励台湾同胞在本市投资，促进本市与台湾地区经贸往来和融合发展，根据《中华人民共和国台湾同胞投资保护法》、《中华人民共和国台湾同胞投资保护法实施细则》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_da46986c004a_1 : Rule :=
  ⟨"保护和鼓励台湾同胞在本市投资", "促进本市与台湾地区经贸往来和融合发展", [], (some "根据《中华人民共和国台湾同胞投资保护法》、《中华人民共和国台湾同胞投资保护法实施细则》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_da46986c004a_1 (e : Evidence) :
    review check_da46986c004a_1 e = .allSupported ↔ aligned check_da46986c004a_1 e :=
  allSupported_iff check_da46986c004a_1 e
example : tests check_da46986c004a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第一条（节选）　为了规范司法鉴定活动，加强司法鉴定管理，提高司法鉴定质量和公信力，促进司法公正，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ec003e486ca_1 : Rule :=
  ⟨"规范司法鉴定活动", "加强司法鉴定管理", ["提高司法鉴定质量和公信力", "促进司法公正"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_7ec003e486ca_1 (e : Evidence) :
    review check_7ec003e486ca_1 e = .allSupported ↔ aligned check_7ec003e486ca_1 e :=
  allSupported_iff check_7ec003e486ca_1 e
example : tests check_7ec003e486ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第一条（节选）　为了保障本市各级人民代表大会常务委员会（以下简称人大常委会）行使任免权，规范决定任免、任免、批准任免等工作，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d247b3f1c772_1 : Rule :=
  ⟨"保障本市各级人民代表大会常务委员会（以下简称人大常委会）行使任免权", "规范决定任免、任免、批准任免等工作", [], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律的规定"), (some "结合本市实际")⟩
theorem rule_d247b3f1c772_1 (e : Evidence) :
    review check_d247b3f1c772_1 e = .allSupported ↔ aligned check_d247b3f1c772_1 e :=
  allSupported_iff check_d247b3f1c772_1 e
example : tests check_d247b3f1c772_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第一条（节选）　为了规范本市各级人民代表大会常务委员会规范性文件备案审查工作，加强对规范性文件的监督，提高规范性文件质量，维护宪法、法律权威，根据宪法、《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_db50c4654fe3_1 : Rule :=
  ⟨"规范本市各级人民代表大会常务委员会规范性文件备案审查工作", "加强对规范性文件的监督", ["提高规范性文件质量", "维护宪法、法律权威"], (some "根据宪法、《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》"), (some "结合本市实际")⟩
theorem rule_db50c4654fe3_1 (e : Evidence) :
    review check_db50c4654fe3_1 e = .allSupported ↔ aligned check_db50c4654fe3_1 e :=
  allSupported_iff check_db50c4654fe3_1 e
example : tests check_db50c4654fe3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第一条（节选）　为了加强和规范哲学社会科学工作，繁荣发展新时代哲学社会科学事业，发挥哲学社会科学认识世界、传承文明、创新理论、咨政育人、服务社会的重要功能，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7dc6621b01a_1 : Rule :=
  ⟨"加强和规范哲学社会科学工作", "繁荣发展新时代哲学社会科学事业", ["发挥哲学社会科学认识世界、传承文明、创新理论、咨政育人、服务社会的重要功能"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c7dc6621b01a_1 (e : Evidence) :
    review check_c7dc6621b01a_1 e = .allSupported ↔ aligned check_c7dc6621b01a_1 e :=
  allSupported_iff check_c7dc6621b01a_1 e
example : tests check_c7dc6621b01a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第一条（节选）　为了规范本市国有土地上房屋征收与补偿活动，维护公共利益，保障被征收房屋所有权人（以下简称被征收人）的合法权益，根据《中华人民共和国民法典》、《国有土地上房屋征收与补偿条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ece454ddfa6_1 : Rule :=
  ⟨"规范本市国有土地上房屋征收与补偿活动", "维护公共利益", ["保障被征收房屋所有权人（以下简称被征收人）的合法权益"], (some "根据《中华人民共和国民法典》、《国有土地上房屋征收与补偿条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_5ece454ddfa6_1 (e : Evidence) :
    review check_5ece454ddfa6_1 e = .allSupported ↔ aligned check_5ece454ddfa6_1 e :=
  allSupported_iff check_5ece454ddfa6_1 e
example : tests check_5ece454ddfa6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第一条（节选）　为了加强土地管理，维护土地的社会主义公有制，保护、开发土地资源，合理利用土地，切实保护耕地，促进经济社会可持续发展，根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_22e4e7aa1373_1 : Rule :=
  ⟨"加强土地管理", "维护土地的社会主义公有制", ["保护、开发土地资源", "合理利用土地", "切实保护耕地", "促进经济社会可持续发展"], (some "根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_22e4e7aa1373_1 (e : Evidence) :
    review check_22e4e7aa1373_1 e = .allSupported ↔ aligned check_22e4e7aa1373_1 e :=
  allSupported_iff check_22e4e7aa1373_1 e
example : tests check_22e4e7aa1373_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第一条（节选）　为了加强和规范地名管理，适应经济社会发展、人民生产生活和对外交往的需要，传承发展中华优秀文化，根据《地名管理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_57ba35863e8a_1 : Rule :=
  ⟨"加强和规范地名管理", "适应经济社会发展、人民生产生活和对外交往的需要", ["传承发展中华优秀文化"], (some "根据《地名管理条例》"), (some "结合本市实际")⟩
theorem rule_57ba35863e8a_1 (e : Evidence) :
    review check_57ba35863e8a_1 e = .allSupported ↔ aligned check_57ba35863e8a_1 e :=
  allSupported_iff check_57ba35863e8a_1 e
example : tests check_57ba35863e8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第一条（节选）　为了规范本市地方立法活动，提高地方立法质量和效率，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等法律，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6e1533977beb_1 : Rule :=
  ⟨"规范本市地方立法活动", "提高地方立法质量和效率", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等法律"), (some "结合本市实际")⟩
theorem rule_6e1533977beb_1 (e : Evidence) :
    review check_6e1533977beb_1 e = .allSupported ↔ aligned check_6e1533977beb_1 e :=
  allSupported_iff check_6e1533977beb_1 e
example : tests check_6e1533977beb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第一条（节选）　为了规范地方金融组织及其活动，加强地方金融监督管理，防范和化解金融风险，维护金融消费者合法权益，促进地方金融高质量发展，服务西部金融中心建设，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c676c9272f7e_1 : Rule :=
  ⟨"规范地方金融组织及其活动", "加强地方金融监督管理", ["防范和化解金融风险", "维护金融消费者合法权益", "促进地方金融高质量发展", "服务西部金融中心建设"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c676c9272f7e_1 (e : Evidence) :
    review check_c676c9272f7e_1 e = .allSupported ↔ aligned check_c676c9272f7e_1 e :=
  allSupported_iff check_c676c9272f7e_1 e
example : tests check_c676c9272f7e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第一条（节选）　为了保障居民基本生活，规范最低生活保障制度，根据《社会救助暂行办法》和《城市居民最低生活保障条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d91112b9b8a_1 : Rule :=
  ⟨"保障居民基本生活", "规范最低生活保障制度", [], (some "根据《社会救助暂行办法》和《城市居民最低生活保障条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_5d91112b9b8a_1 (e : Evidence) :
    review check_5d91112b9b8a_1 e = .allSupported ↔ aligned check_5d91112b9b8a_1 e :=
  allSupported_iff check_5d91112b9b8a_1 e
example : tests check_5d91112b9b8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第一条（节选）　为了规范城市供水、用水，维护用水人和供水企业的合法权益，保障城市生活、生产用水和其他用水，建设节水型城市，推动高质量发展、创造高品质生活，根据《中华人民共和国水法》《城市供水条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_53c41b5a7915_1 : Rule :=
  ⟨"规范城市供水、用水", "维护用水人和供水企业的合法权益", ["保障城市生活、生产用水和其他用水", "建设节水型城市", "推动高质量发展、创造高品质生活"], (some "根据《中华人民共和国水法》《城市供水条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_53c41b5a7915_1 (e : Evidence) :
    review check_53c41b5a7915_1 e = .allSupported ↔ aligned check_53c41b5a7915_1 e :=
  allSupported_iff check_53c41b5a7915_1 e
example : tests check_53c41b5a7915_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第一条（节选）　为了规范房地产开发经营和监督管理活动，维护房地产开发经营活动当事人的合法权益，保障和促进房地产业的健康发展，根据《中华人民共和国城市房地产管理法》、《城市房地产开发经营管理条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f74a22250d8_1 : Rule :=
  ⟨"规范房地产开发经营和监督管理活动", "维护房地产开发经营活动当事人的合法权益", ["保障和促进房地产业的健康发展"], (some "根据《中华人民共和国城市房地产管理法》、《城市房地产开发经营管理条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3f74a22250d8_1 (e : Evidence) :
    review check_3f74a22250d8_1 e = .allSupported ↔ aligned check_3f74a22250d8_1 e :=
  allSupported_iff check_3f74a22250d8_1 e
example : tests check_3f74a22250d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第一条（节选）　为了加强城市管线工作，推进城市管线集约高效建设和使用，保障城市公共安全，提升超大城市现代化治理水平，根据《中华人民共和国城乡规划法》、《中华人民共和国建筑法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b5d1b11c9b6_1 : Rule :=
  ⟨"加强城市管线工作", "推进城市管线集约高效建设和使用", ["保障城市公共安全", "提升超大城市现代化治理水平"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国建筑法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_7b5d1b11c9b6_1 (e : Evidence) :
    review check_7b5d1b11c9b6_1 e = .allSupported ↔ aligned check_7b5d1b11c9b6_1 e :=
  allSupported_iff check_7b5d1b11c9b6_1 e
example : tests check_7b5d1b11c9b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第一条（节选）　为了规范基层法律服务工作，保障基层法律服务工作者依法执业，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6ddbca4bca15_1 : Rule :=
  ⟨"规范基层法律服务工作", "保障基层法律服务工作者依法执业", [], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6ddbca4bca15_1 (e : Evidence) :
    review check_6ddbca4bca15_1 e = .allSupported ↔ aligned check_6ddbca4bca15_1 e :=
  allSupported_iff check_6ddbca4bca15_1 e
example : tests check_6ddbca4bca15_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第一条（节选）　为保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_01c5111672d9_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_01c5111672d9_1 (e : Evidence) :
    review check_01c5111672d9_1 e = .allSupported ↔ aligned check_01c5111672d9_1 e :=
  allSupported_iff check_01c5111672d9_1 e
example : tests check_01c5111672d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第一条（节选）　为了规范和保障大综合一体化行政执法工作，全面推进严格规范公正文明执法，提升行政执法质量和效能，保护公民、法人和其他组织的合法权益，推动建立健全大综合一体化城市综合治理体制机制，根据《中华人民共和国行政处罚法》、《中华人民共和国行政强制法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4b13ef22c8d_1 : Rule :=
  ⟨"规范和保障大综合一体化行政执法工作", "全面推进严格规范公正文明执法", ["提升行政执法质量和效能", "保护公民、法人和其他组织的合法权益", "推动建立健全大综合一体化城市综合治理体制机制"], (some "根据《中华人民共和国行政处罚法》、《中华人民共和国行政强制法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_e4b13ef22c8d_1 (e : Evidence) :
    review check_e4b13ef22c8d_1 e = .allSupported ↔ aligned check_e4b13ef22c8d_1 e :=
  allSupported_iff check_e4b13ef22c8d_1 e
example : tests check_e4b13ef22c8d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第一条（节选）　为了加强大足石刻保护，促进大足石刻科学研究工作，传承和弘扬中华民族优秀历史文化，根据《中华人民共和国文物保护法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b84bd87824c1_1 : Rule :=
  ⟨"加强大足石刻保护", "促进大足石刻科学研究工作", ["传承和弘扬中华民族优秀历史文化"], (some "根据《中华人民共和国文物保护法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b84bd87824c1_1 (e : Evidence) :
    review check_b84bd87824c1_1 e = .allSupported ↔ aligned check_b84bd87824c1_1 e :=
  allSupported_iff check_b84bd87824c1_1 e
example : tests check_b84bd87824c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第一条（节选）　为了加强天然气管理，保障天然气供应，防止天然气安全事故，保障公众生命、财产安全和公共安全，维护天然气用户和天然气经营企业合法权益，促进天然气事业文明诚信健康发展，根据有关法律和国务院《城镇燃气管理条例》等行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb459f0b56b4_1 : Rule :=
  ⟨"加强天然气管理", "保障天然气供应", ["防止天然气安全事故", "保障公众生命、财产安全和公共安全", "维护天然气用户和天然气经营企业合法权益", "促进天然气事业文明诚信健康发展"], (some "根据有关法律和国务院《城镇燃气管理条例》等行政法规的规定"), (some "结合本市实际")⟩
theorem rule_bb459f0b56b4_1 (e : Evidence) :
    review check_bb459f0b56b4_1 e = .allSupported ↔ aligned check_bb459f0b56b4_1 e :=
  allSupported_iff check_bb459f0b56b4_1 e
example : tests check_bb459f0b56b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第一条（节选）　为了保障失业人员在失业期间的基本生活，促进失业人员再就业，根据《中华人民共和国劳动法》和《失业保险条例》、《社会保险费征缴暂行条例》等法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e06597f54209_1 : Rule :=
  ⟨"保障失业人员在失业期间的基本生活", "促进失业人员再就业", [], (some "根据《中华人民共和国劳动法》和《失业保险条例》、《社会保险费征缴暂行条例》等法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_e06597f54209_1 (e : Evidence) :
    review check_e06597f54209_1 e = .allSupported ↔ aligned check_e06597f54209_1 e :=
  allSupported_iff check_e06597f54209_1 e
example : tests check_e06597f54209_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等，根据《中华人民共和国妇女权益保障法》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9d665c54bbbc_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等", [], (some "根据《中华人民共和国妇女权益保障法》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9d665c54bbbc_1 (e : Evidence) :
    review check_9d665c54bbbc_1 e = .allSupported ↔ aligned check_9d665c54bbbc_1 e :=
  allSupported_iff check_9d665c54bbbc_1 e
example : tests check_9d665c54bbbc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a76a38920ba6_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a76a38920ba6_1 (e : Evidence) :
    review check_a76a38920ba6_1 e = .allSupported ↔ aligned check_a76a38920ba6_1 e :=
  allSupported_iff check_a76a38920ba6_1 e
example : tests check_a76a38920ba6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国公共文化服务保障法》，加强公共文化服务体系建设，保障人民群众基本文化权益，丰富人民群众精神文化生活，传承中华优秀传统文化，弘扬社会主义核心价值观，提高社会文明素质，根据有关法律、行政法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_e5e70d0fa486_1 : Rule :=
  ⟨"贯彻实施《中华人民共和国公共文化服务保障法》", "加强公共文化服务体系建设", ["保障人民群众基本文化权益", "丰富人民群众精神文化生活", "传承中华优秀传统文化", "弘扬社会主义核心价值观", "提高社会文明素质"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_e5e70d0fa486_1 (e : Evidence) :
    review check_e5e70d0fa486_1 e = .allSupported ↔ aligned check_e5e70d0fa486_1 e :=
  allSupported_iff check_e5e70d0fa486_1 e
example : tests check_e5e70d0fa486_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第一条（节选）　为了保障本市各级人民代表大会常务委员会（以下简称人大常委会）依法行使监督职权，坚持好、完善好、运行好人民代表大会制度，发展社会主义民主政治，推进全面依法治市，根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）等有关法律的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_5da8a2c44507_1 : Rule :=
  ⟨"保障本市各级人民代表大会常务委员会（以下简称人大常委会）依法行使监督职权", "坚持好、完善好、运行好人民代表大会制度", ["发展社会主义民主政治", "推进全面依法治市"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）等有关法律的规定"), (some "结合本市实际")⟩
theorem rule_5da8a2c44507_1 (e : Evidence) :
    review check_5da8a2c44507_1 e = .allSupported ↔ aligned check_5da8a2c44507_1 e :=
  allSupported_iff check_5da8a2c44507_1 e
example : tests check_5da8a2c44507_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第一条（节选）　为了保障公民、法人和其他组织享有依法取得国家赔偿的权利，促进国家机关及其工作人员依法行使职权，根据《中华人民共和国国家赔偿法》（以下简称国家赔偿法）等法律、行政法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_c9128369c006_1 : Rule :=
  ⟨"保障公民、法人和其他组织享有依法取得国家赔偿的权利", "促进国家机关及其工作人员依法行使职权", [], (some "根据《中华人民共和国国家赔偿法》（以下简称国家赔偿法）等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c9128369c006_1 (e : Evidence) :
    review check_c9128369c006_1 e = .allSupported ↔ aligned check_c9128369c006_1 e :=
  allSupported_iff check_c9128369c006_1 e
example : tests check_c9128369c006_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a
原文节选
第一条（节选）　为推动语言文字的规范化、标准化，发挥国家通用语言文字在经济文化交流中的作用，根据《中华人民共和国国家通用语言文字法》，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_1bd6413f0e4d_1 : Rule :=
  ⟨"推动语言文字的规范化、标准化", "发挥国家通用语言文字在经济文化交流中的作用", [], (some "根据《中华人民共和国国家通用语言文字法》"), (some "结合本市实际")⟩
theorem rule_1bd6413f0e4d_1 (e : Evidence) :
    review check_1bd6413f0e4d_1 e = .allSupported ↔ aligned check_1bd6413f0e4d_1 e :=
  allSupported_iff check_1bd6413f0e4d_1 e
example : tests check_1bd6413f0e4d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第一条（节选）　为保障母亲和儿童健康，提高出生人口素质，根据《中华人民共和国母婴保健法》（以下简称母婴保健法），结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_e957d3c4857e_1 : Rule :=
  ⟨"保障母亲和儿童健康", "提高出生人口素质", [], (some "根据《中华人民共和国母婴保健法》（以下简称母婴保健法）"), (some "结合本市实际")⟩
theorem rule_e957d3c4857e_1 (e : Evidence) :
    review check_e957d3c4857e_1 e = .allSupported ↔ aligned check_e957d3c4857e_1 e :=
  allSupported_iff check_e957d3c4857e_1 e
example : tests check_e957d3c4857e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第一条（节选）　为了实施《中华人民共和国职业教育法》，推动职业教育高质量发展，提高劳动者素质和技术技能水平，促进就业创业，结合本市实际，制定本办法。
并列立法目的及地方背景
-/
def check_7886f47ea6fe_1 : Rule :=
  ⟨"实施《中华人民共和国职业教育法》", "推动职业教育高质量发展", ["提高劳动者素质和技术技能水平", "促进就业创业"], none, (some "结合本市实际")⟩
theorem rule_7886f47ea6fe_1 (e : Evidence) :
    review check_7886f47ea6fe_1 e = .allSupported ↔ aligned check_7886f47ea6fe_1 e :=
  allSupported_iff check_7886f47ea6fe_1 e
example : tests check_7886f47ea6fe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第一条（节选）　为做好长江三峡工程重庆库区的移民工作，维护移民合法权益，保障三峡工程建设顺利进行，促进三峡库区经济和社会发展，根据《长江三峡工程建设移民条例》，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_540e00300e52_1 : Rule :=
  ⟨"做好长江三峡工程重庆库区的移民工作", "维护移民合法权益", ["保障三峡工程建设顺利进行", "促进三峡库区经济和社会发展"], (some "根据《长江三峡工程建设移民条例》"), (some "结合本市实际")⟩
theorem rule_540e00300e52_1 (e : Evidence) :
    review check_540e00300e52_1 e = .allSupported ↔ aligned check_540e00300e52_1 e :=
  allSupported_iff check_540e00300e52_1 e
example : tests check_540e00300e52_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第一条（节选）　为了促进就业，促进经济发展与扩大就业相协调，促进社会和谐稳定，根据《中华人民共和国就业促进法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e3ea40d64a96_1 : Rule :=
  ⟨"促进就业", "促进经济发展与扩大就业相协调", ["促进社会和谐稳定"], (some "根据《中华人民共和国就业促进法》等法律法规"), (some "结合本市实际")⟩
theorem rule_e3ea40d64a96_1 (e : Evidence) :
    review check_e3ea40d64a96_1 e = .allSupported ↔ aligned check_e3ea40d64a96_1 e :=
  allSupported_iff check_e3ea40d64a96_1 e
example : tests check_e3ea40d64a96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第一条（节选）　为了规范居民委员会选举工作，保障居民依法行使民主权利，根据《中华人民共和国城市居民委员会组织法》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_5dc78122069b_1 : Rule :=
  ⟨"规范居民委员会选举工作", "保障居民依法行使民主权利", [], (some "根据《中华人民共和国城市居民委员会组织法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5dc78122069b_1 (e : Evidence) :
    review check_5dc78122069b_1 e = .allSupported ↔ aligned check_5dc78122069b_1 e :=
  allSupported_iff check_5dc78122069b_1 e
example : tests check_5dc78122069b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，保护传承川剧，根据《中华人民共和国非物质文化遗产法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4efb20da22f9_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "保护传承川剧", [], (some "根据《中华人民共和国非物质文化遗产法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_4efb20da22f9_1 (e : Evidence) :
    review check_4efb20da22f9_1 e = .allSupported ↔ aligned check_4efb20da22f9_1 e :=
  allSupported_iff check_4efb20da22f9_1 e
example : tests check_4efb20da22f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第一条（节选）　为了促进工业设计创新发展，提升工业设计赋能产业发展的能力，推动经济社会高质量发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0603ba94536e_1 : Rule :=
  ⟨"促进工业设计创新发展", "提升工业设计赋能产业发展的能力", ["推动经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0603ba94536e_1 (e : Evidence) :
    review check_0603ba94536e_1 e = .allSupported ↔ aligned check_0603ba94536e_1 e :=
  allSupported_iff check_0603ba94536e_1 e
example : tests check_0603ba94536e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第一条（节选）　为保障工会依法行使权利和履行义务，发挥工会在国家政治、经济和社会生活中的作用，根据《中华人民共和国工会法》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bbaa37f8d789_1 : Rule :=
  ⟨"保障工会依法行使权利和履行义务", "发挥工会在国家政治、经济和社会生活中的作用", [], (some "根据《中华人民共和国工会法》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_bbaa37f8d789_1 (e : Evidence) :
    review check_bbaa37f8d789_1 e = .allSupported ↔ aligned check_bbaa37f8d789_1 e :=
  allSupported_iff check_bbaa37f8d789_1 e
example : tests check_bbaa37f8d789_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第一条（节选）　为加强市容环境卫生管理，创造整洁、优美、文明的城市环境，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d3be3925d68_1 : Rule :=
  ⟨"加强市容环境卫生管理", "创造整洁、优美、文明的城市环境", [], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_2d3be3925d68_1 (e : Evidence) :
    review check_2d3be3925d68_1 e = .allSupported ↔ aligned check_2d3be3925d68_1 e :=
  allSupported_iff check_2d3be3925d68_1 e
example : tests check_2d3be3925d68_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第一条（节选）　为了加强市政设施管理，维护公共安全，营造宜居环境，保障城市健康运行，促进经济社会发展，根据《城市道路管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c13323a40263_1 : Rule :=
  ⟨"加强市政设施管理", "维护公共安全", ["营造宜居环境", "保障城市健康运行", "促进经济社会发展"], (some "根据《城市道路管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_c13323a40263_1 (e : Evidence) :
    review check_c13323a40263_1 e = .allSupported ↔ aligned check_c13323a40263_1 e :=
  allSupported_iff check_c13323a40263_1 e
example : tests check_c13323a40263_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第一条（节选）　为了建设更高水平的平安重庆，提升超大城市现代化治理水平，服务和保障高质量发展与现代化建设，维护国家安全、社会安定和人民安宁，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0efdf1de99bd_1 : Rule :=
  ⟨"建设更高水平的平安重庆", "提升超大城市现代化治理水平", ["服务和保障高质量发展与现代化建设", "维护国家安全、社会安定和人民安宁"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0efdf1de99bd_1 (e : Evidence) :
    review check_0efdf1de99bd_1 e = .allSupported ↔ aligned check_0efdf1de99bd_1 e :=
  allSupported_iff check_0efdf1de99bd_1 e
example : tests check_0efdf1de99bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第一条（节选）　为了加强对建筑活动的监督管理，规范建筑市场秩序，保证建筑工程质量和安全，保护建筑活动当事人的合法权益，提高建筑工程投资效益，根据《中华人民共和国建筑法》等法律、行政法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9502480e74c6_1 : Rule :=
  ⟨"加强对建筑活动的监督管理", "规范建筑市场秩序", ["保证建筑工程质量和安全", "保护建筑活动当事人的合法权益", "提高建筑工程投资效益"], (some "根据《中华人民共和国建筑法》等法律、行政法规规定"), (some "结合本市实际")⟩
theorem rule_9502480e74c6_1 (e : Evidence) :
    review check_9502480e74c6_1 e = .allSupported ↔ aligned check_9502480e74c6_1 e :=
  allSupported_iff check_9502480e74c6_1 e
example : tests check_9502480e74c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第一条（节选）　为加强对建设工程勘察、设计活动的管理，规范勘察、设计市场，保证勘察、设计质量，保护人民生命财产安全，根据《中华人民共和国建筑法》、《建设工程勘察设计管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5bd4a108cdc1_1 : Rule :=
  ⟨"加强对建设工程勘察、设计活动的管理", "规范勘察、设计市场", ["保证勘察、设计质量", "保护人民生命财产安全"], (some "根据《中华人民共和国建筑法》、《建设工程勘察设计管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5bd4a108cdc1_1 (e : Evidence) :
    review check_5bd4a108cdc1_1 e = .allSupported ↔ aligned check_5bd4a108cdc1_1 e :=
  allSupported_iff check_5bd4a108cdc1_1 e
example : tests check_5bd4a108cdc1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第一条（节选）　为了规范开发区管理和服务，促进开发区建设发展和改革创新，发挥开发区功能优势和开放引领作用，推动经济社会高质量发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_319d75fe0530_1 : Rule :=
  ⟨"规范开发区管理和服务", "促进开发区建设发展和改革创新", ["发挥开发区功能优势和开放引领作用", "推动经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_319d75fe0530_1 (e : Evidence) :
    review check_319d75fe0530_1 e = .allSupported ↔ aligned check_319d75fe0530_1 e :=
  allSupported_iff check_319d75fe0530_1 e
example : tests check_319d75fe0530_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第一条（节选）　为了弘扬奉献、友爱、互助、进步的志愿精神，保障志愿者、志愿服务组织、志愿服务对象的合法利益，鼓励和规范志愿服务，培育和践行社会主义核心价值观，促进社会文明进步，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b0e86174e2ee_1 : Rule :=
  ⟨"弘扬奉献、友爱、互助、进步的志愿精神", "保障志愿者、志愿服务组织、志愿服务对象的合法利益", ["鼓励和规范志愿服务", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b0e86174e2ee_1 (e : Evidence) :
    review check_b0e86174e2ee_1 e = .allSupported ↔ aligned check_b0e86174e2ee_1 e :=
  allSupported_iff check_b0e86174e2ee_1 e
example : tests check_b0e86174e2ee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第一条（节选）　为了规范户外广告设置、发布和管理活动，维护市容环境，促进广告业健康发展，根据《中华人民共和国广告法》和《城市市容和环境卫生管理条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_48c03fe9e630_1 : Rule :=
  ⟨"规范户外广告设置、发布和管理活动", "维护市容环境", ["促进广告业健康发展"], (some "根据《中华人民共和国广告法》和《城市市容和环境卫生管理条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_48c03fe9e630_1 (e : Evidence) :
    review check_48c03fe9e630_1 e = .allSupported ↔ aligned check_48c03fe9e630_1 e :=
  allSupported_iff check_48c03fe9e630_1 e
example : tests check_48c03fe9e630_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第一条（节选）　为繁荣和发展技术市场，维护技术市场秩序，促进科技成果转化，保护技术贸易当事人的合法权益，根据《中华人民共和国科学技术进步法》、《中华人民共和国技术合同法》和《中华人民共和国促进科技成果转化法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a3e27370ee86_1 : Rule :=
  ⟨"繁荣和发展技术市场", "维护技术市场秩序", ["促进科技成果转化", "保护技术贸易当事人的合法权益"], (some "根据《中华人民共和国科学技术进步法》、《中华人民共和国技术合同法》和《中华人民共和国促进科技成果转化法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a3e27370ee86_1 (e : Evidence) :
    review check_a3e27370ee86_1 e = .allSupported ↔ aligned check_a3e27370ee86_1 e :=
  allSupported_iff check_a3e27370ee86_1 e
example : tests check_a3e27370ee86_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第一条（节选）　为了规范招标投标活动，保护国家利益、社会公共利益和招标投标活动当事人的合法权益，提高市场配置资源的效率效益，推动经济高质量发展，根据《中华人民共和国招标投标法》、《中华人民共和国招标投标法实施条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52e643524797_1 : Rule :=
  ⟨"规范招标投标活动", "保护国家利益、社会公共利益和招标投标活动当事人的合法权益", ["提高市场配置资源的效率效益", "推动经济高质量发展"], (some "根据《中华人民共和国招标投标法》、《中华人民共和国招标投标法实施条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_52e643524797_1 (e : Evidence) :
    review check_52e643524797_1 e = .allSupported ↔ aligned check_52e643524797_1 e :=
  allSupported_iff check_52e643524797_1 e
example : tests check_52e643524797_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第一条（节选）　为了保证教育法律、法规和国家教育方针、政策的贯彻执行，提高教育质量，促进教育公平，推动教育事业科学发展，推进教育治理体系和治理能力建设，根据《中华人民共和国教育法》《教育督导条例》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2f43f6bf354_1 : Rule :=
  ⟨"保证教育法律、法规和国家教育方针、政策的贯彻执行", "提高教育质量", ["促进教育公平", "推动教育事业科学发展", "推进教育治理体系和治理能力建设"], (some "根据《中华人民共和国教育法》《教育督导条例》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c2f43f6bf354_1 (e : Evidence) :
    review check_c2f43f6bf354_1 e = .allSupported ↔ aligned check_c2f43f6bf354_1 e :=
  allSupported_iff check_c2f43f6bf354_1 e
example : tests check_c2f43f6bf354_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第一条（节选）　为保障散居少数民族的合法权益，巩固和发展平等、团结、互助的社会主义民族关系，促进各民族共同发展和繁荣，根据宪法和《城市民族工作条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e64bb3ae9cd4_1 : Rule :=
  ⟨"保障散居少数民族的合法权益", "巩固和发展平等、团结、互助的社会主义民族关系", ["促进各民族共同发展和繁荣"], (some "根据宪法和《城市民族工作条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_e64bb3ae9cd4_1 (e : Evidence) :
    review check_e64bb3ae9cd4_1 e = .allSupported ↔ aligned check_e64bb3ae9cd4_1 e :=
  allSupported_iff check_e64bb3ae9cd4_1 e
example : tests check_e64bb3ae9cd4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第一条（节选）　为了促进数字经济高质量发展，推动实体经济和数字经济深度融合，加快建设现代化产业体系，培育和发展新质生产力，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_99ba332f51f2_1 : Rule :=
  ⟨"促进数字经济高质量发展", "推动实体经济和数字经济深度融合", ["加快建设现代化产业体系", "培育和发展新质生产力"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_99ba332f51f2_1 (e : Evidence) :
    review check_99ba332f51f2_1 e = .allSupported ↔ aligned check_99ba332f51f2_1 e :=
  allSupported_iff check_99ba332f51f2_1 e
example : tests check_99ba332f51f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第一条（节选）　为了规范本市数据处理活动，保障数据安全，保护个人、组织的合法权益，维护国家安全和社会公共利益，促进数字重庆建设，依据《中华人民共和国数据安全法》、《网络数据安全管理条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6bd4072b5580_1 : Rule :=
  ⟨"规范本市数据处理活动", "保障数据安全", ["保护个人、组织的合法权益", "维护国家安全和社会公共利益", "促进数字重庆建设"], (some "依据《中华人民共和国数据安全法》、《网络数据安全管理条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6bd4072b5580_1 (e : Evidence) :
    review check_6bd4072b5580_1 e = .allSupported ↔ aligned check_6bd4072b5580_1 e :=
  allSupported_iff check_6bd4072b5580_1 e
example : tests check_6bd4072b5580_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第一条（节选）　为了保障旅游者和旅游经营者的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9de6045d20c_1 : Rule :=
  ⟨"保障旅游者和旅游经营者的合法权益", "规范旅游市场秩序", ["保护和合理利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f9de6045d20c_1 (e : Evidence) :
    review check_f9de6045d20c_1 e = .allSupported ↔ aligned check_f9de6045d20c_1 e :=
  allSupported_iff check_f9de6045d20c_1 e
example : tests check_f9de6045d20c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第一条（节选）　为了促进智能网联汽车产业高质量发展，规范智能网联汽车推广应用，提升智能交通水平，维护社会公共利益，保护公民人身和财产安全，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b47cd5a9146_1 : Rule :=
  ⟨"促进智能网联汽车产业高质量发展", "规范智能网联汽车推广应用", ["提升智能交通水平", "维护社会公共利益", "保护公民人身和财产安全"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_9b47cd5a9146_1 (e : Evidence) :
    review check_9b47cd5a9146_1 e = .allSupported ↔ aligned check_9b47cd5a9146_1 e :=
  allSupported_iff check_9b47cd5a9146_1 e
example : tests check_9b47cd5a9146_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第一条（节选）　为了规范村民委员会选举工作，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_8932e57a0540_1 : Rule :=
  ⟨"规范村民委员会选举工作", "保障村民依法行使民主权利", [], (some "根据《中华人民共和国村民委员会组织法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8932e57a0540_1 (e : Evidence) :
    review check_8932e57a0540_1 e = .allSupported ↔ aligned check_8932e57a0540_1 e :=
  allSupported_iff check_8932e57a0540_1 e
example : tests check_8932e57a0540_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第一条（节选）　为了改善村镇居民饮用水条件，保障村镇供水安全，维护供水、用水双方的合法权益，规范村镇供水活动，促进村镇供水事业高质量发展，根据《中华人民共和国水法》、《供水条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4c5ea623b58_1 : Rule :=
  ⟨"改善村镇居民饮用水条件", "保障村镇供水安全", ["维护供水、用水双方的合法权益", "规范村镇供水活动", "促进村镇供水事业高质量发展"], (some "根据《中华人民共和国水法》、《供水条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c4c5ea623b58_1 (e : Evidence) :
    review check_c4c5ea623b58_1 e = .allSupported ↔ aligned check_c4c5ea623b58_1 e :=
  allSupported_iff check_c4c5ea623b58_1 e
example : tests check_c4c5ea623b58_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第一条（节选）　为了加强村镇规划、建设和管理，改善村镇生产、生活、生态环境，促进村镇经济社会健康发展，根据《中华人民共和国城乡规划法》、《村庄和集镇规划建设管理条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1130839cb8ba_1 : Rule :=
  ⟨"加强村镇规划、建设和管理", "改善村镇生产、生活、生态环境", ["促进村镇经济社会健康发展"], (some "根据《中华人民共和国城乡规划法》、《村庄和集镇规划建设管理条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_1130839cb8ba_1 (e : Evidence) :
    review check_1130839cb8ba_1 e = .allSupported ↔ aligned check_1130839cb8ba_1 e :=
  allSupported_iff check_1130839cb8ba_1 e
example : tests check_1130839cb8ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第一条（节选）　为了加强标准化工作，提升产品和服务质量，促进科学技术进步，推动经济社会高质量发展，创造高品质生活，根据《中华人民共和国标准化法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3439c55e06f6_1 : Rule :=
  ⟨"加强标准化工作", "提升产品和服务质量", ["促进科学技术进步", "推动经济社会高质量发展", "创造高品质生活"], (some "根据《中华人民共和国标准化法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_3439c55e06f6_1 (e : Evidence) :
    review check_3439c55e06f6_1 e = .allSupported ↔ aligned check_3439c55e06f6_1 e :=
  allSupported_iff check_3439c55e06f6_1 e
example : tests check_3439c55e06f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2fc4ef72123_1 : Rule :=
  ⟨"加强档案管理", "规范档案收集、整理工作", ["有效保护和利用档案"], (some "根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c2fc4ef72123_1 (e : Evidence) :
    review check_c2fc4ef72123_1 e = .allSupported ↔ aligned check_c2fc4ef72123_1 e :=
  allSupported_iff check_c2fc4ef72123_1 e
example : tests check_c2fc4ef72123_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，巩固森林建设成果，根据《中华人民共和国森林法》、《森林防火条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d4537728a74d_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保障人民生命财产安全", ["保护森林资源", "巩固森林建设成果"], (some "根据《中华人民共和国森林法》、《森林防火条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d4537728a74d_1 (e : Evidence) :
    review check_d4537728a74d_1 e = .allSupported ↔ aligned check_d4537728a74d_1 e :=
  allSupported_iff check_d4537728a74d_1 e
example : tests check_d4537728a74d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，促进社会主义精神文明建设，根据《殡葬管理条例》及国家有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_30103694f75a_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["促进社会主义精神文明建设"], (some "根据《殡葬管理条例》及国家有关规定"), (some "结合本市实际")⟩
theorem rule_30103694f75a_1 (e : Evidence) :
    review check_30103694f75a_1 e = .allSupported ↔ aligned check_30103694f75a_1 e :=
  allSupported_iff check_30103694f75a_1 e
example : tests check_30103694f75a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第一条（节选）　为了促进民用航空发展，保障民用机场安全和有序运营，维护民用航空活动当事人合法权益，根据《中华人民共和国民用航空法》、《民用机场管理条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aeaff8dfa986_1 : Rule :=
  ⟨"促进民用航空发展", "保障民用机场安全和有序运营", ["维护民用航空活动当事人合法权益"], (some "根据《中华人民共和国民用航空法》、《民用机场管理条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_aeaff8dfa986_1 (e : Evidence) :
    review check_aeaff8dfa986_1 e = .allSupported ↔ aligned check_aeaff8dfa986_1 e :=
  allSupported_iff check_aeaff8dfa986_1 e
example : tests check_aeaff8dfa986_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第一条（节选）　为了优化民营经济发展环境，保证各类经济组织公平参与市场竞争，维护民营经济组织合法权益，促进民营经济健康发展和民营经济人士健康成长，根据《中华人民共和国民营经济促进法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b9136bcbbbc2_1 : Rule :=
  ⟨"优化民营经济发展环境", "保证各类经济组织公平参与市场竞争", ["维护民营经济组织合法权益", "促进民营经济健康发展和民营经济人士健康成长"], (some "根据《中华人民共和国民营经济促进法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_b9136bcbbbc2_1 (e : Evidence) :
    review check_b9136bcbbbc2_1 e = .allSupported ↔ aligned check_b9136bcbbbc2_1 e :=
  allSupported_iff check_b9136bcbbbc2_1 e
example : tests check_b9136bcbbbc2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第一条（节选）　为加强水上交通安全管理，维护水上交通秩序，保障人民生命、财产安全，根据《中华人民共和国内河交通安全管理条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ab1719119f5_1 : Rule :=
  ⟨"加强水上交通安全管理", "维护水上交通秩序", ["保障人民生命、财产安全"], (some "根据《中华人民共和国内河交通安全管理条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_9ab1719119f5_1 (e : Evidence) :
    review check_9ab1719119f5_1 e = .allSupported ↔ aligned check_9ab1719119f5_1 e :=
  allSupported_iff check_9ab1719119f5_1 e
example : tests check_9ab1719119f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第一条（节选）　为了保护和改善环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a2ce1adef102_1 : Rule :=
  ⟨"保护和改善环境", "防治水污染", ["保护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a2ce1adef102_1 (e : Evidence) :
    review check_a2ce1adef102_1 e = .allSupported ↔ aligned check_a2ce1adef102_1 e :=
  allSupported_iff check_a2ce1adef102_1 e
example : tests check_a2ce1adef102_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第一条（节选）　为了合理开发、利用、节约和保护水资源，防治水害，实现水资源的可持续利用，适应经济和社会可持续发展的需要，根据《中华人民共和国水法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_53a67d8c3adb_1 : Rule :=
  ⟨"合理开发、利用、节约和保护水资源", "防治水害", ["实现水资源的可持续利用", "适应经济和社会可持续发展的需要"], (some "根据《中华人民共和国水法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_53a67d8c3adb_1 (e : Evidence) :
    review check_53a67d8c3adb_1 e = .allSupported ↔ aligned check_53a67d8c3adb_1 e :=
  allSupported_iff check_53a67d8c3adb_1 e
example : tests check_53a67d8c3adb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f6e3715d753a_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["保障法律正确实施", "维护社会公平正义"], (some "根据《中华人民共和国法律援助法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f6e3715d753a_1 (e : Evidence) :
    review check_f6e3715d753a_1 e = .allSupported ↔ aligned check_f6e3715d753a_1 e :=
  allSupported_iff check_f6e3715d753a_1 e
example : tests check_f6e3715d753a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第一条（节选）　为了保护消费者的合法权益，维护社会经济秩序，促进社会主义市场经济健康发展，根据《中华人民共和国消费者权益保护法》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_04601ef9c3f2_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", ["促进社会主义市场经济健康发展"], (some "根据《中华人民共和国消费者权益保护法》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_04601ef9c3f2_1 (e : Evidence) :
    review check_04601ef9c3f2_1 e = .allSupported ↔ aligned check_04601ef9c3f2_1 e :=
  allSupported_iff check_04601ef9c3f2_1 e
example : tests check_04601ef9c3f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e044c29a15fc_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_e044c29a15fc_1 (e : Evidence) :
    review check_e044c29a15fc_1 e = .allSupported ↔ aligned check_e044c29a15fc_1 e :=
  allSupported_iff check_e044c29a15fc_1 e
example : tests check_e044c29a15fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第一条（节选）　为了维护港口的安全与经营秩序，加快港口发展，建设长江上游航运中心，根据《中华人民共和国港口法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc0e1a55e400_1 : Rule :=
  ⟨"维护港口的安全与经营秩序", "加快港口发展", ["建设长江上游航运中心"], (some "根据《中华人民共和国港口法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_cc0e1a55e400_1 (e : Evidence) :
    review check_cc0e1a55e400_1 e = .allSupported ↔ aligned check_cc0e1a55e400_1 e :=
  allSupported_iff check_cc0e1a55e400_1 e
example : tests check_cc0e1a55e400_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第一条（节选）　为加强烟草专卖管理，提高烟草制品质量，维护生产经营秩序，保护烟叶种植者、烟草制品生产经营者和消费者的合法权益，根据《中华人民共和国烟草专卖法》（以下简称烟草专卖法）、《中华人民共和国烟草专卖法实施条例》（以下简称实施条例）等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a833291cc530_1 : Rule :=
  ⟨"加强烟草专卖管理", "提高烟草制品质量", ["维护生产经营秩序", "保护烟叶种植者、烟草制品生产经营者和消费者的合法权益"], (some "根据《中华人民共和国烟草专卖法》（以下简称烟草专卖法）、《中华人民共和国烟草专卖法实施条例》（以下简称实施条例）等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a833291cc530_1 (e : Evidence) :
    review check_a833291cc530_1 e = .allSupported ↔ aligned check_a833291cc530_1 e :=
  allSupported_iff check_a833291cc530_1 e
example : tests check_a833291cc530_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第一条（节选）　为了推动爱国卫生工作，提高公共卫生水平和公民健康水平，根据有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd80839530a4_1 : Rule :=
  ⟨"推动爱国卫生工作", "提高公共卫生水平和公民健康水平", [], (some "根据有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_bd80839530a4_1 (e : Evidence) :
    review check_bd80839530a4_1 e = .allSupported ↔ aligned check_bd80839530a4_1 e :=
  allSupported_iff check_bd80839530a4_1 e
example : tests check_bd80839530a4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人和物业服务企业的合法权益，营造文明和谐的生活和工作环境，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_53b44a05d5c7_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人和物业服务企业的合法权益", ["营造文明和谐的生活和工作环境"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_53b44a05d5c7_1 (e : Evidence) :
    review check_53b44a05d5c7_1 e = .allSupported ↔ aligned check_53b44a05d5c7_1 e :=
  allSupported_iff check_53b44a05d5c7_1 e
example : tests check_53b44a05d5c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第一条（节选）　为了加强特种设备安全工作，预防特种设备事故，保障人身和财产安全，推进生态文明建设，促进经济社会发展，根据《中华人民共和国特种设备安全法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27101f8a98b3_1 : Rule :=
  ⟨"加强特种设备安全工作", "预防特种设备事故", ["保障人身和财产安全", "推进生态文明建设", "促进经济社会发展"], (some "根据《中华人民共和国特种设备安全法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_27101f8a98b3_1 (e : Evidence) :
    review check_27101f8a98b3_1 e = .allSupported ↔ aligned check_27101f8a98b3_1 e :=
  allSupported_iff check_27101f8a98b3_1 e
example : tests check_27101f8a98b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第一条（节选）　为保护和改善生态环境，防治污染和其他公害，保障公众健康，推进生态文明建设，促进经济社会可持续发展，全面推进美丽重庆建设，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_35b3ceb95a12_1 : Rule :=
  ⟨"保护和改善生态环境", "防治污染和其他公害", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展", "全面推进美丽重庆建设"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_35b3ceb95a12_1 (e : Evidence) :
    review check_35b3ceb95a12_1 e = .allSupported ↔ aligned check_35b3ceb95a12_1 e :=
  allSupported_iff check_35b3ceb95a12_1 e
example : tests check_35b3ceb95a12_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第一条（节选）　为了贯彻落实习近平生态文明思想，加强生态文明宣传教育，增强全社会生态文明意识，促进生态文明建设，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_37dd5b3ab33a_1 : Rule :=
  ⟨"贯彻落实习近平生态文明思想", "加强生态文明宣传教育", ["增强全社会生态文明意识", "促进生态文明建设"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_37dd5b3ab33a_1 (e : Evidence) :
    review check_37dd5b3ab33a_1 e = .allSupported ↔ aligned check_37dd5b3ab33a_1 e :=
  allSupported_iff check_37dd5b3ab33a_1 e
example : tests check_37dd5b3ab33a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第一条（节选）　为了加强生活垃圾管理，改善城乡人居环境，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_087a2ec4ec71_1 : Rule :=
  ⟨"加强生活垃圾管理", "改善城乡人居环境", ["保障公众健康", "维护生态安全", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_087a2ec4ec71_1 (e : Evidence) :
    review check_087a2ec4ec71_1 e = .allSupported ↔ aligned check_087a2ec4ec71_1 e :=
  allSupported_iff check_087a2ec4ec71_1 e
example : tests check_087a2ec4ec71_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文节选
第一条（节选）　为了规范电信市场秩序，维护电信用户和电信业务经营者的合法权益，保障电信网络和信息安全，促进电信业的健康发展，根据有关法律和行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e02e0e62e5fa_1 : Rule :=
  ⟨"规范电信市场秩序", "维护电信用户和电信业务经营者的合法权益", ["保障电信网络和信息安全", "促进电信业的健康发展"], (some "根据有关法律和行政法规"), (some "结合本市实际")⟩
theorem rule_e02e0e62e5fa_1 (e : Evidence) :
    review check_e02e0e62e5fa_1 e = .allSupported ↔ aligned check_e02e0e62e5fa_1 e :=
  allSupported_iff check_e02e0e62e5fa_1 e
example : tests check_e02e0e62e5fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第一条（节选）　为了加强电动自行车充换电设施安全管理，保护人民群众生命财产安全和公共安全，根据有关法律、行政法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f728c9b64678_1 : Rule :=
  ⟨"加强电动自行车充换电设施安全管理", "保护人民群众生命财产安全和公共安全", [], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f728c9b64678_1 (e : Evidence) :
    review check_f728c9b64678_1 e = .allSupported ↔ aligned check_f728c9b64678_1 e :=
  allSupported_iff check_f728c9b64678_1 e
example : tests check_f728c9b64678_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第一条（节选）　为了促进和规范矛盾纠纷多元化解工作，保障当事人合法权益，维护社会和谐稳定，推进社会治理体系和治理能力现代化，建设更高水平的平安重庆，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1200e13e8daf_1 : Rule :=
  ⟨"促进和规范矛盾纠纷多元化解工作", "保障当事人合法权益", ["维护社会和谐稳定", "推进社会治理体系和治理能力现代化", "建设更高水平的平安重庆"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_1200e13e8daf_1 (e : Evidence) :
    review check_1200e13e8daf_1 e = .allSupported ↔ aligned check_1200e13e8daf_1 e :=
  allSupported_iff check_1200e13e8daf_1 e
example : tests check_1200e13e8daf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第一条（节选）　为了加强知识产权保护，激发全社会创新活力，培育和发展新质生产力，建设知识产权强市，推动经济社会高质量发展，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cadb0a146849_1 : Rule :=
  ⟨"加强知识产权保护", "激发全社会创新活力", ["培育和发展新质生产力", "建设知识产权强市", "推动经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_cadb0a146849_1 (e : Evidence) :
    review check_cadb0a146849_1 e = .allSupported ↔ aligned check_cadb0a146849_1 e :=
  allSupported_iff check_cadb0a146849_1 e
example : tests check_cadb0a146849_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第一条（节选）　为了加强矿产资源的勘查、开采和保护工作，维护矿产资源国家所有权和矿业权人合法权益，促进矿产资源开发利用与环境保护协调、可持续发展，根据《中华人民共和国矿产资源法》及有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a8481b08d26_1 : Rule :=
  ⟨"加强矿产资源的勘查、开采和保护工作", "维护矿产资源国家所有权和矿业权人合法权益", ["促进矿产资源开发利用与环境保护协调、可持续发展"], (some "根据《中华人民共和国矿产资源法》及有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_6a8481b08d26_1 (e : Evidence) :
    review check_6a8481b08d26_1 e = .allSupported ↔ aligned check_6a8481b08d26_1 e :=
  allSupported_iff check_6a8481b08d26_1 e
example : tests check_6a8481b08d26_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第一条（节选）　为了提升公共服务便利化水平，保障和改善民生，推动实现社会保障卡一卡通，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c0ee4c4494de_1 : Rule :=
  ⟨"提升公共服务便利化水平", "保障和改善民生", ["推动实现社会保障卡一卡通"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c0ee4c4494de_1 (e : Evidence) :
    review check_c0ee4c4494de_1 e = .allSupported ↔ aligned check_c0ee4c4494de_1 e :=
  allSupported_iff check_c0ee4c4494de_1 e
example : tests check_c0ee4c4494de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第一条（节选）　为保障科学技术协会（以下简称科协）依法开展工作和活动，发挥科协在社会主义现代化建设和实施科教兴渝战略中的作用，根据《中华人民共和国科学技术进步法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0f5af2aa51fa_1 : Rule :=
  ⟨"保障科学技术协会（以下简称科协）依法开展工作和活动", "发挥科协在社会主义现代化建设和实施科教兴渝战略中的作用", [], (some "根据《中华人民共和国科学技术进步法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0f5af2aa51fa_1 (e : Evidence) :
    review check_0f5af2aa51fa_1 e = .allSupported ↔ aligned check_0f5af2aa51fa_1 e :=
  allSupported_iff check_0f5af2aa51fa_1 e
example : tests check_0f5af2aa51fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第一条（节选）　为加强科学和技术知识普及工作，提高公民科学文化素质，实施全民科学素质行动计划纲要和科教兴渝战略，根据《中华人民共和国科学技术普及法》等有关法律、行政法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d5068a3b091_1 : Rule :=
  ⟨"加强科学和技术知识普及工作", "提高公民科学文化素质", ["实施全民科学素质行动计划纲要和科教兴渝战略"], (some "根据《中华人民共和国科学技术普及法》等有关法律、行政法规规定"), (some "结合本市实际")⟩
theorem rule_2d5068a3b091_1 (e : Evidence) :
    review check_2d5068a3b091_1 e = .allSupported ↔ aligned check_2d5068a3b091_1 e :=
  allSupported_iff check_2d5068a3b091_1 e
example : tests check_2d5068a3b091_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第一条（节选）　为了发展精神卫生事业，规范精神卫生服务，维护精神障碍患者的合法权益，促进公民心理健康，根据《中华人民共和国精神卫生法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a2c7177e9fd0_1 : Rule :=
  ⟨"发展精神卫生事业", "规范精神卫生服务", ["维护精神障碍患者的合法权益", "促进公民心理健康"], (some "根据《中华人民共和国精神卫生法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a2c7177e9fd0_1 (e : Evidence) :
    review check_a2c7177e9fd0_1 e = .allSupported ↔ aligned check_a2c7177e9fd0_1 e :=
  allSupported_iff check_a2c7177e9fd0_1 e
example : tests check_a2c7177e9fd0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第一条（节选）　为了保障老年人的合法权益，发展老龄事业，积极应对人口老龄化，弘扬中华民族敬老、养老、助老的美德，根据《中华人民共和国老年人权益保障法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_829fc067c267_1 : Rule :=
  ⟨"保障老年人的合法权益", "发展老龄事业", ["积极应对人口老龄化", "弘扬中华民族敬老、养老、助老的美德"], (some "根据《中华人民共和国老年人权益保障法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_829fc067c267_1 (e : Evidence) :
    review check_829fc067c267_1 e = .allSupported ↔ aligned check_829fc067c267_1 e :=
  allSupported_iff check_829fc067c267_1 e
example : tests check_829fc067c267_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第一条（节选）　为了保障职工的合法权益，构建和维护稳定和谐的劳动关系，促进经济发展和社会进步，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a8a6f7291199_1 : Rule :=
  ⟨"保障职工的合法权益", "构建和维护稳定和谐的劳动关系", ["促进经济发展和社会进步"], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a8a6f7291199_1 (e : Evidence) :
    review check_a8a6f7291199_1 e = .allSupported ↔ aligned check_a8a6f7291199_1 e :=
  allSupported_iff check_a8a6f7291199_1 e
example : tests check_a8a6f7291199_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第一条（节选）　为了规范自然灾害避险人员转移活动，保护人民群众生命安全，根据《中华人民共和国突发事件应对法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7204e72cd1df_1 : Rule :=
  ⟨"规范自然灾害避险人员转移活动", "保护人民群众生命安全", [], (some "根据《中华人民共和国突发事件应对法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_7204e72cd1df_1 (e : Evidence) :
    review check_7204e72cd1df_1 e = .allSupported ↔ aligned check_7204e72cd1df_1 e :=
  allSupported_iff check_7204e72cd1df_1 e
example : tests check_7204e72cd1df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第一条（节选）　为了加强航道管理，保障航道畅通和通航安全，促进水路运输发展，根据《中华人民共和国航道法》《中华人民共和国航道管理条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_01b1d183b832_1 : Rule :=
  ⟨"加强航道管理", "保障航道畅通和通航安全", ["促进水路运输发展"], (some "根据《中华人民共和国航道法》《中华人民共和国航道管理条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_01b1d183b832_1 (e : Evidence) :
    review check_01b1d183b832_1 e = .allSupported ↔ aligned check_01b1d183b832_1 e :=
  allSupported_iff check_01b1d183b832_1 e
example : tests check_01b1d183b832_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第一条（节选）　为了加强船舶污染防治，保护生态环境，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国长江保护法》、《中华人民共和国水污染防治法》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f2ca92bce3e8_1 : Rule :=
  ⟨"加强船舶污染防治", "保护生态环境", ["推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国长江保护法》、《中华人民共和国水污染防治法》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_f2ca92bce3e8_1 (e : Evidence) :
    review check_f2ca92bce3e8_1 e = .allSupported ↔ aligned check_f2ca92bce3e8_1 e :=
  allSupported_iff check_f2ca92bce3e8_1 e
example : tests check_f2ca92bce3e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第一条（节选）　为了推动全社会节约能源，提高能源利用效率，保护和改善环境，促进生态文明建设和经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e23e4cd68bef_1 : Rule :=
  ⟨"推动全社会节约能源", "提高能源利用效率", ["保护和改善环境", "促进生态文明建设和经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_e23e4cd68bef_1 (e : Evidence) :
    review check_e23e4cd68bef_1 e = .allSupported ↔ aligned check_e23e4cd68bef_1 e :=
  allSupported_iff check_e23e4cd68bef_1 e
example : tests check_e23e4cd68bef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第一条（节选）　为了加强蚕种管理，保证蚕种质量，维护蚕种选育者、生产者、供应者和使用者的合法权益，促进蚕丝业发展，根据《中华人民共和国农业法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc4b0a915e8e_1 : Rule :=
  ⟨"加强蚕种管理", "保证蚕种质量", ["维护蚕种选育者、生产者、供应者和使用者的合法权益", "促进蚕丝业发展"], (some "根据《中华人民共和国农业法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_bc4b0a915e8e_1 (e : Evidence) :
    review check_bc4b0a915e8e_1 e = .allSupported ↔ aligned check_bc4b0a915e8e_1 e :=
  allSupported_iff check_bc4b0a915e8e_1 e
example : tests check_bc4b0a915e8e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第一条（节选）　为了全面推进依法行政，规范行政执法监督活动，维护公民、法人和其他组织的合法权益，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aef139b56dc8_1 : Rule :=
  ⟨"全面推进依法行政", "规范行政执法监督活动", ["维护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_aef139b56dc8_1 (e : Evidence) :
    review check_aef139b56dc8_1 e = .allSupported ↔ aligned check_aef139b56dc8_1 e :=
  allSupported_iff check_aef139b56dc8_1 e
example : tests check_aef139b56dc8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第一条（节选）　为了促进规范性文件管理规范化、法治化，提高规范性文件质量，保护公民、法人和其他组织的合法权益，全面推进依法治国，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b078fa4f571_1 : Rule :=
  ⟨"促进规范性文件管理规范化、法治化", "提高规范性文件质量", ["保护公民、法人和其他组织的合法权益", "全面推进依法治国"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_4b078fa4f571_1 (e : Evidence) :
    review check_4b078fa4f571_1 e = .allSupported ↔ aligned check_4b078fa4f571_1 e :=
  allSupported_iff check_4b078fa4f571_1 e
example : tests check_4b078fa4f571_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第一条（节选）　为加强计量监督管理，保护消费者、用户和经营者的合法权益，维护社会经济秩序，促进国民经济发展和科学技术进步，根据《中华人民共和国计量法》（以下简称计量法）和有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_450c84cac489_1 : Rule :=
  ⟨"加强计量监督管理", "保护消费者、用户和经营者的合法权益", ["维护社会经济秩序", "促进国民经济发展和科学技术进步"], (some "根据《中华人民共和国计量法》（以下简称计量法）和有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_450c84cac489_1 (e : Evidence) :
    review check_450c84cac489_1 e = .allSupported ↔ aligned check_450c84cac489_1 e :=
  allSupported_iff check_450c84cac489_1 e
example : tests check_450c84cac489_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第一条（节选）　为了推动轨道交通建设，加强轨道交通管理，保障安全运营，维护乘客、建设单位、运营单位以及其他利益相关人的合法权益，促进轨道交通高质量发展，根据《城市公共交通条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ffbbccced29c_1 : Rule :=
  ⟨"推动轨道交通建设", "加强轨道交通管理", ["保障安全运营", "维护乘客、建设单位、运营单位以及其他利益相关人的合法权益", "促进轨道交通高质量发展"], (some "根据《城市公共交通条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_ffbbccced29c_1 (e : Evidence) :
    review check_ffbbccced29c_1 e = .allSupported ↔ aligned check_ffbbccced29c_1 e :=
  allSupported_iff check_ffbbccced29c_1 e
example : tests check_ffbbccced29c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第一条（节选）　为了维护道路交通秩序与交通安全，保护公民、法人和其他组织的合法权益，提高通行效率，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_01e10a361e8c_1 : Rule :=
  ⟨"维护道路交通秩序与交通安全", "保护公民、法人和其他组织的合法权益", ["提高通行效率"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》"), (some "结合本市实际")⟩
theorem rule_01e10a361e8c_1 (e : Evidence) :
    review check_01e10a361e8c_1 e = .allSupported ↔ aligned check_01e10a361e8c_1 e :=
  allSupported_iff check_01e10a361e8c_1 e
example : tests check_01e10a361e8c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输各方当事人的合法权益，促进道路运输业持续健康发展，根据《中华人民共和国道路运输条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_054a00526d21_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护道路运输各方当事人的合法权益", "促进道路运输业持续健康发展"], (some "根据《中华人民共和国道路运输条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_054a00526d21_1 (e : Evidence) :
    review check_054a00526d21_1 e = .allSupported ↔ aligned check_054a00526d21_1 e :=
  allSupported_iff check_054a00526d21_1 e
example : tests check_054a00526d21_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第一条（节选）　为了保障邮政普遍服务，规范邮政市场秩序，维护通信与信息安全，保护用户通信自由和通信秘密及其他合法权益，促进邮政业健康发展，根据《中华人民共和国邮政法》《快递暂行条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_579a902cfc87_1 : Rule :=
  ⟨"保障邮政普遍服务", "规范邮政市场秩序", ["维护通信与信息安全", "保护用户通信自由和通信秘密及其他合法权益", "促进邮政业健康发展"], (some "根据《中华人民共和国邮政法》《快递暂行条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_579a902cfc87_1 (e : Evidence) :
    review check_579a902cfc87_1 e = .allSupported ↔ aligned check_579a902cfc87_1 e :=
  allSupported_iff check_579a902cfc87_1 e
example : tests check_579a902cfc87_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第一条（节选）　为了加强铁路安全管理，保障铁路运输安全和畅通，保护人身安全和财产安全，根据《中华人民共和国铁路法》、《铁路安全管理条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a86ce9b2de09_1 : Rule :=
  ⟨"加强铁路安全管理", "保障铁路运输安全和畅通", ["保护人身安全和财产安全"], (some "根据《中华人民共和国铁路法》、《铁路安全管理条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_a86ce9b2de09_1 (e : Evidence) :
    review check_a86ce9b2de09_1 e = .allSupported ↔ aligned check_a86ce9b2de09_1 e :=
  allSupported_iff check_a86ce9b2de09_1 e
example : tests check_a86ce9b2de09_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第一条（节选）　为了加强长江防护林体系的建设和管理，充分发挥长江防护林保持水土、涵养水源、改善三峡库区生态环境的作用，根据《中华人民共和国森林法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_57f5748c07d4_1 : Rule :=
  ⟨"加强长江防护林体系的建设和管理", "充分发挥长江防护林保持水土、涵养水源、改善三峡库区生态环境的作用", [], (some "根据《中华人民共和国森林法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_57f5748c07d4_1 (e : Evidence) :
    review check_57f5748c07d4_1 e = .allSupported ↔ aligned check_57f5748c07d4_1 e :=
  allSupported_iff check_57f5748c07d4_1 e
example : tests check_57f5748c07d4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第一条（节选）　为了加强非物质文化遗产保护、保存工作，继承和弘扬中华民族优秀传统文化，促进社会主义精神文明建设，根据《中华人民共和国非物质文化遗产法》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_004e049e1fa0_1 : Rule :=
  ⟨"加强非物质文化遗产保护、保存工作", "继承和弘扬中华民族优秀传统文化", ["促进社会主义精神文明建设"], (some "根据《中华人民共和国非物质文化遗产法》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_004e049e1fa0_1 (e : Evidence) :
    review check_004e049e1fa0_1 e = .allSupported ↔ aligned check_004e049e1fa0_1 e :=
  allSupported_iff check_004e049e1fa0_1 e
example : tests check_004e049e1fa0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第一条（节选）　为了加强对风景名胜区的管理，保护和利用风景名胜资源，根据《风景名胜区条例》和有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_582f013a7e63_1 : Rule :=
  ⟨"加强对风景名胜区的管理", "保护和利用风景名胜资源", [], (some "根据《风景名胜区条例》和有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_582f013a7e63_1 (e : Evidence) :
    review check_582f013a7e63_1 e = .allSupported ↔ aligned check_582f013a7e63_1 e :=
  allSupported_iff check_582f013a7e63_1 e
example : tests check_582f013a7e63_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第一条（节选）　为了加强高等级公路管线工程建设管理，促进高等级公路和管线工程建设协调有序地进行，保障设施完好和安全畅通，根据《中华人民共和国城乡规划法》、《中华人民共和国公路法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a3a61f06dc8_1 : Rule :=
  ⟨"加强高等级公路管线工程建设管理", "促进高等级公路和管线工程建设协调有序地进行", ["保障设施完好和安全畅通"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国公路法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6a3a61f06dc8_1 (e : Evidence) :
    review check_6a3a61f06dc8_1 e = .allSupported ↔ aligned check_6a3a61f06dc8_1 e :=
  allSupported_iff check_6a3a61f06dc8_1 e
example : tests check_6a3a61f06dc8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第一条（节选）　为了促进火锅产业高质量发展，推进国际消费中心城市建设，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e17ec1af8ed5_1 : Rule :=
  ⟨"促进火锅产业高质量发展", "推进国际消费中心城市建设", [], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_e17ec1af8ed5_1 (e : Evidence) :
    review check_e17ec1af8ed5_1 e = .allSupported ↔ aligned check_e17ec1af8ed5_1 e :=
  allSupported_iff check_e17ec1af8ed5_1 e
example : tests check_e17ec1af8ed5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
