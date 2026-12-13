import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护物业管理各方的合法权益，改善居民的居住和生活环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和《江西省物业管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_59faf37ad97a_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护物业管理各方的合法权益", ["改善居民的居住和生活环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《江西省物业管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_59faf37ad97a_1 (e : Evidence) :
    review check_59faf37ad97a_1 e = .allSupported ↔ aligned check_59faf37ad97a_1 e :=
  allSupported_iff check_59faf37ad97a_1 e
example : tests check_59faf37ad97a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上饶市公共体育设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1
原文节选
第一条（节选）　为了促进公共体育设施的建设，加强公共体育设施管理，更好满足人民群众的体育健身需求，根据《中华人民共和国体育法》、国务院《公共文化体育设施条例》、《江西省全民健身条例》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_1d4c3836d242_1 : Rule :=
  ⟨"促进公共体育设施的建设", "加强公共体育设施管理", ["更好满足人民群众的体育健身需求"], (some "根据《中华人民共和国体育法》、国务院《公共文化体育设施条例》、《江西省全民健身条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1d4c3836d242_1 (e : Evidence) :
    review check_1d4c3836d242_1 e = .allSupported ↔ aligned check_1d4c3836d242_1 e :=
  allSupported_iff check_1d4c3836d242_1 e
example : tests check_1d4c3836d242_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第一条（节选）　为了加强历史建筑保护，传承优秀历史文化遗产，根据《历史文化名城名镇名村保护条例》《江西省传统村落保护条例》和其他有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1df13cb0f7ea_1 : Rule :=
  ⟨"加强历史建筑保护", "传承优秀历史文化遗产", [], (some "根据《历史文化名城名镇名村保护条例》《江西省传统村落保护条例》和其他有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_1df13cb0f7ea_1 (e : Evidence) :
    review check_1df13cb0f7ea_1 e = .allSupported ↔ aligned check_1df13cb0f7ea_1 e :=
  allSupported_iff check_1df13cb0f7ea_1 e
example : tests check_1df13cb0f7ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第一条（节选）　为了防治噪声污染，保障公众健康，保护和改善生活环境，维护社会和谐，推进生态文明建设，根据《中华人民共和国噪声污染防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8a2ee72a6d2a_1 : Rule :=
  ⟨"防治噪声污染", "保障公众健康", ["保护和改善生活环境", "维护社会和谐", "推进生态文明建设"], (some "根据《中华人民共和国噪声污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8a2ee72a6d2a_1 (e : Evidence) :
    review check_8a2ee72a6d2a_1 e = .allSupported ↔ aligned check_8a2ee72a6d2a_1 e :=
  allSupported_iff check_8a2ee72a6d2a_1 e
example : tests check_8a2ee72a6d2a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第一条（节选）　为了规范城市管理，提升城市治理和公共服务水平，优化城市人居环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b173d151d448_1 : Rule :=
  ⟨"规范城市管理", "提升城市治理和公共服务水平", ["优化城市人居环境"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b173d151d448_1 (e : Evidence) :
    review check_b173d151d448_1 e = .allSupported ↔ aligned check_b173d151d448_1 e :=
  allSupported_iff check_b173d151d448_1 e
example : tests check_b173d151d448_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文节选
第一条（节选）　为了加强对弋阳腔的保护与传承，继承和弘扬中华优秀传统文化，根据《中华人民共和国非物质文化遗产法》《江西省非物质文化遗产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_40f0c8934f18_1 : Rule :=
  ⟨"加强对弋阳腔的保护与传承", "继承和弘扬中华优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》《江西省非物质文化遗产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_40f0c8934f18_1 (e : Evidence) :
    review check_40f0c8934f18_1 e = .allSupported ↔ aligned check_40f0c8934f18_1 e :=
  allSupported_iff check_40f0c8934f18_1 e
example : tests check_40f0c8934f18_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第一条（节选）　为了加强燃气安全管理，预防和减少燃气安全事故，保障公民生命、财产安全和公共安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5f1390bb0a3_1 : Rule :=
  ⟨"加强燃气安全管理", "预防和减少燃气安全事故", ["保障公民生命、财产安全和公共安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b5f1390bb0a3_1 (e : Evidence) :
    review check_b5f1390bb0a3_1 e = .allSupported ↔ aligned check_b5f1390bb0a3_1 e :=
  allSupported_iff check_b5f1390bb0a3_1 e
example : tests check_b5f1390bb0a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文节选
第一条（节选）　为了加强矿区生态修复与利用，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国矿产资源法》、《江西省矿山生态修复与利用条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b3860ac16f17_1 : Rule :=
  ⟨"加强矿区生态修复与利用", "推进生态文明建设", ["促进经济社会可持续发展"], (some "根据《中华人民共和国矿产资源法》、《江西省矿山生态修复与利用条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b3860ac16f17_1 (e : Evidence) :
    review check_b3860ac16f17_1 e = .allSupported ↔ aligned check_b3860ac16f17_1 e :=
  allSupported_iff check_b3860ac16f17_1 e
example : tests check_b3860ac16f17_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《江西省立法条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd807b6b9127_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《江西省立法条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_fd807b6b9127_1 (e : Evidence) :
    review check_fd807b6b9127_1 e = .allSupported ↔ aligned check_fd807b6b9127_1 e :=
  allSupported_iff check_fd807b6b9127_1 e
example : tests check_fd807b6b9127_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第一条（节选）　为了维护道路交通秩序，保障道路交通安全，提高通行效率，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《江西省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d7f81370d13_1 : Rule :=
  ⟨"维护道路交通秩序", "保障道路交通安全", ["提高通行效率"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《江西省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5d7f81370d13_1 (e : Evidence) :
    review check_5d7f81370d13_1 e = .allSupported ↔ aligned check_5d7f81370d13_1 e :=
  allSupported_iff check_5d7f81370d13_1 e
example : tests check_5d7f81370d13_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
