import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第一条（节选）　为推进和保障中国（辽宁）自由贸易试验区的建设，加快推进老工业基地振兴发展，根据有关法律、法规和国务院批准的《中国（辽宁）自由贸易试验区总体方案》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_717d784f77f3_1 : Rule :=
  ⟨"推进和保障中国（辽宁）自由贸易试验区的建设", "加快推进老工业基地振兴发展", [], (some "根据有关法律、法规和国务院批准的《中国（辽宁）自由贸易试验区总体方案》"), (some "结合本省实际")⟩
theorem rule_717d784f77f3_1 (e : Evidence) :
    review check_717d784f77f3_1 e = .allSupported ↔ aligned check_717d784f77f3_1 e :=
  allSupported_iff check_717d784f77f3_1 e
example : tests check_717d784f77f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第一条（节选）　为了保护专利权人的合法权益，鼓励发明创造，促进专利运用，维护市场经济秩序，根据《中华人民共和国专利法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c68baed0e66b_1 : Rule :=
  ⟨"保护专利权人的合法权益", "鼓励发明创造", ["促进专利运用", "维护市场经济秩序"], (some "根据《中华人民共和国专利法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c68baed0e66b_1 (e : Evidence) :
    review check_c68baed0e66b_1 e = .allSupported ↔ aligned check_c68baed0e66b_1 e :=
  allSupported_iff check_c68baed0e66b_1 e
example : tests check_c68baed0e66b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第一条（节选）　为了加强东水济辽工程保护和供用水管理，优化水资源配置，保障供水安全，促进经济和社会可持续发展，根据《中华人民共和国水法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_16a55e2d1ea0_1 : Rule :=
  ⟨"加强东水济辽工程保护和供用水管理", "优化水资源配置", ["保障供水安全", "促进经济和社会可持续发展"], (some "根据《中华人民共和国水法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_16a55e2d1ea0_1 (e : Evidence) :
    review check_16a55e2d1ea0_1 e = .allSupported ↔ aligned check_16a55e2d1ea0_1 e :=
  allSupported_iff check_16a55e2d1ea0_1 e
example : tests check_16a55e2d1ea0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第一条（节选）　为了保障适龄儿童、少年享有平等接受义务教育的权利，保证义务教育的实施，根据《中华人民共和国义务教育法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_97cce4475a5f_1 : Rule :=
  ⟨"保障适龄儿童、少年享有平等接受义务教育的权利", "保证义务教育的实施", [], (some "根据《中华人民共和国义务教育法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_97cce4475a5f_1 (e : Evidence) :
    review check_97cce4475a5f_1 e = .allSupported ↔ aligned check_97cce4475a5f_1 e :=
  allSupported_iff check_97cce4475a5f_1 e
example : tests check_97cce4475a5f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快农业农村现代化，根据《中华人民共和国乡村振兴促进法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb0bbe4c8b6d_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "促进农业全面升级、农村全面进步、农民全面发展", ["加快农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》等法律法规"), (some "结合本省实际")⟩
theorem rule_eb0bbe4c8b6d_1 (e : Evidence) :
    review check_eb0bbe4c8b6d_1 e = .allSupported ↔ aligned check_eb0bbe4c8b6d_1 e :=
  allSupported_iff check_eb0bbe4c8b6d_1 e
example : tests check_eb0bbe4c8b6d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第一条（节选）　为了加强基层政权建设，保证乡、民族乡、镇（以下简称乡、镇）人民代表大会依法行使职权，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》（以下简称地方组织法）等有关法律的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_645dd113abd4_1 : Rule :=
  ⟨"加强基层政权建设", "保证乡、民族乡、镇（以下简称乡、镇）人民代表大会依法行使职权", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》（以下简称地方组织法）等有关法律的规定"), (some "结合本省实际")⟩
theorem rule_645dd113abd4_1 (e : Evidence) :
    review check_645dd113abd4_1 e = .allSupported ↔ aligned check_645dd113abd4_1 e :=
  allSupported_iff check_645dd113abd4_1 e
example : tests check_645dd113abd4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第一条（节选）　为了规范人力资源市场活动，促进人力资源合理流动和优化配置，促进高质量充分就业，服务经济社会健康发展，根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7dddee3249dd_1 : Rule :=
  ⟨"规范人力资源市场活动", "促进人力资源合理流动和优化配置", ["促进高质量充分就业", "服务经济社会健康发展"], (some "根据《中华人民共和国就业促进法》《人力资源市场暂行条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7dddee3249dd_1 (e : Evidence) :
    review check_7dddee3249dd_1 e = .allSupported ↔ aligned check_7dddee3249dd_1 e :=
  allSupported_iff check_7dddee3249dd_1 e
example : tests check_7dddee3249dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第一条（节选）　为了保障辽宁省人民代表大会代表依法行使提出议案的权利，做好代表议案工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》以及有关规定，结合我省的实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_a0b54798f6c9_1 : Rule :=
  ⟨"保障辽宁省人民代表大会代表依法行使提出议案的权利", "做好代表议案工作", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》以及有关规定"), (some "结合我省的实际情况")⟩
theorem rule_a0b54798f6c9_1 (e : Evidence) :
    review check_a0b54798f6c9_1 e = .allSupported ↔ aligned check_a0b54798f6c9_1 e :=
  allSupported_iff check_a0b54798f6c9_1 e
example : tests check_a0b54798f6c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第一条（节选）　为了规范省人民代表大会及其常务委员会的立法活动，完善地方立法程序，提高立法质量，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_98337048664b_1 : Rule :=
  ⟨"规范省人民代表大会及其常务委员会的立法活动", "完善地方立法程序", ["提高立法质量"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》"), (some "结合本省实际")⟩
theorem rule_98337048664b_1 (e : Evidence) :
    review check_98337048664b_1 e = .allSupported ↔ aligned check_98337048664b_1 e :=
  allSupported_iff check_98337048664b_1 e
example : tests check_98337048664b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第一条（节选）　为了保障辽宁省人民代表大会常务委员会（以下简称常务委员会）依法行使人事任免权，规范人事任免工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等法律的有关规定，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_8b1f4985a375_1 : Rule :=
  ⟨"保障辽宁省人民代表大会常务委员会（以下简称常务委员会）依法行使人事任免权", "规范人事任免工作", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等法律的有关规定"), (some "结合本省实际")⟩
theorem rule_8b1f4985a375_1 (e : Evidence) :
    review check_8b1f4985a375_1 e = .allSupported ↔ aligned check_8b1f4985a375_1 e :=
  allSupported_iff check_8b1f4985a375_1 e
example : tests check_8b1f4985a375_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第一条（节选）　为了健全省人民代表大会常务委员会（以下简称常务委员会）议事程序，保障和规范其行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律，结合工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_fce6857bffaa_1 : Rule :=
  ⟨"健全省人民代表大会常务委员会（以下简称常务委员会）议事程序", "保障和规范其行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律"), (some "结合工作实际")⟩
theorem rule_fce6857bffaa_1 (e : Evidence) :
    review check_fce6857bffaa_1 e = .allSupported ↔ aligned check_fce6857bffaa_1 e :=
  allSupported_iff check_fce6857bffaa_1 e
example : tests check_fce6857bffaa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第一条（节选）　为了规范企业国有资产监督管理，促进企业国有资产保值增值，巩固和发展国有经济，根据《中华人民共和国企业国有资产法》《中华人民共和国公司法》《企业国有资产监督管理暂行条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_67cfe99e8bb9_1 : Rule :=
  ⟨"规范企业国有资产监督管理", "促进企业国有资产保值增值", ["巩固和发展国有经济"], (some "根据《中华人民共和国企业国有资产法》《中华人民共和国公司法》《企业国有资产监督管理暂行条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_67cfe99e8bb9_1 (e : Evidence) :
    review check_67cfe99e8bb9_1 e = .allSupported ↔ aligned check_67cfe99e8bb9_1 e :=
  allSupported_iff check_67cfe99e8bb9_1 e
example : tests check_67cfe99e8bb9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第一条（节选）　为了保护企业合法权益，优化企业生产经营环境，促进经济社会健康发展，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_53e4e1419acc_1 : Rule :=
  ⟨"保护企业合法权益", "优化企业生产经营环境", ["促进经济社会健康发展"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_53e4e1419acc_1 (e : Evidence) :
    review check_53e4e1419acc_1 e = .allSupported ↔ aligned check_53e4e1419acc_1 e :=
  allSupported_iff check_53e4e1419acc_1 e
example : tests check_53e4e1419acc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第一条（节选）　为了保障职工参与企业民主管理的权利，促进职工和企业共同发展，根据有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b53a8c74d37_1 : Rule :=
  ⟨"保障职工参与企业民主管理的权利", "促进职工和企业共同发展", [], (some "根据有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_4b53a8c74d37_1 (e : Evidence) :
    review check_4b53a8c74d37_1 e = .allSupported ↔ aligned check_4b53a8c74d37_1 e :=
  allSupported_iff check_4b53a8c74d37_1 e
example : tests check_4b53a8c74d37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第一条（节选）　为了优化营商环境，保护各类市场主体的合法权益，促进本省经济和社会全面发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_40647c718fb4_1 : Rule :=
  ⟨"优化营商环境", "保护各类市场主体的合法权益", ["促进本省经济和社会全面发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_40647c718fb4_1 (e : Evidence) :
    review check_40647c718fb4_1 e = .allSupported ↔ aligned check_40647c718fb4_1 e :=
  allSupported_iff check_40647c718fb4_1 e
example : tests check_40647c718fb4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第一条（节选）　为了改善中小企业经营环境，促进中小企业健康发展，发挥中小企业在国民经济和社会发展中的重要作用，根据《中华人民共和国中小企业促进法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a38d5e67beb_1 : Rule :=
  ⟨"改善中小企业经营环境", "促进中小企业健康发展", ["发挥中小企业在国民经济和社会发展中的重要作用"], (some "根据《中华人民共和国中小企业促进法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_4a38d5e67beb_1 (e : Evidence) :
    review check_4a38d5e67beb_1 e = .allSupported ↔ aligned check_4a38d5e67beb_1 e :=
  allSupported_iff check_4a38d5e67beb_1 e
example : tests check_4a38d5e67beb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第一条（节选）　为了推动辽宁高质量发展、可持续振兴，鼓励和保护公平竞争，维护市场主体和消费者合法权益，根据《中华人民共和国反不正当竞争法》《中华人民共和国反垄断法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_88c94f584724_1 : Rule :=
  ⟨"推动辽宁高质量发展、可持续振兴", "鼓励和保护公平竞争", ["维护市场主体和消费者合法权益"], (some "根据《中华人民共和国反不正当竞争法》《中华人民共和国反垄断法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_88c94f584724_1 (e : Evidence) :
    review check_88c94f584724_1 e = .allSupported ↔ aligned check_88c94f584724_1 e :=
  allSupported_iff check_88c94f584724_1 e
example : tests check_88c94f584724_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第一条（节选）　为了促进全民健身活动的开展，保障公民在全民健身活动中的合法权益，提高公民身体素质，根据《中华人民共和国体育法》、《全民健身条例》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8524f5f043c9_1 : Rule :=
  ⟨"促进全民健身活动的开展", "保障公民在全民健身活动中的合法权益", ["提高公民身体素质"], (some "根据《中华人民共和国体育法》、《全民健身条例》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_8524f5f043c9_1 (e : Evidence) :
    review check_8524f5f043c9_1 e = .allSupported ↔ aligned check_8524f5f043c9_1 e :=
  allSupported_iff check_8524f5f043c9_1 e
example : tests check_8524f5f043c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第一条（节选）　为了加强公路的建设和管理，促进公路事业的发展，适应社会主义现代化建设和人民生活的需要，根据《中华人民共和国公路法》（以下简称《公路法》）和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd7c93069473_1 : Rule :=
  ⟨"加强公路的建设和管理", "促进公路事业的发展", ["适应社会主义现代化建设和人民生活的需要"], (some "根据《中华人民共和国公路法》（以下简称《公路法》）和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_fd7c93069473_1 (e : Evidence) :
    review check_fd7c93069473_1 e = .allSupported ↔ aligned check_fd7c93069473_1 e :=
  allSupported_iff check_fd7c93069473_1 e
example : tests check_fd7c93069473_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第一条（节选）　为了加强兽医队伍建设，规范兽医活动，保障兽医的合法权益，促进畜牧业发展，结合我省实际，制定本条例。
并列立法目的及地方背景
-/
def check_dd716b4fb974_1 : Rule :=
  ⟨"加强兽医队伍建设", "规范兽医活动", ["保障兽医的合法权益", "促进畜牧业发展"], none, (some "结合我省实际")⟩
theorem rule_dd716b4fb974_1 (e : Evidence) :
    review check_dd716b4fb974_1 e = .allSupported ↔ aligned check_dd716b4fb974_1 e :=
  allSupported_iff check_dd716b4fb974_1 e
example : tests check_dd716b4fb974_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文节选
第一条（节选）　为了鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械，加强农业机械服务与安全管理，促进农业机械化发展，根据《中华人民共和国农业机械化促进法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe950581c609_1 : Rule :=
  ⟨"鼓励、扶持农民和农业生产经营组织使用先进适用的农业机械", "加强农业机械服务与安全管理", ["促进农业机械化发展"], (some "根据《中华人民共和国农业机械化促进法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_fe950581c609_1 (e : Evidence) :
    review check_fe950581c609_1 e = .allSupported ↔ aligned check_fe950581c609_1 e :=
  allSupported_iff check_fe950581c609_1 e
example : tests check_fe950581c609_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第一条（节选）　为加强农业资源的管理与保护，提高农业资源开发利用的整体效益，保证有限的农业资源能够适应农业和农村可持续发展的需要，根据《中华人民共和国农业法》及有关法律、法规的规定，结合本省的实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_fab2807a45f4_1 : Rule :=
  ⟨"加强农业资源的管理与保护", "提高农业资源开发利用的整体效益", ["保证有限的农业资源能够适应农业和农村可持续发展的需要"], (some "根据《中华人民共和国农业法》及有关法律、法规的规定"), (some "结合本省的实际情况")⟩
theorem rule_fab2807a45f4_1 (e : Evidence) :
    review check_fab2807a45f4_1 e = .allSupported ↔ aligned check_fab2807a45f4_1 e :=
  allSupported_iff check_fab2807a45f4_1 e
example : tests check_fab2807a45f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第一条（节选）　为保护农村集体经济组织资产所有者、经营者的合法权益，加强农村集体资产的管理，促进农村社会主义市场经济健康发展，根据国家有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5695f3c00412_1 : Rule :=
  ⟨"保护农村集体经济组织资产所有者、经营者的合法权益", "加强农村集体资产的管理", ["促进农村社会主义市场经济健康发展"], (some "根据国家有关法律、法规"), (some "结合本省实际")⟩
theorem rule_5695f3c00412_1 (e : Evidence) :
    review check_5695f3c00412_1 e = .allSupported ↔ aligned check_5695f3c00412_1 e :=
  allSupported_iff check_5695f3c00412_1 e
example : tests check_5695f3c00412_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第一条（节选）　为了规范司法鉴定活动，保障当事人的合法权益，促进司法公正，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bd4bf52e716e_1 : Rule :=
  ⟨"规范司法鉴定活动", "保障当事人的合法权益", ["促进司法公正"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_bd4bf52e716e_1 (e : Evidence) :
    review check_bd4bf52e716e_1 e = .allSupported ↔ aligned check_bd4bf52e716e_1 e :=
  allSupported_iff check_bd4bf52e716e_1 e
example : tests check_bd4bf52e716e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第一条（节选）　为了加强规范性文件备案审查工作，保障宪法法律实施，维护国家法制统一，根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和相关决定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_21c4442da8a2_1 : Rule :=
  ⟨"加强规范性文件备案审查工作", "保障宪法法律实施", ["维护国家法制统一"], (some "根据《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和相关决定"), (some "结合本省实际")⟩
theorem rule_21c4442da8a2_1 (e : Evidence) :
    review check_21c4442da8a2_1 e = .allSupported ↔ aligned check_21c4442da8a2_1 e :=
  allSupported_iff check_21c4442da8a2_1 e
example : tests check_21c4442da8a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第一条（节选）　为了保护和改善生态环境，防治固体废物污染环境，保障公众健康，维护生态安全，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国固体废物污染环境防治法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4ccffeecb6d9_1 : Rule :=
  ⟨"保护和改善生态环境", "防治固体废物污染环境", ["保障公众健康", "维护生态安全", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国固体废物污染环境防治法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4ccffeecb6d9_1 (e : Evidence) :
    review check_4ccffeecb6d9_1 e = .allSupported ↔ aligned check_4ccffeecb6d9_1 e :=
  allSupported_iff check_4ccffeecb6d9_1 e
example : tests check_4ccffeecb6d9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第一条（节选）　为了保护和合理开发利用地下水资源，加强地下水资源管理，根据《中华人民共和国水法》及有关法律、行政法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_696461d51eb4_1 : Rule :=
  ⟨"保护和合理开发利用地下水资源", "加强地下水资源管理", [], (some "根据《中华人民共和国水法》及有关法律、行政法规"), (some "结合我省实际")⟩
theorem rule_696461d51eb4_1 (e : Evidence) :
    review check_696461d51eb4_1 e = .allSupported ↔ aligned check_696461d51eb4_1 e :=
  allSupported_iff check_696461d51eb4_1 e
example : tests check_696461d51eb4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第一条（节选）　为了加强我省地名管理，实现地名管理的标准化、规范化，适应社会主义现代化建设和国际交往的需要，根据国家有关规定，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_30a7c90e68c7_1 : Rule :=
  ⟨"加强我省地名管理", "实现地名管理的标准化、规范化", ["适应社会主义现代化建设和国际交往的需要"], (some "根据国家有关规定"), (some "结合我省实际")⟩
theorem rule_30a7c90e68c7_1 (e : Evidence) :
    review check_30a7c90e68c7_1 e = .allSupported ↔ aligned check_30a7c90e68c7_1 e :=
  allSupported_iff check_30a7c90e68c7_1 e
example : tests check_30a7c90e68c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
原文节选
第一条（节选）　为加强地方储备粮管理，维护粮食市场稳定，保障粮食安全，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_65ef02f4cd23_1 : Rule :=
  ⟨"加强地方储备粮管理", "维护粮食市场稳定", ["保障粮食安全"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_65ef02f4cd23_1 (e : Evidence) :
    review check_65ef02f4cd23_1 e = .allSupported ↔ aligned check_65ef02f4cd23_1 e :=
  allSupported_iff check_65ef02f4cd23_1 e
example : tests check_65ef02f4cd23_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第一条（节选）　为了保护和改善地质环境，防治地质灾害，保护公共财产和公民生命财产安全，促进经济和社会的可持续发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf5fb2bd5728_1 : Rule :=
  ⟨"保护和改善地质环境", "防治地质灾害", ["保护公共财产和公民生命财产安全", "促进经济和社会的可持续发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_cf5fb2bd5728_1 (e : Evidence) :
    review check_cf5fb2bd5728_1 e = .allSupported ↔ aligned check_cf5fb2bd5728_1 e :=
  allSupported_iff check_cf5fb2bd5728_1 e
example : tests check_cf5fb2bd5728_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第一条（节选）　为了加强城市供热管理，维护热用户（以下简称用户）、供热单位和热源单位的合法权益，实现安全稳定供热、节约能源和保护环境，促进城市供热高质量发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0020b69fd860_1 : Rule :=
  ⟨"加强城市供热管理", "维护热用户（以下简称用户）、供热单位和热源单位的合法权益", ["实现安全稳定供热、节约能源和保护环境", "促进城市供热高质量发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_0020b69fd860_1 (e : Evidence) :
    review check_0020b69fd860_1 e = .allSupported ↔ aligned check_0020b69fd860_1 e :=
  allSupported_iff check_0020b69fd860_1 e
example : tests check_0020b69fd860_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第一条（节选）　为推动城市更新，完善城市功能，提升城市品质，改善人居环境，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5989b6e871b5_1 : Rule :=
  ⟨"推动城市更新", "完善城市功能", ["提升城市品质", "改善人居环境"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5989b6e871b5_1 (e : Evidence) :
    review check_5989b6e871b5_1 e = .allSupported ↔ aligned check_5989b6e871b5_1 e :=
  allSupported_iff check_5989b6e871b5_1 e
example : tests check_5989b6e871b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第一条（节选）　为了加强城镇燃气管理，保障燃气供应，规范燃气经营和使用，防止和减少燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气用户和燃气经营者的合法权益，根据国务院《城镇燃气管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_94644be9d427_1 : Rule :=
  ⟨"加强城镇燃气管理", "保障燃气供应", ["规范燃气经营和使用", "防止和减少燃气安全事故", "保障公民生命、财产安全和公共安全", "维护燃气用户和燃气经营者的合法权益"], (some "根据国务院《城镇燃气管理条例》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_94644be9d427_1 (e : Evidence) :
    review check_94644be9d427_1 e = .allSupported ↔ aligned check_94644be9d427_1 e :=
  allSupported_iff check_94644be9d427_1 e
example : tests check_94644be9d427_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省基层群众性自治组织工作清单管理规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01845a220a81049e
原文节选
第一条（节选）　为了加强村民委员会、居民委员会（以下统称基层群众性自治组织）工作清单管理，规范基层群众性自治组织承担的工作事务、设立的工作机制、加挂的牌子、出具的证明事项，推动基层减负工作和基层治理能力建设，根据法律、法规和国家有关规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_f2ac13c1d25c_1 : Rule :=
  ⟨"加强村民委员会、居民委员会（以下统称基层群众性自治组织）工作清单管理", "规范基层群众性自治组织承担的工作事务、设立的工作机制、加挂的牌子、出具的证明事项", ["推动基层减负工作和基层治理能力建设"], (some "根据法律、法规和国家有关规定"), (some "结合本省实际")⟩
theorem rule_f2ac13c1d25c_1 (e : Evidence) :
    review check_f2ac13c1d25c_1 e = .allSupported ↔ aligned check_f2ac13c1d25c_1 e :=
  allSupported_iff check_f2ac13c1d25c_1 e
example : tests check_f2ac13c1d25c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第一条（节选）　为了加强对大伙房水库输水工程的管理和保护，优化配置水资源，确保供水安全，保障生活、生产用水需要，根据《中华人民共和国水法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f03923fd2e64_1 : Rule :=
  ⟨"加强对大伙房水库输水工程的管理和保护", "优化配置水资源", ["确保供水安全", "保障生活、生产用水需要"], (some "根据《中华人民共和国水法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f03923fd2e64_1 (e : Evidence) :
    review check_f03923fd2e64_1 e = .allSupported ↔ aligned check_f03923fd2e64_1 e :=
  allSupported_iff check_f03923fd2e64_1 e
example : tests check_f03923fd2e64_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第一条（节选）　为了加强大伙房饮用水水源保护，保障饮用水安全，促进经济社会可持续发展，根据《中华人民共和国水污染防治法》、《中华人民共和国水法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d76753d5ac8_1 : Rule :=
  ⟨"加强大伙房饮用水水源保护", "保障饮用水安全", ["促进经济社会可持续发展"], (some "根据《中华人民共和国水污染防治法》、《中华人民共和国水法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_0d76753d5ac8_1 (e : Evidence) :
    review check_0d76753d5ac8_1 e = .allSupported ↔ aligned check_0d76753d5ac8_1 e :=
  allSupported_iff check_0d76753d5ac8_1 e
example : tests check_0d76753d5ac8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第一条（节选）　为了保护和改善大气环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国大气污染防治法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c35d5f74b45e_1 : Rule :=
  ⟨"保护和改善大气环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国大气污染防治法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_c35d5f74b45e_1 (e : Evidence) :
    review check_c35d5f74b45e_1 e = .allSupported ↔ aligned check_c35d5f74b45e_1 e :=
  allSupported_iff check_c35d5f74b45e_1 e
example : tests check_c35d5f74b45e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第一条（节选）　为了保障失业人员的基本生活，促进其再就业，根据国务院《失业保险条例》，结合我省实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_3aadb7c6210c_1 : Rule :=
  ⟨"保障失业人员的基本生活", "促进其再就业", [], (some "根据国务院《失业保险条例》"), (some "结合我省实际情况")⟩
theorem rule_3aadb7c6210c_1 (e : Evidence) :
    review check_3aadb7c6210c_1 e = .allSupported ↔ aligned check_3aadb7c6210c_1 e :=
  allSupported_iff check_3aadb7c6210c_1 e
example : tests check_3aadb7c6210c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第一条（节选）　为了促进和保障学前教育健康发展，提高学前教育质量，根据《中华人民共和国教育法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c9f258317277_1 : Rule :=
  ⟨"促进和保障学前教育健康发展", "提高学前教育质量", [], (some "根据《中华人民共和国教育法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_c9f258317277_1 (e : Evidence) :
    review check_c9f258317277_1 e = .allSupported ↔ aligned check_c9f258317277_1 e :=
  allSupported_iff check_c9f258317277_1 e
example : tests check_c9f258317277_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第一条（节选）　为了加强学校安全管理，预防和处理学校安全事故，保护学生的安全，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_343cf70ce6f5_1 : Rule :=
  ⟨"加强学校安全管理", "预防和处理学校安全事故", ["保护学生的安全"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_343cf70ce6f5_1 (e : Evidence) :
    review check_343cf70ce6f5_1 e = .allSupported ↔ aligned check_343cf70ce6f5_1 e :=
  allSupported_iff check_343cf70ce6f5_1 e
example : tests check_343cf70ce6f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc112a34703f_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bc112a34703f_1 (e : Evidence) :
    review check_bc112a34703f_1 e = .allSupported ↔ aligned check_bc112a34703f_1 e :=
  allSupported_iff check_bc112a34703f_1 e
example : tests check_bc112a34703f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据国务院《宗教事务条例》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_882c7199b59d_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据国务院《宗教事务条例》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_882c7199b59d_1 (e : Evidence) :
    review check_882c7199b59d_1 e = .allSupported ↔ aligned check_882c7199b59d_1 e :=
  allSupported_iff check_882c7199b59d_1 e
example : tests check_882c7199b59d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第一条（节选）　为了贯彻男女平等的基本国策，保障妇女的合法权益，根据《中华人民共和国妇女权益保障法》和有关法律、法规，结合我省实际，制定本规定。
并列立法目的与制定依据
-/
def check_41c4ef9adeeb_1 : Rule :=
  ⟨"贯彻男女平等的基本国策", "保障妇女的合法权益", [], (some "根据《中华人民共和国妇女权益保障法》和有关法律、法规"), (some "结合我省实际")⟩
theorem rule_41c4ef9adeeb_1 (e : Evidence) :
    review check_41c4ef9adeeb_1 e = .allSupported ↔ aligned check_41c4ef9adeeb_1 e :=
  allSupported_iff check_41c4ef9adeeb_1 e
example : tests check_41c4ef9adeeb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第一条（节选）　为了贯彻《中华人民共和国教师法》，保障教师的合法权益，加强教师队伍建设，促进教育事业的发展，结合我省实际，制定本规定。
并列立法目的及地方背景
-/
def check_1f943f699e04_1 : Rule :=
  ⟨"贯彻《中华人民共和国教师法》", "保障教师的合法权益", ["加强教师队伍建设", "促进教育事业的发展"], none, (some "结合我省实际")⟩
theorem rule_1f943f699e04_1 (e : Evidence) :
    review check_1f943f699e04_1 e = .allSupported ↔ aligned check_1f943f699e04_1 e :=
  allSupported_iff check_1f943f699e04_1 e
example : tests check_1f943f699e04_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第一条（节选）　为了保护人的生命和健康，发扬人道主义精神，促进和平进步事业，根据《中华人民共和国红十字会法》（以下简称《红十字会法》），结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_1a986b50da23_1 : Rule :=
  ⟨"保护人的生命和健康", "发扬人道主义精神", ["促进和平进步事业"], (some "根据《中华人民共和国红十字会法》（以下简称《红十字会法》）"), (some "结合本省实际")⟩
theorem rule_1a986b50da23_1 (e : Evidence) :
    review check_1a986b50da23_1 e = .allSupported ↔ aligned check_1a986b50da23_1 e :=
  allSupported_iff check_1a986b50da23_1 e
example : tests check_1a986b50da23_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第一条（节选）　为了促进就业，实现经济发展与扩大就业相协调，保障和改善民生，维护社会和谐稳定，根据《中华人民共和国就业促进法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_baf4a6cf44c1_1 : Rule :=
  ⟨"促进就业", "实现经济发展与扩大就业相协调", ["保障和改善民生", "维护社会和谐稳定"], (some "根据《中华人民共和国就业促进法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_baf4a6cf44c1_1 (e : Evidence) :
    review check_baf4a6cf44c1_1 e = .allSupported ↔ aligned check_baf4a6cf44c1_1 e :=
  allSupported_iff check_baf4a6cf44c1_1 e
example : tests check_baf4a6cf44c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第一条（节选）　为加强市政公用设施管理，充分发挥市政公用设施功能，保障城市生产和人民生活，促进经济和社会发展，制定本条例。
并列立法目的分项核对
-/
def check_af4bfef039e4_1 : Rule :=
  ⟨"加强市政公用设施管理", "充分发挥市政公用设施功能", ["保障城市生产和人民生活", "促进经济和社会发展"], none, none⟩
theorem rule_af4bfef039e4_1 (e : Evidence) :
    review check_af4bfef039e4_1 e = .allSupported ↔ aligned check_af4bfef039e4_1 e :=
  allSupported_iff check_af4bfef039e4_1 e
example : tests check_af4bfef039e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .allSupported, .allSupported] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第一条（节选）　为加强建设工程质量监督管理，明确工程质量责任，保护从事建设工程活动各方及使用者的合法权益，依据国家有关法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_9b8b0c46fd08_1 : Rule :=
  ⟨"加强建设工程质量监督管理", "明确工程质量责任", ["保护从事建设工程活动各方及使用者的合法权益"], (some "依据国家有关法律、法规"), none⟩
theorem rule_9b8b0c46fd08_1 (e : Evidence) :
    review check_9b8b0c46fd08_1 e = .allSupported ↔ aligned check_9b8b0c46fd08_1 e :=
  allSupported_iff check_9b8b0c46fd08_1 e
example : tests check_9b8b0c46fd08_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第一条（节选）　为了加强开发区建设，规范开发区管理服务，促进开发区体制机制创新，发挥开发区在地方经济社会发展中的引领、示范和带动作用，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_520b224087ac_1 : Rule :=
  ⟨"加强开发区建设", "规范开发区管理服务", ["促进开发区体制机制创新", "发挥开发区在地方经济社会发展中的引领、示范和带动作用"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_520b224087ac_1 (e : Evidence) :
    review check_520b224087ac_1 e = .allSupported ↔ aligned check_520b224087ac_1 e :=
  allSupported_iff check_520b224087ac_1 e
example : tests check_520b224087ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织和志愿服务对象的合法权益，推动志愿服务事业健康有序发展，倡导奉献、友爱、互助、进步的志愿服务精神，培育和践行社会主义核心价值观，促进社会文明进步，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_64cbf5323ab4_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织和志愿服务对象的合法权益", "推动志愿服务事业健康有序发展", ["倡导奉献、友爱、互助、进步的志愿服务精神", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_64cbf5323ab4_1 (e : Evidence) :
    review check_64cbf5323ab4_1 e = .allSupported ↔ aligned check_64cbf5323ab4_1 e :=
  allSupported_iff check_64cbf5323ab4_1 e
example : tests check_64cbf5323ab4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第一条（节选）　为了维护技术市场秩序，促进科技进步和经济发展，根据有关法律、法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7edd109c8392_1 : Rule :=
  ⟨"维护技术市场秩序", "促进科技进步和经济发展", [], (some "根据有关法律、法规"), (some "结合我省实际")⟩
theorem rule_7edd109c8392_1 (e : Evidence) :
    review check_7edd109c8392_1 e = .allSupported ↔ aligned check_7edd109c8392_1 e :=
  allSupported_iff check_7edd109c8392_1 e
example : tests check_7edd109c8392_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第一条（节选）　为了保障散居少数民族的合法权益，促进散居少数民族经济和社会事业发展，根据有关法律、法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9c78eff26d9c_1 : Rule :=
  ⟨"保障散居少数民族的合法权益", "促进散居少数民族经济和社会事业发展", [], (some "根据有关法律、法规"), (some "结合我省实际")⟩
theorem rule_9c78eff26d9c_1 (e : Evidence) :
    review check_9c78eff26d9c_1 e = .allSupported ↔ aligned check_9c78eff26d9c_1 e :=
  allSupported_iff check_9c78eff26d9c_1 e
example : tests check_9c78eff26d9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第一条（节选）　为了加强对文化市场的管理，保护文化市场经营者和消费者的合法权益，繁荣社会主义文化市场，满足社会文化生活需要，促进社会主义精神文明建设，根据有关法律、法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_808fd3eea8c1_1 : Rule :=
  ⟨"加强对文化市场的管理", "保护文化市场经营者和消费者的合法权益", ["繁荣社会主义文化市场", "满足社会文化生活需要", "促进社会主义精神文明建设"], (some "根据有关法律、法规"), (some "结合我省实际")⟩
theorem rule_808fd3eea8c1_1 (e : Evidence) :
    review check_808fd3eea8c1_1 e = .allSupported ↔ aligned check_808fd3eea8c1_1 e :=
  allSupported_iff check_808fd3eea8c1_1 e
example : tests check_808fd3eea8c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第一条（节选）　为了保障旅游者和旅游经营者的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_590508e1bd80_1 : Rule :=
  ⟨"保障旅游者和旅游经营者的合法权益", "规范旅游市场秩序", ["保护和合理利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_590508e1bd80_1 (e : Evidence) :
    review check_590508e1bd80_1 e = .allSupported ↔ aligned check_590508e1bd80_1 e :=
  allSupported_iff check_590508e1bd80_1 e
example : tests check_590508e1bd80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第一条（节选）　为了防治机动车污染，保护和改善大气环境，保障人体健康，促进社会、经济、环境的协调发展，根据《中华人民共和国大气污染防治法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d77b392756f_1 : Rule :=
  ⟨"防治机动车污染", "保护和改善大气环境", ["保障人体健康", "促进社会、经济、环境的协调发展"], (some "根据《中华人民共和国大气污染防治法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_0d77b392756f_1 (e : Evidence) :
    review check_0d77b392756f_1 e = .allSupported ↔ aligned check_0d77b392756f_1 e :=
  allSupported_iff check_0d77b392756f_1 e
example : tests check_0d77b392756f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第一条（节选）　为了规范村民委员会选举工作，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》，结合我省实际，制定本办法。
并列立法目的与制定依据
-/
def check_444f7ceef8f3_1 : Rule :=
  ⟨"规范村民委员会选举工作", "保障村民依法行使民主权利", [], (some "根据《中华人民共和国村民委员会组织法》"), (some "结合我省实际")⟩
theorem rule_444f7ceef8f3_1 (e : Evidence) :
    review check_444f7ceef8f3_1 e = .allSupported ↔ aligned check_444f7ceef8f3_1 e :=
  allSupported_iff check_444f7ceef8f3_1 e
example : tests check_444f7ceef8f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，服务经济社会高质量发展，根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d721387f8041_1 : Rule :=
  ⟨"加强档案管理", "规范档案收集、整理工作", ["有效保护和利用档案", "提高档案信息化建设水平", "服务经济社会高质量发展"], (some "根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_d721387f8041_1 (e : Evidence) :
    review check_d721387f8041_1 e = .allSupported ↔ aligned check_d721387f8041_1 e :=
  allSupported_iff check_d721387f8041_1 e
example : tests check_d721387f8041_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第一条（节选）　为保障母亲和婴儿健康，提高出生人口素质，根据《中华人民共和国母婴保健法》（以下简称《母婴保健法》），结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4c371b8f299_1 : Rule :=
  ⟨"保障母亲和婴儿健康", "提高出生人口素质", [], (some "根据《中华人民共和国母婴保健法》（以下简称《母婴保健法》）"), (some "结合我省实际")⟩
theorem rule_e4c371b8f299_1 (e : Evidence) :
    review check_e4c371b8f299_1 e = .allSupported ↔ aligned check_e4c371b8f299_1 e :=
  allSupported_iff check_e4c371b8f299_1 e
example : tests check_e4c371b8f299_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第一条（节选）　为促进和引导我省民办教育事业的健康发展，维护民办学校及其教职工和受教育者的合法权益，根据《中华人民共和国民办教育促进法》和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_91b213a26f54_1 : Rule :=
  ⟨"促进和引导我省民办教育事业的健康发展", "维护民办学校及其教职工和受教育者的合法权益", [], (some "根据《中华人民共和国民办教育促进法》和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_91b213a26f54_1 (e : Evidence) :
    review check_91b213a26f54_1 e = .allSupported ↔ aligned check_91b213a26f54_1 e :=
  allSupported_iff check_91b213a26f54_1 e
example : tests check_91b213a26f54_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第一条（节选）　为了加强水利工程管理，保障水利工程安全与正常运行，发挥水利工程功能和效益，促进生态文明建设，根据《中华人民共和国水法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e757a629462_1 : Rule :=
  ⟨"加强水利工程管理", "保障水利工程安全与正常运行", ["发挥水利工程功能和效益", "促进生态文明建设"], (some "根据《中华人民共和国水法》等法律法规"), (some "结合本省实际")⟩
theorem rule_9e757a629462_1 (e : Evidence) :
    review check_9e757a629462_1 e = .allSupported ↔ aligned check_9e757a629462_1 e :=
  allSupported_iff check_9e757a629462_1 e
example : tests check_9e757a629462_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第一条（节选）　为了预防和治理水土流失，改善生态环境，促进生态文明建设，保障经济社会可持续发展，根据《中华人民共和国水土保持法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f7223c0aa50d_1 : Rule :=
  ⟨"预防和治理水土流失", "改善生态环境", ["促进生态文明建设", "保障经济社会可持续发展"], (some "根据《中华人民共和国水土保持法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_f7223c0aa50d_1 (e : Evidence) :
    review check_f7223c0aa50d_1 e = .allSupported ↔ aligned check_f7223c0aa50d_1 e :=
  allSupported_iff check_f7223c0aa50d_1 e
example : tests check_f7223c0aa50d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第一条（节选）　为了防治水污染，保护和改善本省水环境质量，保障饮用水安全，维护公众健康，促进经济社会全面协调可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_759fe2726129_1 : Rule :=
  ⟨"防治水污染", "保护和改善本省水环境质量", ["保障饮用水安全", "维护公众健康", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_759fe2726129_1 (e : Evidence) :
    review check_759fe2726129_1 e = .allSupported ↔ aligned check_759fe2726129_1 e :=
  allSupported_iff check_759fe2726129_1 e
example : tests check_759fe2726129_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第一条（节选）　为了落实河长湖长制，加强河湖管理、保护和治理，推进生态文明建设，根据《中华人民共和国水污染防治法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a4039624d036_1 : Rule :=
  ⟨"落实河长湖长制", "加强河湖管理、保护和治理", ["推进生态文明建设"], (some "根据《中华人民共和国水污染防治法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_a4039624d036_1 (e : Evidence) :
    review check_a4039624d036_1 e = .allSupported ↔ aligned check_a4039624d036_1 e :=
  allSupported_iff check_a4039624d036_1 e
example : tests check_a4039624d036_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第一条（节选）　为了保障经济困难的公民和特殊案件当事人获得必要的法律服务，促进和规范法律援助工作，维护社会公平正义，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d78b7c20544_1 : Rule :=
  ⟨"保障经济困难的公民和特殊案件当事人获得必要的法律服务", "促进和规范法律援助工作", ["维护社会公平正义"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_0d78b7c20544_1 (e : Evidence) :
    review check_0d78b7c20544_1 e = .allSupported ↔ aligned check_0d78b7c20544_1 e :=
  allSupported_iff check_0d78b7c20544_1 e
example : tests check_0d78b7c20544_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第一条（节选）　为加强流动人口管理，维护我省社会秩序，促进经济发展，根据有关法律法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b3c01b660b25_1 : Rule :=
  ⟨"加强流动人口管理", "维护我省社会秩序", ["促进经济发展"], (some "根据有关法律法规"), (some "结合我省实际")⟩
theorem rule_b3c01b660b25_1 (e : Evidence) :
    review check_b3c01b660b25_1 e = .allSupported ↔ aligned check_b3c01b660b25_1 e :=
  allSupported_iff check_b3c01b660b25_1 e
example : tests check_b3c01b660b25_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第一条（节选）　为了加强海洋渔业船舶安全管理，预防船舶安全生产事故，保障海洋渔业生产者人身和财产安全，促进海洋渔业高质量发展，根据《中华人民共和国渔业法》、《中华人民共和国安全生产法》、《中华人民共和国海上交通安全法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5b40b9fb44f8_1 : Rule :=
  ⟨"加强海洋渔业船舶安全管理", "预防船舶安全生产事故", ["保障海洋渔业生产者人身和财产安全", "促进海洋渔业高质量发展"], (some "根据《中华人民共和国渔业法》、《中华人民共和国安全生产法》、《中华人民共和国海上交通安全法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_5b40b9fb44f8_1 (e : Evidence) :
    review check_5b40b9fb44f8_1 e = .allSupported ↔ aligned check_5b40b9fb44f8_1 e :=
  allSupported_iff check_5b40b9fb44f8_1 e
example : tests check_5b40b9fb44f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第一条（节选）　为了保护消费者的合法权益，维护社会公平和市场经济秩序，促进社会主义市场经济健康发展，根据《中华人民共和国消费者权益保护法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a9adcfda7c8_1 : Rule :=
  ⟨"保护消费者的合法权益", "维护社会公平和市场经济秩序", ["促进社会主义市场经济健康发展"], (some "根据《中华人民共和国消费者权益保护法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_7a9adcfda7c8_1 (e : Evidence) :
    review check_7a9adcfda7c8_1 e = .allSupported ↔ aligned check_7a9adcfda7c8_1 e :=
  allSupported_iff check_7a9adcfda7c8_1 e
example : tests check_7a9adcfda7c8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7de84bb45287_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_7de84bb45287_1 (e : Evidence) :
    review check_7de84bb45287_1 e = .allSupported ↔ aligned check_7de84bb45287_1 e :=
  allSupported_iff check_7de84bb45287_1 e
example : tests check_7de84bb45287_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第一条（节选）　为加强渔业船舶监督检验管理，保障渔业船舶的安全航行、作业和人身财产安全，防止水域环境污染，制定本条例。
并列立法目的分项核对
-/
def check_31a9e93aeb2b_1 : Rule :=
  ⟨"加强渔业船舶监督检验管理", "保障渔业船舶的安全航行、作业和人身财产安全", ["防止水域环境污染"], none, none⟩
theorem rule_31a9e93aeb2b_1 (e : Evidence) :
    review check_31a9e93aeb2b_1 e = .allSupported ↔ aligned check_31a9e93aeb2b_1 e :=
  allSupported_iff check_31a9e93aeb2b_1 e
example : tests check_31a9e93aeb2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .allSupported, .allSupported] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第一条（节选）　为加强渔港管理，维护渔港功能，保护渔港设施，加快渔港建设，防止渔港水域污染，促进渔业生产的持续发展，根据《中华人民共和国海上交通安全法》及有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6749f98a0a72_1 : Rule :=
  ⟨"加强渔港管理", "维护渔港功能", ["保护渔港设施", "加快渔港建设", "防止渔港水域污染", "促进渔业生产的持续发展"], (some "根据《中华人民共和国海上交通安全法》及有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_6749f98a0a72_1 (e : Evidence) :
    review check_6749f98a0a72_1 e = .allSupported ↔ aligned check_6749f98a0a72_1 e :=
  allSupported_iff check_6749f98a0a72_1 e
example : tests check_6749f98a0a72_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第一条（节选）　为加强爱国卫生工作，提高城乡整体卫生水平，保障公民健康，促进社会主义精神文明和物质文明建设，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e67428e3329d_1 : Rule :=
  ⟨"加强爱国卫生工作", "提高城乡整体卫生水平", ["保障公民健康", "促进社会主义精神文明和物质文明建设"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_e67428e3329d_1 (e : Evidence) :
    review check_e67428e3329d_1 e = .allSupported ↔ aligned check_e67428e3329d_1 e :=
  allSupported_iff check_e67428e3329d_1 e
example : tests check_e67428e3329d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
原文节选
第一条（节选）　为了加强牛河梁遗址的保护、管理、研究和利用，推进中华文明探源工程，传承弘扬优秀历史文化，根据《中华人民共和国文物保护法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d324779ffc9_1 : Rule :=
  ⟨"加强牛河梁遗址的保护、管理、研究和利用", "推进中华文明探源工程", ["传承弘扬优秀历史文化"], (some "根据《中华人民共和国文物保护法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_0d324779ffc9_1 (e : Evidence) :
    review check_0d324779ffc9_1 e = .allSupported ↔ aligned check_0d324779ffc9_1 e :=
  allSupported_iff check_0d324779ffc9_1 e
example : tests check_0d324779ffc9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造和谐有序的生活和工作环境，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c717c743a0b1_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造和谐有序的生活和工作环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规"), (some "结合本省实际")⟩
theorem rule_c717c743a0b1_1 (e : Evidence) :
    review check_c717c743a0b1_1 e = .allSupported ↔ aligned check_c717c743a0b1_1 e :=
  allSupported_iff check_c717c743a0b1_1 e
example : tests check_c717c743a0b1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第一条（节选）　为了保障生活饮用水卫生安全，提高人民健康水平，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cbdfd8f27e8b_1 : Rule :=
  ⟨"保障生活饮用水卫生安全", "提高人民健康水平", [], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_cbdfd8f27e8b_1 (e : Evidence) :
    review check_cbdfd8f27e8b_1 e = .allSupported ↔ aligned check_cbdfd8f27e8b_1 e :=
  allSupported_iff check_cbdfd8f27e8b_1 e
example : tests check_cbdfd8f27e8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第一条（节选）　为了规范电信市场秩序，维护电信用户和电信业务经营者的合法权益，保障电信网络和信息的安全，促进电信业的健康发展，根据《中华人民共和国电信条例》（以下简称《国家电信条例》）和有关法律法规的规定，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d7c453eee350_1 : Rule :=
  ⟨"规范电信市场秩序", "维护电信用户和电信业务经营者的合法权益", ["保障电信网络和信息的安全", "促进电信业的健康发展"], (some "根据《中华人民共和国电信条例》（以下简称《国家电信条例》）和有关法律法规的规定"), (some "结合我省实际")⟩
theorem rule_d7c453eee350_1 (e : Evidence) :
    review check_d7c453eee350_1 e = .allSupported ↔ aligned check_d7c453eee350_1 e :=
  allSupported_iff check_d7c453eee350_1 e
example : tests check_d7c453eee350_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第一条（节选）　为了加强电力设施保护，保障电力安全有序运行，维护社会公共安全和公共利益，促进经济社会可持续发展，根据《中华人民共和国电力法》、《电力设施保护条例》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_28c7987d7db7_1 : Rule :=
  ⟨"加强电力设施保护", "保障电力安全有序运行", ["维护社会公共安全和公共利益", "促进经济社会可持续发展"], (some "根据《中华人民共和国电力法》、《电力设施保护条例》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_28c7987d7db7_1 (e : Evidence) :
    review check_28c7987d7db7_1 e = .allSupported ↔ aligned check_28c7987d7db7_1 e :=
  allSupported_iff check_28c7987d7db7_1 e
example : tests check_28c7987d7db7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5f1bc90fe6c_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e5f1bc90fe6c_1 (e : Evidence) :
    review check_e5f1bc90fe6c_1 e = .allSupported ↔ aligned check_e5f1bc90fe6c_1 e :=
  allSupported_iff check_e5f1bc90fe6c_1 e
example : tests check_e5f1bc90fe6c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第一条（节选）　为了保障畜禽产品质量安全，维护公众健康，促进畜牧业健康发展，根据《中华人民共和国农产品质量安全法》等法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_95a90ad40c50_1 : Rule :=
  ⟨"保障畜禽产品质量安全", "维护公众健康", ["促进畜牧业健康发展"], (some "根据《中华人民共和国农产品质量安全法》等法律法规"), (some "结合本省实际")⟩
theorem rule_95a90ad40c50_1 (e : Evidence) :
    review check_95a90ad40c50_1 e = .allSupported ↔ aligned check_95a90ad40c50_1 e :=
  allSupported_iff check_95a90ad40c50_1 e
example : tests check_95a90ad40c50_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第一条（节选）　为了加强畜禽屠宰管理，保证畜禽产品质量安全，保障公民身体健康，根据《生猪屠宰管理条例》和国家其他有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7178334f4ab_1 : Rule :=
  ⟨"加强畜禽屠宰管理", "保证畜禽产品质量安全", ["保障公民身体健康"], (some "根据《生猪屠宰管理条例》和国家其他有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c7178334f4ab_1 (e : Evidence) :
    review check_c7178334f4ab_1 e = .allSupported ↔ aligned check_c7178334f4ab_1 e :=
  allSupported_iff check_c7178334f4ab_1 e
example : tests check_c7178334f4ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第一条（节选）　为了规范矛盾纠纷多元预防化解工作，保护人民群众合法权益，维护社会和谐稳定，推进社会治理体系和治理能力现代化，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6eb7027b236e_1 : Rule :=
  ⟨"规范矛盾纠纷多元预防化解工作", "保护人民群众合法权益", ["维护社会和谐稳定", "推进社会治理体系和治理能力现代化"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_6eb7027b236e_1 (e : Evidence) :
    review check_6eb7027b236e_1 e = .allSupported ↔ aligned check_6eb7027b236e_1 e :=
  allSupported_iff check_6eb7027b236e_1 e
example : tests check_6eb7027b236e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第一条（节选）　为了加强知识产权保护，营造尊重知识价值、公平竞争的营商环境，激发创新活力，推动高质量发展，根据有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_250f920bf3a6_1 : Rule :=
  ⟨"加强知识产权保护", "营造尊重知识价值、公平竞争的营商环境", ["激发创新活力", "推动高质量发展"], (some "根据有关法律、法规"), (some "结合本省实际")⟩
theorem rule_250f920bf3a6_1 (e : Evidence) :
    review check_250f920bf3a6_1 e = .allSupported ↔ aligned check_250f920bf3a6_1 e :=
  allSupported_iff check_250f920bf3a6_1 e
example : tests check_250f920bf3a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第一条（节选）　为了防治石油勘探开发污染环境，维护生态安全，促进经济社会的可持续发展，根据国家有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3003a132e844_1 : Rule :=
  ⟨"防治石油勘探开发污染环境", "维护生态安全", ["促进经济社会的可持续发展"], (some "根据国家有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_3003a132e844_1 (e : Evidence) :
    review check_3003a132e844_1 e = .allSupported ↔ aligned check_3003a132e844_1 e :=
  allSupported_iff check_3003a132e844_1 e
example : tests check_3003a132e844_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第一条（节选）　为有效保护、合理开发和综合利用矿产资源，实现可持续发展战略，促进本省矿业的发展，根据《中华人民共和国矿产资源法》（以下简称《矿产资源法》），结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4d35f96b8c0c_1 : Rule :=
  ⟨"有效保护、合理开发和综合利用矿产资源", "实现可持续发展战略", ["促进本省矿业的发展"], (some "根据《中华人民共和国矿产资源法》（以下简称《矿产资源法》）"), (some "结合本省实际")⟩
theorem rule_4d35f96b8c0c_1 (e : Evidence) :
    review check_4d35f96b8c0c_1 e = .allSupported ↔ aligned check_4d35f96b8c0c_1 e :=
  allSupported_iff check_4d35f96b8c0c_1 e
example : tests check_4d35f96b8c0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第一条（节选）　为了加强矿山综合治理，促进矿产资源有序开发利用、推动生态环境保护和经济社会协调发展，根据《中华人民共和国矿产资源法》《中华人民共和国安全生产法》《中华人民共和国环境保护法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_df5549b40c7b_1 : Rule :=
  ⟨"加强矿山综合治理", "促进矿产资源有序开发利用、推动生态环境保护和经济社会协调发展", [], (some "根据《中华人民共和国矿产资源法》《中华人民共和国安全生产法》《中华人民共和国环境保护法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_df5549b40c7b_1 (e : Evidence) :
    review check_df5549b40c7b_1 e = .allSupported ↔ aligned check_df5549b40c7b_1 e :=
  allSupported_iff check_df5549b40c7b_1 e
example : tests check_df5549b40c7b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第一条（节选）　为规范社会信用管理，保障信用主体合法权益，推进社会信用体系建设，根据有关法律、行政法规和国家有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3605e77d032a_1 : Rule :=
  ⟨"规范社会信用管理", "保障信用主体合法权益", ["推进社会信用体系建设"], (some "根据有关法律、行政法规和国家有关规定"), (some "结合本省实际")⟩
theorem rule_3605e77d032a_1 (e : Evidence) :
    review check_3605e77d032a_1 e = .allSupported ↔ aligned check_3605e77d032a_1 e :=
  allSupported_iff check_3605e77d032a_1 e
example : tests check_3605e77d032a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第一条（节选）　为了贯彻新发展理念，加快实施创新驱动发展战略，激发创新活力，建设高水平创新型省份，根据有关法律法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cb127f765c1_1 : Rule :=
  ⟨"贯彻新发展理念", "加快实施创新驱动发展战略", ["激发创新活力", "建设高水平创新型省份"], (some "根据有关法律法规"), (some "结合本省实际")⟩
theorem rule_7cb127f765c1_1 (e : Evidence) :
    review check_7cb127f765c1_1 e = .allSupported ↔ aligned check_7cb127f765c1_1 e :=
  allSupported_iff check_7cb127f765c1_1 e
example : tests check_7cb127f765c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第一条（节选）　为了规范突发事件应对活动，提高处置突发事件的效能，根据《中华人民共和国突发事件应对法》等有关法律、法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d8ce8b1f2201_1 : Rule :=
  ⟨"规范突发事件应对活动", "提高处置突发事件的效能", [], (some "根据《中华人民共和国突发事件应对法》等有关法律、法规"), (some "结合我省实际")⟩
theorem rule_d8ce8b1f2201_1 (e : Evidence) :
    review check_d8ce8b1f2201_1 e = .allSupported ↔ aligned check_d8ce8b1f2201_1 e :=
  allSupported_iff check_d8ce8b1f2201_1 e
example : tests check_d8ce8b1f2201_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第一条（节选）　为了贯彻绿色发展理念，推进绿色建筑现代化、集约化、区域化发展，加快建筑业供给侧结构性改革，促进资源节约利用，改善人居环境，根据《中华人民共和国建筑法》《中华人民共和国节约能源法》、国务院《民用建筑节能条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bed2fa4b6c06_1 : Rule :=
  ⟨"贯彻绿色发展理念", "推进绿色建筑现代化、集约化、区域化发展", ["加快建筑业供给侧结构性改革", "促进资源节约利用", "改善人居环境"], (some "根据《中华人民共和国建筑法》《中华人民共和国节约能源法》、国务院《民用建筑节能条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bed2fa4b6c06_1 (e : Evidence) :
    review check_bed2fa4b6c06_1 e = .allSupported ↔ aligned check_bed2fa4b6c06_1 e :=
  allSupported_iff check_bed2fa4b6c06_1 e
example : tests check_bed2fa4b6c06_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第一条（节选）　为了推动职业教育高质量发展，构建职普融通、产教融合的现代职业教育体系，提高劳动者素质和技术技能水平，促进就业创业，建设教育强省、科技强省、人才强省和技能型社会，根据《中华人民共和国职业教育法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b0b24fbeb586_1 : Rule :=
  ⟨"推动职业教育高质量发展", "构建职普融通、产教融合的现代职业教育体系", ["提高劳动者素质和技术技能水平", "促进就业创业", "建设教育强省、科技强省、人才强省和技能型社会"], (some "根据《中华人民共和国职业教育法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b0b24fbeb586_1 (e : Evidence) :
    review check_b0b24fbeb586_1 e = .allSupported ↔ aligned check_b0b24fbeb586_1 e :=
  allSupported_iff check_b0b24fbeb586_1 e
example : tests check_b0b24fbeb586_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第一条（节选）　为了保障职工的合法权益，构建和维护和谐稳定的劳动关系，根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国工会法》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c9a21e0286c_1 : Rule :=
  ⟨"保障职工的合法权益", "构建和维护和谐稳定的劳动关系", [], (some "根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国工会法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_8c9a21e0286c_1 (e : Evidence) :
    review check_8c9a21e0286c_1 e = .allSupported ↔ aligned check_8c9a21e0286c_1 e :=
  allSupported_iff check_8c9a21e0286c_1 e
example : tests check_8c9a21e0286c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第一条（节选）　为了推动全社会节约用水，提高用水效率，促进经济社会可持续发展，根据《中华人民共和国水法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_cb89febb3c18_1 : Rule :=
  ⟨"推动全社会节约用水", "提高用水效率", ["促进经济社会可持续发展"], (some "根据《中华人民共和国水法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_cb89febb3c18_1 (e : Evidence) :
    review check_cb89febb3c18_1 e = .allSupported ↔ aligned check_cb89febb3c18_1 e :=
  allSupported_iff check_cb89febb3c18_1 e
example : tests check_cb89febb3c18_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第一条（节选）　为了推进全社会节约能源，提高能源利用效率和经济效益，实现可持续发展，建设节约型社会，满足人民生活需要，根据《中华人民共和国节约能源法》等法律、法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4aae65160395_1 : Rule :=
  ⟨"推进全社会节约能源", "提高能源利用效率和经济效益", ["实现可持续发展", "建设节约型社会", "满足人民生活需要"], (some "根据《中华人民共和国节约能源法》等法律、法规"), (some "结合我省实际")⟩
theorem rule_4aae65160395_1 (e : Evidence) :
    review check_4aae65160395_1 e = .allSupported ↔ aligned check_4aae65160395_1 e :=
  allSupported_iff check_4aae65160395_1 e
example : tests check_4aae65160395_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第一条（节选）　为了保护计算机信息系统安全，保障公民、法人和其他组织的合法权益，维护国家安全、社会秩序和公共利益，促进计算机应用和信息化建设的健康发展，根据《中华人民共和国计算机信息系统安全保护条例》等有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f66d40c6aacc_1 : Rule :=
  ⟨"保护计算机信息系统安全", "保障公民、法人和其他组织的合法权益", ["维护国家安全、社会秩序和公共利益", "促进计算机应用和信息化建设的健康发展"], (some "根据《中华人民共和国计算机信息系统安全保护条例》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_f66d40c6aacc_1 (e : Evidence) :
    review check_f66d40c6aacc_1 e = .allSupported ↔ aligned check_f66d40c6aacc_1 e :=
  allSupported_iff check_f66d40c6aacc_1 e
example : tests check_f66d40c6aacc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第一条（节选）　为加强计量监督管理，保障国家计量单位制的统一和量值的准确可靠，保护用户、消费者和经营者的合法权益，维护社会经济秩序，促进国民经济发展和社会进步，根据国家有关法律法规的规定，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f7b27afeea21_1 : Rule :=
  ⟨"加强计量监督管理", "保障国家计量单位制的统一和量值的准确可靠", ["保护用户、消费者和经营者的合法权益", "维护社会经济秩序", "促进国民经济发展和社会进步"], (some "根据国家有关法律法规的规定"), (some "结合我省实际")⟩
theorem rule_f7b27afeea21_1 (e : Evidence) :
    review check_f7b27afeea21_1 e = .allSupported ↔ aligned check_f7b27afeea21_1 e :=
  allSupported_iff check_f7b27afeea21_1 e
example : tests check_f7b27afeea21_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第一条（节选）　为了加强财政监督，规范财政管理，提高财政资金使用效益，维护财经秩序，根据《中华人民共和国预算法》《中华人民共和国会计法》《财政违法行为处罚处分条例》等有关法律、法规，结合我省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3a5c9980dd4d_1 : Rule :=
  ⟨"加强财政监督", "规范财政管理", ["提高财政资金使用效益", "维护财经秩序"], (some "根据《中华人民共和国预算法》《中华人民共和国会计法》《财政违法行为处罚处分条例》等有关法律、法规"), (some "结合我省实际")⟩
theorem rule_3a5c9980dd4d_1 (e : Evidence) :
    review check_3a5c9980dd4d_1 e = .allSupported ↔ aligned check_3a5c9980dd4d_1 e :=
  allSupported_iff check_3a5c9980dd4d_1 e
example : tests check_3a5c9980dd4d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第一条（节选）　为了加强边境、沿海地区边防管理，维护边境、沿海地区的安全稳定，促进经济社会发展，根据《中华人民共和国陆地国界法》等法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_3f707828146f_1 : Rule :=
  ⟨"加强边境、沿海地区边防管理", "维护边境、沿海地区的安全稳定", ["促进经济社会发展"], (some "根据《中华人民共和国陆地国界法》等法律、法规"), (some "结合本省实际")⟩
theorem rule_3f707828146f_1 (e : Evidence) :
    review check_3f707828146f_1 e = .allSupported ↔ aligned check_3f707828146f_1 e :=
  allSupported_iff check_3f707828146f_1 e
example : tests check_3f707828146f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第一条（节选）　为了规范道路交通安全违法行为罚款具体执行标准，促进道路交通安全，根据《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_f9cae2df8ec3_1 : Rule :=
  ⟨"规范道路交通安全违法行为罚款具体执行标准", "促进道路交通安全", [], (some "根据《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》"), (some "结合本省实际")⟩
theorem rule_f9cae2df8ec3_1 (e : Evidence) :
    review check_f9cae2df8ec3_1 e = .allSupported ↔ aligned check_f9cae2df8ec3_1 e :=
  allSupported_iff check_f9cae2df8ec3_1 e
example : tests check_f9cae2df8ec3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输经营者及其服务对象的合法权益，促进道路运输事业的发展，制定本条例。
并列立法目的分项核对
-/
def check_6d5bdf5144eb_1 : Rule :=
  ⟨"维护道路运输市场秩序", "保障道路运输经营者及其服务对象的合法权益", ["促进道路运输事业的发展"], none, none⟩
theorem rule_6d5bdf5144eb_1 (e : Evidence) :
    review check_6d5bdf5144eb_1 e = .allSupported ↔ aligned check_6d5bdf5144eb_1 e :=
  allSupported_iff check_6d5bdf5144eb_1 e
example : tests check_6d5bdf5144eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .allSupported, .allSupported] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第一条（节选）　为了保障邮政普遍服务，加强邮政市场监管，维护邮政通信与信息安全，保护通信自由和通信秘密，保护用户合法权益，促进我省邮政业健康发展，适应经济社会发展和人民生活需要，根据《中华人民共和国邮政法》及有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_d654b16c1caf_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强邮政市场监管", ["维护邮政通信与信息安全", "保护通信自由和通信秘密", "保护用户合法权益", "促进我省邮政业健康发展", "适应经济社会发展和人民生活需要"], (some "根据《中华人民共和国邮政法》及有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_d654b16c1caf_1 (e : Evidence) :
    review check_d654b16c1caf_1 e = .allSupported ↔ aligned check_d654b16c1caf_1 e :=
  allSupported_iff check_d654b16c1caf_1 e
example : tests check_d654b16c1caf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第一条（节选）　为了加强铁路安全管理，保障铁路运输安全和畅通，预防安全事故发生，保护人身安全和财产安全，根据《中华人民共和国铁路法》《铁路安全管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c13638bc8ac_1 : Rule :=
  ⟨"加强铁路安全管理", "保障铁路运输安全和畅通", ["预防安全事故发生", "保护人身安全和财产安全"], (some "根据《中华人民共和国铁路法》《铁路安全管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6c13638bc8ac_1 (e : Evidence) :
    review check_6c13638bc8ac_1 e = .allSupported ↔ aligned check_6c13638bc8ac_1 e :=
  allSupported_iff check_6c13638bc8ac_1 e
example : tests check_6c13638bc8ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强对非物质文化遗产的保护，依据《中华人民共和国非物质文化遗产法》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_2465e5b3a339_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强对非物质文化遗产的保护", [], (some "依据《中华人民共和国非物质文化遗产法》"), (some "结合本省实际")⟩
theorem rule_2465e5b3a339_1 (e : Evidence) :
    review check_2465e5b3a339_1 e = .allSupported ↔ aligned check_2465e5b3a339_1 e :=
  allSupported_iff check_2465e5b3a339_1 e
example : tests check_2465e5b3a339_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第一条（节选）　为了保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_7eb974fe22eb_1 : Rule :=
  ⟨"保证食品安全", "保障公众身体健康和生命安全", [], (some "根据《中华人民共和国食品安全法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_7eb974fe22eb_1 (e : Evidence) :
    review check_7eb974fe22eb_1 e = .allSupported ↔ aligned check_7eb974fe22eb_1 e :=
  allSupported_iff check_7eb974fe22eb_1 e
example : tests check_7eb974fe22eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第一条（节选）　为了加强高速公路管理，保障高速公路安全、畅通和高效运营，发挥高速公路的经济效益和社会效益，制定本条例。
并列立法目的分项核对
-/
def check_8f1a263e830b_1 : Rule :=
  ⟨"加强高速公路管理", "保障高速公路安全、畅通和高效运营", ["发挥高速公路的经济效益和社会效益"], none, none⟩
theorem rule_8f1a263e830b_1 (e : Evidence) :
    review check_8f1a263e830b_1 e = .allSupported ↔ aligned check_8f1a263e830b_1 e :=
  allSupported_iff check_8f1a263e830b_1 e
example : tests check_8f1a263e830b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .allSupported, .allSupported] := by rfl

end LocalLaw.Supplement
