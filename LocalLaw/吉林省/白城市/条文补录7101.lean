import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第一条（节选）　为了改善农村人居环境，提高农村居民生产生活质量，建设宜居宜业和美乡村，根据《中华人民共和国乡村振兴促进法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b649b4c03e2e_1 : Rule :=
  ⟨"改善农村人居环境", "提高农村居民生产生活质量", ["建设宜居宜业和美乡村"], (some "根据《中华人民共和国乡村振兴促进法》等法律法规"), (some "结合本市实际")⟩
theorem rule_b649b4c03e2e_1 (e : Evidence) :
    review check_b649b4c03e2e_1 e = .allSupported ↔ aligned check_b649b4c03e2e_1 e :=
  allSupported_iff check_b649b4c03e2e_1 e
example : tests check_b649b4c03e2e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第一条（节选）　为了加强农村道路交通安全管理，预防和减少农村道路交通事故，保护公民、法人和其他组织的人身财产安全及其他合法权益，根据《中华人民共和国道路交通安全法》、《农村公路条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_909a72c6ec99_1 : Rule :=
  ⟨"加强农村道路交通安全管理", "预防和减少农村道路交通事故", ["保护公民、法人和其他组织的人身财产安全及其他合法权益"], (some "根据《中华人民共和国道路交通安全法》、《农村公路条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_909a72c6ec99_1 (e : Evidence) :
    review check_909a72c6ec99_1 e = .allSupported ↔ aligned check_909a72c6ec99_1 e :=
  allSupported_iff check_909a72c6ec99_1 e
example : tests check_909a72c6ec99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文节选
第一条（节选）　为了规范农贸市场规划、建设和管理，维护经营秩序，保护消费者、经营者的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52ca4ea54e95_1 : Rule :=
  ⟨"规范农贸市场规划、建设和管理", "维护经营秩序", ["保护消费者、经营者的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_52ca4ea54e95_1 (e : Evidence) :
    review check_52ca4ea54e95_1 e = .allSupported ↔ aligned check_52ca4ea54e95_1 e :=
  allSupported_iff check_52ca4ea54e95_1 e
example : tests check_52ca4ea54e95_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第一条（节选）　为了加强城四家子城址的保护、管理、利用，传承历史文化，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《吉林省文物保护条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad708deb756c_1 : Rule :=
  ⟨"加强城四家子城址的保护、管理、利用", "传承历史文化", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《吉林省文物保护条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_ad708deb756c_1 (e : Evidence) :
    review check_ad708deb756c_1 e = .allSupported ↔ aligned check_ad708deb756c_1 e :=
  allSupported_iff check_ad708deb756c_1 e
example : tests check_ad708deb756c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第一条（节选）　为了加强城市公园管理，改善城市生态和人居环境，满足人民群众美好生活需要，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_44e3bef40776_1 : Rule :=
  ⟨"加强城市公园管理", "改善城市生态和人居环境", ["满足人民群众美好生活需要"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_44e3bef40776_1 (e : Evidence) :
    review check_44e3bef40776_1 e = .allSupported ↔ aligned check_44e3bef40776_1 e :=
  allSupported_iff check_44e3bef40776_1 e
example : tests check_44e3bef40776_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第一条（节选）　为规范城市管理，优化城市环境，提高城市公共服务水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3bc1c66bd82d_1 : Rule :=
  ⟨"规范城市管理", "优化城市环境", ["提高城市公共服务水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3bc1c66bd82d_1 (e : Evidence) :
    review check_3bc1c66bd82d_1 e = .allSupported ↔ aligned check_3bc1c66bd82d_1 e :=
  allSupported_iff check_3bc1c66bd82d_1 e
example : tests check_3bc1c66bd82d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第一条（节选）　为了促进城市绿化事业发展，保护和改善生态环境，建设生态宜居的园林城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4759872cec30_1 : Rule :=
  ⟨"促进城市绿化事业发展", "保护和改善生态环境", ["建设生态宜居的园林城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4759872cec30_1 (e : Evidence) :
    review check_4759872cec30_1 e = .allSupported ↔ aligned check_4759872cec30_1 e :=
  allSupported_iff check_4759872cec30_1 e
example : tests check_4759872cec30_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文节选
第一条（节选）　为了加强对大安嫩江湾旅游区（以下简称旅游区）的管理，有效保护和合理利用旅游区资源，根据有关法律、法规规定，结合旅游区实际，制定本条例。
并列立法目的与制定依据
-/
def check_84e558ed9ea2_1 : Rule :=
  ⟨"加强对大安嫩江湾旅游区（以下简称旅游区）的管理", "有效保护和合理利用旅游区资源", [], (some "根据有关法律、法规规定"), (some "结合旅游区实际")⟩
theorem rule_84e558ed9ea2_1 (e : Evidence) :
    review check_84e558ed9ea2_1 e = .allSupported ↔ aligned check_84e558ed9ea2_1 e :=
  allSupported_iff check_84e558ed9ea2_1 e
example : tests check_84e558ed9ea2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第一条（节选）　为了规范和促进居家养老服务，提高老年人生活质量，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9cdedb8abc3d_1 : Rule :=
  ⟨"规范和促进居家养老服务", "提高老年人生活质量", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9cdedb8abc3d_1 (e : Evidence) :
    review check_9cdedb8abc3d_1 e = .allSupported ↔ aligned check_9cdedb8abc3d_1 e :=
  allSupported_iff check_9cdedb8abc3d_1 e
example : tests check_9cdedb8abc3d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第一条（节选）　为了加强市容和环境卫生管理，营造整洁、优美、文明的城市环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a0afbdea6a5_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "营造整洁、优美、文明的城市环境", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_0a0afbdea6a5_1 (e : Evidence) :
    review check_0a0afbdea6a5_1 e = .allSupported ↔ aligned check_0a0afbdea6a5_1 e :=
  allSupported_iff check_0a0afbdea6a5_1 e
example : tests check_0a0afbdea6a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第一条（节选）　为了加强市政设施保护，充分发挥市政设施功能，促进城市经济和社会发展，根据法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6e6f0c4a01d3_1 : Rule :=
  ⟨"加强市政设施保护", "充分发挥市政设施功能", ["促进城市经济和社会发展"], (some "根据法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_6e6f0c4a01d3_1 (e : Evidence) :
    review check_6e6f0c4a01d3_1 e = .allSupported ↔ aligned check_6e6f0c4a01d3_1 e :=
  allSupported_iff check_6e6f0c4a01d3_1 e
example : tests check_6e6f0c4a01d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第一条（节选）　为了保护和改善草原生态环境、防止草原生态退化，促进草原的可持续利用和生态、经济、社会协调发展，根据《中华人民共和国草原法》《吉林省草原条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d2b66277f2e8_1 : Rule :=
  ⟨"保护和改善草原生态环境、防止草原生态退化", "促进草原的可持续利用和生态、经济、社会协调发展", [], (some "根据《中华人民共和国草原法》《吉林省草原条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d2b66277f2e8_1 (e : Evidence) :
    review check_d2b66277f2e8_1 e = .allSupported ↔ aligned check_d2b66277f2e8_1 e :=
  allSupported_iff check_d2b66277f2e8_1 e
example : tests check_d2b66277f2e8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第一条（节选）　为了进一步提升城市品质，建立全社会共同参与的城市管理长效机制，创造整洁、宜居的城市环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a85c3729ed7_1 : Rule :=
  ⟨"进一步提升城市品质", "建立全社会共同参与的城市管理长效机制", ["创造整洁、宜居的城市环境"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6a85c3729ed7_1 (e : Evidence) :
    review check_6a85c3729ed7_1 e = .allSupported ↔ aligned check_6a85c3729ed7_1 e :=
  allSupported_iff check_6a85c3729ed7_1 e
example : tests check_6a85c3729ed7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
