import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第一条（节选）　为了鼓励发明创造，推动专利运用，保护专利权人的合法权益，促进科学技术进步和经济社会发展，根据《中华人民共和国专利法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_22d3c53fcb99_1 : Rule :=
  ⟨"鼓励发明创造", "推动专利运用", ["保护专利权人的合法权益", "促进科学技术进步和经济社会发展"], (some "根据《中华人民共和国专利法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_22d3c53fcb99_1 (e : Evidence) :
    review check_22d3c53fcb99_1 e = .allSupported ↔ aligned check_22d3c53fcb99_1 e :=
  allSupported_iff check_22d3c53fcb99_1 e
example : tests check_22d3c53fcb99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第一条（节选）　为了保障适龄儿童、少年享有平等接受义务教育的权利，促进义务教育均衡发展，保证义务教育的实施，根据《中华人民共和国义务教育法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_741d521c1464_1 : Rule :=
  ⟨"保障适龄儿童、少年享有平等接受义务教育的权利", "促进义务教育均衡发展", ["保证义务教育的实施"], (some "根据《中华人民共和国义务教育法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_741d521c1464_1 (e : Evidence) :
    review check_741d521c1464_1 e = .allSupported ↔ aligned check_741d521c1464_1 e :=
  allSupported_iff check_741d521c1464_1 e
example : tests check_741d521c1464_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省乌溪江环境保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b
原文节选
第一条（节选）　为加强乌溪江环境保护工作，促进乌溪江流域的经济和社会可持续发展，根据《中华人民共和国环境保护法》和有关法律、法规的规定，制定本规定。
并列立法目的与制定依据
-/
def check_dd9aa989e981_1 : Rule :=
  ⟨"加强乌溪江环境保护工作", "促进乌溪江流域的经济和社会可持续发展", [], (some "根据《中华人民共和国环境保护法》和有关法律、法规的规定"), none⟩
theorem rule_dd9aa989e981_1 (e : Evidence) :
    review check_dd9aa989e981_1 e = .allSupported ↔ aligned check_dd9aa989e981_1 e :=
  allSupported_iff check_dd9aa989e981_1 e
example : tests check_dd9aa989e981_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快农业农村现代化，根据《中华人民共和国乡村振兴促进法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ed8b659626d_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "促进农业全面升级、农村全面进步、农民全面发展", ["加快农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5ed8b659626d_1 (e : Evidence) :
    review check_5ed8b659626d_1 e = .allSupported ↔ aligned check_5ed8b659626d_1 e :=
  allSupported_iff check_5ed8b659626d_1 e
example : tests check_5ed8b659626d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第一条（节选）　为了加强乡、民族乡、镇（以下简称乡镇）人民代表大会的工作和建设，完善乡镇人民代表大会制度，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b4fa6d2f573_1 : Rule :=
  ⟨"加强乡、民族乡、镇（以下简称乡镇）人民代表大会的工作和建设", "完善乡镇人民代表大会制度", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律"), (some "结合本省实际")⟩
theorem rule_9b4fa6d2f573_1 (e : Evidence) :
    review check_9b4fa6d2f573_1 e = .allSupported ↔ aligned check_9b4fa6d2f573_1 e :=
  allSupported_iff check_9b4fa6d2f573_1 e
example : tests check_9b4fa6d2f573_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第一条（节选）　为了加强对产品质量的监督，保护消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》（以下简称《产品质量法》）和其他有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1987789056d3_1 : Rule :=
  ⟨"加强对产品质量的监督", "保护消费者的合法权益", ["维护社会经济秩序"], (some "根据《中华人民共和国产品质量法》（以下简称《产品质量法》）和其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_1987789056d3_1 (e : Evidence) :
    review check_1987789056d3_1 e = .allSupported ↔ aligned check_1987789056d3_1 e :=
  allSupported_iff check_1987789056d3_1 e
example : tests check_1987789056d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第一条（节选）　为了保障省人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，提高代表建议、批评和意见办理工作质量，更好发挥代表主体作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_79caa0aa885c_1 : Rule :=
  ⟨"保障省人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "提高代表建议、批评和意见办理工作质量", ["更好发挥代表主体作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律"), (some "结合本省实际")⟩
theorem rule_79caa0aa885c_1 (e : Evidence) :
    review check_79caa0aa885c_1 e = .allSupported ↔ aligned check_79caa0aa885c_1 e :=
  allSupported_iff check_79caa0aa885c_1 e
example : tests check_79caa0aa885c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第一条（节选）　为了保障省人民代表大会代表（以下简称代表）依法行使提出议案的权利，做好代表议案工作，发挥代表作用，根据宪法和有关法律，制定本办法。
并列立法目的与制定依据
-/
def check_e3cb0d9b003f_1 : Rule :=
  ⟨"保障省人民代表大会代表（以下简称代表）依法行使提出议案的权利", "做好代表议案工作", ["发挥代表作用"], (some "根据宪法和有关法律"), none⟩
theorem rule_e3cb0d9b003f_1 (e : Evidence) :
    review check_e3cb0d9b003f_1 e = .allSupported ↔ aligned check_e3cb0d9b003f_1 e :=
  allSupported_iff check_e3cb0d9b003f_1 e
example : tests check_e3cb0d9b003f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第一条（节选）　为了完善企业民主管理制度，保障职工民主权利，构建和谐劳动关系，促进企业健康发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4bce3ffa604a_1 : Rule :=
  ⟨"完善企业民主管理制度", "保障职工民主权利", ["构建和谐劳动关系", "促进企业健康发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4bce3ffa604a_1 (e : Evidence) :
    review check_4bce3ffa604a_1 e = .allSupported ↔ aligned check_4bce3ffa604a_1 e :=
  allSupported_iff check_4bce3ffa604a_1 e
example : tests check_4bce3ffa604a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场活力和社会创造力，加快建设现代化经济体系，推动共同富裕先行和省域现代化先行，根据有关法律和国务院《优化营商环境条例》等行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd3f4ddfd8a6_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场活力和社会创造力", "加快建设现代化经济体系", "推动共同富裕先行和省域现代化先行"], (some "根据有关法律和国务院《优化营商环境条例》等行政法规"), (some "结合本省实际")⟩
theorem rule_fd3f4ddfd8a6_1 (e : Evidence) :
    review check_fd3f4ddfd8a6_1 e = .allSupported ↔ aligned check_fd3f4ddfd8a6_1 e :=
  allSupported_iff check_fd3f4ddfd8a6_1 e
example : tests check_fd3f4ddfd8a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第一条（节选）　为了优化中小微企业发展环境，保障中小微企业公平参与市场竞争，维护中小微企业合法权益，支持中小微企业创业创新，促进中小微企业健康发展，发挥中小微企业在高质量发展建设共同富裕示范区中的重要作用，根据《中华人民共和国中小企业促进法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_11feac31dc92_1 : Rule :=
  ⟨"优化中小微企业发展环境", "保障中小微企业公平参与市场竞争", ["维护中小微企业合法权益", "支持中小微企业创业创新", "促进中小微企业健康发展", "发挥中小微企业在高质量发展建设共同富裕示范区中的重要作用"], (some "根据《中华人民共和国中小企业促进法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_11feac31dc92_1 (e : Evidence) :
    review check_11feac31dc92_1 e = .allSupported ↔ aligned check_11feac31dc92_1 e :=
  allSupported_iff check_11feac31dc92_1 e
example : tests check_11feac31dc92_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第一条（节选）　为了促进散装水泥的发展和应用，节约资源和能源，保护环境，提高建设工程质量，根据《中华人民共和国循环经济促进法》《中华人民共和国清洁生产促进法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_dfafabc849dc_1 : Rule :=
  ⟨"促进散装水泥的发展和应用", "节约资源和能源", ["保护环境", "提高建设工程质量"], (some "根据《中华人民共和国循环经济促进法》《中华人民共和国清洁生产促进法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_dfafabc849dc_1 (e : Evidence) :
    review check_dfafabc849dc_1 e = .allSupported ↔ aligned check_dfafabc849dc_1 e :=
  allSupported_iff check_dfafabc849dc_1 e
example : tests check_dfafabc849dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第一条（节选）　为了全面实施创新驱动发展战略，促进科技成果转化，推动经济建设和社会发展，根据《中华人民共和国促进科技成果转化法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ba7229fe39b_1 : Rule :=
  ⟨"全面实施创新驱动发展战略", "促进科技成果转化", ["推动经济建设和社会发展"], (some "根据《中华人民共和国促进科技成果转化法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5ba7229fe39b_1 (e : Evidence) :
    review check_5ba7229fe39b_1 e = .allSupported ↔ aligned check_5ba7229fe39b_1 e :=
  allSupported_iff check_5ba7229fe39b_1 e
example : tests check_5ba7229fe39b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第一条（节选）　为了推动全民健身的开展，保障公民参加健身活动的权利，增强全民体质，促进社会和谐，根据《中华人民共和国体育法》和其他法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b7d210d21da6_1 : Rule :=
  ⟨"推动全民健身的开展", "保障公民参加健身活动的权利", ["增强全民体质", "促进社会和谐"], (some "根据《中华人民共和国体育法》和其他法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_b7d210d21da6_1 (e : Evidence) :
    review check_b7d210d21da6_1 e = .allSupported ↔ aligned check_b7d210d21da6_1 e :=
  allSupported_iff check_b7d210d21da6_1 e
example : tests check_b7d210d21da6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第一条（节选）　为了加强公共数据管理，促进公共数据应用创新，保护自然人、法人和非法人组织合法权益，保障数字化改革，深化数字浙江建设，推进省域治理体系和治理能力现代化，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_45e0a4ea979f_1 : Rule :=
  ⟨"加强公共数据管理", "促进公共数据应用创新", ["保护自然人、法人和非法人组织合法权益", "保障数字化改革", "深化数字浙江建设", "推进省域治理体系和治理能力现代化"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_45e0a4ea979f_1 (e : Evidence) :
    review check_45e0a4ea979f_1 e = .allSupported ↔ aligned check_45e0a4ea979f_1 e :=
  allSupported_iff check_45e0a4ea979f_1 e
example : tests check_45e0a4ea979f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第一条（节选）　为了构建现代公共文化服务体系，保障人民群众基本文化权益，丰富人民群众精神文化生活，传承中华优秀传统文化，弘扬社会主义核心价值观，增强文化自信，提高社会文明素质，根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_32640ccc1c9a_1 : Rule :=
  ⟨"构建现代公共文化服务体系", "保障人民群众基本文化权益", ["丰富人民群众精神文化生活", "传承中华优秀传统文化", "弘扬社会主义核心价值观", "增强文化自信", "提高社会文明素质"], (some "根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_32640ccc1c9a_1 (e : Evidence) :
    review check_32640ccc1c9a_1 e = .allSupported ↔ aligned check_32640ccc1c9a_1 e :=
  allSupported_iff check_32640ccc1c9a_1 e
example : tests check_32640ccc1c9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第一条（节选）　为了促进和规范公共法律服务，加强现代公共法律服务体系建设，满足人民群众日益增长的公共法律服务需求，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_27f7e175cdb4_1 : Rule :=
  ⟨"促进和规范公共法律服务", "加强现代公共法律服务体系建设", ["满足人民群众日益增长的公共法律服务需求"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_27f7e175cdb4_1 (e : Evidence) :
    review check_27f7e175cdb4_1 e = .allSupported ↔ aligned check_27f7e175cdb4_1 e :=
  allSupported_iff check_27f7e175cdb4_1 e
example : tests check_27f7e175cdb4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第一条（节选）　为了加强公路建设和管理，保障公路安全、畅通、完好，促进公路事业发展，推进高水平交通强省建设，满足人民群众生产、生活需要，根据《中华人民共和国公路法》《公路安全保护条例》《收费公路管理条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d18ec3078464_1 : Rule :=
  ⟨"加强公路建设和管理", "保障公路安全、畅通、完好", ["促进公路事业发展", "推进高水平交通强省建设", "满足人民群众生产、生活需要"], (some "根据《中华人民共和国公路法》《公路安全保护条例》《收费公路管理条例》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d18ec3078464_1 (e : Evidence) :
    review check_d18ec3078464_1 e = .allSupported ↔ aligned check_d18ec3078464_1 e :=
  allSupported_iff check_d18ec3078464_1 e
example : tests check_d18ec3078464_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第一条（节选）　为了促进农业机械化，保障农业机械安全生产，建设现代农业，根据《中华人民共和国农业机械化促进法》《农业机械安全监督管理条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a49a5e793ab8_1 : Rule :=
  ⟨"促进农业机械化", "保障农业机械安全生产", ["建设现代农业"], (some "根据《中华人民共和国农业机械化促进法》《农业机械安全监督管理条例》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a49a5e793ab8_1 (e : Evidence) :
    review check_a49a5e793ab8_1 e = .allSupported ↔ aligned check_a49a5e793ab8_1 e :=
  allSupported_iff check_a49a5e793ab8_1 e
example : tests check_a49a5e793ab8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第一条（节选）　为了保障农产品质量安全，维护公众健康，根据《中华人民共和国农产品质量安全法》《中华人民共和国食品安全法》和有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_4523d33a27a3_1 : Rule :=
  ⟨"保障农产品质量安全", "维护公众健康", [], (some "根据《中华人民共和国农产品质量安全法》《中华人民共和国食品安全法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4523d33a27a3_1 (e : Evidence) :
    review check_4523d33a27a3_1 e = .allSupported ↔ aligned check_4523d33a27a3_1 e :=
  allSupported_iff check_4523d33a27a3_1 e
example : tests check_4523d33a27a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第一条（节选）　为了规范农村集体资产管理，维护农村集体经济组织及其成员的合法权益，保障农村集体资产保值增值，巩固和发展农村集体经济，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d5bd3105c82_1 : Rule :=
  ⟨"规范农村集体资产管理", "维护农村集体经济组织及其成员的合法权益", ["保障农村集体资产保值增值", "巩固和发展农村集体经济"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5d5bd3105c82_1 (e : Evidence) :
    review check_5d5bd3105c82_1 e = .allSupported ↔ aligned check_5d5bd3105c82_1 e :=
  allSupported_iff check_5d5bd3105c82_1 e
example : tests check_5d5bd3105c82_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第一条（节选）　为促进农民专业合作社发展，规范农民专业合作社组织，保障农民专业合作社及其社员的合法权益，根据《中华人民共和国宪法》、《中华人民共和国农业法》的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8f538e7242cf_1 : Rule :=
  ⟨"促进农民专业合作社发展", "规范农民专业合作社组织", ["保障农民专业合作社及其社员的合法权益"], (some "根据《中华人民共和国宪法》、《中华人民共和国农业法》的有关规定"), (some "结合本省实际")⟩
theorem rule_8f538e7242cf_1 (e : Evidence) :
    review check_8f538e7242cf_1 e = .allSupported ↔ aligned check_8f538e7242cf_1 e :=
  allSupported_iff check_8f538e7242cf_1 e
example : tests check_8f538e7242cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第一条（节选）　为加强和规范劳动和社会保障监察（以下简称劳动保障监察）工作，维护劳动者的合法权益，促进经济发展和社会稳定，根据《中华人民共和国劳动法》和国务院《劳动保障监察条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6dd90267e2bc_1 : Rule :=
  ⟨"加强和规范劳动和社会保障监察（以下简称劳动保障监察）工作", "维护劳动者的合法权益", ["促进经济发展和社会稳定"], (some "根据《中华人民共和国劳动法》和国务院《劳动保障监察条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6dd90267e2bc_1 (e : Evidence) :
    review check_6dd90267e2bc_1 e = .allSupported ↔ aligned check_6dd90267e2bc_1 e :=
  allSupported_iff check_6dd90267e2bc_1 e
example : tests check_6dd90267e2bc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第一条（节选）　为了保护华侨的合法权益，发挥华侨在本省经济社会发展中的作用，根据宪法和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eeb3a9097f59_1 : Rule :=
  ⟨"保护华侨的合法权益", "发挥华侨在本省经济社会发展中的作用", [], (some "根据宪法和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_eeb3a9097f59_1 (e : Evidence) :
    review check_eeb3a9097f59_1 e = .allSupported ↔ aligned check_eeb3a9097f59_1 e :=
  allSupported_iff check_eeb3a9097f59_1 e
example : tests check_eeb3a9097f59_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第一条（节选）　为了保护南麂列岛国家级海洋自然保护区内海洋贝藻类、海洋性鸟类、野生水仙花及其生态环境，促进海洋科学研究和自然生态平衡，根据《中华人民共和国海洋环境保护法》《中华人民共和国自然保护区条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c28bcea0a3d9_1 : Rule :=
  ⟨"保护南麂列岛国家级海洋自然保护区内海洋贝藻类、海洋性鸟类、野生水仙花及其生态环境", "促进海洋科学研究和自然生态平衡", [], (some "根据《中华人民共和国海洋环境保护法》《中华人民共和国自然保护区条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c28bcea0a3d9_1 (e : Evidence) :
    review check_c28bcea0a3d9_1 e = .allSupported ↔ aligned check_c28bcea0a3d9_1 e :=
  allSupported_iff check_c28bcea0a3d9_1 e
example : tests check_c28bcea0a3d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第一条（节选）　为了加强历史文化名城、街区、名镇、名村的保护与管理，继承优秀历史文化遗产，根据国务院《历史文化名城名镇名村保护条例》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_40b7dda35bc5_1 : Rule :=
  ⟨"加强历史文化名城、街区、名镇、名村的保护与管理", "继承优秀历史文化遗产", [], (some "根据国务院《历史文化名城名镇名村保护条例》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_40b7dda35bc5_1 (e : Evidence) :
    review check_40b7dda35bc5_1 e = .allSupported ↔ aligned check_40b7dda35bc5_1 e :=
  allSupported_iff check_40b7dda35bc5_1 e
example : tests check_40b7dda35bc5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文节选
第一条（节选）　为了加强行政执法监督工作，促进依法行政，保护公民、法人和其他组织的合法权益，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2df6c33edfb3_1 : Rule :=
  ⟨"加强行政执法监督工作", "促进依法行政", ["保护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2df6c33edfb3_1 (e : Evidence) :
    review check_2df6c33edfb3_1 e = .allSupported ↔ aligned check_2df6c33edfb3_1 e :=
  allSupported_iff check_2df6c33edfb3_1 e
example : tests check_2df6c33edfb3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文节选
第一条（节选）　为了规范和推进反走私综合治理工作，维护社会主义市场经济秩序，根据《中华人民共和国海关法》等有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_c5e39e511937_1 : Rule :=
  ⟨"规范和推进反走私综合治理工作", "维护社会主义市场经济秩序", [], (some "根据《中华人民共和国海关法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c5e39e511937_1 (e : Evidence) :
    review check_c5e39e511937_1 e = .allSupported ↔ aligned check_c5e39e511937_1 e :=
  allSupported_iff check_c5e39e511937_1 e
example : tests check_c5e39e511937_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第一条（节选）　为了鼓励台湾同胞在本省投资，保障台湾同胞投资者的合法权益，促进本省与台湾地区经济社会融合发展，根据《中华人民共和国台湾同胞投资保护法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_68e78f9bb642_1 : Rule :=
  ⟨"鼓励台湾同胞在本省投资", "保障台湾同胞投资者的合法权益", ["促进本省与台湾地区经济社会融合发展"], (some "根据《中华人民共和国台湾同胞投资保护法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_68e78f9bb642_1 (e : Evidence) :
    review check_68e78f9bb642_1 e = .allSupported ↔ aligned check_68e78f9bb642_1 e :=
  allSupported_iff check_68e78f9bb642_1 e
example : tests check_68e78f9bb642_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第一条（节选）　为规范司法鉴定工作，维护当事人合法权益，促进司法公正，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4ea9ff0f7c0_1 : Rule :=
  ⟨"规范司法鉴定工作", "维护当事人合法权益", ["促进司法公正"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e4ea9ff0f7c0_1 (e : Evidence) :
    review check_e4ea9ff0f7c0_1 e = .allSupported ↔ aligned check_e4ea9ff0f7c0_1 e :=
  allSupported_iff check_e4ea9ff0f7c0_1 e
example : tests check_e4ea9ff0f7c0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第一条（节选）　为了保障本省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权，推动监督工作高质量发展，坚持好、完善好、运行好人民代表大会制度，根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）和其他有关法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7dd7269b174e_1 : Rule :=
  ⟨"保障本省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权", "推动监督工作高质量发展", ["坚持好、完善好、运行好人民代表大会制度"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）和其他有关法律"), (some "结合本省实际")⟩
theorem rule_7dd7269b174e_1 (e : Evidence) :
    review check_7dd7269b174e_1 e = .allSupported ↔ aligned check_7dd7269b174e_1 e :=
  allSupported_iff check_7dd7269b174e_1 e
example : tests check_7dd7269b174e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第一条（节选）　为了加强国土空间规划管理，实现国土空间有效保护和合理利用，促进经济社会高质量发展，推动共同富裕先行和省域现代化先行，根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_60cad60d0f0b_1 : Rule :=
  ⟨"加强国土空间规划管理", "实现国土空间有效保护和合理利用", ["促进经济社会高质量发展", "推动共同富裕先行和省域现代化先行"], (some "根据《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_60cad60d0f0b_1 (e : Evidence) :
    review check_60cad60d0f0b_1 e = .allSupported ↔ aligned check_60cad60d0f0b_1 e :=
  allSupported_iff check_60cad60d0f0b_1 e
example : tests check_60cad60d0f0b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第一条（节选）　为了规范国有土地上房屋征收与补偿活动，维护公共利益，保障被征收房屋所有权人（以下简称被征收人）的合法权益，根据国务院《国有土地上房屋征收与补偿条例》（以下简称国务院房屋征收补偿条例），结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_384a6841e707_1 : Rule :=
  ⟨"规范国有土地上房屋征收与补偿活动", "维护公共利益", ["保障被征收房屋所有权人（以下简称被征收人）的合法权益"], (some "根据国务院《国有土地上房屋征收与补偿条例》（以下简称国务院房屋征收补偿条例）"), (some "结合本省实际")⟩
theorem rule_384a6841e707_1 (e : Evidence) :
    review check_384a6841e707_1 e = .allSupported ↔ aligned check_384a6841e707_1 e :=
  allSupported_iff check_384a6841e707_1 e
example : tests check_384a6841e707_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第一条（节选）　为了规范土地整治活动，加强耕地保护，提高耕地质量，优化土地利用空间布局，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c33a0f57465_1 : Rule :=
  ⟨"规范土地整治活动", "加强耕地保护", ["提高耕地质量", "优化土地利用空间布局"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0c33a0f57465_1 (e : Evidence) :
    review check_0c33a0f57465_1 e = .allSupported ↔ aligned check_0c33a0f57465_1 e :=
  allSupported_iff check_0c33a0f57465_1 e
example : tests check_0c33a0f57465_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第一条（节选）　为了加强土地管理，促进经济社会可持续发展，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e17812b3f9ad_1 : Rule :=
  ⟨"加强土地管理", "促进经济社会可持续发展", [], (some "根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e17812b3f9ad_1 (e : Evidence) :
    review check_e17812b3f9ad_1 e = .allSupported ↔ aligned check_e17812b3f9ad_1 e :=
  allSupported_iff check_e17812b3f9ad_1 e
example : tests check_e17812b3f9ad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，提高地方立法质量，发挥立法的引领和推动作用，深化法治浙江建设，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c36d7bfedabb_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["提高地方立法质量", "发挥立法的引领和推动作用", "深化法治浙江建设"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和本省实际"), none⟩
theorem rule_c36d7bfedabb_1 (e : Evidence) :
    review check_c36d7bfedabb_1 e = .allSupported ↔ aligned check_c36d7bfedabb_1 e :=
  allSupported_iff check_c36d7bfedabb_1 e
example : tests check_c36d7bfedabb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第一条（节选）　为了加强地方金融监督管理，防范和化解金融风险，维护区域金融稳定，促进地方金融健康发展，引导金融服务实体经济，根据有关法律、行政法规和国务院规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2aa226d2ee0f_1 : Rule :=
  ⟨"加强地方金融监督管理", "防范和化解金融风险", ["维护区域金融稳定", "促进地方金融健康发展", "引导金融服务实体经济"], (some "根据有关法律、行政法规和国务院规定"), (some "结合本省实际")⟩
theorem rule_2aa226d2ee0f_1 (e : Evidence) :
    review check_2aa226d2ee0f_1 e = .allSupported ↔ aligned check_2aa226d2ee0f_1 e :=
  allSupported_iff check_2aa226d2ee0f_1 e
example : tests check_2aa226d2ee0f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，建设整洁、优美的城市环境，促进精神文明和生态文明建设，根据《中华人民共和国生态环境法典》和《城市市容和环境卫生管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d2c6d399ac6_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "建设整洁、优美的城市环境", ["促进精神文明和生态文明建设"], (some "根据《中华人民共和国生态环境法典》和《城市市容和环境卫生管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6d2c6d399ac6_1 (e : Evidence) :
    review check_6d2c6d399ac6_1 e = .allSupported ↔ aligned check_6d2c6d399ac6_1 e :=
  allSupported_iff check_6d2c6d399ac6_1 e
example : tests check_6d2c6d399ac6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第一条（节选）　为了推进和规范城镇社区更新工作，完善城镇社区功能，提升人居环境质量，建设共同富裕现代化基本单元和幸福美好家园，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a369c3f6ba6e_1 : Rule :=
  ⟨"推进和规范城镇社区更新工作", "完善城镇社区功能", ["提升人居环境质量", "建设共同富裕现代化基本单元和幸福美好家园"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a369c3f6ba6e_1 (e : Evidence) :
    review check_a369c3f6ba6e_1 e = .allSupported ↔ aligned check_a369c3f6ba6e_1 e :=
  allSupported_iff check_a369c3f6ba6e_1 e
example : tests check_a369c3f6ba6e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康和生态环境权益，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_54f0da2e9810_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康和生态环境权益", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_54f0da2e9810_1 (e : Evidence) :
    review check_54f0da2e9810_1 e = .allSupported ↔ aligned check_54f0da2e9810_1 e :=
  allSupported_iff check_54f0da2e9810_1 e
example : tests check_54f0da2e9810_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第一条（节选）　为了加强中国大运河世界文化遗产（以下简称大运河遗产）的保护，弘扬优秀文化、传承人类文明，促进经济社会协调可持续发展，根据《中华人民共和国文物保护法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eba578d8fae2_1 : Rule :=
  ⟨"加强中国大运河世界文化遗产（以下简称大运河遗产）的保护", "弘扬优秀文化、传承人类文明", ["促进经济社会协调可持续发展"], (some "根据《中华人民共和国文物保护法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_eba578d8fae2_1 (e : Evidence) :
    review check_eba578d8fae2_1 e = .allSupported ↔ aligned check_eba578d8fae2_1 e :=
  allSupported_iff check_eba578d8fae2_1 e
example : tests check_eba578d8fae2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第一条（节选）　为了保障失业人员失业期间的基本生活，促进其再就业，根据《中华人民共和国社会保险法》《中华人民共和国劳动法》《失业保险条例》《社会保险费征缴暂行条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_42b2993ab379_1 : Rule :=
  ⟨"保障失业人员失业期间的基本生活", "促进其再就业", [], (some "根据《中华人民共和国社会保险法》《中华人民共和国劳动法》《失业保险条例》《社会保险费征缴暂行条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_42b2993ab379_1 (e : Evidence) :
    review check_42b2993ab379_1 e = .allSupported ↔ aligned check_42b2993ab379_1 e :=
  allSupported_iff check_42b2993ab379_1 e
example : tests check_42b2993ab379_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第一条（节选）　为了保障妇女的合法权益，促进男女平等和妇女全面发展，充分发挥妇女在高质量发展建设共同富裕示范区中的作用，弘扬社会主义核心价值观，根据《中华人民共和国妇女权益保障法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a5c2b52a8d2a_1 : Rule :=
  ⟨"保障妇女的合法权益", "促进男女平等和妇女全面发展", ["充分发挥妇女在高质量发展建设共同富裕示范区中的作用", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国妇女权益保障法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a5c2b52a8d2a_1 (e : Evidence) :
    review check_a5c2b52a8d2a_1 e = .allSupported ↔ aligned check_a5c2b52a8d2a_1 e :=
  allSupported_iff check_a5c2b52a8d2a_1 e
example : tests check_a5c2b52a8d2a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第一条（节选）　为了促进和规范学前教育，维护学龄前儿童、保育教育人员和学前教育机构的合法权益，提高学前教育质量，根据《中华人民共和国教育法》《中华人民共和国民办教育促进法》《中华人民共和国教师法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c1cdcfae74b_1 : Rule :=
  ⟨"促进和规范学前教育", "维护学龄前儿童、保育教育人员和学前教育机构的合法权益", ["提高学前教育质量"], (some "根据《中华人民共和国教育法》《中华人民共和国民办教育促进法》《中华人民共和国教师法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0c1cdcfae74b_1 (e : Evidence) :
    review check_0c1cdcfae74b_1 e = .allSupported ↔ aligned check_0c1cdcfae74b_1 e :=
  allSupported_iff check_0c1cdcfae74b_1 e
example : tests check_0c1cdcfae74b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5167ffa0dff_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b5167ffa0dff_1 (e : Evidence) :
    review check_b5167ffa0dff_1 e = .allSupported ↔ aligned check_b5167ffa0dff_1 e :=
  allSupported_iff check_b5167ffa0dff_1 e
example : tests check_b5167ffa0dff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据《中华人民共和国宪法》《宗教事务条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_438661073c0e_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据《中华人民共和国宪法》《宗教事务条例》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_438661073c0e_1 (e : Evidence) :
    review check_438661073c0e_1 e = .allSupported ↔ aligned check_438661073c0e_1 e :=
  allSupported_iff check_438661073c0e_1 e
example : tests check_438661073c0e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第一条（节选）　为了发展体育事业，增强人民体质，提高体育运动技术水平，根据《中华人民共和国体育法》（以下简称《体育法》）和其他有关法律、法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_f0cabe18ee21_1 : Rule :=
  ⟨"发展体育事业", "增强人民体质", ["提高体育运动技术水平"], (some "根据《中华人民共和国体育法》（以下简称《体育法》）和其他有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_f0cabe18ee21_1 (e : Evidence) :
    review check_f0cabe18ee21_1 e = .allSupported ↔ aligned check_f0cabe18ee21_1 e :=
  allSupported_iff check_f0cabe18ee21_1 e
example : tests check_f0cabe18ee21_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第一条（节选）　为了加强农业技术推广工作，加快农业科技成果和实用技术应用于农业生产，大力发展农业生产力，实现农业现代化，根据《中华人民共和国农业技术推广法》的规定，结合我省实际，制定本办法。
并列立法目的与制定依据
-/
def check_f05d2daff2d5_1 : Rule :=
  ⟨"加强农业技术推广工作", "加快农业科技成果和实用技术应用于农业生产", ["大力发展农业生产力", "实现农业现代化"], (some "根据《中华人民共和国农业技术推广法》的规定"), (some "结合我省实际")⟩
theorem rule_f05d2daff2d5_1 (e : Evidence) :
    review check_f05d2daff2d5_1 e = .allSupported ↔ aligned check_f05d2daff2d5_1 e :=
  allSupported_iff check_f05d2daff2d5_1 e
example : tests check_f05d2daff2d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第一条（节选）　为了预防、遏制和惩治电信网络诈骗活动，加强反电信网络诈骗工作，保护公民和组织的合法权益，维护社会稳定和国家安全，根据《中华人民共和国反电信网络诈骗法》和其他有关法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_45d0e196758b_1 : Rule :=
  ⟨"预防、遏制和惩治电信网络诈骗活动", "加强反电信网络诈骗工作", ["保护公民和组织的合法权益", "维护社会稳定和国家安全"], (some "根据《中华人民共和国反电信网络诈骗法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_45d0e196758b_1 (e : Evidence) :
    review check_45d0e196758b_1 e = .allSupported ↔ aligned check_45d0e196758b_1 e :=
  allSupported_iff check_45d0e196758b_1 e
example : tests check_45d0e196758b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第一条（节选）　为了维护教师的合法权益，提高教师素质，促进教育事业的发展，根据《中华人民共和国教师法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_8862429a8bcc_1 : Rule :=
  ⟨"维护教师的合法权益", "提高教师素质", ["促进教育事业的发展"], (some "根据《中华人民共和国教师法》"), (some "结合本省实际")⟩
theorem rule_8862429a8bcc_1 (e : Evidence) :
    review check_8862429a8bcc_1 e = .allSupported ↔ aligned check_8862429a8bcc_1 e :=
  allSupported_iff check_8862429a8bcc_1 e
example : tests check_8862429a8bcc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第一条（节选）　为了贯彻节约资源的基本国策，推进全社会节约能源，提高能源利用效率，减少温室气体排放，保护和改善环境，促进生态文明建设和经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》和其他有关法律、行政法规的规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_c8c53797ea94_1 : Rule :=
  ⟨"贯彻节约资源的基本国策", "推进全社会节约能源", ["提高能源利用效率", "减少温室气体排放", "保护和改善环境", "促进生态文明建设和经济社会全面协调可持续发展"], (some "根据《中华人民共和国节约能源法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_c8c53797ea94_1 (e : Evidence) :
    review check_c8c53797ea94_1 e = .allSupported ↔ aligned check_c8c53797ea94_1 e :=
  allSupported_iff check_c8c53797ea94_1 e
example : tests check_c8c53797ea94_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第一条（节选）　为了规范家政服务活动，维护家政服务各方的合法权益，推动家政服务业高质量发展，满足人民群众的家政服务需求，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_78ffd45f68da_1 : Rule :=
  ⟨"规范家政服务活动", "维护家政服务各方的合法权益", ["推动家政服务业高质量发展", "满足人民群众的家政服务需求"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_78ffd45f68da_1 (e : Evidence) :
    review check_78ffd45f68da_1 e = .allSupported ↔ aligned check_78ffd45f68da_1 e :=
  allSupported_iff check_78ffd45f68da_1 e
example : tests check_78ffd45f68da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第一条（节选）　为了保障少数民族的合法权益，维护和发展平等、团结、互助、和谐的社会主义民族关系，促进本省少数民族和民族地区经济、社会事业的发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_adda88e9c657_1 : Rule :=
  ⟨"保障少数民族的合法权益", "维护和发展平等、团结、互助、和谐的社会主义民族关系", ["促进本省少数民族和民族地区经济、社会事业的发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_adda88e9c657_1 (e : Evidence) :
    review check_adda88e9c657_1 e = .allSupported ↔ aligned check_adda88e9c657_1 e :=
  allSupported_iff check_adda88e9c657_1 e
example : tests check_adda88e9c657_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第一条（节选）　为了加强和规范工会劳动法律监督，维护劳动者合法权益，构建和谐劳动关系，根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_27b8b8410cb3_1 : Rule :=
  ⟨"加强和规范工会劳动法律监督", "维护劳动者合法权益", ["构建和谐劳动关系"], (some "根据《中华人民共和国工会法》《中华人民共和国劳动法》《中华人民共和国劳动合同法》等法律法规"), (some "结合本省实际")⟩
theorem rule_27b8b8410cb3_1 (e : Evidence) :
    review check_27b8b8410cb3_1 e = .allSupported ↔ aligned check_27b8b8410cb3_1 e :=
  allSupported_iff check_27b8b8410cb3_1 e
example : tests check_27b8b8410cb3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第一条（节选）　为了规范广告活动，保护消费者合法权益，促进广告业健康发展，维护社会经济秩序，根据《中华人民共和国广告法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f88a3c505d39_1 : Rule :=
  ⟨"规范广告活动", "保护消费者合法权益", ["促进广告业健康发展", "维护社会经济秩序"], (some "根据《中华人民共和国广告法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f88a3c505d39_1 (e : Evidence) :
    review check_f88a3c505d39_1 e = .allSupported ↔ aligned check_f88a3c505d39_1 e :=
  allSupported_iff check_f88a3c505d39_1 e
example : tests check_f88a3c505d39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第一条（节选）　为了加强广播电视管理，发展和繁荣广播电视事业，发挥广播电视在社会主义物质文明和精神文明建设中的作用，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_572cf33c114c_1 : Rule :=
  ⟨"加强广播电视管理", "发展和繁荣广播电视事业", ["发挥广播电视在社会主义物质文明和精神文明建设中的作用"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_572cf33c114c_1 (e : Evidence) :
    review check_572cf33c114c_1 e = .allSupported ↔ aligned check_572cf33c114c_1 e :=
  allSupported_iff check_572cf33c114c_1 e
example : tests check_572cf33c114c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第一条（节选）　为加强建筑业管理，维护建筑市场的正常秩序，促进建筑业的健康发展，根据国家法律、法规有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f1f575bc8621_1 : Rule :=
  ⟨"加强建筑业管理", "维护建筑市场的正常秩序", ["促进建筑业的健康发展"], (some "根据国家法律、法规有关规定"), (some "结合本省实际")⟩
theorem rule_f1f575bc8621_1 (e : Evidence) :
    review check_f1f575bc8621_1 e = .allSupported ↔ aligned check_f1f575bc8621_1 e :=
  allSupported_iff check_f1f575bc8621_1 e
example : tests check_f1f575bc8621_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第一条（节选）　为规范建设工程监理活动，保证工程质量，提高工程投资效益，维护监理活动中各方的合法权益，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7de2d199d388_1 : Rule :=
  ⟨"规范建设工程监理活动", "保证工程质量", ["提高工程投资效益", "维护监理活动中各方的合法权益"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_7de2d199d388_1 (e : Evidence) :
    review check_7de2d199d388_1 e = .allSupported ↔ aligned check_7de2d199d388_1 e :=
  allSupported_iff check_7de2d199d388_1 e
example : tests check_7de2d199d388_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第一条（节选）　为加强建设工程质量管理，明确建设工程质量责任，保护从事建设工程活动各方及使用者合法权益，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8ef5f872e704_1 : Rule :=
  ⟨"加强建设工程质量管理", "明确建设工程质量责任", ["保护从事建设工程活动各方及使用者合法权益"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_8ef5f872e704_1 (e : Evidence) :
    review check_8ef5f872e704_1 e = .allSupported ↔ aligned check_8ef5f872e704_1 e :=
  allSupported_iff check_8ef5f872e704_1 e
example : tests check_8ef5f872e704_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织、志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，倡导奉献、友爱、互助、进步的志愿服务精神，培育和践行社会主义核心价值观，促进社会文明进步，根据国务院《志愿服务条例》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9333a2f21fd9_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织、志愿服务对象的合法权益", "鼓励和规范志愿服务", ["发展志愿服务事业", "倡导奉献、友爱、互助、进步的志愿服务精神", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据国务院《志愿服务条例》"), (some "结合本省实际")⟩
theorem rule_9333a2f21fd9_1 (e : Evidence) :
    review check_9333a2f21fd9_1 e = .allSupported ↔ aligned check_9333a2f21fd9_1 e :=
  allSupported_iff check_9333a2f21fd9_1 e
example : tests check_9333a2f21fd9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第一条（节选）　为了加强房屋使用安全管理，保护公民、法人和其他组织的人身、财产安全，维护公共安全和社会秩序，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3386188d33d6_1 : Rule :=
  ⟨"加强房屋使用安全管理", "保护公民、法人和其他组织的人身、财产安全", ["维护公共安全和社会秩序"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3386188d33d6_1 (e : Evidence) :
    review check_3386188d33d6_1 e = .allSupported ↔ aligned check_3386188d33d6_1 e :=
  allSupported_iff check_3386188d33d6_1 e
example : tests check_3386188d33d6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第一条（节选）　为了规范政府非税收入管理，提高政府公共管理和公共服务水平，保障经济社会健康发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bfbeabfd8dc9_1 : Rule :=
  ⟨"规范政府非税收入管理", "提高政府公共管理和公共服务水平", ["保障经济社会健康发展"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_bfbeabfd8dc9_1 (e : Evidence) :
    review check_bfbeabfd8dc9_1 e = .allSupported ↔ aligned check_bfbeabfd8dc9_1 e :=
  allSupported_iff check_bfbeabfd8dc9_1 e
example : tests check_bfbeabfd8dc9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第一条（节选）　为了加强教育督导工作，推动教育事业科学发展，根据《中华人民共和国教育法》《教育督导条例》等法律和行政法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c00c8acf75e_1 : Rule :=
  ⟨"加强教育督导工作", "推动教育事业科学发展", [], (some "根据《中华人民共和国教育法》《教育督导条例》等法律和行政法规规定"), (some "结合本省实际")⟩
theorem rule_2c00c8acf75e_1 (e : Evidence) :
    review check_2c00c8acf75e_1 e = .allSupported ↔ aligned check_2c00c8acf75e_1 e :=
  allSupported_iff check_2c00c8acf75e_1 e
example : tests check_2c00c8acf75e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第一条（节选）　为了促进数字经济发展，加快建设现代化经济体系，提升核心竞争力，推动高质量发展，推进省域治理现代化，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8874c67ea657_1 : Rule :=
  ⟨"促进数字经济发展", "加快建设现代化经济体系", ["提升核心竞争力", "推动高质量发展", "推进省域治理现代化"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8874c67ea657_1 (e : Evidence) :
    review check_8874c67ea657_1 e = .allSupported ↔ aligned check_8874c67ea657_1 e :=
  allSupported_iff check_8874c67ea657_1 e
example : tests check_8874c67ea657_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第一条（节选）　为了保障旅游者、旅游经营者和旅游从业人员的合法权益，规范旅游市场秩序，促进旅游业高质量发展，满足人民群众多样化多层次的旅游需求，根据《中华人民共和国旅游法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_41aaf2065c3f_1 : Rule :=
  ⟨"保障旅游者、旅游经营者和旅游从业人员的合法权益", "规范旅游市场秩序", ["促进旅游业高质量发展", "满足人民群众多样化多层次的旅游需求"], (some "根据《中华人民共和国旅游法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_41aaf2065c3f_1 (e : Evidence) :
    review check_41aaf2065c3f_1 e = .allSupported ↔ aligned check_41aaf2065c3f_1 e :=
  allSupported_iff check_41aaf2065c3f_1 e
example : tests check_41aaf2065c3f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第一条（节选）　为了加强无线电管理，维护空中电波秩序，有效利用无线电频谱资源，促进无线电事业健康发展，根据《中华人民共和国无线电管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_733d5bc98035_1 : Rule :=
  ⟨"加强无线电管理", "维护空中电波秩序", ["有效利用无线电频谱资源", "促进无线电事业健康发展"], (some "根据《中华人民共和国无线电管理条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_733d5bc98035_1 (e : Evidence) :
    review check_733d5bc98035_1 e = .allSupported ↔ aligned check_733d5bc98035_1 e :=
  allSupported_iff check_733d5bc98035_1 e
example : tests check_733d5bc98035_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第一条（节选）　为了保护和改善曹娥江生态环境，保障曹娥江流域的经济和社会可持续发展，根据《中华人民共和国水污染防治法》和其他有关法律、行政法规的规定，制定本条例。
并列立法目的与制定依据
-/
def check_cd402b52b1fa_1 : Rule :=
  ⟨"保护和改善曹娥江生态环境", "保障曹娥江流域的经济和社会可持续发展", [], (some "根据《中华人民共和国水污染防治法》和其他有关法律、行政法规的规定"), none⟩
theorem rule_cd402b52b1fa_1 (e : Evidence) :
    review check_cd402b52b1fa_1 e = .allSupported ↔ aligned check_cd402b52b1fa_1 e :=
  allSupported_iff check_cd402b52b1fa_1 e
example : tests check_cd402b52b1fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《浙江省机关运行保障工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
原文节选
第一条（节选）　为了规范机关运行保障工作，促进机关高效有序运行，服务经济社会高质量发展，推进省域治理体系和治理能力现代化，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_85e494e48f28_1 : Rule :=
  ⟨"规范机关运行保障工作", "促进机关高效有序运行", ["服务经济社会高质量发展", "推进省域治理体系和治理能力现代化"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_85e494e48f28_1 (e : Evidence) :
    review check_85e494e48f28_1 e = .allSupported ↔ aligned check_85e494e48f28_1 e :=
  allSupported_iff check_85e494e48f28_1 e
example : tests check_85e494e48f28_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第一条（节选）　为了防治机动车排气污染，保护和改善大气环境，保障公众身体健康，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_77ad534b25e0_1 : Rule :=
  ⟨"防治机动车排气污染", "保护和改善大气环境", ["保障公众身体健康"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_77ad534b25e0_1 (e : Evidence) :
    review check_77ad534b25e0_1 e = .allSupported ↔ aligned check_77ad534b25e0_1 e :=
  allSupported_iff check_77ad534b25e0_1 e
example : tests check_77ad534b25e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第一条（节选）　为了规范村民委员会选举工作，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_0a37f9b61e1a_1 : Rule :=
  ⟨"规范村民委员会选举工作", "保障村民依法行使民主权利", [], (some "根据《中华人民共和国村民委员会组织法》"), (some "结合本省实际")⟩
theorem rule_0a37f9b61e1a_1 (e : Evidence) :
    review check_0a37f9b61e1a_1 e = .allSupported ↔ aligned check_0a37f9b61e1a_1 e :=
  allSupported_iff check_0a37f9b61e1a_1 e
example : tests check_0a37f9b61e1a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第一条（节选）　为了加强标准化工作，促进自主创新，服务高质量发展、高品质生活，推动共同富裕，根据《中华人民共和国标准化法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_93dc882ded32_1 : Rule :=
  ⟨"加强标准化工作", "促进自主创新", ["服务高质量发展、高品质生活", "推动共同富裕"], (some "根据《中华人民共和国标准化法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_93dc882ded32_1 (e : Evidence) :
    review check_93dc882ded32_1 e = .allSupported ↔ aligned check_93dc882ded32_1 e :=
  allSupported_iff check_93dc882ded32_1 e
example : tests check_93dc882ded32_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，推进省域治理体系和治理能力现代化，根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d499ecdbddb1_1 : Rule :=
  ⟨"加强档案管理", "规范档案收集、整理工作", ["有效保护和利用档案", "提高档案信息化建设水平", "推进省域治理体系和治理能力现代化"], (some "根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d499ecdbddb1_1 (e : Evidence) :
    review check_d499ecdbddb1_1 e = .allSupported ↔ aligned check_d499ecdbddb1_1 e :=
  allSupported_iff check_d499ecdbddb1_1 e
example : tests check_d499ecdbddb1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，减少森林火灾危害，保护森林资源，维护生态安全，根据《中华人民共和国森林法》、《中华人民共和国消防法》、《森林防火条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5c92af4539d_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "减少森林火灾危害", ["保护森林资源", "维护生态安全"], (some "根据《中华人民共和国森林法》、《中华人民共和国消防法》、《森林防火条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d5c92af4539d_1 (e : Evidence) :
    review check_d5c92af4539d_1 e = .allSupported ↔ aligned check_d5c92af4539d_1 e :=
  allSupported_iff check_d5c92af4539d_1 e
example : tests check_d5c92af4539d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第一条（节选）　为保护、培育和合理利用森林资源，发挥森林的生态效益、经济效益、社会效益，加快林业的发展，根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》（以下简称《森林法》《森林法实施条例》）等有关法律法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c112990b7c6_1 : Rule :=
  ⟨"保护、培育和合理利用森林资源", "发挥森林的生态效益、经济效益、社会效益", ["加快林业的发展"], (some "根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》（以下简称《森林法》《森林法实施条例》）等有关法律法规的规定"), (some "结合本省实际")⟩
theorem rule_1c112990b7c6_1 (e : Evidence) :
    review check_1c112990b7c6_1 e = .allSupported ↔ aligned check_1c112990b7c6_1 e :=
  allSupported_iff check_1c112990b7c6_1 e
example : tests check_1c112990b7c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，保护土地资源和环境，促进社会主义精神文明建设，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a5d48e7916ba_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["保护土地资源和环境", "促进社会主义精神文明建设"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_a5d48e7916ba_1 (e : Evidence) :
    review check_a5d48e7916ba_1 e = .allSupported ↔ aligned check_a5d48e7916ba_1 e :=
  allSupported_iff check_a5d48e7916ba_1 e
example : tests check_a5d48e7916ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第一条（节选）　为了规范和促进民生实事项目人大代表票决制工作，实施科学决策、民主决策、依法决策，健全为民办实事长效机制，实现公共服务普惠均衡优质共享，推进中国特色社会主义共同富裕先行和省域现代化先行，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_c7aa86c76a68_1 : Rule :=
  ⟨"规范和促进民生实事项目人大代表票决制工作", "实施科学决策、民主决策、依法决策", ["健全为民办实事长效机制", "实现公共服务普惠均衡优质共享", "推进中国特色社会主义共同富裕先行和省域现代化先行"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c7aa86c76a68_1 (e : Evidence) :
    review check_c7aa86c76a68_1 e = .allSupported ↔ aligned check_c7aa86c76a68_1 e :=
  allSupported_iff check_c7aa86c76a68_1 e
example : tests check_c7aa86c76a68_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第一条（节选）　为了优化营商环境，构建亲清政商关系，保障民营企业公平参与市场竞争，保护民营企业合法权益，激发民营企业活力和创造力，更好发挥民营企业在推动发展、促进创新、增加就业、改善民生和扩大开放等方面不可替代的作用，促进民营经济高质量发展，根据有关法律、行政法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e1daa62f07b2_1 : Rule :=
  ⟨"优化营商环境", "构建亲清政商关系", ["保障民营企业公平参与市场竞争", "保护民营企业合法权益", "激发民营企业活力和创造力", "更好发挥民营企业在推动发展、促进创新、增加就业、改善民生和扩大开放等方面不可替代的作用", "促进民营经济高质量发展"], (some "根据有关法律、行政法规规定"), (some "结合本省实际")⟩
theorem rule_e1daa62f07b2_1 (e : Evidence) :
    review check_e1daa62f07b2_1 e = .allSupported ↔ aligned check_e1daa62f07b2_1 e :=
  allSupported_iff check_e1daa62f07b2_1 e
example : tests check_e1daa62f07b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第一条（节选）　为了加强水上交通安全管理，维护水上交通秩序，保障公民人身、财产安全，根据《中华人民共和国海上交通安全法》《中华人民共和国内河交通安全管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b99909327e05_1 : Rule :=
  ⟨"加强水上交通安全管理", "维护水上交通秩序", ["保障公民人身、财产安全"], (some "根据《中华人民共和国海上交通安全法》《中华人民共和国内河交通安全管理条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b99909327e05_1 (e : Evidence) :
    review check_b99909327e05_1 e = .allSupported ↔ aligned check_b99909327e05_1 e :=
  allSupported_iff check_b99909327e05_1 e
example : tests check_b99909327e05_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第一条（节选）　为了加强水文管理，发展水文事业，服务防灾减灾、水资源管理和公共基础设施建设，促进经济社会可持续发展，根据《中华人民共和国水文条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_611dfddf80fa_1 : Rule :=
  ⟨"加强水文管理", "发展水文事业", ["服务防灾减灾、水资源管理和公共基础设施建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国水文条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_611dfddf80fa_1 (e : Evidence) :
    review check_611dfddf80fa_1 e = .allSupported ↔ aligned check_611dfddf80fa_1 e :=
  allSupported_iff check_611dfddf80fa_1 e
example : tests check_611dfddf80fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第一条（节选）　为了防治水污染，保护和改善环境，保障饮用水安全，促进经济社会全面协调可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f995474ca4e9_1 : Rule :=
  ⟨"防治水污染", "保护和改善环境", ["保障饮用水安全", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f995474ca4e9_1 (e : Evidence) :
    review check_f995474ca4e9_1 e = .allSupported ↔ aligned check_f995474ca4e9_1 e :=
  allSupported_iff check_f995474ca4e9_1 e
example : tests check_f995474ca4e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第一条（节选）　为了加强水资源管理，实现水资源的可持续利用，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国水法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a4be0f5e2d3_1 : Rule :=
  ⟨"加强水资源管理", "实现水资源的可持续利用", ["推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国水法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_9a4be0f5e2d3_1 (e : Evidence) :
    review check_9a4be0f5e2d3_1 e = .allSupported ↔ aligned check_9a4be0f5e2d3_1 e :=
  allSupported_iff check_9a4be0f5e2d3_1 e
example : tests check_9a4be0f5e2d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省河湖长制规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529
原文节选
第一条（节选）　为了推进和保障河湖长制实施，促进综合治水工作，防治水污染、保护水资源、改善水环境、修复水生态，推动建设幸福河湖，根据《中华人民共和国生态环境法典》《中华人民共和国水法》等法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_f25a06d57161_1 : Rule :=
  ⟨"推进和保障河湖长制实施", "促进综合治水工作", ["防治水污染、保护水资源、改善水环境、修复水生态", "推动建设幸福河湖"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f25a06d57161_1 (e : Evidence) :
    review check_f25a06d57161_1 e = .allSupported ↔ aligned check_f25a06d57161_1 e :=
  allSupported_iff check_f25a06d57161_1 e
example : tests check_f25a06d57161_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第一条（节选）　为保障公民享有平等的法律保护，规范法律援助工作，根据《中华人民共和国刑事诉讼法》、《中华人民共和国律师法》和国务院《法律援助条例》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8bd008931384_1 : Rule :=
  ⟨"保障公民享有平等的法律保护", "规范法律援助工作", [], (some "根据《中华人民共和国刑事诉讼法》、《中华人民共和国律师法》和国务院《法律援助条例》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_8bd008931384_1 (e : Evidence) :
    review check_8bd008931384_1 e = .allSupported ↔ aligned check_8bd008931384_1 e :=
  allSupported_iff check_8bd008931384_1 e
example : tests check_8bd008931384_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第一条（节选）　为了规范流动人口居住登记，推进基本公共服务和便利覆盖全部常住人口，保障公民合法权益，维护社会秩序，促进经济社会协调发展，根据国务院《居住证暂行条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cd41d87a21bb_1 : Rule :=
  ⟨"规范流动人口居住登记", "推进基本公共服务和便利覆盖全部常住人口", ["保障公民合法权益", "维护社会秩序", "促进经济社会协调发展"], (some "根据国务院《居住证暂行条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_cd41d87a21bb_1 (e : Evidence) :
    review check_cd41d87a21bb_1 e = .allSupported ↔ aligned check_cd41d87a21bb_1 e :=
  allSupported_iff check_cd41d87a21bb_1 e
example : tests check_cd41d87a21bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第一条（节选）　为了加强海域使用管理，促进海域的合理开发和可持续利用，维护国家海域所有权和海域使用权人的合法权益，根据《中华人民共和国海域使用管理法》（以下简称海域使用管理法）、《中华人民共和国海洋环境保护法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9f30a973ea2c_1 : Rule :=
  ⟨"加强海域使用管理", "促进海域的合理开发和可持续利用", ["维护国家海域所有权和海域使用权人的合法权益"], (some "根据《中华人民共和国海域使用管理法》（以下简称海域使用管理法）、《中华人民共和国海洋环境保护法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_9f30a973ea2c_1 (e : Evidence) :
    review check_9f30a973ea2c_1 e = .allSupported ↔ aligned check_9f30a973ea2c_1 e :=
  allSupported_iff check_9f30a973ea2c_1 e
example : tests check_9f30a973ea2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第一条（节选）　为了加强海洋资源开发、利用和保护，促进海洋产业创新发展和绿色发展，提高规划统筹和开放合作水平，建设海洋强省，推进高质量发展建设共同富裕示范区，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b83d6c81f783_1 : Rule :=
  ⟨"加强海洋资源开发、利用和保护", "促进海洋产业创新发展和绿色发展", ["提高规划统筹和开放合作水平", "建设海洋强省", "推进高质量发展建设共同富裕示范区"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b83d6c81f783_1 (e : Evidence) :
    review check_b83d6c81f783_1 e = .allSupported ↔ aligned check_b83d6c81f783_1 e :=
  allSupported_iff check_b83d6c81f783_1 e
example : tests check_b83d6c81f783_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》(以下简称消防法)和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3c86310b273e_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》(以下简称消防法)和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3c86310b273e_1 (e : Evidence) :
    review check_3c86310b273e_1 e = .allSupported ↔ aligned check_3c86310b273e_1 e :=
  allSupported_iff check_3c86310b273e_1 e
example : tests check_3c86310b273e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第一条（节选）　为了加强渔业资源的保护、增殖、开发和合理利用，维护渔业生产者合法权益，保障水产品质量安全，促进渔业的可持续发展，根据《中华人民共和国渔业法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1ff1733f35b3_1 : Rule :=
  ⟨"加强渔业资源的保护、增殖、开发和合理利用", "维护渔业生产者合法权益", ["保障水产品质量安全", "促进渔业的可持续发展"], (some "根据《中华人民共和国渔业法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1ff1733f35b3_1 (e : Evidence) :
    review check_1ff1733f35b3_1 e = .allSupported ↔ aligned check_1ff1733f35b3_1 e :=
  allSupported_iff check_1ff1733f35b3_1 e
example : tests check_1ff1733f35b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第一条（节选）　为加强渔港、渔业船舶管理，发挥渔港功能，保障渔港设施、渔业船舶和从业人员人身、财产安全，促进渔业经济持续发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b02537c1054_1 : Rule :=
  ⟨"加强渔港、渔业船舶管理", "发挥渔港功能", ["保障渔港设施、渔业船舶和从业人员人身、财产安全", "促进渔业经济持续发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2b02537c1054_1 (e : Evidence) :
    review check_2b02537c1054_1 e = .allSupported ↔ aligned check_2b02537c1054_1 e :=
  allSupported_iff check_2b02537c1054_1 e
example : tests check_2b02537c1054_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第一条（节选）　为了加强港口管理，保护和合理开发利用港口资源，维护港口的安全与经营秩序，保障当事人的合法权益，促进港口的建设与发展，根据《中华人民共和国港口法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c2858cb0fb8_1 : Rule :=
  ⟨"加强港口管理", "保护和合理开发利用港口资源", ["维护港口的安全与经营秩序", "保障当事人的合法权益", "促进港口的建设与发展"], (some "根据《中华人民共和国港口法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8c2858cb0fb8_1 (e : Evidence) :
    review check_8c2858cb0fb8_1 e = .allSupported ↔ aligned check_8c2858cb0fb8_1 e :=
  allSupported_iff check_8c2858cb0fb8_1 e
example : tests check_8c2858cb0fb8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第一条（节选）　为了加强燃气管理，保障人民群众生命财产安全和社会公共安全，维护燃气用户、经营单位和个人的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8c3d578aea2_1 : Rule :=
  ⟨"加强燃气管理", "保障人民群众生命财产安全和社会公共安全", ["维护燃气用户、经营单位和个人的合法权益"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f8c3d578aea2_1 (e : Evidence) :
    review check_f8c3d578aea2_1 e = .allSupported ↔ aligned check_f8c3d578aea2_1 e :=
  allSupported_iff check_f8c3d578aea2_1 e
example : tests check_f8c3d578aea2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第一条（节选）　为规范物业管理活动，维护业主和物业服务人的合法权益，根据国务院《物业管理条例》和其他有关法律、行政法规规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c9164b4ade8_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务人的合法权益", [], (some "根据国务院《物业管理条例》和其他有关法律、行政法规规定"), (some "结合本省实际")⟩
theorem rule_5c9164b4ade8_1 (e : Evidence) :
    review check_5c9164b4ade8_1 e = .allSupported ↔ aligned check_5c9164b4ade8_1 e :=
  allSupported_iff check_5c9164b4ade8_1 e
example : tests check_5c9164b4ade8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第一条（节选）　为了加强特种设备的安全管理，防止和减少事故，保障人民群众生命和财产安全，促进经济社会发展，根据《中华人民共和国特种设备安全法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b573c856149_1 : Rule :=
  ⟨"加强特种设备的安全管理", "防止和减少事故", ["保障人民群众生命和财产安全", "促进经济社会发展"], (some "根据《中华人民共和国特种设备安全法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1b573c856149_1 (e : Evidence) :
    review check_1b573c856149_1 e = .allSupported ↔ aligned check_1b573c856149_1 e :=
  allSupported_iff check_1b573c856149_1 e
example : tests check_1b573c856149_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第一条（节选）　为了加强生活垃圾管理，改善城乡人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8356279fe0f8_1 : Rule :=
  ⟨"加强生活垃圾管理", "改善城乡人居环境", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8356279fe0f8_1 (e : Evidence) :
    review check_8356279fe0f8_1 e = .allSupported ↔ aligned check_8356279fe0f8_1 e :=
  allSupported_iff check_8356279fe0f8_1 e
example : tests check_8356279fe0f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第一条（节选）　为了促进电力事业发展，保障电力系统建设和电力安全运行，维护电力投资者、经营者和使用者的合法权益，促进高质量发展建设共同富裕示范区，根据《中华人民共和国电力法》《中华人民共和国可再生能源法》和《电力供应与使用条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_db3c70e51283_1 : Rule :=
  ⟨"促进电力事业发展", "保障电力系统建设和电力安全运行", ["维护电力投资者、经营者和使用者的合法权益", "促进高质量发展建设共同富裕示范区"], (some "根据《中华人民共和国电力法》《中华人民共和国可再生能源法》和《电力供应与使用条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_db3c70e51283_1 (e : Evidence) :
    review check_db3c70e51283_1 e = .allSupported ↔ aligned check_db3c70e51283_1 e :=
  allSupported_iff check_db3c70e51283_1 e
example : tests check_db3c70e51283_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，预防、减少道路交通事故和火灾事故，保护公民人身和财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国道路交通安全法实施条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a30362540735_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["预防、减少道路交通事故和火灾事故", "保护公民人身和财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国道路交通安全法实施条例》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a30362540735_1 (e : Evidence) :
    review check_a30362540735_1 e = .allSupported ↔ aligned check_a30362540735_1 e :=
  allSupported_iff check_a30362540735_1 e
example : tests check_a30362540735_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第一条（节选）　为了加强知识产权保护，激发全社会创新活力，建设知识产权强国先行省，促进经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d649c9985651_1 : Rule :=
  ⟨"加强知识产权保护", "激发全社会创新活力", ["建设知识产权强国先行省", "促进经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d649c9985651_1 (e : Evidence) :
    review check_d649c9985651_1 e = .allSupported ↔ aligned check_d649c9985651_1 e :=
  allSupported_iff check_d649c9985651_1 e
example : tests check_d649c9985651_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第一条（节选）　为了保障石油、天然气管道建设，保护石油、天然气管道安全，根据《中华人民共和国石油天然气管道保护法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2076f8be197a_1 : Rule :=
  ⟨"保障石油、天然气管道建设", "保护石油、天然气管道安全", [], (some "根据《中华人民共和国石油天然气管道保护法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_2076f8be197a_1 (e : Evidence) :
    review check_2076f8be197a_1 e = .allSupported ↔ aligned check_2076f8be197a_1 e :=
  allSupported_iff check_2076f8be197a_1 e
example : tests check_2076f8be197a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第一条（节选）　为加强矿产资源勘查、开发利用和保护工作，促进矿业发展和生态环境保护，根据《中华人民共和国矿产资源法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_92bb65534183_1 : Rule :=
  ⟨"加强矿产资源勘查、开发利用和保护工作", "促进矿业发展和生态环境保护", [], (some "根据《中华人民共和国矿产资源法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_92bb65534183_1 (e : Evidence) :
    review check_92bb65534183_1 e = .allSupported ↔ aligned check_92bb65534183_1 e :=
  allSupported_iff check_92bb65534183_1 e
example : tests check_92bb65534183_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第一条（节选）　为了完善社会养老服务体系,规范社会养老服务工作，促进社会养老服务事业健康发展，维护老年人合法权益，根据《中华人民共和国老年人权益保障法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cc537830a43c_1 : Rule :=
  ⟨"完善社会养老服务体系,规范社会养老服务工作", "促进社会养老服务事业健康发展", ["维护老年人合法权益"], (some "根据《中华人民共和国老年人权益保障法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_cc537830a43c_1 (e : Evidence) :
    review check_cc537830a43c_1 e = .allSupported ↔ aligned check_cc537830a43c_1 e :=
  allSupported_iff check_cc537830a43c_1 e
example : tests check_cc537830a43c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第一条（节选）　为了加强社会救助，保障公民的基本生活，促进社会公平，维护社会和谐稳定，根据国务院《社会救助暂行办法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f99aa438d81a_1 : Rule :=
  ⟨"加强社会救助", "保障公民的基本生活", ["促进社会公平", "维护社会和谐稳定"], (some "根据国务院《社会救助暂行办法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f99aa438d81a_1 (e : Evidence) :
    review check_f99aa438d81a_1 e = .allSupported ↔ aligned check_f99aa438d81a_1 e :=
  allSupported_iff check_f99aa438d81a_1 e
example : tests check_f99aa438d81a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第一条（节选）　为了加强科学技术普及工作，提高公民科学素质，培育科学文化，推动实施科教兴国战略、人才强国战略、创新驱动发展战略，促进经济社会高质量发展，根据《中华人民共和国科学技术普及法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d9c7892e2ec_1 : Rule :=
  ⟨"加强科学技术普及工作", "提高公民科学素质", ["培育科学文化", "推动实施科教兴国战略、人才强国战略、创新驱动发展战略", "促进经济社会高质量发展"], (some "根据《中华人民共和国科学技术普及法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3d9c7892e2ec_1 (e : Evidence) :
    review check_3d9c7892e2ec_1 e = .allSupported ↔ aligned check_3d9c7892e2ec_1 e :=
  allSupported_iff check_3d9c7892e2ec_1 e
example : tests check_3d9c7892e2ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第一条（节选）　为了全面促进科学技术进步，提高科技自立自强能力，促进科技成果向现实生产力转化，推动科技创新支撑和引领经济社会高质量发展，建设高水平创新型省份和科技强省，根据《中华人民共和国科学技术进步法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_84498656d85e_1 : Rule :=
  ⟨"全面促进科学技术进步", "提高科技自立自强能力", ["促进科技成果向现实生产力转化", "推动科技创新支撑和引领经济社会高质量发展", "建设高水平创新型省份和科技强省"], (some "根据《中华人民共和国科学技术进步法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_84498656d85e_1 (e : Evidence) :
    review check_84498656d85e_1 e = .allSupported ↔ aligned check_84498656d85e_1 e :=
  allSupported_iff check_84498656d85e_1 e
example : tests check_84498656d85e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第一条（节选）　为了保障粮食安全，确保粮食有效供给，规范粮食流通秩序，促进粮食产业发展，维护社会稳定，根据《中华人民共和国国家安全法》、国务院《粮食流通管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb63b04da706_1 : Rule :=
  ⟨"保障粮食安全", "确保粮食有效供给", ["规范粮食流通秩序", "促进粮食产业发展", "维护社会稳定"], (some "根据《中华人民共和国国家安全法》、国务院《粮食流通管理条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_eb63b04da706_1 (e : Evidence) :
    review check_eb63b04da706_1 e = .allSupported ↔ aligned check_eb63b04da706_1 e :=
  allSupported_iff check_eb63b04da706_1 e
example : tests check_eb63b04da706_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
原文节选
第一条（节选）　为了发展精神卫生事业，规范精神卫生服务，促进公民心理健康，维护精神障碍患者的合法权益，根据《中华人民共和国精神卫生法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_66259d4643ca_1 : Rule :=
  ⟨"发展精神卫生事业", "规范精神卫生服务", ["促进公民心理健康", "维护精神障碍患者的合法权益"], (some "根据《中华人民共和国精神卫生法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_66259d4643ca_1 (e : Evidence) :
    review check_66259d4643ca_1 e = .allSupported ↔ aligned check_66259d4643ca_1 e :=
  allSupported_iff check_66259d4643ca_1 e
example : tests check_66259d4643ca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省统计工作监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1
原文节选
第一条（节选）　为了加强对统计工作的监督管理，保障《中华人民共和国统计法》和其他有关法律、行政法规的有效实施，制定本条例。
并列立法目的分项核对
-/
def check_c35b945643f9_1 : Rule :=
  ⟨"加强对统计工作的监督管理", "保障《中华人民共和国统计法》和其他有关法律、行政法规的有效实施", [], none, none⟩
theorem rule_c35b945643f9_1 (e : Evidence) :
    review check_c35b945643f9_1 e = .allSupported ↔ aligned check_c35b945643f9_1 e :=
  allSupported_iff check_c35b945643f9_1 e
example : tests check_c35b945643f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .allSupported, .allSupported] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第一条（节选）　为了推进和规范综合行政执法工作，建立健全职责清晰、协同高效、行为规范、监督有效、保障有力的行政执法体制机制，建设法治政府，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b411474446e1_1 : Rule :=
  ⟨"推进和规范综合行政执法工作", "建立健全职责清晰、协同高效、行为规范、监督有效、保障有力的行政执法体制机制", ["建设法治政府", "保护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b411474446e1_1 (e : Evidence) :
    review check_b411474446e1_1 e = .allSupported ↔ aligned check_b411474446e1_1 e :=
  allSupported_iff check_b411474446e1_1 e
example : tests check_b411474446e1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第一条（节选）　为了促进经济社会发展全面绿色低碳转型，推进人与自然和谐共生的现代化，推动共同富裕先行和省域现代化先行，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d7b78ac9e847_1 : Rule :=
  ⟨"促进经济社会发展全面绿色低碳转型", "推进人与自然和谐共生的现代化", ["推动共同富裕先行和省域现代化先行"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d7b78ac9e847_1 (e : Evidence) :
    review check_d7b78ac9e847_1 e = .allSupported ↔ aligned check_d7b78ac9e847_1 e :=
  allSupported_iff check_d7b78ac9e847_1 e
example : tests check_d7b78ac9e847_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第一条（节选）　为了推进绿色建筑发展，促进资源节约利用，改善人居环境，根据《中华人民共和国建筑法》《中华人民共和国节约能源法》《民用建筑节能条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1084ab218d70_1 : Rule :=
  ⟨"推进绿色建筑发展", "促进资源节约利用", ["改善人居环境"], (some "根据《中华人民共和国建筑法》《中华人民共和国节约能源法》《民用建筑节能条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1084ab218d70_1 (e : Evidence) :
    review check_1084ab218d70_1 e = .allSupported ↔ aligned check_1084ab218d70_1 e :=
  allSupported_iff check_1084ab218d70_1 e
example : tests check_1084ab218d70_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第一条（节选）　为建立和完善社会保障制度，保障职工退休后的基本生活，维护社会稳定，根据《中华人民共和国劳动法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e81b1a594a42_1 : Rule :=
  ⟨"建立和完善社会保障制度", "保障职工退休后的基本生活", ["维护社会稳定"], (some "根据《中华人民共和国劳动法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_e81b1a594a42_1 (e : Evidence) :
    review check_e81b1a594a42_1 e = .allSupported ↔ aligned check_e81b1a594a42_1 e :=
  allSupported_iff check_e81b1a594a42_1 e
example : tests check_e81b1a594a42_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第一条（节选）　为了合理开发利用水运资源，加强航道管理，保障航道安全畅通，发挥航道在交通运输中的重要作用，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ca370df2a79b_1 : Rule :=
  ⟨"合理开发利用水运资源", "加强航道管理", ["保障航道安全畅通", "发挥航道在交通运输中的重要作用"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ca370df2a79b_1 (e : Evidence) :
    review check_ca370df2a79b_1 e = .allSupported ↔ aligned check_ca370df2a79b_1 e :=
  allSupported_iff check_ca370df2a79b_1 e
example : tests check_ca370df2a79b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第一条（节选）　为弘扬社会正气，促进精神文明建设，鼓励公民见义勇为并保护其合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a218555e218d_1 : Rule :=
  ⟨"弘扬社会正气", "促进精神文明建设", ["鼓励公民见义勇为并保护其合法权益"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a218555e218d_1 (e : Evidence) :
    review check_a218555e218d_1 e = .allSupported ↔ aligned check_a218555e218d_1 e :=
  allSupported_iff check_a218555e218d_1 e
example : tests check_a218555e218d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第一条（节选）　为了规范计量活动及其监督管理，保障国家计量单位制的统一和量值的准确可靠，促进生产、贸易和科学技术的发展，维护国家利益和消费者、经营者的合法权益，根据《中华人民共和国计量法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1bc26374fed5_1 : Rule :=
  ⟨"规范计量活动及其监督管理", "保障国家计量单位制的统一和量值的准确可靠", ["促进生产、贸易和科学技术的发展", "维护国家利益和消费者、经营者的合法权益"], (some "根据《中华人民共和国计量法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1bc26374fed5_1 (e : Evidence) :
    review check_1bc26374fed5_1 e = .allSupported ↔ aligned check_1bc26374fed5_1 e :=
  allSupported_iff check_1bc26374fed5_1 e
example : tests check_1bc26374fed5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第一条（节选）　为了推进、规范违法建筑的防控和治理工作，保障城乡规划有效实施，提高城乡人居环境质量，促进经济社会健康和可持续发展，根据《中华人民共和国城乡规划法》、《中华人民共和国行政强制法》等有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_da4b94333363_1 : Rule :=
  ⟨"推进、规范违法建筑的防控和治理工作", "保障城乡规划有效实施", ["提高城乡人居环境质量", "促进经济社会健康和可持续发展"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国行政强制法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_da4b94333363_1 (e : Evidence) :
    review check_da4b94333363_1 e = .allSupported ↔ aligned check_da4b94333363_1 e :=
  allSupported_iff check_da4b94333363_1 e
example : tests check_da4b94333363_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护当事人的合法权益，促进道路运输业的健康发展，根据《中华人民共和国道路运输条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5b278273081_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护当事人的合法权益", "促进道路运输业的健康发展"], (some "根据《中华人民共和国道路运输条例》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d5b278273081_1 (e : Evidence) :
    review check_d5b278273081_1 e = .allSupported ↔ aligned check_d5b278273081_1 e :=
  allSupported_iff check_d5b278273081_1 e
example : tests check_d5b278273081_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第一条（节选）　为了加强铁路安全管理，保障铁路运输安全和畅通，保护人身安全和财产安全，根据《中华人民共和国铁路法》《铁路安全管理条例》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e87d283d2616_1 : Rule :=
  ⟨"加强铁路安全管理", "保障铁路运输安全和畅通", ["保护人身安全和财产安全"], (some "根据《中华人民共和国铁路法》《铁路安全管理条例》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e87d283d2616_1 (e : Evidence) :
    review check_e87d283d2616_1 e = .allSupported ↔ aligned check_e87d283d2616_1 e :=
  allSupported_iff check_e87d283d2616_1 e
example : tests check_e87d283d2616_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第一条（节选）　为了规范集体协商集体合同制度，维护劳动关系双方的合法权益，发展和谐劳动关系，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b368bf21137f_1 : Rule :=
  ⟨"规范集体协商集体合同制度", "维护劳动关系双方的合法权益", ["发展和谐劳动关系"], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_b368bf21137f_1 (e : Evidence) :
    review check_b368bf21137f_1 e = .allSupported ↔ aligned check_b368bf21137f_1 e :=
  allSupported_iff check_b368bf21137f_1 e
example : tests check_b368bf21137f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第一条（节选）　为了加强对非物质文化遗产的保护，继承和弘扬优秀传统文化，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_27d97e437ab1_1 : Rule :=
  ⟨"加强对非物质文化遗产的保护", "继承和弘扬优秀传统文化", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_27d97e437ab1_1 (e : Evidence) :
    review check_27d97e437ab1_1 e = .allSupported ↔ aligned check_27d97e437ab1_1 e :=
  allSupported_iff check_27d97e437ab1_1 e
example : tests check_27d97e437ab1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第一条（节选）　为了加强对风景名胜区的管理，有效保护和合理利用风景名胜资源，根据《中华人民共和国城乡规划法》（以下简称城乡规划法）、国务院《风景名胜区条例》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5e3d94522811_1 : Rule :=
  ⟨"加强对风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据《中华人民共和国城乡规划法》（以下简称城乡规划法）、国务院《风景名胜区条例》和其他有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_5e3d94522811_1 (e : Evidence) :
    review check_5e3d94522811_1 e = .allSupported ↔ aligned check_5e3d94522811_1 e :=
  allSupported_iff check_5e3d94522811_1 e
example : tests check_5e3d94522811_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第一条（节选）　为了加强食品安全追溯管理，便利生产经营者履行法定追溯义务，落实生产经营者主体责任，保障公众身体健康和生命安全，营造公开、透明、诚信的市场环境，根据《中华人民共和国食品安全法》《中华人民共和国农产品质量安全法》等有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_d3d79a263e8a_1 : Rule :=
  ⟨"加强食品安全追溯管理", "便利生产经营者履行法定追溯义务", ["落实生产经营者主体责任", "保障公众身体健康和生命安全", "营造公开、透明、诚信的市场环境"], (some "根据《中华人民共和国食品安全法》《中华人民共和国农产品质量安全法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d3d79a263e8a_1 (e : Evidence) :
    review check_d3d79a263e8a_1 e = .allSupported ↔ aligned check_d3d79a263e8a_1 e :=
  allSupported_iff check_d3d79a263e8a_1 e
example : tests check_d3d79a263e8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，维护人民群众生命安全和健康，根据《中华人民共和国生态环境法典》《中华人民共和国水法》和其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_438db5583ffe_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", ["维护人民群众生命安全和健康"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》和其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_438db5583ffe_1 (e : Evidence) :
    review check_438db5583ffe_1 e = .allSupported ↔ aligned check_438db5583ffe_1 e :=
  allSupported_iff check_438db5583ffe_1 e
example : tests check_438db5583ffe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第一条（节选）　为了促进高新技术及其产业的发展，加快传统产业改造提升，推动经济转型升级，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1eb9bd6134b5_1 : Rule :=
  ⟨"促进高新技术及其产业的发展", "加快传统产业改造提升", ["推动经济转型升级"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1eb9bd6134b5_1 (e : Evidence) :
    review check_1eb9bd6134b5_1 e = .allSupported ↔ aligned check_1eb9bd6134b5_1 e :=
  allSupported_iff check_1eb9bd6134b5_1 e
example : tests check_1eb9bd6134b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第一条（节选）　为了引导和规范民间融资健康发展，防范和化解民间融资风险，促进民间资金为经济社会发展服务，根据有关法律、法规，结合温州市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4dca232a2ed6_1 : Rule :=
  ⟨"引导和规范民间融资健康发展", "防范和化解民间融资风险", ["促进民间资金为经济社会发展服务"], (some "根据有关法律、法规"), (some "结合温州市实际")⟩
theorem rule_4dca232a2ed6_1 (e : Evidence) :
    review check_4dca232a2ed6_1 e = .allSupported ↔ aligned check_4dca232a2ed6_1 e :=
  allSupported_iff check_4dca232a2ed6_1 e
example : tests check_4dca232a2ed6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
