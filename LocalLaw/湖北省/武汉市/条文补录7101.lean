import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第一条（节选）　为了有效保护和合理利用武汉东湖风景名胜资源，加强武汉东湖风景名胜区管理，根据国务院《风景名胜区条例》和《湖北省风景名胜区条例》等有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_423e666bec29_1 : Rule :=
  ⟨"有效保护和合理利用武汉东湖风景名胜资源", "加强武汉东湖风景名胜区管理", [], (some "根据国务院《风景名胜区条例》和《湖北省风景名胜区条例》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_423e666bec29_1 (e : Evidence) :
    review check_423e666bec29_1 e = .allSupported ↔ aligned check_423e666bec29_1 e :=
  allSupported_iff check_423e666bec29_1 e
example : tests check_423e666bec29_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第一条（节选）　为了加强对住房公积金的管理，维护住房公积金所有者的合法权益，促进城镇住房建设，提高居民居住水平，根据国务院《住房公积金管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e181b4e11718_1 : Rule :=
  ⟨"加强对住房公积金的管理", "维护住房公积金所有者的合法权益", ["促进城镇住房建设", "提高居民居住水平"], (some "根据国务院《住房公积金管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e181b4e11718_1 (e : Evidence) :
    review check_e181b4e11718_1 e = .allSupported ↔ aligned check_e181b4e11718_1 e :=
  allSupported_iff check_e181b4e11718_1 e
example : tests check_e181b4e11718_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第一条（节选）　为了加强专利管理，保障专利权人和有关公民、法人及其他组织的合法权益，鼓励发明创造，促进科学技术进步和创新，根据《中华人民共和国专利法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fdfd0380d46d_1 : Rule :=
  ⟨"加强专利管理", "保障专利权人和有关公民、法人及其他组织的合法权益", ["鼓励发明创造", "促进科学技术进步和创新"], (some "根据《中华人民共和国专利法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fdfd0380d46d_1 (e : Evidence) :
    review check_fdfd0380d46d_1 e = .allSupported ↔ aligned check_fdfd0380d46d_1 e :=
  allSupported_iff check_fdfd0380d46d_1 e
example : tests check_fdfd0380d46d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第一条（节选）　为了保障中小学校学生的人身安全，规范学校安全管理，预防和处理学校安全事故，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7833e3d77cd0_1 : Rule :=
  ⟨"保障中小学校学生的人身安全", "规范学校安全管理", ["预防和处理学校安全事故"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_7833e3d77cd0_1 (e : Evidence) :
    review check_7833e3d77cd0_1 e = .allSupported ↔ aligned check_7833e3d77cd0_1 e :=
  allSupported_iff check_7833e3d77cd0_1 e
example : tests check_7833e3d77cd0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第一条（节选）　为了培育和发展人力资源市场，促进人力资源合理流动和优化配置，服务经济社会高质量发展，根据《中华人民共和国就业促进法》、《人力资源市场暂行条例》、《湖北省人力资源市场条例》等法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c217686a9158_1 : Rule :=
  ⟨"培育和发展人力资源市场", "促进人力资源合理流动和优化配置", ["服务经济社会高质量发展"], (some "根据《中华人民共和国就业促进法》、《人力资源市场暂行条例》、《湖北省人力资源市场条例》等法律、法规规定"), (some "结合本市实际")⟩
theorem rule_c217686a9158_1 (e : Evidence) :
    review check_c217686a9158_1 e = .allSupported ↔ aligned check_c217686a9158_1 e :=
  allSupported_iff check_c217686a9158_1 e
example : tests check_c217686a9158_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第一条（节选）　为了规范制定地方性法规活动，提高制定地方性法规质量，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_e5f148387d01_1 : Rule :=
  ⟨"规范制定地方性法规活动", "提高制定地方性法规质量", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》"), (some "结合本市实际")⟩
theorem rule_e5f148387d01_1 (e : Evidence) :
    review check_e5f148387d01_1 e = .allSupported ↔ aligned check_e5f148387d01_1 e :=
  allSupported_iff check_e5f148387d01_1 e
example : tests check_e5f148387d01_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第一条（节选）　为了保护企业和企业经营者的合法权益，优化企业发展环境，激发市场活力和社会创造力，促进高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eea03cf3f952_1 : Rule :=
  ⟨"保护企业和企业经营者的合法权益", "优化企业发展环境", ["激发市场活力和社会创造力", "促进高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_eea03cf3f952_1 (e : Evidence) :
    review check_eea03cf3f952_1 e = .allSupported ↔ aligned check_eea03cf3f952_1 e :=
  allSupported_iff check_eea03cf3f952_1 e
example : tests check_eea03cf3f952_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第一条（节选）　为了发展本市供水事业，保障供水用水安全和质量，维护用户和供水单位的合法权益，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、国务院《城市供水条例》、《湖北省城镇供水条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_91bbf04d9f30_1 : Rule :=
  ⟨"发展本市供水事业", "保障供水用水安全和质量", ["维护用户和供水单位的合法权益"], (some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、国务院《城市供水条例》、《湖北省城镇供水条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_91bbf04d9f30_1 (e : Evidence) :
    review check_91bbf04d9f30_1 e = .allSupported ↔ aligned check_91bbf04d9f30_1 e :=
  allSupported_iff check_91bbf04d9f30_1 e
example : tests check_91bbf04d9f30_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第一条（节选）　为了促进我市科技成果向现实生产力转化，推进科技与经济、社会协调发展，根据《中华人民共和国促进科技成果转化法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce65f8a77d3f_1 : Rule :=
  ⟨"促进我市科技成果向现实生产力转化", "推进科技与经济、社会协调发展", [], (some "根据《中华人民共和国促进科技成果转化法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_ce65f8a77d3f_1 (e : Evidence) :
    review check_ce65f8a77d3f_1 e = .allSupported ↔ aligned check_ce65f8a77d3f_1 e :=
  allSupported_iff check_ce65f8a77d3f_1 e
example : tests check_ce65f8a77d3f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第一条（节选）　为促进本市全民健身活动的开展，满足公民多样化的健身需求，增强公民体质，弘扬社会主义精神文明，根据《中华人民共和国体育法》、国务院《全民健身条例》和《公共文化体育场地设施条例》、《湖北省全民健身条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb68b8c52b37_1 : Rule :=
  ⟨"促进本市全民健身活动的开展", "满足公民多样化的健身需求", ["增强公民体质", "弘扬社会主义精神文明"], (some "根据《中华人民共和国体育法》、国务院《全民健身条例》和《公共文化体育场地设施条例》、《湖北省全民健身条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_bb68b8c52b37_1 (e : Evidence) :
    review check_bb68b8c52b37_1 e = .allSupported ↔ aligned check_bb68b8c52b37_1 e :=
  allSupported_iff check_bb68b8c52b37_1 e
example : tests check_bb68b8c52b37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第一条（节选）　为了积极应对人口老龄化，满足老年人养老服务需求，规范养老服务工作，健全养老服务体系，促进养老服务事业健康发展，根据《中华人民共和国老年人权益保障法》、《湖北省实施〈中华人民共和国老年人权益保障法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_44df46b30abd_1 : Rule :=
  ⟨"积极应对人口老龄化", "满足老年人养老服务需求", ["规范养老服务工作", "健全养老服务体系", "促进养老服务事业健康发展"], (some "根据《中华人民共和国老年人权益保障法》、《湖北省实施〈中华人民共和国老年人权益保障法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_44df46b30abd_1 (e : Evidence) :
    review check_44df46b30abd_1 e = .allSupported ↔ aligned check_44df46b30abd_1 e :=
  allSupported_iff check_44df46b30abd_1 e
example : tests check_44df46b30abd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第一条（节选）　为规范再生资源回收市场管理，节约资源，保护环境，保障公用设施安全，根据国家有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_365204189779_1 : Rule :=
  ⟨"规范再生资源回收市场管理", "节约资源", ["保护环境", "保障公用设施安全"], (some "根据国家有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_365204189779_1 (e : Evidence) :
    review check_365204189779_1 e = .allSupported ↔ aligned check_365204189779_1 e :=
  allSupported_iff check_365204189779_1 e
example : tests check_365204189779_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市农业机械化促进办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981
原文节选
第一条（节选）　为了促进农业机械化，建设现代农业，根据《中华人民共和国农业机械化促进法》、《湖北省农业机械化促进条例》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_e964c7842c5b_1 : Rule :=
  ⟨"促进农业机械化", "建设现代农业", [], (some "根据《中华人民共和国农业机械化促进法》、《湖北省农业机械化促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e964c7842c5b_1 (e : Evidence) :
    review check_e964c7842c5b_1 e = .allSupported ↔ aligned check_e964c7842c5b_1 e :=
  allSupported_iff check_e964c7842c5b_1 e
example : tests check_e964c7842c5b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第一条（节选）　为了加强本市历史文化风貌街区和优秀历史建筑的保护，继承和弘扬优秀历史文化遗产，促进城市建设与历史文化保护协调发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a8199ea501d2_1 : Rule :=
  ⟨"加强本市历史文化风貌街区和优秀历史建筑的保护", "继承和弘扬优秀历史文化遗产", ["促进城市建设与历史文化保护协调发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a8199ea501d2_1 (e : Evidence) :
    review check_a8199ea501d2_1 e = .allSupported ↔ aligned check_a8199ea501d2_1 e :=
  allSupported_iff check_a8199ea501d2_1 e
example : tests check_a8199ea501d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第一条（节选）　为了加强对古树、名木和古树后续资源的保护管理，维护我市历史文化名城风貌，根据《中华人民共和国森林法》、《城市绿化条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c600f3dcce7b_1 : Rule :=
  ⟨"加强对古树、名木和古树后续资源的保护管理", "维护我市历史文化名城风貌", [], (some "根据《中华人民共和国森林法》、《城市绿化条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_c600f3dcce7b_1 (e : Evidence) :
    review check_c600f3dcce7b_1 e = .allSupported ↔ aligned check_c600f3dcce7b_1 e :=
  allSupported_iff check_c600f3dcce7b_1 e
example : tests check_c600f3dcce7b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第一条（节选）　为了防治地质灾害，保护地质环境，维护人民生命和财产安全，促进生态文明建设和经济社会可持续发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e1a445aef35f_1 : Rule :=
  ⟨"防治地质灾害", "保护地质环境", ["维护人民生命和财产安全", "促进生态文明建设和经济社会可持续发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_e1a445aef35f_1 (e : Evidence) :
    review check_e1a445aef35f_1 e = .allSupported ↔ aligned check_e1a445aef35f_1 e :=
  allSupported_iff check_e1a445aef35f_1 e
example : tests check_e1a445aef35f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第一条（节选）　为加强本市城市公共客运交通管理，维护营运秩序，提高服务质量，保障乘客和经营者的合法权益，促进城市公共交通事业的发展，根据有关法律、法规规定和本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1af9c50b099a_1 : Rule :=
  ⟨"加强本市城市公共客运交通管理", "维护营运秩序", ["提高服务质量", "保障乘客和经营者的合法权益", "促进城市公共交通事业的发展"], (some "根据有关法律、法规规定和本市实际"), none⟩
theorem rule_1af9c50b099a_1 (e : Evidence) :
    review check_1af9c50b099a_1 e = .allSupported ↔ aligned check_1af9c50b099a_1 e :=
  allSupported_iff check_1af9c50b099a_1 e
example : tests check_1af9c50b099a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第一条（节选）　为了规范和推进城市更新，完善城市功能，改善人居环境，传承历史文脉，推动城市高质量发展，建设现代化人民城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_88e8154fb0b1_1 : Rule :=
  ⟨"规范和推进城市更新", "完善城市功能", ["改善人居环境", "传承历史文脉", "推动城市高质量发展", "建设现代化人民城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_88e8154fb0b1_1 (e : Evidence) :
    review check_88e8154fb0b1_1 e = .allSupported ↔ aligned check_88e8154fb0b1_1 e :=
  allSupported_iff check_88e8154fb0b1_1 e
example : tests check_88e8154fb0b1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第一条（节选）　为了加强城市桥梁、隧道管理，确保城市桥梁、隧道完好、安全、畅通，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3bfa5491c2b0_1 : Rule :=
  ⟨"加强城市桥梁、隧道管理", "确保城市桥梁、隧道完好、安全、畅通", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_3bfa5491c2b0_1 (e : Evidence) :
    review check_3bfa5491c2b0_1 e = .allSupported ↔ aligned check_3bfa5491c2b0_1 e :=
  allSupported_iff check_3bfa5491c2b0_1 e
example : tests check_3bfa5491c2b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第一条（节选）　为了加强城市综合管理，提高城市综合管理和服务水平，建设国家中心城市，优化城市人居环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3af3303b7a9b_1 : Rule :=
  ⟨"加强城市综合管理", "提高城市综合管理和服务水平", ["建设国家中心城市", "优化城市人居环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3af3303b7a9b_1 (e : Evidence) :
    review check_3af3303b7a9b_1 e = .allSupported ↔ aligned check_3af3303b7a9b_1 e :=
  allSupported_iff check_3af3303b7a9b_1 e
example : tests check_3af3303b7a9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第一条（节选）　为了加强城市节约用水管理，促进水资源合理有效利用，保障经济社会的可持续发展，根据《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6282b8a740fe_1 : Rule :=
  ⟨"加强城市节约用水管理", "促进水资源合理有效利用", ["保障经济社会的可持续发展"], (some "根据《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6282b8a740fe_1 (e : Evidence) :
    review check_6282b8a740fe_1 e = .allSupported ↔ aligned check_6282b8a740fe_1 e :=
  allSupported_iff check_6282b8a740fe_1 e
example : tests check_6282b8a740fe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，根据国务院《宗教事务条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_95f689ff31a6_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理"], (some "根据国务院《宗教事务条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_95f689ff31a6_1 (e : Evidence) :
    review check_95f689ff31a6_1 e = .allSupported ↔ aligned check_95f689ff31a6_1 e :=
  allSupported_iff check_95f689ff31a6_1 e
example : tests check_95f689ff31a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第一条（节选）　为了促进循环经济发展，加快资源节约型、环境友好型社会建设，根据《中华人民共和国循环经济促进法》及相关法律、法规规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_f13be06f7fe1_1 : Rule :=
  ⟨"促进循环经济发展", "加快资源节约型、环境友好型社会建设", [], (some "根据《中华人民共和国循环经济促进法》及相关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_f13be06f7fe1_1 (e : Evidence) :
    review check_f13be06f7fe1_1 e = .allSupported ↔ aligned check_f13be06f7fe1_1 e :=
  allSupported_iff check_f13be06f7fe1_1 e
example : tests check_f13be06f7fe1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，根据《中华人民共和国残疾人保障法》和其他有关法律法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_088f7da97324_1 : Rule :=
  ⟨"维护残疾人的合法权益", "发展残疾人事业", [], (some "根据《中华人民共和国残疾人保障法》和其他有关法律法规"), (some "结合本市实际")⟩
theorem rule_088f7da97324_1 (e : Evidence) :
    review check_088f7da97324_1 e = .allSupported ↔ aligned check_088f7da97324_1 e :=
  allSupported_iff check_088f7da97324_1 e
example : tests check_088f7da97324_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第一条（节选）　为了实施《中华人民共和国红十字会法》，保障和规范红十字会依法履行职责，促进红十字事业发展，结合本市实际，制定本办法。
并列立法目的及地方背景
-/
def check_40b5b63a820c_1 : Rule :=
  ⟨"实施《中华人民共和国红十字会法》", "保障和规范红十字会依法履行职责", ["促进红十字事业发展"], none, (some "结合本市实际")⟩
theorem rule_40b5b63a820c_1 (e : Evidence) :
    review check_40b5b63a820c_1 e = .allSupported ↔ aligned check_40b5b63a820c_1 e :=
  allSupported_iff check_40b5b63a820c_1 e
example : tests check_40b5b63a820c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第一条（节选）　为了加强道路交通安全管理，维护道路交通秩序，保护人身和财产安全，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《湖北省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_d0d85bf6baa2_1 : Rule :=
  ⟨"加强道路交通安全管理", "维护道路交通秩序", ["保护人身和财产安全"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《湖北省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规规定"), (some "结合本市实际")⟩
theorem rule_d0d85bf6baa2_1 (e : Evidence) :
    review check_d0d85bf6baa2_1 e = .allSupported ↔ aligned check_d0d85bf6baa2_1 e :=
  allSupported_iff check_d0d85bf6baa2_1 e
example : tests check_d0d85bf6baa2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第一条（节选）　为了规范客运出租汽车管理，维护市场秩序，提高服务质量，保障乘客、驾驶员和经营者的合法权益，促进客运出租汽车行业健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4def67cc9945_1 : Rule :=
  ⟨"规范客运出租汽车管理", "维护市场秩序", ["提高服务质量", "保障乘客、驾驶员和经营者的合法权益", "促进客运出租汽车行业健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4def67cc9945_1 (e : Evidence) :
    review check_4def67cc9945_1 e = .allSupported ↔ aligned check_4def67cc9945_1 e :=
  allSupported_iff check_4def67cc9945_1 e
example : tests check_4def67cc9945_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第一条（节选）　为保障少数民族的合法权益，维护和发展各民族的平等、团结、互助的社会主义民族关系，促进各民族共同发展、共同繁荣，根据《中华人民共和国宪法》和《城市民族工作条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_99f506cd5744_1 : Rule :=
  ⟨"保障少数民族的合法权益", "维护和发展各民族的平等、团结、互助的社会主义民族关系", ["促进各民族共同发展、共同繁荣"], (some "根据《中华人民共和国宪法》和《城市民族工作条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_99f506cd5744_1 (e : Evidence) :
    review check_99f506cd5744_1 e = .allSupported ↔ aligned check_99f506cd5744_1 e :=
  allSupported_iff check_99f506cd5744_1 e
example : tests check_99f506cd5744_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第一条（节选）　为了加强城市市容环境卫生管理，创造整洁、优美、文明、和谐的城市环境，保障公众身体健康，根据国务院《城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ac0f760eb03_1 : Rule :=
  ⟨"加强城市市容环境卫生管理", "创造整洁、优美、文明、和谐的城市环境", ["保障公众身体健康"], (some "根据国务院《城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9ac0f760eb03_1 (e : Evidence) :
    review check_9ac0f760eb03_1 e = .allSupported ↔ aligned check_9ac0f760eb03_1 e :=
  allSupported_iff check_9ac0f760eb03_1 e
example : tests check_9ac0f760eb03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第一条（节选）　为了加强府澴河流域生态环境保护，推动流域综合治理，促进高质量发展，根据《中华人民共和国长江保护法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_adeab8e113c9_1 : Rule :=
  ⟨"加强府澴河流域生态环境保护", "推动流域综合治理", ["促进高质量发展"], (some "根据《中华人民共和国长江保护法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_adeab8e113c9_1 (e : Evidence) :
    review check_adeab8e113c9_1 e = .allSupported ↔ aligned check_adeab8e113c9_1 e :=
  allSupported_iff check_adeab8e113c9_1 e
example : tests check_adeab8e113c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第一条（节选）　为了弘扬奉献、友爱、互助、进步的志愿精神，培育和践行社会主义核心价值观，鼓励和规范志愿服务活动，维护志愿者、志愿服务组织和志愿服务对象的合法权益，促进志愿服务事业发展，建设志愿者之城，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_365b5dc7a592_1 : Rule :=
  ⟨"弘扬奉献、友爱、互助、进步的志愿精神", "培育和践行社会主义核心价值观", ["鼓励和规范志愿服务活动", "维护志愿者、志愿服务组织和志愿服务对象的合法权益", "促进志愿服务事业发展", "建设志愿者之城"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_365b5dc7a592_1 (e : Evidence) :
    review check_365b5dc7a592_1 e = .allSupported ↔ aligned check_365b5dc7a592_1 e :=
  allSupported_iff check_365b5dc7a592_1 e
example : tests check_365b5dc7a592_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第一条（节选）　为了加强房屋安全管理，保障房屋的居住和使用安全，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_de65460be91e_1 : Rule :=
  ⟨"加强房屋安全管理", "保障房屋的居住和使用安全", [], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_de65460be91e_1 (e : Evidence) :
    review check_de65460be91e_1 e = .allSupported ↔ aligned check_de65460be91e_1 e :=
  allSupported_iff check_de65460be91e_1 e
example : tests check_de65460be91e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第一条（节选）　为了减少吸烟造成的危害，保障公众健康，创造良好公共环境，提高城市文明水平，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a55396d5dbd2_1 : Rule :=
  ⟨"减少吸烟造成的危害", "保障公众健康", ["创造良好公共环境", "提高城市文明水平"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_a55396d5dbd2_1 (e : Evidence) :
    review check_a55396d5dbd2_1 e = .allSupported ↔ aligned check_a55396d5dbd2_1 e :=
  allSupported_iff check_a55396d5dbd2_1 e
example : tests check_a55396d5dbd2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第一条（节选）　为了加强城乡规划管理，控制和查处违法建设，根据《中华人民共和国城乡规划法》《湖北省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_382b34c31b66_1 : Rule :=
  ⟨"加强城乡规划管理", "控制和查处违法建设", [], (some "根据《中华人民共和国城乡规划法》《湖北省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_382b34c31b66_1 (e : Evidence) :
    review check_382b34c31b66_1 e = .allSupported ↔ aligned check_382b34c31b66_1 e :=
  allSupported_iff check_382b34c31b66_1 e
example : tests check_382b34c31b66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第一条（节选）　为了深入实施创新驱动发展战略，培育和发展新质生产力，建设具有全国影响力的科技创新中心，推动经济社会高质量发展，根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》、《湖北省科学技术进步条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a33ebb02b22_1 : Rule :=
  ⟨"深入实施创新驱动发展战略", "培育和发展新质生产力", ["建设具有全国影响力的科技创新中心", "推动经济社会高质量发展"], (some "根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》、《湖北省科学技术进步条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0a33ebb02b22_1 (e : Evidence) :
    review check_0a33ebb02b22_1 e = .allSupported ↔ aligned check_0a33ebb02b22_1 e :=
  allSupported_iff check_0a33ebb02b22_1 e
example : tests check_0a33ebb02b22_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第一条（节选）　为了加强对政府投资项目的审计监督，促进政府投资项目的规范管理，提高投资效益，根据《中华人民共和国审计法》及其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d6ecd238b10b_1 : Rule :=
  ⟨"加强对政府投资项目的审计监督", "促进政府投资项目的规范管理", ["提高投资效益"], (some "根据《中华人民共和国审计法》及其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d6ecd238b10b_1 (e : Evidence) :
    review check_d6ecd238b10b_1 e = .allSupported ↔ aligned check_d6ecd238b10b_1 e :=
  allSupported_iff check_d6ecd238b10b_1 e
example : tests check_d6ecd238b10b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第一条（节选）　为了维护旅游者和旅游经营者的合法权益，规范旅游市场秩序，有效保护和合理利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》、《湖北省旅游条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8ae7d6606ffe_1 : Rule :=
  ⟨"维护旅游者和旅游经营者的合法权益", "规范旅游市场秩序", ["有效保护和合理利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》、《湖北省旅游条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8ae7d6606ffe_1 (e : Evidence) :
    review check_8ae7d6606ffe_1 e = .allSupported ↔ aligned check_8ae7d6606ffe_1 e :=
  allSupported_iff check_8ae7d6606ffe_1 e
example : tests check_8ae7d6606ffe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第一条（节选）　为了保护未成年人的身心健康，保障未成年人的合法权益，促进未成年人的全面发展，根据《中华人民共和国未成年人保护法》、《湖北省实施〈中华人民共和国未成年人保护法〉办法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_486b456528a5_1 : Rule :=
  ⟨"保护未成年人的身心健康", "保障未成年人的合法权益", ["促进未成年人的全面发展"], (some "根据《中华人民共和国未成年人保护法》、《湖北省实施〈中华人民共和国未成年人保护法〉办法》等法律法规"), (some "结合本市实际")⟩
theorem rule_486b456528a5_1 (e : Evidence) :
    review check_486b456528a5_1 e = .allSupported ↔ aligned check_486b456528a5_1 e :=
  allSupported_iff check_486b456528a5_1 e
example : tests check_486b456528a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》、《湖北省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3e1c0df76e8c_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《湖北省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3e1c0df76e8c_1 (e : Evidence) :
    review check_3e1c0df76e8c_1 e = .allSupported ↔ aligned check_3e1c0df76e8c_1 e :=
  allSupported_iff check_3e1c0df76e8c_1 e
example : tests check_3e1c0df76e8c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第一条（节选）　为了加强森林资源的保护和管理，充分发挥森林效益，根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》和《湖北省林业管理办法》等有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_5119c85ef7da_1 : Rule :=
  ⟨"加强森林资源的保护和管理", "充分发挥森林效益", [], (some "根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》和《湖北省林业管理办法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5119c85ef7da_1 (e : Evidence) :
    review check_5119c85ef7da_1 e = .allSupported ↔ aligned check_5119c85ef7da_1 e :=
  allSupported_iff check_5119c85ef7da_1 e
example : tests check_5119c85ef7da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第一条（节选）　为了保护水资源，防治水污染，保障水安全，提高水资源利用效率和效益，改善水生态环境，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_41e768e84e07_1 : Rule :=
  ⟨"保护水资源", "防治水污染", ["保障水安全", "提高水资源利用效率和效益", "改善水生态环境"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_41e768e84e07_1 (e : Evidence) :
    review check_41e768e84e07_1 e = .allSupported ↔ aligned check_41e768e84e07_1 e :=
  allSupported_iff check_41e768e84e07_1 e
example : tests check_41e768e84e07_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第一条（节选）　为了保护传承汉剧，继承和弘扬中华优秀传统文化，根据《中华人民共和国非物质文化遗产法》、《湖北省非物质文化遗产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2113465f2545_1 : Rule :=
  ⟨"保护传承汉剧", "继承和弘扬中华优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》、《湖北省非物质文化遗产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2113465f2545_1 (e : Evidence) :
    review check_2113465f2545_1 e = .allSupported ↔ aligned check_2113465f2545_1 e :=
  allSupported_iff check_2113465f2545_1 e
example : tests check_2113465f2545_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第一条（节选）　为了保障经济困难以及其他符合法定条件的公民获得必要的法律服务，促进和规范法律援助工作，根据有关法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f08b8d734dc0_1 : Rule :=
  ⟨"保障经济困难以及其他符合法定条件的公民获得必要的法律服务", "促进和规范法律援助工作", [], (some "根据有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_f08b8d734dc0_1 (e : Evidence) :
    review check_f08b8d734dc0_1 e = .allSupported ↔ aligned check_f08b8d734dc0_1 e :=
  allSupported_iff check_f08b8d734dc0_1 e
example : tests check_f08b8d734dc0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第一条（节选）　为加强本市湖泊的保护，防止填占、污染湖泊，保护生态环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5f86a9b1f830_1 : Rule :=
  ⟨"加强本市湖泊的保护", "防止填占、污染湖泊", ["保护生态环境"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_5f86a9b1f830_1 (e : Evidence) :
    review check_5f86a9b1f830_1 e = .allSupported ↔ aligned check_5f86a9b1f830_1 e :=
  allSupported_iff check_5f86a9b1f830_1 e
example : tests check_5f86a9b1f830_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，规范燃气市场经营秩序，保障公民生命、财产安全和公共安全，维护燃气经营者和燃气用户的合法权益，促进燃气事业健康发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d4f35d209c5_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["规范燃气市场经营秩序", "保障公民生命、财产安全和公共安全", "维护燃气经营者和燃气用户的合法权益", "促进燃气事业健康发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6d4f35d209c5_1 (e : Evidence) :
    review check_6d4f35d209c5_1 e = .allSupported ↔ aligned check_6d4f35d209c5_1 e :=
  allSupported_iff check_6d4f35d209c5_1 e
example : tests check_6d4f35d209c5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人和物业服务企业等相关主体的合法权益，营造良好的居住和工作环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和《湖北省物业服务和管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e20e554c4e88_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人和物业服务企业等相关主体的合法权益", ["营造良好的居住和工作环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《湖北省物业服务和管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e20e554c4e88_1 (e : Evidence) :
    review check_e20e554c4e88_1 e = .allSupported ↔ aligned check_e20e554c4e88_1 e :=
  allSupported_iff check_e20e554c4e88_1 e
example : tests check_e20e554c4e88_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第一条（节选）　为了促进知识产权创造和运用，加强知识产权保护，激发创新创造活力，建设具有全国影响力的科技创新中心，推动经济社会高质量发展，根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》、《湖北省知识产权促进和保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_be4e22bd5afe_1 : Rule :=
  ⟨"促进知识产权创造和运用", "加强知识产权保护", ["激发创新创造活力", "建设具有全国影响力的科技创新中心", "推动经济社会高质量发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》、《湖北省知识产权促进和保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_be4e22bd5afe_1 (e : Evidence) :
    review check_be4e22bd5afe_1 e = .allSupported ↔ aligned check_be4e22bd5afe_1 e :=
  allSupported_iff check_be4e22bd5afe_1 e
example : tests check_be4e22bd5afe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文节选
第一条（节选）　为减少磷排放，防治水污染，改善水环境质量，根据有关法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_4ed78de65167_1 : Rule :=
  ⟨"减少磷排放", "防治水污染", ["改善水环境质量"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_4ed78de65167_1 (e : Evidence) :
    review check_4ed78de65167_1 e = .allSupported ↔ aligned check_4ed78de65167_1 e :=
  allSupported_iff check_4ed78de65167_1 e
example : tests check_4ed78de65167_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第一条（节选）　为了发挥科学技术第一生产力的作用，促进科技创新，推动经济建设和社会发展，根据《中华人民共和国科学技术进步法》和《湖北省科学技术进步条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7255433f243b_1 : Rule :=
  ⟨"发挥科学技术第一生产力的作用", "促进科技创新", ["推动经济建设和社会发展"], (some "根据《中华人民共和国科学技术进步法》和《湖北省科学技术进步条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7255433f243b_1 (e : Evidence) :
    review check_7255433f243b_1 e = .allSupported ↔ aligned check_7255433f243b_1 e :=
  allSupported_iff check_7255433f243b_1 e
example : tests check_7255433f243b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第一条（节选）　为了加强精神卫生工作，提高公民心理健康水平，保障精神障碍者合法权益，促进社会和谐稳定，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_61745e5b11f8_1 : Rule :=
  ⟨"加强精神卫生工作", "提高公民心理健康水平", ["保障精神障碍者合法权益", "促进社会和谐稳定"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_61745e5b11f8_1 (e : Evidence) :
    review check_61745e5b11f8_1 e = .allSupported ↔ aligned check_61745e5b11f8_1 e :=
  allSupported_iff check_61745e5b11f8_1 e
example : tests check_61745e5b11f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第一条（节选）　为了加快建设学习型社会、学习型城市，推动全民终身学习，促进人的全面发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4d256f462ea_1 : Rule :=
  ⟨"加快建设学习型社会、学习型城市", "推动全民终身学习", ["促进人的全面发展"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_f4d256f462ea_1 (e : Evidence) :
    review check_f4d256f462ea_1 e = .allSupported ↔ aligned check_f4d256f462ea_1 e :=
  allSupported_iff check_f4d256f462ea_1 e
example : tests check_f4d256f462ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第一条（节选）　为了加强街道办事处建设，规范和保障街道办事处依法履职，提高公共管理和服务水平，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c6903295ebfb_1 : Rule :=
  ⟨"加强街道办事处建设", "规范和保障街道办事处依法履职", ["提高公共管理和服务水平"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_c6903295ebfb_1 (e : Evidence) :
    review check_c6903295ebfb_1 e = .allSupported ↔ aligned check_c6903295ebfb_1 e :=
  allSupported_iff check_c6903295ebfb_1 e
example : tests check_c6903295ebfb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第一条（节选）　为了规范本市轨道交通管理，保障轨道交通安全，促进轨道交通事业持续健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_172e9ad8f38b_1 : Rule :=
  ⟨"规范本市轨道交通管理", "保障轨道交通安全", ["促进轨道交通事业持续健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_172e9ad8f38b_1 (e : Evidence) :
    review check_172e9ad8f38b_1 e = .allSupported ↔ aligned check_172e9ad8f38b_1 e :=
  allSupported_iff check_172e9ad8f38b_1 e
example : tests check_172e9ad8f38b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强对非物质文化遗产的保护、传承、利用和发展，根据《中华人民共和国非物质文化遗产法》、《湖北省非物质文化遗产条例》等法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4d444733aee1_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强对非物质文化遗产的保护、传承、利用和发展", [], (some "根据《中华人民共和国非物质文化遗产法》、《湖北省非物质文化遗产条例》等法律、法规规定"), (some "结合本市实际")⟩
theorem rule_4d444733aee1_1 (e : Evidence) :
    review check_4d444733aee1_1 e = .allSupported ↔ aligned check_4d444733aee1_1 e :=
  allSupported_iff check_4d444733aee1_1 e
example : tests check_4d444733aee1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第一条（节选）　为了加强和规范预防职务犯罪工作，促进国家工作人员依法履行职责，根据宪法和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2017ff9a155f_1 : Rule :=
  ⟨"加强和规范预防职务犯罪工作", "促进国家工作人员依法履行职责", [], (some "根据宪法和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2017ff9a155f_1 (e : Evidence) :
    review check_2017ff9a155f_1 e = .allSupported ↔ aligned check_2017ff9a155f_1 e :=
  allSupported_iff check_2017ff9a155f_1 e
example : tests check_2017ff9a155f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第一条（节选）　为了鼓励台湾同胞在本市投资，保护台湾同胞投资者和台湾同胞投资企业的合法权益，促进本市与台湾地区之间的经济交流与合作，根据《中华人民共和国台湾同胞投资保护法》及其他有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_22888001b60e_1 : Rule :=
  ⟨"鼓励台湾同胞在本市投资", "保护台湾同胞投资者和台湾同胞投资企业的合法权益", ["促进本市与台湾地区之间的经济交流与合作"], (some "根据《中华人民共和国台湾同胞投资保护法》及其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_22888001b60e_1 (e : Evidence) :
    review check_22888001b60e_1 e = .allSupported ↔ aligned check_22888001b60e_1 e :=
  allSupported_iff check_22888001b60e_1 e
example : tests check_22888001b60e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第一条（节选）　为发展对外经济技术合作和交流，开发新兴产业和技术，促进武汉市经济建设和社会发展，根据有关法律、法规的规定，制定本条例。
并列立法目的与制定依据
-/
def check_159c8e3f5e67_1 : Rule :=
  ⟨"发展对外经济技术合作和交流", "开发新兴产业和技术", ["促进武汉市经济建设和社会发展"], (some "根据有关法律、法规的规定"), none⟩
theorem rule_159c8e3f5e67_1 (e : Evidence) :
    review check_159c8e3f5e67_1 e = .allSupported ↔ aligned check_159c8e3f5e67_1 e :=
  allSupported_iff check_159c8e3f5e67_1 e
example : tests check_159c8e3f5e67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

end LocalLaw.Supplement
