import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场活力，推动经济社会高质量发展，根据国务院《优化营商环境条例》《河南省优化营商环境条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_06d138934ef5_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场活力", "推动经济社会高质量发展"], (some "根据国务院《优化营商环境条例》《河南省优化营商环境条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_06d138934ef5_1 (e : Evidence) :
    review check_06d138934ef5_1 e = .allSupported ↔ aligned check_06d138934ef5_1 e :=
  allSupported_iff check_06d138934ef5_1 e
example : tests check_06d138934ef5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第一条（节选）　为了加强传统村落保护，传承和弘扬优秀传统文化，推动乡村振兴，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_de5ed7ab6582_1 : Rule :=
  ⟨"加强传统村落保护", "传承和弘扬优秀传统文化", ["推动乡村振兴"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_de5ed7ab6582_1 (e : Evidence) :
    review check_de5ed7ab6582_1 e = .allSupported ↔ aligned check_de5ed7ab6582_1 e :=
  allSupported_iff check_de5ed7ab6582_1 e
example : tests check_de5ed7ab6582_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文节选
第一条（节选）　为了加强住宅电梯安全管理，预防事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e69ad47517e_1 : Rule :=
  ⟨"加强住宅电梯安全管理", "预防事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9e69ad47517e_1 (e : Evidence) :
    review check_9e69ad47517e_1 e = .allSupported ↔ aligned check_9e69ad47517e_1 e :=
  allSupported_iff check_9e69ad47517e_1 e
example : tests check_9e69ad47517e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第一条（节选）　为了加强农村自建住房管理，保障农村自建住房质量安全，推动和美乡村建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c797a636dfcc_1 : Rule :=
  ⟨"加强农村自建住房管理", "保障农村自建住房质量安全", ["推动和美乡村建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c797a636dfcc_1 (e : Evidence) :
    review check_c797a636dfcc_1 e = .allSupported ↔ aligned check_c797a636dfcc_1 e :=
  allSupported_iff check_c797a636dfcc_1 e
example : tests check_c797a636dfcc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第一条（节选）　为了加强城乡规划建设管理，促进经济社会可持续健康发展，根据《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc9e81568cf3_1 : Rule :=
  ⟨"加强城乡规划建设管理", "促进经济社会可持续健康发展", [], (some "根据《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fc9e81568cf3_1 (e : Evidence) :
    review check_fc9e81568cf3_1 e = .allSupported ↔ aligned check_fc9e81568cf3_1 e :=
  allSupported_iff check_fc9e81568cf3_1 e
example : tests check_fc9e81568cf3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第一条（节选）　为了加强机动车停车服务管理，满足人民群众合理停车需求，改善城市道路交通环境，提升城市管理水平，根据有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_93cc26c20709_1 : Rule :=
  ⟨"加强机动车停车服务管理", "满足人民群众合理停车需求", ["改善城市道路交通环境", "提升城市管理水平"], (some "根据有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_93cc26c20709_1 (e : Evidence) :
    review check_93cc26c20709_1 e = .allSupported ↔ aligned check_93cc26c20709_1 e :=
  allSupported_iff check_93cc26c20709_1 e
example : tests check_93cc26c20709_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第一条（节选）　为了促进城市绿化事业的发展，保护和改善城市生态环境，建设绿色宜居城市，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_64d87ce544c6_1 : Rule :=
  ⟨"促进城市绿化事业的发展", "保护和改善城市生态环境", ["建设绿色宜居城市"], (some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_64d87ce544c6_1 (e : Evidence) :
    review check_64d87ce544c6_1 e = .allSupported ↔ aligned check_64d87ce544c6_1 e :=
  allSupported_iff check_64d87ce544c6_1 e
example : tests check_64d87ce544c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第一条（节选）　为了规范和加强居民住宅区消防安全管理，预防火灾和减少火灾危害，保护人身和财产安全，根据《中华人民共和国消防法》《河南省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9665922ead78_1 : Rule :=
  ⟨"规范和加强居民住宅区消防安全管理", "预防火灾和减少火灾危害", ["保护人身和财产安全"], (some "根据《中华人民共和国消防法》《河南省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9665922ead78_1 (e : Evidence) :
    review check_9665922ead78_1 e = .allSupported ↔ aligned check_9665922ead78_1 e :=
  allSupported_iff check_9665922ead78_1 e
example : tests check_9665922ead78_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第一条（节选）　为了有效防治建设工地扬尘污染，保护和改善大气环境质量，保障公众健康，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a44181cdb2bd_1 : Rule :=
  ⟨"有效防治建设工地扬尘污染", "保护和改善大气环境质量", ["保障公众健康"], (some "根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a44181cdb2bd_1 (e : Evidence) :
    review check_a44181cdb2bd_1 e = .allSupported ↔ aligned check_a44181cdb2bd_1 e :=
  allSupported_iff check_a44181cdb2bd_1 e
example : tests check_a44181cdb2bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第一条（节选）　为了加强河道保护，保障防洪安全，改善河道生态环境，促进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国河道管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_64c74ade5b74_1 : Rule :=
  ⟨"加强河道保护", "保障防洪安全", ["改善河道生态环境", "促进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国河道管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_64c74ade5b74_1 (e : Evidence) :
    review check_64c74ade5b74_1 e = .allSupported ↔ aligned check_64c74ade5b74_1 e :=
  allSupported_iff check_64c74ade5b74_1 e
example : tests check_64c74ade5b74_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第一条（节选）　为了加强节约用水管理，科学合理利用水资源，提高用水效率和效益，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e66fd5f03f7b_1 : Rule :=
  ⟨"加强节约用水管理", "科学合理利用水资源", ["提高用水效率和效益", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e66fd5f03f7b_1 (e : Evidence) :
    review check_e66fd5f03f7b_1 e = .allSupported ↔ aligned check_e66fd5f03f7b_1 e :=
  allSupported_iff check_e66fd5f03f7b_1 e
example : tests check_e66fd5f03f7b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
