import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第一条（节选）　为了优化中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业高质量发展，发挥中小企业在国民经济和社会发展中的重要作用，根据《中华人民共和国中小企业促进法》等法律、行政法规，结合四川省实际，制定本实施办法。
并列立法目的与制定依据
-/
def check_34ba5e16deec_1 : Rule :=
  ⟨"优化中小企业经营环境", "保障中小企业公平参与市场竞争", ["维护中小企业合法权益", "支持中小企业创业创新", "促进中小企业高质量发展", "发挥中小企业在国民经济和社会发展中的重要作用"], (some "根据《中华人民共和国中小企业促进法》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_34ba5e16deec_1 (e : Evidence) :
    review check_34ba5e16deec_1 e = .allSupported ↔ aligned check_34ba5e16deec_1 e :=
  allSupported_iff check_34ba5e16deec_1 e
example : tests check_34ba5e16deec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第一条（节选）　为加强公路建设、养护和管理，促进公路事业发展，根据《中华人民共和国公路法》等有关法律法规，结合四川省实际，制定本实施办法。
并列立法目的与制定依据
-/
def check_2767d51d3de0_1 : Rule :=
  ⟨"加强公路建设、养护和管理", "促进公路事业发展", [], (some "根据《中华人民共和国公路法》等有关法律法规"), (some "结合四川省实际")⟩
theorem rule_2767d51d3de0_1 (e : Evidence) :
    review check_2767d51d3de0_1 e = .allSupported ↔ aligned check_2767d51d3de0_1 e :=
  allSupported_iff check_2767d51d3de0_1 e
example : tests check_2767d51d3de0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第一条（节选）　为了保护和鼓励台湾同胞在四川省投资，推动四川省与台湾地区经济发展，依据《中华人民共和国台湾同胞投资保护法》等有关法律、行政法规，结合四川省实际，制定本实施办法。
并列立法目的与制定依据
-/
def check_831bb188b522_1 : Rule :=
  ⟨"保护和鼓励台湾同胞在四川省投资", "推动四川省与台湾地区经济发展", [], (some "依据《中华人民共和国台湾同胞投资保护法》等有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_831bb188b522_1 (e : Evidence) :
    review check_831bb188b522_1 e = .allSupported ↔ aligned check_831bb188b522_1 e :=
  allSupported_iff check_831bb188b522_1 e
example : tests check_831bb188b522_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第一条（节选）　为了保障和规范四川省地方各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权，坚持好、完善好、运行好人民代表大会制度，根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律的规定，结合四川省实际，制定本实施办法。
并列立法目的与制定依据
-/
def check_c8f68368cb0a_1 : Rule :=
  ⟨"保障和规范四川省地方各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权", "坚持好、完善好、运行好人民代表大会制度", [], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律的规定"), (some "结合四川省实际")⟩
theorem rule_c8f68368cb0a_1 (e : Evidence) :
    review check_c8f68368cb0a_1 e = .allSupported ↔ aligned check_c8f68368cb0a_1 e :=
  allSupported_iff check_c8f68368cb0a_1 e
example : tests check_c8f68368cb0a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第一条（节选）　为了加强土地管理，促进经济社会高质量发展，根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》等法律、行政法规，结合四川省实际，制定本实施办法。
并列立法目的与制定依据
-/
def check_151546df6503_1 : Rule :=
  ⟨"加强土地管理", "促进经济社会高质量发展", [], (some "根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_151546df6503_1 (e : Evidence) :
    review check_151546df6503_1 e = .allSupported ↔ aligned check_151546df6503_1 e :=
  allSupported_iff check_151546df6503_1 e
example : tests check_151546df6503_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第一条（节选）　为了加强城市居民委员会建设，促进基层社会主义民主法制建设和物质文明、精神文明建设的发展，根据《中华人民共和国城市居民委员会组织法》，结合四川实际，制定本办法。
并列立法目的与制定依据
-/
def check_28a1b24ab163_1 : Rule :=
  ⟨"加强城市居民委员会建设", "促进基层社会主义民主法制建设和物质文明、精神文明建设的发展", [], (some "根据《中华人民共和国城市居民委员会组织法》"), (some "结合四川实际")⟩
theorem rule_28a1b24ab163_1 (e : Evidence) :
    review check_28a1b24ab163_1 e = .allSupported ↔ aligned check_28a1b24ab163_1 e :=
  allSupported_iff check_28a1b24ab163_1 e
example : tests check_28a1b24ab163_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第一条（节选）　为了贯彻男女平等基本国策，保障妇女的合法权益，根据《中华人民共和国妇女权益保障法》和有关法律、法规的规定，结合四川实际，制定本办法。
并列立法目的与制定依据
-/
def check_b7a8eaecd83d_1 : Rule :=
  ⟨"贯彻男女平等基本国策", "保障妇女的合法权益", [], (some "根据《中华人民共和国妇女权益保障法》和有关法律、法规的规定"), (some "结合四川实际")⟩
theorem rule_b7a8eaecd83d_1 (e : Evidence) :
    review check_b7a8eaecd83d_1 e = .allSupported ↔ aligned check_b7a8eaecd83d_1 e :=
  allSupported_iff check_b7a8eaecd83d_1 e
example : tests check_b7a8eaecd83d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第一条（节选）　为保障工会在国家政治、经济和社会生活中的地位，依法行使权利和履行义务，充分发挥工会组织在社会主义现代化建设中的作用，根据《中华人民共和国工会法》（以下简称工会法）和有关法律、法规的规定，结合四川省实际，制定本实施办法。
并列立法目的与制定依据
-/
def check_77dc3832dd4d_1 : Rule :=
  ⟨"保障工会在国家政治、经济和社会生活中的地位", "依法行使权利和履行义务", ["充分发挥工会组织在社会主义现代化建设中的作用"], (some "根据《中华人民共和国工会法》（以下简称工会法）和有关法律、法规的规定"), (some "结合四川省实际")⟩
theorem rule_77dc3832dd4d_1 (e : Evidence) :
    review check_77dc3832dd4d_1 e = .allSupported ↔ aligned check_77dc3832dd4d_1 e :=
  allSupported_iff check_77dc3832dd4d_1 e
example : tests check_77dc3832dd4d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第一条（节选）　为发展农村基层民主，保障农村村民依法实行自治，根据《中华人民共和国村民委员会组织法》的规定，结合四川省实际，制定本实施办法。
并列立法目的与制定依据
-/
def check_e485c6895669_1 : Rule :=
  ⟨"发展农村基层民主", "保障农村村民依法实行自治", [], (some "根据《中华人民共和国村民委员会组织法》的规定"), (some "结合四川省实际")⟩
theorem rule_e485c6895669_1 (e : Evidence) :
    review check_e485c6895669_1 e = .allSupported ↔ aligned check_e485c6895669_1 e :=
  allSupported_iff check_e485c6895669_1 e
example : tests check_e485c6895669_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第一条（节选）　为实施《中华人民共和国母婴保健法》和《中华人民共和国母婴保健法实施办法》，保障母亲和儿童健康，提高出生人口素质，结合本省实际，制定本实施办法。
并列立法目的及地方背景
-/
def check_9d360930a176_1 : Rule :=
  ⟨"实施《中华人民共和国母婴保健法》和《中华人民共和国母婴保健法实施办法》", "保障母亲和儿童健康", ["提高出生人口素质"], none, (some "结合本省实际")⟩
theorem rule_9d360930a176_1 (e : Evidence) :
    review check_9d360930a176_1 e = .allSupported ↔ aligned check_9d360930a176_1 e :=
  allSupported_iff check_9d360930a176_1 e
example : tests check_9d360930a176_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第一条（节选）　为保障矿山安全生产，保护矿山职工的人身安全，根据《中华人民共和国矿山安全法》和《中华人民共和国矿山安全法实施条例》，结合四川实际，制定本办法。
并列立法目的与制定依据
-/
def check_c96271d04ce1_1 : Rule :=
  ⟨"保障矿山安全生产", "保护矿山职工的人身安全", [], (some "根据《中华人民共和国矿山安全法》和《中华人民共和国矿山安全法实施条例》"), (some "结合四川实际")⟩
theorem rule_c96271d04ce1_1 (e : Evidence) :
    review check_c96271d04ce1_1 e = .allSupported ↔ aligned check_c96271d04ce1_1 e :=
  allSupported_iff check_c96271d04ce1_1 e
example : tests check_c96271d04ce1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第一条（节选）　为了保障公民依法行使集会、游行、示威的权利，维护社会安定和公共秩序，根据《中华人民共和国集会游行示威法》（以下简称《集会游行示威法》）、国务院《中华人民共和国集会游行示威法实施条例》（以下简称《实施条例》），结合四川省实际，制定本办法。
并列立法目的与制定依据
-/
def check_0e2e798f30d7_1 : Rule :=
  ⟨"保障公民依法行使集会、游行、示威的权利", "维护社会安定和公共秩序", [], (some "根据《中华人民共和国集会游行示威法》（以下简称《集会游行示威法》）、国务院《中华人民共和国集会游行示威法实施条例》（以下简称《实施条例》）"), (some "结合四川省实际")⟩
theorem rule_0e2e798f30d7_1 (e : Evidence) :
    review check_0e2e798f30d7_1 e = .allSupported ↔ aligned check_0e2e798f30d7_1 e :=
  allSupported_iff check_0e2e798f30d7_1 e
example : tests check_0e2e798f30d7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第一条（节选）　为不断提高专业技术人员素质，促进经济和社会发展，根据国家有关法律法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0330694142d5_1 : Rule :=
  ⟨"不断提高专业技术人员素质", "促进经济和社会发展", [], (some "根据国家有关法律法规"), (some "结合四川省实际")⟩
theorem rule_0330694142d5_1 (e : Evidence) :
    review check_0330694142d5_1 e = .allSupported ↔ aligned check_0330694142d5_1 e :=
  allSupported_iff check_0330694142d5_1 e
example : tests check_0330694142d5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第一条（节选）　为保护发明创造专利权，维护单位和个人以及公众的合法权益，推动发明创造的应用，根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》和国家有关规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f1f6318e690d_1 : Rule :=
  ⟨"保护发明创造专利权", "维护单位和个人以及公众的合法权益", ["推动发明创造的应用"], (some "根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》和国家有关规定"), (some "结合四川省实际")⟩
theorem rule_f1f6318e690d_1 (e : Evidence) :
    review check_f1f6318e690d_1 e = .allSupported ↔ aligned check_f1f6318e690d_1 e :=
  allSupported_iff check_f1f6318e690d_1 e
example : tests check_f1f6318e690d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快实现农业农村现代化，根据《中华人民共和国乡村振兴促进法》，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f55605d201f_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "促进农业全面升级、农村全面进步、农民全面发展", ["加快实现农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》"), (some "结合四川省实际")⟩
theorem rule_4f55605d201f_1 (e : Evidence) :
    review check_4f55605d201f_1 e = .allSupported ↔ aligned check_4f55605d201f_1 e :=
  allSupported_iff check_4f55605d201f_1 e
example : tests check_4f55605d201f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f0fa203617
原文节选
第一条（节选）　为了加强基层政权建设，保障乡、民族乡、镇的人民代表大会依法行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f551fca05c1d_1 : Rule :=
  ⟨"加强基层政权建设", "保障乡、民族乡、镇的人民代表大会依法行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定"), (some "结合四川省实际")⟩
theorem rule_f551fca05c1d_1 (e : Evidence) :
    review check_f551fca05c1d_1 e = .allSupported ↔ aligned check_f551fca05c1d_1 e :=
  allSupported_iff check_f551fca05c1d_1 e
example : tests check_f551fca05c1d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第一条（节选）　为了加强对产品质量的监督管理，明确产品质量责任，保护用户、消费者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》，结合四川实际，制定本条例。
并列立法目的与制定依据
-/
def check_cbb4cd943c9c_1 : Rule :=
  ⟨"加强对产品质量的监督管理", "明确产品质量责任", ["保护用户、消费者的合法权益", "维护社会经济秩序"], (some "根据《中华人民共和国产品质量法》"), (some "结合四川实际")⟩
theorem rule_cbb4cd943c9c_1 (e : Evidence) :
    review check_cbb4cd943c9c_1 e = .allSupported ↔ aligned check_cbb4cd943c9c_1 e :=
  allSupported_iff check_cbb4cd943c9c_1 e
example : tests check_cbb4cd943c9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第一条（节选）　为了保障四川省人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，提高代表建议、批评和意见工作质量，更好发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd90b509d8b8_1 : Rule :=
  ⟨"保障四川省人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "提高代表建议、批评和意见工作质量", ["更好发挥代表作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律规定"), (some "结合四川省实际")⟩
theorem rule_fd90b509d8b8_1 (e : Evidence) :
    review check_fd90b509d8b8_1 e = .allSupported ↔ aligned check_fd90b509d8b8_1 e :=
  allSupported_iff check_fd90b509d8b8_1 e
example : tests check_fd90b509d8b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第一条（节选）　为了规范四川省人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治省，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《中华人民共和国民族区域自治法》的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1760ab9b4aa8_1 : Rule :=
  ⟨"规范四川省人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治省"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《中华人民共和国民族区域自治法》的规定"), (some "结合四川省实际")⟩
theorem rule_1760ab9b4aa8_1 (e : Evidence) :
    review check_1760ab9b4aa8_1 e = .allSupported ↔ aligned check_1760ab9b4aa8_1 e :=
  allSupported_iff check_1760ab9b4aa8_1 e
example : tests check_1760ab9b4aa8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第一条（节选）　为了依法保护企业和企业经营者的权益，优化营商环境，促进经济社会持续健康发展，根据有关法律、法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_858059421c4d_1 : Rule :=
  ⟨"依法保护企业和企业经营者的权益", "优化营商环境", ["促进经济社会持续健康发展"], (some "根据有关法律、法规"), (some "结合四川省实际")⟩
theorem rule_858059421c4d_1 (e : Evidence) :
    review check_858059421c4d_1 e = .allSupported ↔ aligned check_858059421c4d_1 e :=
  allSupported_iff check_858059421c4d_1 e
example : tests check_858059421c4d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第一条（节选）　为了提高企业技术创新能力，促进四川经济、社会发展，根据国家有关法律、法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6672fb9fa0a5_1 : Rule :=
  ⟨"提高企业技术创新能力", "促进四川经济、社会发展", [], (some "根据国家有关法律、法规"), (some "结合四川省实际")⟩
theorem rule_6672fb9fa0a5_1 (e : Evidence) :
    review check_6672fb9fa0a5_1 e = .allSupported ↔ aligned check_6672fb9fa0a5_1 e :=
  allSupported_iff check_6672fb9fa0a5_1 e
example : tests check_6672fb9fa0a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第一条（节选）　为了加强对企业负担的监督管理，维护企业的合法权益，创造良好的生产经营环境，根据国家有关法律、行政法规的规定，结合四川实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cfa0f38d60f_1 : Rule :=
  ⟨"加强对企业负担的监督管理", "维护企业的合法权益", ["创造良好的生产经营环境"], (some "根据国家有关法律、行政法规的规定"), (some "结合四川实际")⟩
theorem rule_7cfa0f38d60f_1 (e : Evidence) :
    review check_7cfa0f38d60f_1 e = .allSupported ↔ aligned check_7cfa0f38d60f_1 e :=
  allSupported_iff check_7cfa0f38d60f_1 e
example : tests check_7cfa0f38d60f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，维护市场主体合法权益，推进政府治理体系和治理能力现代化建设，推动成渝地区双城经济圈建设，形成西部高质量发展的重要增长极，根据国务院《优化营商环境条例》和有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_09cb5b8524e2_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场主体活力", ["维护市场主体合法权益", "推进政府治理体系和治理能力现代化建设", "推动成渝地区双城经济圈建设", "形成西部高质量发展的重要增长极"], (some "根据国务院《优化营商环境条例》和有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_09cb5b8524e2_1 (e : Evidence) :
    review check_09cb5b8524e2_1 e = .allSupported ↔ aligned check_09cb5b8524e2_1 e :=
  allSupported_iff check_09cb5b8524e2_1 e
example : tests check_09cb5b8524e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第一条（节选）　为了加强传统村落保护和发展，合理利用传统村落资源，传承优秀历史文化，推进乡村振兴，根据有关法律法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2faf9ab3acd2_1 : Rule :=
  ⟨"加强传统村落保护和发展", "合理利用传统村落资源", ["传承优秀历史文化", "推进乡村振兴"], (some "根据有关法律法规"), (some "结合四川省实际")⟩
theorem rule_2faf9ab3acd2_1 (e : Evidence) :
    review check_2faf9ab3acd2_1 e = .allSupported ↔ aligned check_2faf9ab3acd2_1 e :=
  allSupported_iff check_2faf9ab3acd2_1 e
example : tests check_2faf9ab3acd2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第一条（节选）　为了促进体育事业，发展体育运动，增强人民体质，满足人民健身需求，促进人的全面发展，根据《中华人民共和国体育法》等有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f25451725166_1 : Rule :=
  ⟨"促进体育事业", "发展体育运动", ["增强人民体质", "满足人民健身需求", "促进人的全面发展"], (some "根据《中华人民共和国体育法》等有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_f25451725166_1 (e : Evidence) :
    review check_f25451725166_1 e = .allSupported ↔ aligned check_f25451725166_1 e :=
  allSupported_iff check_f25451725166_1 e
example : tests check_f25451725166_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文节选
第一条（节选）　为了传承弘扬川菜文化，推动川菜品牌培育和质量提升，促进川菜产业高质量发展，根据有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_330e0bd7a221_1 : Rule :=
  ⟨"传承弘扬川菜文化", "推动川菜品牌培育和质量提升", ["促进川菜产业高质量发展"], (some "根据有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_330e0bd7a221_1 (e : Evidence) :
    review check_330e0bd7a221_1 e = .allSupported ↔ aligned check_330e0bd7a221_1 e :=
  allSupported_iff check_330e0bd7a221_1 e
example : tests check_330e0bd7a221_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第一条（节选）　为全面实施创新驱动发展战略，促进科技成果转化为现实生产力，规范科技成果转化活动，推动经济建设和社会发展，根据《中华人民共和国促进科技成果转化法》等有关法律规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0cd6d75015f_1 : Rule :=
  ⟨"全面实施创新驱动发展战略", "促进科技成果转化为现实生产力", ["规范科技成果转化活动", "推动经济建设和社会发展"], (some "根据《中华人民共和国促进科技成果转化法》等有关法律规定"), (some "结合四川省实际")⟩
theorem rule_f0cd6d75015f_1 (e : Evidence) :
    review check_f0cd6d75015f_1 e = .allSupported ↔ aligned check_f0cd6d75015f_1 e :=
  allSupported_iff check_f0cd6d75015f_1 e
example : tests check_f0cd6d75015f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第一条（节选）　为了促进全民健身活动的开展，增强公民体质，保障公民参加体育健身活动的合法权益，根据《中华人民共和国体育法》及有关法律、法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b9927828a38e_1 : Rule :=
  ⟨"促进全民健身活动的开展", "增强公民体质", ["保障公民参加体育健身活动的合法权益"], (some "根据《中华人民共和国体育法》及有关法律、法规"), (some "结合四川省实际")⟩
theorem rule_b9927828a38e_1 (e : Evidence) :
    review check_b9927828a38e_1 e = .allSupported ↔ aligned check_b9927828a38e_1 e :=
  allSupported_iff check_b9927828a38e_1 e
example : tests check_b9927828a38e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第一条（节选）　为了促进公共图书馆事业高质量发展，保障公民基本文化权益，提高公民科学文化素质和社会文明程度，促进文化繁荣发展，建设文化强省，传承人类文明，坚定文化自信，根据《中华人民共和国公共文化服务保障法》、《中华人民共和国公共图书馆法》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_34b61cae5968_1 : Rule :=
  ⟨"促进公共图书馆事业高质量发展", "保障公民基本文化权益", ["提高公民科学文化素质和社会文明程度", "促进文化繁荣发展", "建设文化强省", "传承人类文明", "坚定文化自信"], (some "根据《中华人民共和国公共文化服务保障法》、《中华人民共和国公共图书馆法》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_34b61cae5968_1 (e : Evidence) :
    review check_34b61cae5968_1 e = .allSupported ↔ aligned check_34b61cae5968_1 e :=
  allSupported_iff check_34b61cae5968_1 e
example : tests check_34b61cae5968_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第一条（节选）　为了加强公共文化服务体系建设，丰富人民群众精神文化生活，保障公民基本文化权益，传承中华优秀传统文化，弘扬社会主义核心价值观，坚定文化自信，推动文化强省建设，根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_82476df2b9e5_1 : Rule :=
  ⟨"加强公共文化服务体系建设", "丰富人民群众精神文化生活", ["保障公民基本文化权益", "传承中华优秀传统文化", "弘扬社会主义核心价值观", "坚定文化自信", "推动文化强省建设"], (some "根据《中华人民共和国公共文化服务保障法》等有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_82476df2b9e5_1 (e : Evidence) :
    review check_82476df2b9e5_1 e = .allSupported ↔ aligned check_82476df2b9e5_1 e :=
  allSupported_iff check_82476df2b9e5_1 e
example : tests check_82476df2b9e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第一条（节选）　为加强公墓管理，保护土地资源和生态环境，规范、引导公民丧葬活动，根据国务院《殡葬管理条例》，结合四川实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c5f20a953df_1 : Rule :=
  ⟨"加强公墓管理", "保护土地资源和生态环境", ["规范、引导公民丧葬活动"], (some "根据国务院《殡葬管理条例》"), (some "结合四川实际")⟩
theorem rule_1c5f20a953df_1 (e : Evidence) :
    review check_1c5f20a953df_1 e = .allSupported ↔ aligned check_1c5f20a953df_1 e :=
  allSupported_iff check_1c5f20a953df_1 e
example : tests check_1c5f20a953df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第一条（节选）　为了积极应对人口老龄化，弘扬中华民族孝亲敬老的传统美德，健全养老服务体系，保障老有所养，更好满足养老服务需求，根据《中华人民共和国老年人权益保障法》等法律、行政法规和国家有关规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_45cf83735c66_1 : Rule :=
  ⟨"积极应对人口老龄化", "弘扬中华民族孝亲敬老的传统美德", ["健全养老服务体系", "保障老有所养", "更好满足养老服务需求"], (some "根据《中华人民共和国老年人权益保障法》等法律、行政法规和国家有关规定"), (some "结合四川省实际")⟩
theorem rule_45cf83735c66_1 (e : Evidence) :
    review check_45cf83735c66_1 e = .allSupported ↔ aligned check_45cf83735c66_1 e :=
  allSupported_iff check_45cf83735c66_1 e
example : tests check_45cf83735c66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第一条（节选）　为了鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械，保障农业机械安全生产，促进农业机械化，提高农业综合生产能力，推进乡村全面振兴，建设现代农业，根据《中华人民共和国农业机械化促进法》、国务院《农业机械安全监督管理条例》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd4995be051a_1 : Rule :=
  ⟨"鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械", "保障农业机械安全生产", ["促进农业机械化", "提高农业综合生产能力", "推进乡村全面振兴", "建设现代农业"], (some "根据《中华人民共和国农业机械化促进法》、国务院《农业机械安全监督管理条例》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_bd4995be051a_1 (e : Evidence) :
    review check_bd4995be051a_1 e = .allSupported ↔ aligned check_bd4995be051a_1 e :=
  allSupported_iff check_bd4995be051a_1 e
example : tests check_bd4995be051a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第一条（节选）　为了规范农村集体经济组织管理，保障农村集体经济组织及其成员的合法权益，促进农村集体经济发展，巩固脱贫攻坚成果，推进乡村振兴，实现共同富裕，根据《中华人民共和国民法典》《中华人民共和国乡村振兴促进法》等相关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_54a20cbc41e7_1 : Rule :=
  ⟨"规范农村集体经济组织管理", "保障农村集体经济组织及其成员的合法权益", ["促进农村集体经济发展", "巩固脱贫攻坚成果", "推进乡村振兴", "实现共同富裕"], (some "根据《中华人民共和国民法典》《中华人民共和国乡村振兴促进法》等相关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_54a20cbc41e7_1 (e : Evidence) :
    review check_54a20cbc41e7_1 e = .allSupported ↔ aligned check_54a20cbc41e7_1 e :=
  allSupported_iff check_54a20cbc41e7_1 e
example : tests check_54a20cbc41e7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第一条（节选）　为保障劳动和社会保障法律法规的贯彻实施，维护劳动者的合法权益，加强、规范劳动和社会保障监察活动，根据《中华人民共和国劳动法》、《中华人民共和国行政处罚法》等有关法律、法规，结合四川实际，制定本条例。
并列立法目的与制定依据
-/
def check_30f10677ce82_1 : Rule :=
  ⟨"保障劳动和社会保障法律法规的贯彻实施", "维护劳动者的合法权益", ["加强、规范劳动和社会保障监察活动"], (some "根据《中华人民共和国劳动法》、《中华人民共和国行政处罚法》等有关法律、法规"), (some "结合四川实际")⟩
theorem rule_30f10677ce82_1 (e : Evidence) :
    review check_30f10677ce82_1 e = .allSupported ↔ aligned check_30f10677ce82_1 e :=
  allSupported_iff check_30f10677ce82_1 e
example : tests check_30f10677ce82_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第一条（节选）　为了保护古树名木，合理利用古树名木资源，传承历史文化，促进生态文明建设和经济社会协调发展，根据《中华人民共和国森林法》《城市绿化条例》等法律、法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b4d576b45b1a_1 : Rule :=
  ⟨"保护古树名木", "合理利用古树名木资源", ["传承历史文化", "促进生态文明建设和经济社会协调发展"], (some "根据《中华人民共和国森林法》《城市绿化条例》等法律、法规"), (some "结合四川省实际")⟩
theorem rule_b4d576b45b1a_1 (e : Evidence) :
    review check_b4d576b45b1a_1 e = .allSupported ↔ aligned check_b4d576b45b1a_1 e :=
  allSupported_iff check_b4d576b45b1a_1 e
example : tests check_b4d576b45b1a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第一条（节选）　为了推进中华优秀传统文化创造性转化、创新性发展，加强古籍保护利用，促进古籍事业高质量发展，根据《中华人民共和国文物保护法》、《中华人民共和国公共图书馆法》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6e8a1f28d88d_1 : Rule :=
  ⟨"推进中华优秀传统文化创造性转化、创新性发展", "加强古籍保护利用", ["促进古籍事业高质量发展"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国公共图书馆法》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_6e8a1f28d88d_1 (e : Evidence) :
    review check_6e8a1f28d88d_1 e = .allSupported ↔ aligned check_6e8a1f28d88d_1 e :=
  allSupported_iff check_6e8a1f28d88d_1 e
example : tests check_6e8a1f28d88d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第一条（节选）　为了加强司法鉴定的统一管理，规范司法鉴定活动，提高司法鉴定质量和证明力，维护司法公正，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、法规规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7268988f6dfc_1 : Rule :=
  ⟨"加强司法鉴定的统一管理", "规范司法鉴定活动", ["提高司法鉴定质量和证明力", "维护司法公正"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、法规规定"), (some "结合四川省实际")⟩
theorem rule_7268988f6dfc_1 (e : Evidence) :
    review check_7268988f6dfc_1 e = .allSupported ↔ aligned check_7268988f6dfc_1 e :=
  allSupported_iff check_7268988f6dfc_1 e
example : tests check_7268988f6dfc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第一条（节选）　为了规范四川省各级人民代表大会常务委员会对规范性文件的备案审查工作，加强对规范性文件的监督，维护宪法、法律权威，根据宪法、《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7247cfc6f78e_1 : Rule :=
  ⟨"规范四川省各级人民代表大会常务委员会对规范性文件的备案审查工作", "加强对规范性文件的监督", ["维护宪法、法律权威"], (some "根据宪法、《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》"), (some "结合四川省实际")⟩
theorem rule_7247cfc6f78e_1 (e : Evidence) :
    review check_7247cfc6f78e_1 e = .allSupported ↔ aligned check_7247cfc6f78e_1 e :=
  allSupported_iff check_7247cfc6f78e_1 e
example : tests check_7247cfc6f78e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第一条（节选）　为了保护和改善生态环境，防治固体废物污染，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4c3f3d7c25e8_1 : Rule :=
  ⟨"保护和改善生态环境", "防治固体废物污染", ["保障公众健康", "维护生态安全", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_4c3f3d7c25e8_1 (e : Evidence) :
    review check_4c3f3d7c25e8_1 e = .allSupported ↔ aligned check_4c3f3d7c25e8_1 e :=
  allSupported_iff check_4c3f3d7c25e8_1 e
example : tests check_4c3f3d7c25e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第一条（节选）　为了规范国家投资工程建设项目招标投标活动，保护国家利益、社会公共利益和招标投标活动当事人的合法权益，保证项目质量，提高经济效益，根据《中华人民共和国招标投标法》和国家有关法律、法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_14484e8f536d_1 : Rule :=
  ⟨"规范国家投资工程建设项目招标投标活动", "保护国家利益、社会公共利益和招标投标活动当事人的合法权益", ["保证项目质量", "提高经济效益"], (some "根据《中华人民共和国招标投标法》和国家有关法律、法规的规定"), (some "结合四川省实际")⟩
theorem rule_14484e8f536d_1 (e : Evidence) :
    review check_14484e8f536d_1 e = .allSupported ↔ aligned check_14484e8f536d_1 e :=
  allSupported_iff check_14484e8f536d_1 e
example : tests check_14484e8f536d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第一条（节选）　为了保护和改善生态环境，防治土壤污染，保障公众健康，推动土壤资源永续利用，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc2c28dcaf05_1 : Rule :=
  ⟨"保护和改善生态环境", "防治土壤污染", ["保障公众健康", "推动土壤资源永续利用", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_bc2c28dcaf05_1 (e : Evidence) :
    review check_bc2c28dcaf05_1 e = .allSupported ↔ aligned check_bc2c28dcaf05_1 e :=
  allSupported_iff check_bc2c28dcaf05_1 e
example : tests check_bc2c28dcaf05_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第一条（节选）　为了保护、改善和合理利用地质环境，防治地质灾害，保护公共财产和公民生命财产安全，促进全省经济建设和社会发展，根据《中华人民共和国矿产资源法》、《中华人民共和国环境保护法》等有关法律、法规规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_875e9e82cd67_1 : Rule :=
  ⟨"保护、改善和合理利用地质环境", "防治地质灾害", ["保护公共财产和公民生命财产安全", "促进全省经济建设和社会发展"], (some "根据《中华人民共和国矿产资源法》、《中华人民共和国环境保护法》等有关法律、法规规定"), (some "结合四川省实际")⟩
theorem rule_875e9e82cd67_1 (e : Evidence) :
    review check_875e9e82cd67_1 e = .allSupported ↔ aligned check_875e9e82cd67_1 e :=
  allSupported_iff check_875e9e82cd67_1 e
example : tests check_875e9e82cd67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第一条（节选）　为了创造和保持整洁、优美、文明的城乡人居环境，保障公民身体健康，促进经济社会可持续发展，根据有关法律、法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b3cf57934b0_1 : Rule :=
  ⟨"创造和保持整洁、优美、文明的城乡人居环境", "保障公民身体健康", ["促进经济社会可持续发展"], (some "根据有关法律、法规的规定"), (some "结合四川省实际")⟩
theorem rule_3b3cf57934b0_1 (e : Evidence) :
    review check_3b3cf57934b0_1 e = .allSupported ↔ aligned check_3b3cf57934b0_1 e :=
  allSupported_iff check_3b3cf57934b0_1 e
example : tests check_3b3cf57934b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第一条（节选）　为加强城乡规划管理，统筹城乡建设，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8797dac80494_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡建设", ["协调城乡空间布局", "改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》"), (some "结合四川省实际")⟩
theorem rule_8797dac80494_1 (e : Evidence) :
    review check_8797dac80494_1 e = .allSupported ↔ aligned check_8797dac80494_1 e :=
  allSupported_iff check_8797dac80494_1 e
example : tests check_8797dac80494_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第一条（节选）　为满足城市居民生活、生产用水以及其他用水需求，保障公众饮用水安全，维护供水企业和用户的合法权益，鼓励节约用水，促进经济、社会的可持续发展，根据国务院《城市供水条例》等法律、法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c9d1e62c7bd2_1 : Rule :=
  ⟨"满足城市居民生活、生产用水以及其他用水需求", "保障公众饮用水安全", ["维护供水企业和用户的合法权益", "鼓励节约用水", "促进经济、社会的可持续发展"], (some "根据国务院《城市供水条例》等法律、法规"), (some "结合四川省实际")⟩
theorem rule_c9d1e62c7bd2_1 (e : Evidence) :
    review check_c9d1e62c7bd2_1 e = .allSupported ↔ aligned check_c9d1e62c7bd2_1 e :=
  allSupported_iff check_c9d1e62c7bd2_1 e
example : tests check_c9d1e62c7bd2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第一条（节选）　为了规范和完善居民委员会的选举工作，保障居民依法进行民主选举，推进基层治理体系和治理能力现代化，根据《中华人民共和国城市居民委员会组织法》等法律，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_460ad363fe79_1 : Rule :=
  ⟨"规范和完善居民委员会的选举工作", "保障居民依法进行民主选举", ["推进基层治理体系和治理能力现代化"], (some "根据《中华人民共和国城市居民委员会组织法》等法律"), (some "结合四川省实际")⟩
theorem rule_460ad363fe79_1 (e : Evidence) :
    review check_460ad363fe79_1 e = .allSupported ↔ aligned check_460ad363fe79_1 e :=
  allSupported_iff check_460ad363fe79_1 e
example : tests check_460ad363fe79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第一条（节选）　为推进城市管理领域相对集中行政处罚权工作，提高城市管理综合行政执法的效率和水平，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》、《中华人民共和国行政强制法》等有关法律、行政法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e3d0b87b23a_1 : Rule :=
  ⟨"推进城市管理领域相对集中行政处罚权工作", "提高城市管理综合行政执法的效率和水平", ["保护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国行政处罚法》、《中华人民共和国行政强制法》等有关法律、行政法规的规定"), (some "结合四川省实际")⟩
theorem rule_4e3d0b87b23a_1 (e : Evidence) :
    review check_4e3d0b87b23a_1 e = .allSupported ↔ aligned check_4e3d0b87b23a_1 e :=
  allSupported_iff check_4e3d0b87b23a_1 e
example : tests check_4e3d0b87b23a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第一条（节选）　为了规范基层法律服务工作，保障基层法律服务所、基层法律服务工作者依法开展法律服务活动，促进公共法律服务体系建设，根据相关法律、法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa60f12b1b44_1 : Rule :=
  ⟨"规范基层法律服务工作", "保障基层法律服务所、基层法律服务工作者依法开展法律服务活动", ["促进公共法律服务体系建设"], (some "根据相关法律、法规"), (some "结合四川省实际")⟩
theorem rule_fa60f12b1b44_1 (e : Evidence) :
    review check_fa60f12b1b44_1 e = .allSupported ↔ aligned check_fa60f12b1b44_1 e :=
  allSupported_iff check_fa60f12b1b44_1 e
example : tests check_fa60f12b1b44_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第一条（节选）　为了规范大中型水利水电工程移民工作，维护移民合法权益，保障工程建设的顺利进行，根据国务院《大中型水利水电工程建设征地补偿和移民安置条例》及相关法律、法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eec87d4dc73c_1 : Rule :=
  ⟨"规范大中型水利水电工程移民工作", "维护移民合法权益", ["保障工程建设的顺利进行"], (some "根据国务院《大中型水利水电工程建设征地补偿和移民安置条例》及相关法律、法规"), (some "结合四川省实际")⟩
theorem rule_eec87d4dc73c_1 (e : Evidence) :
    review check_eec87d4dc73c_1 e = .allSupported ↔ aligned check_eec87d4dc73c_1 e :=
  allSupported_iff check_eec87d4dc73c_1 e
example : tests check_eec87d4dc73c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第一条（节选）　为了保护天然林资源，防止水土流失，维护和改善长江、黄河上游生态环境，根据《中华人民共和国森林法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b15e21c1158_1 : Rule :=
  ⟨"保护天然林资源", "防止水土流失", ["维护和改善长江、黄河上游生态环境"], (some "根据《中华人民共和国森林法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_0b15e21c1158_1 (e : Evidence) :
    review check_0b15e21c1158_1 e = .allSupported ↔ aligned check_0b15e21c1158_1 e :=
  allSupported_iff check_0b15e21c1158_1 e
example : tests check_0b15e21c1158_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第一条（节选）　为保障失业人员的基本生活，促进其再就业，根据《中华人民共和国劳动法》和国务院《失业保险条例》、《社会保险费征缴暂行条例》等法律、法规的规定，结合四川实际，制定本条例。
并列立法目的与制定依据
-/
def check_de1a15ab58c6_1 : Rule :=
  ⟨"保障失业人员的基本生活", "促进其再就业", [], (some "根据《中华人民共和国劳动法》和国务院《失业保险条例》、《社会保险费征缴暂行条例》等法律、法规的规定"), (some "结合四川实际")⟩
theorem rule_de1a15ab58c6_1 (e : Evidence) :
    review check_de1a15ab58c6_1 e = .allSupported ↔ aligned check_de1a15ab58c6_1 e :=
  allSupported_iff check_de1a15ab58c6_1 e
example : tests check_de1a15ab58c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第一条（节选）　为加强安全生产监督管理，防止和减少生产安全事故，保护从业人员在生产经营活动中的安全和健康，保障人民群众生命和财产安全，根据《中华人民共和国安全生产法》等法律、行政法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_57de30009e03_1 : Rule :=
  ⟨"加强安全生产监督管理", "防止和减少生产安全事故", ["保护从业人员在生产经营活动中的安全和健康", "保障人民群众生命和财产安全"], (some "根据《中华人民共和国安全生产法》等法律、行政法规的规定"), (some "结合四川省实际")⟩
theorem rule_57de30009e03_1 (e : Evidence) :
    review check_57de30009e03_1 e = .allSupported ↔ aligned check_57de30009e03_1 e :=
  allSupported_iff check_57de30009e03_1 e
example : tests check_57de30009e03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第一条（节选）　为了保障公民宗教信仰自由，规范宗教事务管理，引导宗教与社会主义社会相适应，提高宗教工作法治化水平，根据宪法和《宗教事务条例》等有关法律法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_41b71eea06fb_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "规范宗教事务管理", ["引导宗教与社会主义社会相适应", "提高宗教工作法治化水平"], (some "根据宪法和《宗教事务条例》等有关法律法规的规定"), (some "结合四川省实际")⟩
theorem rule_41b71eea06fb_1 (e : Evidence) :
    review check_41b71eea06fb_1 e = .allSupported ↔ aligned check_41b71eea06fb_1 e :=
  allSupported_iff check_41b71eea06fb_1 e
example : tests check_41b71eea06fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第一条（节选）　为了促进家庭农场高质量发展，充分发挥家庭农场在巩固和完善农村基本经营制度、建立健全现代农业经营体系中的重要作用，推动乡村振兴，根据《中华人民共和国农业法》、《中华人民共和国乡村振兴促进法》、《中华人民共和国农村土地承包法》等有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bbe9936eb733_1 : Rule :=
  ⟨"促进家庭农场高质量发展", "充分发挥家庭农场在巩固和完善农村基本经营制度、建立健全现代农业经营体系中的重要作用", ["推动乡村振兴"], (some "根据《中华人民共和国农业法》、《中华人民共和国乡村振兴促进法》、《中华人民共和国农村土地承包法》等有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_bbe9936eb733_1 (e : Evidence) :
    review check_bbe9936eb733_1 e = .allSupported ↔ aligned check_bbe9936eb733_1 e :=
  allSupported_iff check_bbe9936eb733_1 e
example : tests check_bbe9936eb733_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第一条（节选）　为了提高社会治理现代化水平，加强对射钉器材的管理，维护公共安全，根据有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2ec83db58aa3_1 : Rule :=
  ⟨"提高社会治理现代化水平", "加强对射钉器材的管理", ["维护公共安全"], (some "根据有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_2ec83db58aa3_1 (e : Evidence) :
    review check_2ec83db58aa3_1 e = .allSupported ↔ aligned check_2ec83db58aa3_1 e :=
  allSupported_iff check_2ec83db58aa3_1 e
example : tests check_2ec83db58aa3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第一条（节选）　为了促进就业，鼓励创业，促进经济发展与扩大就业相协调，促进社会和谐稳定，根据《中华人民共和国就业促进法》等法律法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d6911ad3f3a7_1 : Rule :=
  ⟨"促进就业", "鼓励创业", ["促进经济发展与扩大就业相协调", "促进社会和谐稳定"], (some "根据《中华人民共和国就业促进法》等法律法规"), (some "结合四川省实际")⟩
theorem rule_d6911ad3f3a7_1 (e : Evidence) :
    review check_d6911ad3f3a7_1 e = .allSupported ↔ aligned check_d6911ad3f3a7_1 e :=
  allSupported_iff check_d6911ad3f3a7_1 e
example : tests check_d6911ad3f3a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第一条（节选）　为了继承和弘扬中华优秀传统文化，保护传承川剧，根据《中华人民共和国非物质文化遗产法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f733ee067d6_1 : Rule :=
  ⟨"继承和弘扬中华优秀传统文化", "保护传承川剧", [], (some "根据《中华人民共和国非物质文化遗产法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4f733ee067d6_1 (e : Evidence) :
    review check_4f733ee067d6_1 e = .allSupported ↔ aligned check_4f733ee067d6_1 e :=
  allSupported_iff check_4f733ee067d6_1 e
example : tests check_4f733ee067d6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第一条（节选）　为发展广播电视事业，加强广播电视管理，促进社会主义物质文明和精神文明建设，根据国家有关法律、法规，结合四川实际，制定本条例。
并列立法目的与制定依据
-/
def check_e334d9eded5e_1 : Rule :=
  ⟨"发展广播电视事业", "加强广播电视管理", ["促进社会主义物质文明和精神文明建设"], (some "根据国家有关法律、法规"), (some "结合四川实际")⟩
theorem rule_e334d9eded5e_1 (e : Evidence) :
    review check_e334d9eded5e_1 e = .allSupported ↔ aligned check_e334d9eded5e_1 e :=
  allSupported_iff check_e334d9eded5e_1 e
example : tests check_e334d9eded5e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第一条（节选）　为了贯彻创新、协调、绿色、开放、共享的发展理念，维护建筑活动当事人的合法权益，规范建筑市场秩序，保证建设工程质量，提高建设工作投资效益，促进建筑业健康发展，根据国家有关法律、法规规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7d575a98049_1 : Rule :=
  ⟨"贯彻创新、协调、绿色、开放、共享的发展理念", "维护建筑活动当事人的合法权益", ["规范建筑市场秩序", "保证建设工程质量", "提高建设工作投资效益", "促进建筑业健康发展"], (some "根据国家有关法律、法规规定"), (some "结合四川省实际")⟩
theorem rule_c7d575a98049_1 (e : Evidence) :
    review check_c7d575a98049_1 e = .allSupported ↔ aligned check_c7d575a98049_1 e :=
  allSupported_iff check_c7d575a98049_1 e
example : tests check_c7d575a98049_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第一条（节选）　为了加强对建设工程勘察、设计活动的管理，保证建设工程勘察、设计质量，保护人民生命和财产安全，维护建设工程勘察、设计市场秩序，根据《中华人民共和国建筑法》、国务院《建设工程勘察设计管理条例》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0173abf23bc5_1 : Rule :=
  ⟨"加强对建设工程勘察、设计活动的管理", "保证建设工程勘察、设计质量", ["保护人民生命和财产安全", "维护建设工程勘察、设计市场秩序"], (some "根据《中华人民共和国建筑法》、国务院《建设工程勘察设计管理条例》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_0173abf23bc5_1 (e : Evidence) :
    review check_0173abf23bc5_1 e = .allSupported ↔ aligned check_0173abf23bc5_1 e :=
  allSupported_iff check_0173abf23bc5_1 e
example : tests check_0173abf23bc5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第一条（节选）　为了规范开发区管理和服务，促进资源要素高效配置，推动开发区建设发展和改革创新，发挥开发区对全省经济社会高质量发展的支撑作用，根据有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a1f24bec953_1 : Rule :=
  ⟨"规范开发区管理和服务", "促进资源要素高效配置", ["推动开发区建设发展和改革创新", "发挥开发区对全省经济社会高质量发展的支撑作用"], (some "根据有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_5a1f24bec953_1 (e : Evidence) :
    review check_5a1f24bec953_1 e = .allSupported ↔ aligned check_5a1f24bec953_1 e :=
  allSupported_iff check_5a1f24bec953_1 e
example : tests check_5a1f24bec953_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第一条（节选）　为了鼓励和规范志愿服务活动，维护志愿者、志愿者组织的合法权益，倡导奉献、友爱、互助、进步的志愿服务精神，促进社会主义和谐社会建设，根据有关法律法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1daca8618902_1 : Rule :=
  ⟨"鼓励和规范志愿服务活动", "维护志愿者、志愿者组织的合法权益", ["倡导奉献、友爱、互助、进步的志愿服务精神", "促进社会主义和谐社会建设"], (some "根据有关法律法规的规定"), (some "结合四川省实际")⟩
theorem rule_1daca8618902_1 (e : Evidence) :
    review check_1daca8618902_1 e = .allSupported ↔ aligned check_1daca8618902_1 e :=
  allSupported_iff check_1daca8618902_1 e
example : tests check_1daca8618902_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第一条（节选）　为促进政务服务的制度化、规范化，提高行政效能，推进法治政府、廉洁政府、服务政府的建设，根据《中华人民共和国行政许可法》及有关法律法规规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_30b9508c6962_1 : Rule :=
  ⟨"促进政务服务的制度化、规范化", "提高行政效能", ["推进法治政府、廉洁政府、服务政府的建设"], (some "根据《中华人民共和国行政许可法》及有关法律法规规定"), (some "结合四川省实际")⟩
theorem rule_30b9508c6962_1 (e : Evidence) :
    review check_30b9508c6962_1 e = .allSupported ↔ aligned check_30b9508c6962_1 e :=
  allSupported_iff check_30b9508c6962_1 e
example : tests check_30b9508c6962_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第一条（节选）　为了加强对散装水泥的管理，坚持绿色发展，节约资源和能源，减少污染物排放，根据《中华人民共和国循环经济促进法》等法律、法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_94f90ffcbcdb_1 : Rule :=
  ⟨"加强对散装水泥的管理", "坚持绿色发展", ["节约资源和能源", "减少污染物排放"], (some "根据《中华人民共和国循环经济促进法》等法律、法规"), (some "结合四川省实际")⟩
theorem rule_94f90ffcbcdb_1 (e : Evidence) :
    review check_94f90ffcbcdb_1 e = .allSupported ↔ aligned check_94f90ffcbcdb_1 e :=
  allSupported_iff check_94f90ffcbcdb_1 e
example : tests check_94f90ffcbcdb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第一条（节选）　为了加强数据资源管理，规范数据处理活动，保护自然人、法人和非法人组织的合法权益，保障数据安全，促进数据依法有序流通和应用，推动以数据为关键要素的数字经济发展，根据《中华人民共和国数据安全法》、《中华人民共和国个人信息保护法》等有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_183c35c39f87_1 : Rule :=
  ⟨"加强数据资源管理", "规范数据处理活动", ["保护自然人、法人和非法人组织的合法权益", "保障数据安全", "促进数据依法有序流通和应用", "推动以数据为关键要素的数字经济发展"], (some "根据《中华人民共和国数据安全法》、《中华人民共和国个人信息保护法》等有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_183c35c39f87_1 (e : Evidence) :
    review check_183c35c39f87_1 e = .allSupported ↔ aligned check_183c35c39f87_1 e :=
  allSupported_iff check_183c35c39f87_1 e
example : tests check_183c35c39f87_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第一条（节选）　为了更好满足人民群众多样化多层次的旅游需求，保护和合理利用旅游资源，规范旅游市场秩序，促进旅游业高质量发展，根据《中华人民共和国旅游法》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c49cfdfca5ba_1 : Rule :=
  ⟨"更好满足人民群众多样化多层次的旅游需求", "保护和合理利用旅游资源", ["规范旅游市场秩序", "促进旅游业高质量发展"], (some "根据《中华人民共和国旅游法》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_c49cfdfca5ba_1 (e : Evidence) :
    review check_c49cfdfca5ba_1 e = .allSupported ↔ aligned check_c49cfdfca5ba_1 e :=
  allSupported_iff check_c49cfdfca5ba_1 e
example : tests check_c49cfdfca5ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第一条（节选）　为了规范机关运行保障工作，节约机关运行成本，促进机关高效运行和绿色低碳发展，推进机关运行保障治理体系和治理能力现代化，根据有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_95d83ec817d1_1 : Rule :=
  ⟨"规范机关运行保障工作", "节约机关运行成本", ["促进机关高效运行和绿色低碳发展", "推进机关运行保障治理体系和治理能力现代化"], (some "根据有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_95d83ec817d1_1 (e : Evidence) :
    review check_95d83ec817d1_1 e = .allSupported ↔ aligned check_95d83ec817d1_1 e :=
  allSupported_iff check_95d83ec817d1_1 e
example : tests check_95d83ec817d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第一条（节选）　为了规范村务公开，完善村民自治，推进社会主义新农村建设，根据《中华人民共和国村民委员会组织法》，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_818dbe345820_1 : Rule :=
  ⟨"规范村务公开", "完善村民自治", ["推进社会主义新农村建设"], (some "根据《中华人民共和国村民委员会组织法》"), (some "结合四川省实际")⟩
theorem rule_818dbe345820_1 (e : Evidence) :
    review check_818dbe345820_1 e = .allSupported ↔ aligned check_818dbe345820_1 e :=
  allSupported_iff check_818dbe345820_1 e
example : tests check_818dbe345820_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第一条（节选）　为了规范和完善村民委员会的选举工作，保障村民依法进行民主选举，加强村民委员会建设，促进乡村全面振兴，推进基层治理体系和治理能力现代化，根据《中华人民共和国村民委员会组织法》等法律，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_68b2532774be_1 : Rule :=
  ⟨"规范和完善村民委员会的选举工作", "保障村民依法进行民主选举", ["加强村民委员会建设", "促进乡村全面振兴", "推进基层治理体系和治理能力现代化"], (some "根据《中华人民共和国村民委员会组织法》等法律"), (some "结合四川省实际")⟩
theorem rule_68b2532774be_1 (e : Evidence) :
    review check_68b2532774be_1 e = .allSupported ↔ aligned check_68b2532774be_1 e :=
  allSupported_iff check_68b2532774be_1 e
example : tests check_68b2532774be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第一条（节选）　为了规范村镇供水活动，维护供水单位和用水单位的合法权益，保障饮水安全，根据《中华人民共和国水法》等法律、法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1bf635de57c3_1 : Rule :=
  ⟨"规范村镇供水活动", "维护供水单位和用水单位的合法权益", ["保障饮水安全"], (some "根据《中华人民共和国水法》等法律、法规"), (some "结合四川省实际")⟩
theorem rule_1bf635de57c3_1 (e : Evidence) :
    review check_1bf635de57c3_1 e = .allSupported ↔ aligned check_1bf635de57c3_1 e :=
  allSupported_iff check_1bf635de57c3_1 e
example : tests check_1bf635de57c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第一条（节选）　为加强村镇规划、建设、管理，改善村镇生产、生活环境，促进农村经济和社会发展，根据国务院颁布的《村庄和集镇规划建设管理条例》，结合四川实际，制定本条例。
并列立法目的与制定依据
-/
def check_2ae89507143a_1 : Rule :=
  ⟨"加强村镇规划、建设、管理", "改善村镇生产、生活环境", ["促进农村经济和社会发展"], (some "根据国务院颁布的《村庄和集镇规划建设管理条例》"), (some "结合四川实际")⟩
theorem rule_2ae89507143a_1 (e : Evidence) :
    review check_2ae89507143a_1 e = .allSupported ↔ aligned check_2ae89507143a_1 e :=
  allSupported_iff check_2ae89507143a_1 e
example : tests check_2ae89507143a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第一条（节选）　为加强标准化工作的监督管理，促进技术进步、自主创新，保证产品、工程、服务的质量和安全，提高社会经济效益，根据《中华人民共和国标准化法》、《中华人民共和国标准化法实施条例》等法律、行政法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_69bcf05b0150_1 : Rule :=
  ⟨"加强标准化工作的监督管理", "促进技术进步、自主创新", ["保证产品、工程、服务的质量和安全", "提高社会经济效益"], (some "根据《中华人民共和国标准化法》、《中华人民共和国标准化法实施条例》等法律、行政法规的规定"), (some "结合四川省实际")⟩
theorem rule_69bcf05b0150_1 (e : Evidence) :
    review check_69bcf05b0150_1 e = .allSupported ↔ aligned check_69bcf05b0150_1 e :=
  allSupported_iff check_69bcf05b0150_1 e
example : tests check_69bcf05b0150_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，推进档案事业现代化，服务保障经济社会高质量发展，根据《中华人民共和国档案法》、国务院《中华人民共和国档案法实施条例》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0228fd29d47e_1 : Rule :=
  ⟨"加强档案管理", "规范档案收集、整理工作", ["有效保护和利用档案", "提高档案信息化建设水平", "推进档案事业现代化", "服务保障经济社会高质量发展"], (some "根据《中华人民共和国档案法》、国务院《中华人民共和国档案法实施条例》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_0228fd29d47e_1 (e : Evidence) :
    review check_0228fd29d47e_1 e = .allSupported ↔ aligned check_0228fd29d47e_1 e :=
  allSupported_iff check_0228fd29d47e_1 e
example : tests check_0228fd29d47e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第一条（节选）　为有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，维护生态安全，建设生态文明，根据《中华人民共和国森林法》、《森林防火条例》等法律法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b96fa3783d71_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保障人民生命财产安全", ["保护森林资源", "维护生态安全", "建设生态文明"], (some "根据《中华人民共和国森林法》、《森林防火条例》等法律法规的规定"), (some "结合四川省实际")⟩
theorem rule_b96fa3783d71_1 (e : Evidence) :
    review check_b96fa3783d71_1 e = .allSupported ↔ aligned check_b96fa3783d71_1 e :=
  allSupported_iff check_b96fa3783d71_1 e
example : tests check_b96fa3783d71_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第一条（节选）　为推动殡葬改革，加强殡葬管理，引导、规范公民的丧事活动，提倡移风易俗，促进社会主义精神文明建设，根据国家有关法律、法规，结合四川实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ebfc8ee6000_1 : Rule :=
  ⟨"推动殡葬改革", "加强殡葬管理", ["引导、规范公民的丧事活动", "提倡移风易俗", "促进社会主义精神文明建设"], (some "根据国家有关法律、法规"), (some "结合四川实际")⟩
theorem rule_9ebfc8ee6000_1 (e : Evidence) :
    review check_9ebfc8ee6000_1 e = .allSupported ↔ aligned check_9ebfc8ee6000_1 e :=
  allSupported_iff check_9ebfc8ee6000_1 e
example : tests check_9ebfc8ee6000_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第一条（节选）　为规范水上交通安全管理，保障航道、港口安全畅通，维护水上交通秩序和公共安全，促进水上交通运输事业健康发展，根据国家有关法律、行政法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_034771c40f9d_1 : Rule :=
  ⟨"规范水上交通安全管理", "保障航道、港口安全畅通", ["维护水上交通秩序和公共安全", "促进水上交通运输事业健康发展"], (some "根据国家有关法律、行政法规的规定"), (some "结合四川省实际")⟩
theorem rule_034771c40f9d_1 (e : Evidence) :
    review check_034771c40f9d_1 e = .allSupported ↔ aligned check_034771c40f9d_1 e :=
  allSupported_iff check_034771c40f9d_1 e
example : tests check_034771c40f9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第一条（节选）　为了加强水利工程的管理和保护，保障水利工程安全运行，发挥水利工程综合效益，推进水生态文明建设，促进经济社会可持续发展，根据《中华人民共和国水法》等法律、法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1ef748246169_1 : Rule :=
  ⟨"加强水利工程的管理和保护", "保障水利工程安全运行", ["发挥水利工程综合效益", "推进水生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》等法律、法规的规定"), (some "结合四川省实际")⟩
theorem rule_1ef748246169_1 (e : Evidence) :
    review check_1ef748246169_1 e = .allSupported ↔ aligned check_1ef748246169_1 e :=
  allSupported_iff check_1ef748246169_1 e
example : tests check_1ef748246169_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第一条（节选）　为了保护、合理配置和集约节约利用水资源，发挥水资源的经济、社会和生态等综合效益，实现水资源可持续利用，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》、《中华人民共和国黄河保护法》等有关法律、行政法规规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f870708159c4_1 : Rule :=
  ⟨"保护、合理配置和集约节约利用水资源", "发挥水资源的经济、社会和生态等综合效益", ["实现水资源可持续利用"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》、《中华人民共和国黄河保护法》等有关法律、行政法规规定"), (some "结合四川省实际")⟩
theorem rule_f870708159c4_1 (e : Evidence) :
    review check_f870708159c4_1 e = .allSupported ↔ aligned check_f870708159c4_1 e :=
  allSupported_iff check_f870708159c4_1 e
example : tests check_f870708159c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第一条（节选）　为保护和改善沱江流域水生态环境，防治水污染，保护水资源和水生态，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_faf4e3e98b56_1 : Rule :=
  ⟨"保护和改善沱江流域水生态环境", "防治水污染", ["保护水资源和水生态", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规"), (some "结合四川省实际")⟩
theorem rule_faf4e3e98b56_1 (e : Evidence) :
    review check_faf4e3e98b56_1 e = .allSupported ↔ aligned check_faf4e3e98b56_1 e :=
  allSupported_iff check_faf4e3e98b56_1 e
example : tests check_faf4e3e98b56_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7debec27dd99_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["保障法律正确实施", "维护社会公平正义"], (some "根据《中华人民共和国法律援助法》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_7debec27dd99_1 (e : Evidence) :
    review check_7debec27dd99_1 e = .allSupported ↔ aligned check_7debec27dd99_1 e :=
  allSupported_iff check_7debec27dd99_1 e
example : tests check_7debec27dd99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第一条（节选）　为保护消费者的合法权益，维护社会经济秩序，根据《中华人民共和国消费者权益保护法》和有关法律、行政法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ba3cd5029e6_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会经济秩序", [], (some "根据《中华人民共和国消费者权益保护法》和有关法律、行政法规的规定"), (some "结合四川省实际")⟩
theorem rule_4ba3cd5029e6_1 (e : Evidence) :
    review check_4ba3cd5029e6_1 e = .allSupported ↔ aligned check_4ba3cd5029e6_1 e :=
  allSupported_iff check_4ba3cd5029e6_1 e
example : tests check_4ba3cd5029e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，提高防灾减灾救灾能力，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0d06874fe7c_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["提高防灾减灾救灾能力", "保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_f0d06874fe7c_1 (e : Evidence) :
    review check_f0d06874fe7c_1 e = .allSupported ↔ aligned check_f0d06874fe7c_1 e :=
  allSupported_iff check_f0d06874fe7c_1 e
example : tests check_f0d06874fe7c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第一条（节选）　为了加强港口管理，科学利用和有效保护港口资源，维护港口的安全与经营秩序，保护当事人的合法权益，促进港口的建设与发展，根据《中华人民共和国港口法》和有关法律、行政法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_23adc7135764_1 : Rule :=
  ⟨"加强港口管理", "科学利用和有效保护港口资源", ["维护港口的安全与经营秩序", "保护当事人的合法权益", "促进港口的建设与发展"], (some "根据《中华人民共和国港口法》和有关法律、行政法规的规定"), (some "结合四川省实际")⟩
theorem rule_23adc7135764_1 (e : Evidence) :
    review check_23adc7135764_1 e = .allSupported ↔ aligned check_23adc7135764_1 e :=
  allSupported_iff check_23adc7135764_1 e
example : tests check_23adc7135764_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第一条（节选）　为了加强烟草专卖管理，提高烟草制品质量，维护消费者合法权益，保证国家财政收入，根据《中华人民共和国烟草专卖法》、国务院《中华人民共和国烟草专卖法实施条例》等有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_faf0861f09f6_1 : Rule :=
  ⟨"加强烟草专卖管理", "提高烟草制品质量", ["维护消费者合法权益", "保证国家财政收入"], (some "根据《中华人民共和国烟草专卖法》、国务院《中华人民共和国烟草专卖法实施条例》等有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_faf0861f09f6_1 (e : Evidence) :
    review check_faf0861f09f6_1 e = .allSupported ↔ aligned check_faf0861f09f6_1 e :=
  allSupported_iff check_faf0861f09f6_1 e
example : tests check_faf0861f09f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，规范燃气经营和使用活动，防止和减少燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气企业和燃气用户的合法权益，促进燃气事业健康发展，根据《中华人民共和国安全生产法》、国务院《城镇燃气管理条例》等有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce5c5d4d2554_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["规范燃气经营和使用活动", "防止和减少燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气企业和燃气用户的合法权益", "促进燃气事业健康发展"], (some "根据《中华人民共和国安全生产法》、国务院《城镇燃气管理条例》等有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_ce5c5d4d2554_1 (e : Evidence) :
    review check_ce5c5d4d2554_1 e = .allSupported ↔ aligned check_ce5c5d4d2554_1 e :=
  allSupported_iff check_ce5c5d4d2554_1 e
example : tests check_ce5c5d4d2554_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务人等物业管理各方的合法权益，营造安全、舒适、文明、和谐的居住和工作环境，增强人民群众的获得感幸福感安全感，构建共建共治共享的基层社会治理体系，根据《中华人民共和国民法典》《物业管理条例》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c3961b007c34_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业服务人等物业管理各方的合法权益", ["营造安全、舒适、文明、和谐的居住和工作环境", "增强人民群众的获得感幸福感安全感", "构建共建共治共享的基层社会治理体系"], (some "根据《中华人民共和国民法典》《物业管理条例》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_c3961b007c34_1 (e : Evidence) :
    review check_c3961b007c34_1 e = .allSupported ↔ aligned check_c3961b007c34_1 e :=
  allSupported_iff check_c3961b007c34_1 e
example : tests check_c3961b007c34_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第一条（节选）　为保护和改善环境，防治环境污染、生态破坏和其他公害，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》等有关法律法规规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e344322d1fe5_1 : Rule :=
  ⟨"保护和改善环境", "防治环境污染、生态破坏和其他公害", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》等有关法律法规规定"), (some "结合四川省实际")⟩
theorem rule_e344322d1fe5_1 (e : Evidence) :
    review check_e344322d1fe5_1 e = .allSupported ↔ aligned check_e344322d1fe5_1 e :=
  allSupported_iff check_e344322d1fe5_1 e
example : tests check_e344322d1fe5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第一条（节选）　为了促进现代农业园区健康发展，规范园区建设和管理，发挥园区在乡村产业振兴和农业现代化中的示范引领作用，根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2bb447e90871_1 : Rule :=
  ⟨"促进现代农业园区健康发展", "规范园区建设和管理", ["发挥园区在乡村产业振兴和农业现代化中的示范引领作用"], (some "根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_2bb447e90871_1 (e : Evidence) :
    review check_2bb447e90871_1 e = .allSupported ↔ aligned check_2bb447e90871_1 e :=
  allSupported_iff check_2bb447e90871_1 e
example : tests check_2bb447e90871_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第一条（节选）　为了保护电力设施，保障正常的供用电秩序，维护社会公共利益和公共安全，根据《中华人民共和国电力法》、《电力设施保护条例》和《电力供应与使用条例》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d0f2a230e2c_1 : Rule :=
  ⟨"保护电力设施", "保障正常的供用电秩序", ["维护社会公共利益和公共安全"], (some "根据《中华人民共和国电力法》、《电力设施保护条例》和《电力供应与使用条例》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_3d0f2a230e2c_1 (e : Evidence) :
    review check_3d0f2a230e2c_1 e = .allSupported ↔ aligned check_3d0f2a230e2c_1 e :=
  allSupported_iff check_3d0f2a230e2c_1 e
example : tests check_3d0f2a230e2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第一条（节选）　为了加强电梯安全工作，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_435a94e3f23a_1 : Rule :=
  ⟨"加强电梯安全工作", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》、国务院《特种设备安全监察条例》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_435a94e3f23a_1 (e : Evidence) :
    review check_435a94e3f23a_1 e = .allSupported ↔ aligned check_435a94e3f23a_1 e :=
  allSupported_iff check_435a94e3f23a_1 e
example : tests check_435a94e3f23a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文节选
第一条（节选）　为了加强盐业管理，推动盐业高质量发展，确保食盐质量安全和供应安全，保护公民的身体健康，根据《中华人民共和国食品安全法》、《食盐专营办法》、《食盐加碘消除碘缺乏危害管理条例》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e9cd5f54d14_1 : Rule :=
  ⟨"加强盐业管理", "推动盐业高质量发展", ["确保食盐质量安全和供应安全", "保护公民的身体健康"], (some "根据《中华人民共和国食品安全法》、《食盐专营办法》、《食盐加碘消除碘缺乏危害管理条例》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_1e9cd5f54d14_1 (e : Evidence) :
    review check_1e9cd5f54d14_1 e = .allSupported ↔ aligned check_1e9cd5f54d14_1 e :=
  allSupported_iff check_1e9cd5f54d14_1 e
example : tests check_1e9cd5f54d14_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第一条（节选）　为了加强知识产权保护，促进创新创造，优化营商环境，建设知识产权强省，服务和推动经济社会高质量发展，根据有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_679f42f8e08b_1 : Rule :=
  ⟨"加强知识产权保护", "促进创新创造", ["优化营商环境", "建设知识产权强省", "服务和推动经济社会高质量发展"], (some "根据有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_679f42f8e08b_1 (e : Evidence) :
    review check_679f42f8e08b_1 e = .allSupported ↔ aligned check_679f42f8e08b_1 e :=
  allSupported_iff check_679f42f8e08b_1 e
example : tests check_679f42f8e08b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第一条（节选）　为了加强矿产资源勘查、开发利用和保护工作，促进矿业发展，根据《中华人民共和国矿产资源法》和有关法律、行政法规，结合四川实际，制定本条例。
并列立法目的与制定依据
-/
def check_0f49f4e0d995_1 : Rule :=
  ⟨"加强矿产资源勘查、开发利用和保护工作", "促进矿业发展", [], (some "根据《中华人民共和国矿产资源法》和有关法律、行政法规"), (some "结合四川实际")⟩
theorem rule_0f49f4e0d995_1 (e : Evidence) :
    review check_0f49f4e0d995_1 e = .allSupported ↔ aligned check_0f49f4e0d995_1 e :=
  allSupported_iff check_0f49f4e0d995_1 e
example : tests check_0f49f4e0d995_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第一条（节选）　为了提升公共服务便利化水平，保障和改善民生，推动实现社会保障卡一卡通，根据有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b2d32049fc0_1 : Rule :=
  ⟨"提升公共服务便利化水平", "保障和改善民生", ["推动实现社会保障卡一卡通"], (some "根据有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_8b2d32049fc0_1 (e : Evidence) :
    review check_8b2d32049fc0_1 e = .allSupported ↔ aligned check_8b2d32049fc0_1 e :=
  allSupported_iff check_8b2d32049fc0_1 e
example : tests check_8b2d32049fc0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第一条（节选）　为了规范社会信用管理，促进社会信用体系建设，提高社会诚信意识，推进治理体系和治理能力现代化，根据有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cce8bf4aba01_1 : Rule :=
  ⟨"规范社会信用管理", "促进社会信用体系建设", ["提高社会诚信意识", "推进治理体系和治理能力现代化"], (some "根据有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_cce8bf4aba01_1 (e : Evidence) :
    review check_cce8bf4aba01_1 e = .allSupported ↔ aligned check_cce8bf4aba01_1 e :=
  allSupported_iff check_cce8bf4aba01_1 e
example : tests check_cce8bf4aba01_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第一条（节选）　为实施科教兴川和可持续发展战略，加强科学技术知识普及工作，提高公民科学文化素质，推动经济发展和社会进步，根据《中华人民共和国科学技术普及法》，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_25cf2ed37aa3_1 : Rule :=
  ⟨"实施科教兴川和可持续发展战略", "加强科学技术知识普及工作", ["提高公民科学文化素质", "推动经济发展和社会进步"], (some "根据《中华人民共和国科学技术普及法》"), (some "结合四川省实际")⟩
theorem rule_25cf2ed37aa3_1 (e : Evidence) :
    review check_25cf2ed37aa3_1 e = .allSupported ↔ aligned check_25cf2ed37aa3_1 e :=
  allSupported_iff check_25cf2ed37aa3_1 e
example : tests check_25cf2ed37aa3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第一条（节选）　为了推进健康四川建设，规范精神卫生服务，促进公民心理健康，维护精神障碍患者的合法权益，根据《中华人民共和国精神卫生法》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_04f118b6afa8_1 : Rule :=
  ⟨"推进健康四川建设", "规范精神卫生服务", ["促进公民心理健康", "维护精神障碍患者的合法权益"], (some "根据《中华人民共和国精神卫生法》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_04f118b6afa8_1 (e : Evidence) :
    review check_04f118b6afa8_1 e = .allSupported ↔ aligned check_04f118b6afa8_1 e :=
  allSupported_iff check_04f118b6afa8_1 e
example : tests check_04f118b6afa8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第一条（节选）　为了保护人的生命和健康，维护人的尊严，培育和践行社会主义核心价值观，弘扬人道、博爱、奉献精神，保障和规范红十字会依法履行职责，促进红十字事业发展，根据《中华人民共和国红十字会法》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1228c84fcc44_1 : Rule :=
  ⟨"保护人的生命和健康", "维护人的尊严", ["培育和践行社会主义核心价值观", "弘扬人道、博爱、奉献精神", "保障和规范红十字会依法履行职责", "促进红十字事业发展"], (some "根据《中华人民共和国红十字会法》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_1228c84fcc44_1 (e : Evidence) :
    review check_1228c84fcc44_1 e = .allSupported ↔ aligned check_1228c84fcc44_1 e :=
  allSupported_iff check_1228c84fcc44_1 e
example : tests check_1228c84fcc44_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第一条（节选）　为了加强红色资源保护利用，传承红色基因，弘扬红色文化，培育和践行社会主义核心价值观，根据《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法》等有关法律、法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0896c3aaf8a9_1 : Rule :=
  ⟨"加强红色资源保护利用", "传承红色基因", ["弘扬红色文化", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法》等有关法律、法规"), (some "结合四川省实际")⟩
theorem rule_0896c3aaf8a9_1 (e : Evidence) :
    review check_0896c3aaf8a9_1 e = .allSupported ↔ aligned check_0896c3aaf8a9_1 e :=
  allSupported_iff check_0896c3aaf8a9_1 e
example : tests check_0896c3aaf8a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第一条（节选）　为了加强统计管理，保障统计资料的真实性、准确性、完整性和及时性，充分发挥统计在指导国民经济和社会发展中的重要作用，根据《中华人民共和国统计法》和国家有关规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_931a7814ace7_1 : Rule :=
  ⟨"加强统计管理", "保障统计资料的真实性、准确性、完整性和及时性", ["充分发挥统计在指导国民经济和社会发展中的重要作用"], (some "根据《中华人民共和国统计法》和国家有关规定"), (some "结合四川省实际")⟩
theorem rule_931a7814ace7_1 (e : Evidence) :
    review check_931a7814ace7_1 e = .allSupported ↔ aligned check_931a7814ace7_1 e :=
  allSupported_iff check_931a7814ace7_1 e
example : tests check_931a7814ace7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第一条（节选）　为组织人民群众参加消防工作，提高预防和扑救火灾的能力，保护公民生命财产和公共财产安全，根据《中华人民共和国消防法》等有关法律、法规规定，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_98b3c83a6de2_1 : Rule :=
  ⟨"组织人民群众参加消防工作", "提高预防和扑救火灾的能力", ["保护公民生命财产和公共财产安全"], (some "根据《中华人民共和国消防法》等有关法律、法规规定"), (some "结合我省实际")⟩
theorem rule_98b3c83a6de2_1 (e : Evidence) :
    review check_98b3c83a6de2_1 e = .allSupported ↔ aligned check_98b3c83a6de2_1 e :=
  allSupported_iff check_98b3c83a6de2_1 e
example : tests check_98b3c83a6de2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，积极应对人口老龄化，弘扬中华民族敬老、养老、孝老、助老的传统美德，根据《中华人民共和国老年人权益保障法》等法律法规规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8a406e4094cf_1 : Rule :=
  ⟨"保障老年人合法权益", "发展老龄事业", ["积极应对人口老龄化", "弘扬中华民族敬老、养老、孝老、助老的传统美德"], (some "根据《中华人民共和国老年人权益保障法》等法律法规规定"), (some "结合四川省实际")⟩
theorem rule_8a406e4094cf_1 (e : Evidence) :
    review check_8a406e4094cf_1 e = .allSupported ↔ aligned check_8a406e4094cf_1 e :=
  allSupported_iff check_8a406e4094cf_1 e
example : tests check_8a406e4094cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第一条（节选）　为加强老鹰水库饮用水水源保护，保障饮用水水源安全和公众健康，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《中华人民共和国水法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e9444439b58a_1 : Rule :=
  ⟨"加强老鹰水库饮用水水源保护", "保障饮用水水源安全和公众健康", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《中华人民共和国水法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_e9444439b58a_1 (e : Evidence) :
    review check_e9444439b58a_1 e = .allSupported ↔ aligned check_e9444439b58a_1 e :=
  allSupported_iff check_e9444439b58a_1 e
example : tests check_e9444439b58a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第一条（节选）　为了推动职业教育高质量发展，提高劳动者素质和技术技能水平，促进就业创业，建设教育强省、人才强省和技能型社会，更好服务人的全面发展和经济社会发展，根据《中华人民共和国职业教育法》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3198c03cb11b_1 : Rule :=
  ⟨"推动职业教育高质量发展", "提高劳动者素质和技术技能水平", ["促进就业创业", "建设教育强省、人才强省和技能型社会", "更好服务人的全面发展和经济社会发展"], (some "根据《中华人民共和国职业教育法》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_3198c03cb11b_1 (e : Evidence) :
    review check_3198c03cb11b_1 e = .allSupported ↔ aligned check_3198c03cb11b_1 e :=
  allSupported_iff check_3198c03cb11b_1 e
example : tests check_3198c03cb11b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第一条（节选）　为了发展社会主义基层民主，完善职工代表大会制度，维护职工合法权益，建立和谐的劳动关系，促进企业、事业单位健康发展，根据宪法和有关法律、法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_74559b725473_1 : Rule :=
  ⟨"发展社会主义基层民主", "完善职工代表大会制度", ["维护职工合法权益", "建立和谐的劳动关系", "促进企业、事业单位健康发展"], (some "根据宪法和有关法律、法规的规定"), (some "结合四川省实际")⟩
theorem rule_74559b725473_1 (e : Evidence) :
    review check_74559b725473_1 e = .allSupported ↔ aligned check_74559b725473_1 e :=
  allSupported_iff check_74559b725473_1 e
example : tests check_74559b725473_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第一条（节选）　为了加强航道管理，保障航道畅通和通航安全，促进水路运输高质量发展和水资源综合利用，推进交通强省建设，根据《中华人民共和国航道法》、国务院《中华人民共和国航道管理条例》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ffaa3a4b6ce0_1 : Rule :=
  ⟨"加强航道管理", "保障航道畅通和通航安全", ["促进水路运输高质量发展和水资源综合利用", "推进交通强省建设"], (some "根据《中华人民共和国航道法》、国务院《中华人民共和国航道管理条例》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_ffaa3a4b6ce0_1 (e : Evidence) :
    review check_ffaa3a4b6ce0_1 e = .allSupported ↔ aligned check_ffaa3a4b6ce0_1 e :=
  allSupported_iff check_ffaa3a4b6ce0_1 e
example : tests check_ffaa3a4b6ce0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第一条（节选）　为了加强蚕种管理，保证蚕种质量，维护蚕种选育者、生产者、经营者和使用者的合法权益，促进蚕业和丝绸生产的发展，根据《中华人民共和国农业法》等法律、法规的规定，结合四川实际，制定本条例。
并列立法目的与制定依据
-/
def check_d25c6b33b03c_1 : Rule :=
  ⟨"加强蚕种管理", "保证蚕种质量", ["维护蚕种选育者、生产者、经营者和使用者的合法权益", "促进蚕业和丝绸生产的发展"], (some "根据《中华人民共和国农业法》等法律、法规的规定"), (some "结合四川实际")⟩
theorem rule_d25c6b33b03c_1 (e : Evidence) :
    review check_d25c6b33b03c_1 e = .allSupported ↔ aligned check_d25c6b33b03c_1 e :=
  allSupported_iff check_d25c6b33b03c_1 e
example : tests check_d25c6b33b03c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第一条（节选）　为了加强和规范行政执法监督，促进严格规范公正文明执法，推进依法行政，维护公民、法人和其他组织的合法权益，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、行政法规规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f564556526d_1 : Rule :=
  ⟨"加强和规范行政执法监督", "促进严格规范公正文明执法", ["推进依法行政", "维护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、行政法规规定"), (some "结合四川省实际")⟩
theorem rule_1f564556526d_1 (e : Evidence) :
    review check_1f564556526d_1 e = .allSupported ↔ aligned check_1f564556526d_1 e :=
  allSupported_iff check_1f564556526d_1 e
example : tests check_1f564556526d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第一条（节选）　为了规范和加强财政收支审计工作，促进公共财政体系的完善，维护财政秩序，保障财政资金安全，提高财政资金使用效益，促进廉政建设，保障经济社会健康发展，根据《中华人民共和国审计法》、《中华人民共和国审计法实施条例》等法律、法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1efee7485f97_1 : Rule :=
  ⟨"规范和加强财政收支审计工作", "促进公共财政体系的完善", ["维护财政秩序", "保障财政资金安全", "提高财政资金使用效益", "促进廉政建设", "保障经济社会健康发展"], (some "根据《中华人民共和国审计法》、《中华人民共和国审计法实施条例》等法律、法规"), (some "结合四川省实际")⟩
theorem rule_1efee7485f97_1 (e : Evidence) :
    review check_1efee7485f97_1 e = .allSupported ↔ aligned check_1efee7485f97_1 e :=
  allSupported_iff check_1efee7485f97_1 e
example : tests check_1efee7485f97_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第一条（节选）　为了贯彻落实质量强国战略，加快质量强省建设，促进经济社会高质量发展，提高人民生活品质，根据相关法律法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c52b15759124_1 : Rule :=
  ⟨"贯彻落实质量强国战略", "加快质量强省建设", ["促进经济社会高质量发展", "提高人民生活品质"], (some "根据相关法律法规"), (some "结合四川省实际")⟩
theorem rule_c52b15759124_1 (e : Evidence) :
    review check_c52b15759124_1 e = .allSupported ↔ aligned check_c52b15759124_1 e :=
  allSupported_iff check_c52b15759124_1 e
example : tests check_c52b15759124_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第一条（节选）　为了加强赤水河流域保护，促进资源合理高效利用，保障生态安全，推进绿色发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f328f43bb027_1 : Rule :=
  ⟨"加强赤水河流域保护", "促进资源合理高效利用", ["保障生态安全", "推进绿色发展", "实现人与自然和谐共生"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_f328f43bb027_1 (e : Evidence) :
    review check_f328f43bb027_1 e = .allSupported ↔ aligned check_f328f43bb027_1 e :=
  allSupported_iff check_f328f43bb027_1 e
example : tests check_f328f43bb027_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输有关各方当事人的合法权益，促进道路运输业的健康发展，根据《中华人民共和国道路运输条例》等有关规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_64d4165d6897_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输安全", ["保护道路运输有关各方当事人的合法权益", "促进道路运输业的健康发展"], (some "根据《中华人民共和国道路运输条例》等有关规定"), (some "结合四川省实际")⟩
theorem rule_64d4165d6897_1 (e : Evidence) :
    review check_64d4165d6897_1 e = .allSupported ↔ aligned check_64d4165d6897_1 e :=
  allSupported_iff check_64d4165d6897_1 e
example : tests check_64d4165d6897_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第一条（节选）　为保障邮政普遍服务，加强对邮政市场的监督管理，维护国家利益和用户合法权益，保护通信自由和通信秘密，促进邮政业发展，根据《中华人民共和国邮政法》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_128215ca4c03_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护国家利益和用户合法权益", "保护通信自由和通信秘密", "促进邮政业发展"], (some "根据《中华人民共和国邮政法》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_128215ca4c03_1 (e : Evidence) :
    review check_128215ca4c03_1 e = .allSupported ↔ aligned check_128215ca4c03_1 e :=
  allSupported_iff check_128215ca4c03_1 e
example : tests check_128215ca4c03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第一条（节选）　为了加强都江堰水利工程和都江堰灌区水源的管理，保护世界遗产，发挥水利工程的社会效益、经济效益和生态效益，促进灌区经济社会可持续发展，根据《中华人民共和国水法》等有关法律法规，结合都江堰灌区实际，制定本条例。
并列立法目的与制定依据
-/
def check_5cd03b01ac95_1 : Rule :=
  ⟨"加强都江堰水利工程和都江堰灌区水源的管理", "保护世界遗产", ["发挥水利工程的社会效益、经济效益和生态效益", "促进灌区经济社会可持续发展"], (some "根据《中华人民共和国水法》等有关法律法规"), (some "结合都江堰灌区实际")⟩
theorem rule_5cd03b01ac95_1 (e : Evidence) :
    review check_5cd03b01ac95_1 e = .allSupported ↔ aligned check_5cd03b01ac95_1 e :=
  allSupported_iff check_5cd03b01ac95_1 e
example : tests check_5cd03b01ac95_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第一条（节选）　为了保证酒类食品安全，保障公众身体健康和生命安全，规范酒类生产经营活动，促进酒类产业持续健康发展，根据《中华人民共和国食品安全法》等有关法律、法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c970b2b2d406_1 : Rule :=
  ⟨"保证酒类食品安全", "保障公众身体健康和生命安全", ["规范酒类生产经营活动", "促进酒类产业持续健康发展"], (some "根据《中华人民共和国食品安全法》等有关法律、法规"), (some "结合四川省实际")⟩
theorem rule_c970b2b2d406_1 (e : Evidence) :
    review check_c970b2b2d406_1 e = .allSupported ↔ aligned check_c970b2b2d406_1 e :=
  allSupported_iff check_c970b2b2d406_1 e
example : tests check_c970b2b2d406_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第一条（节选）　为了加强铁路安全管理，保障铁路运输安全和畅通，保护人身安全和财产安全，根据《中华人民共和国铁路法》、《铁路安全管理条例》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_48c372b2187b_1 : Rule :=
  ⟨"加强铁路安全管理", "保障铁路运输安全和畅通", ["保护人身安全和财产安全"], (some "根据《中华人民共和国铁路法》、《铁路安全管理条例》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_48c372b2187b_1 (e : Evidence) :
    review check_48c372b2187b_1 e = .allSupported ↔ aligned check_48c372b2187b_1 e :=
  allSupported_iff check_48c372b2187b_1 e
example : tests check_48c372b2187b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第一条（节选）　为了加强四川境内长江水源涵养保护，提高水土保持能力，保障长江水源充足、水质良好，维护生态平衡，促进社会、经济的发展，根据国家有关法律和法规，结合四川的实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a3dcbde77b3_1 : Rule :=
  ⟨"加强四川境内长江水源涵养保护", "提高水土保持能力", ["保障长江水源充足、水质良好", "维护生态平衡", "促进社会、经济的发展"], (some "根据国家有关法律和法规"), (some "结合四川的实际")⟩
theorem rule_7a3dcbde77b3_1 (e : Evidence) :
    review check_7a3dcbde77b3_1 e = .allSupported ↔ aligned check_7a3dcbde77b3_1 e :=
  allSupported_iff check_7a3dcbde77b3_1 e
example : tests check_7a3dcbde77b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第一条（节选）　为了保证我省长江防护林体系建设的顺利进行，充分发挥长江防护林保持水土、涵养水源、改善生态环境的作用，根据《中华人民共和国森林法》和有关法律、法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5ac3e7d973e_1 : Rule :=
  ⟨"保证我省长江防护林体系建设的顺利进行", "充分发挥长江防护林保持水土、涵养水源、改善生态环境的作用", [], (some "根据《中华人民共和国森林法》和有关法律、法规的规定"), (some "结合四川省实际")⟩
theorem rule_e5ac3e7d973e_1 (e : Evidence) :
    review check_e5ac3e7d973e_1 e = .allSupported ↔ aligned check_e5ac3e7d973e_1 e :=
  allSupported_iff check_e5ac3e7d973e_1 e
example : tests check_e5ac3e7d973e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第一条（节选）　为了加强阆中古城保护与管理，维护历史文化遗产的真实性和完整性，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和《历史文化名城名镇名村保护条例》等法律、行政法规，制定本条例。
并列立法目的与制定依据
-/
def check_0ee331bcb530_1 : Rule :=
  ⟨"加强阆中古城保护与管理", "维护历史文化遗产的真实性和完整性", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和《历史文化名城名镇名村保护条例》等法律、行政法规"), none⟩
theorem rule_0ee331bcb530_1 (e : Evidence) :
    review check_0ee331bcb530_1 e = .allSupported ↔ aligned check_0ee331bcb530_1 e :=
  allSupported_iff check_0ee331bcb530_1 e
example : tests check_0ee331bcb530_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强非物质文化遗产保护、保存工作，根据《中华人民共和国非物质文化遗产法》等法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_250e377c926c_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强非物质文化遗产保护、保存工作", [], (some "根据《中华人民共和国非物质文化遗产法》等法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_250e377c926c_1 (e : Evidence) :
    review check_250e377c926c_1 e = .allSupported ↔ aligned check_250e377c926c_1 e :=
  allSupported_iff check_250e377c926c_1 e
example : tests check_250e377c926c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第一条（节选）　为了规范非税收入征收管理，促进政府职能转变和经济社会发展，根据《中华人民共和国预算法》等法律、法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9285a0a8458d_1 : Rule :=
  ⟨"规范非税收入征收管理", "促进政府职能转变和经济社会发展", [], (some "根据《中华人民共和国预算法》等法律、法规"), (some "结合四川省实际")⟩
theorem rule_9285a0a8458d_1 (e : Evidence) :
    review check_9285a0a8458d_1 e = .allSupported ↔ aligned check_9285a0a8458d_1 e :=
  allSupported_iff check_9285a0a8458d_1 e
example : tests check_9285a0a8458d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第一条（节选）　为了预防、控制和逐步消灭狂犬病，保障公民人身安全，根据国家有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_875c5f4972a4_1 : Rule :=
  ⟨"预防、控制和逐步消灭狂犬病", "保障公民人身安全", [], (some "根据国家有关规定"), (some "结合本省实际")⟩
theorem rule_875c5f4972a4_1 (e : Evidence) :
    review check_875c5f4972a4_1 e = .allSupported ↔ aligned check_875c5f4972a4_1 e :=
  allSupported_iff check_875c5f4972a4_1 e
example : tests check_875c5f4972a4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第一条（节选）　为了加强对风景名胜区的管理，有效保护和合理利用风景名胜资源，根据国务院《风景名胜区条例》和有关法律、行政法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_176ca4b79cef_1 : Rule :=
  ⟨"加强对风景名胜区的管理", "有效保护和合理利用风景名胜资源", [], (some "根据国务院《风景名胜区条例》和有关法律、行政法规的规定"), (some "结合四川省实际")⟩
theorem rule_176ca4b79cef_1 (e : Evidence) :
    review check_176ca4b79cef_1 e = .allSupported ↔ aligned check_176ca4b79cef_1 e :=
  allSupported_iff check_176ca4b79cef_1 e
example : tests check_176ca4b79cef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第一条（节选）　为了保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》（以下简称食品安全法）以及有关法律、行政法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d040942681ff_1 : Rule :=
  ⟨"保证食品安全", "保障公众身体健康和生命安全", [], (some "根据《中华人民共和国食品安全法》（以下简称食品安全法）以及有关法律、行政法规"), (some "结合四川省实际")⟩
theorem rule_d040942681ff_1 (e : Evidence) :
    review check_d040942681ff_1 e = .allSupported ↔ aligned check_d040942681ff_1 e :=
  allSupported_iff check_d040942681ff_1 e
example : tests check_d040942681ff_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第一条（节选）　为加强饮用水水源保护，保障饮用水水源安全，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a7ad601dfb4_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水水源安全", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规"), (some "结合四川省实际")⟩
theorem rule_9a7ad601dfb4_1 (e : Evidence) :
    review check_9a7ad601dfb4_1 e = .allSupported ↔ aligned check_9a7ad601dfb4_1 e :=
  allSupported_iff check_9a7ad601dfb4_1 e
example : tests check_9a7ad601dfb4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第一条（节选）　为了促进高速公路事业的健康发展，保障高速公路安全、畅通、完好，根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》等有关法律、法规的规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5669cdbddaf_1 : Rule :=
  ⟨"促进高速公路事业的健康发展", "保障高速公路安全、畅通、完好", [], (some "根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》等有关法律、法规的规定"), (some "结合四川省实际")⟩
theorem rule_e5669cdbddaf_1 (e : Evidence) :
    review check_e5669cdbddaf_1 e = .allSupported ↔ aligned check_e5669cdbddaf_1 e :=
  allSupported_iff check_e5669cdbddaf_1 e
example : tests check_e5669cdbddaf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第一条（节选）　为了深入推进成渝地区双城经济圈建设，保障和促进宜宾三江新区（以下简称三江新区）经济社会高质量发展，根据法律、行政法规和有关规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0f9fd624a703_1 : Rule :=
  ⟨"深入推进成渝地区双城经济圈建设", "保障和促进宜宾三江新区（以下简称三江新区）经济社会高质量发展", [], (some "根据法律、行政法规和有关规定"), (some "结合四川省实际")⟩
theorem rule_0f9fd624a703_1 (e : Evidence) :
    review check_0f9fd624a703_1 e = .allSupported ↔ aligned check_0f9fd624a703_1 e :=
  allSupported_iff check_0f9fd624a703_1 e
example : tests check_0f9fd624a703_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第一条（节选）　为了深入推进成渝地区双城经济圈建设，保障和促进成都东部新区（以下简称东部新区）经济社会高质量发展，根据法律、行政法规和有关规定，结合四川省实际，制定本条例。
并列立法目的与制定依据
-/
def check_422eb1c415b2_1 : Rule :=
  ⟨"深入推进成渝地区双城经济圈建设", "保障和促进成都东部新区（以下简称东部新区）经济社会高质量发展", [], (some "根据法律、行政法规和有关规定"), (some "结合四川省实际")⟩
theorem rule_422eb1c415b2_1 (e : Evidence) :
    review check_422eb1c415b2_1 e = .allSupported ↔ aligned check_422eb1c415b2_1 e :=
  allSupported_iff check_422eb1c415b2_1 e
example : tests check_422eb1c415b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第一条（节选）　为了保障和促进成都国家自主创新示范区的建设和发展，提高自主创新能力，发挥示范区引领辐射带动作用，根据有关法律法规，制定本条例。
并列立法目的与制定依据
-/
def check_98d30541d00d_1 : Rule :=
  ⟨"保障和促进成都国家自主创新示范区的建设和发展", "提高自主创新能力", ["发挥示范区引领辐射带动作用"], (some "根据有关法律法规"), none⟩
theorem rule_98d30541d00d_1 (e : Evidence) :
    review check_98d30541d00d_1 e = .allSupported ↔ aligned check_98d30541d00d_1 e :=
  allSupported_iff check_98d30541d00d_1 e
example : tests check_98d30541d00d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

end LocalLaw.Supplement
