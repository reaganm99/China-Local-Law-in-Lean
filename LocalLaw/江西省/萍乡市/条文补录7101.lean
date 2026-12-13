import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第一条（节选）　为了激发企业科技创新活力，促进科技成果转化，发展新质生产力，加快推动产业转型升级，根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》、《江西省科技创新促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4d6c492a59f3_1 : Rule :=
  ⟨"激发企业科技创新活力", "促进科技成果转化", ["发展新质生产力", "加快推动产业转型升级"], (some "根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》、《江西省科技创新促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4d6c492a59f3_1 (e : Evidence) :
    review check_4d6c492a59f3_1 e = .allSupported ↔ aligned check_4d6c492a59f3_1 e :=
  allSupported_iff check_4d6c492a59f3_1 e
example : tests check_4d6c492a59f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明的城市生活和工作环境，根据国务院《城市市容和环境卫生管理条例》和其他有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8af785fc3947_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明的城市生活和工作环境", [], (some "根据国务院《城市市容和环境卫生管理条例》和其他有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8af785fc3947_1 (e : Evidence) :
    review check_8af785fc3947_1 e = .allSupported ↔ aligned check_8af785fc3947_1 e :=
  allSupported_iff check_8af785fc3947_1 e
example : tests check_8af785fc3947_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《萍乡市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa
原文节选
第一条（节选）　为了加强大气污染协同防治，保护和改善大气环境，推进生态文明建设，促进经济社会可持续发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a1b2cdf143f9_1 : Rule :=
  ⟨"加强大气污染协同防治", "保护和改善大气环境", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_a1b2cdf143f9_1 (e : Evidence) :
    review check_a1b2cdf143f9_1 e = .allSupported ↔ aligned check_a1b2cdf143f9_1 e :=
  allSupported_iff check_a1b2cdf143f9_1 e
example : tests check_a1b2cdf143f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第一条（节选）　为了加强山口岩水库饮用水水源保护，防治水源污染，保障饮用水安全和公众的身体健康，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_14375d131758_1 : Rule :=
  ⟨"加强山口岩水库饮用水水源保护", "防治水源污染", ["保障饮用水安全和公众的身体健康"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《中华人民共和国水法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_14375d131758_1 (e : Evidence) :
    review check_14375d131758_1 e = .allSupported ↔ aligned check_14375d131758_1 e :=
  allSupported_iff check_14375d131758_1 e
example : tests check_14375d131758_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第一条（节选）　为了加强燃气管理，保障公民生命、财产安全和公共安全，维护燃气经营者和燃气用户的合法权益，根据国务院《城镇燃气管理条例》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_481862debaf4_1 : Rule :=
  ⟨"加强燃气管理", "保障公民生命、财产安全和公共安全", ["维护燃气经营者和燃气用户的合法权益"], (some "根据国务院《城镇燃气管理条例》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_481862debaf4_1 (e : Evidence) :
    review check_481862debaf4_1 e = .allSupported ↔ aligned check_481862debaf4_1 e :=
  allSupported_iff check_481862debaf4_1 e
example : tests check_481862debaf4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第一条（节选）　为了加强电动车管理，维护道路交通秩序，预防和减少道路交通事故、火灾事故，保障人民群众生命财产安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4128eb28702e_1 : Rule :=
  ⟨"加强电动车管理", "维护道路交通秩序", ["预防和减少道路交通事故、火灾事故", "保障人民群众生命财产安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4128eb28702e_1 (e : Evidence) :
    review check_4128eb28702e_1 e = .allSupported ↔ aligned check_4128eb28702e_1 e :=
  allSupported_iff check_4128eb28702e_1 e
example : tests check_4128eb28702e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《萍乡市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287
原文节选
第一条（节选）　为了加强萍水河—渌水流域协同保护，提升流域水生态系统质量，推进生态文明建设，推动湘赣边区域高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b17670554fed_1 : Rule :=
  ⟨"加强萍水河—渌水流域协同保护", "提升流域水生态系统质量", ["推进生态文明建设", "推动湘赣边区域高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_b17670554fed_1 (e : Evidence) :
    review check_b17670554fed_1 e = .allSupported ↔ aligned check_b17670554fed_1 e :=
  allSupported_iff check_b17670554fed_1 e
example : tests check_b17670554fed_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
