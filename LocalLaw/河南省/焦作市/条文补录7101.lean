import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第一条（节选）　为了加强中小学校幼儿园安全管理，保障学生和教职工的人身、财产安全，维护学校正常教育教学秩序，根据《中华人民共和国教育法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f3cca04da104_1 : Rule :=
  ⟨"加强中小学校幼儿园安全管理", "保障学生和教职工的人身、财产安全", ["维护学校正常教育教学秩序"], (some "根据《中华人民共和国教育法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f3cca04da104_1 (e : Evidence) :
    review check_f3cca04da104_1 e = .allSupported ↔ aligned check_f3cca04da104_1 e :=
  allSupported_iff check_f3cca04da104_1 e
example : tests check_f3cca04da104_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第一条（节选）　为了加强中小学校、幼儿园的规划和建设，促进教育事业健康发展，根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac034c418a84_1 : Rule :=
  ⟨"加强中小学校、幼儿园的规划和建设", "促进教育事业健康发展", [], (some "根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ac034c418a84_1 (e : Evidence) :
    review check_ac034c418a84_1 e = .allSupported ↔ aligned check_ac034c418a84_1 e :=
  allSupported_iff check_ac034c418a84_1 e
example : tests check_ac034c418a84_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第一条（节选）　为了保障旅游者、旅游经营者和从业人员的合法权益，有效保护生态环境，合理利用旅游资源，促进全域旅游持续健康高质量发展，根据《中华人民共和国旅游法》《河南省旅游条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0c77b42616b3_1 : Rule :=
  ⟨"保障旅游者、旅游经营者和从业人员的合法权益", "有效保护生态环境", ["合理利用旅游资源", "促进全域旅游持续健康高质量发展"], (some "根据《中华人民共和国旅游法》《河南省旅游条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0c77b42616b3_1 (e : Evidence) :
    review check_0c77b42616b3_1 e = .allSupported ↔ aligned check_0c77b42616b3_1 e :=
  allSupported_iff check_0c77b42616b3_1 e
example : tests check_0c77b42616b3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第一条（节选）　为了促进公园事业发展，改善人居环境，推进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5c8356ed507_1 : Rule :=
  ⟨"促进公园事业发展", "改善人居环境", ["推进生态文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d5c8356ed507_1 (e : Evidence) :
    review check_d5c8356ed507_1 e = .allSupported ↔ aligned check_d5c8356ed507_1 e :=
  allSupported_iff check_d5c8356ed507_1 e
example : tests check_d5c8356ed507_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第一条（节选）　为了积极应对人口老龄化，完善养老服务体系，促进养老服务事业健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fcbba564cc12_1 : Rule :=
  ⟨"积极应对人口老龄化", "完善养老服务体系", ["促进养老服务事业健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fcbba564cc12_1 (e : Evidence) :
    review check_fcbba564cc12_1 e = .allSupported ↔ aligned check_fcbba564cc12_1 e :=
  allSupported_iff check_fcbba564cc12_1 e
example : tests check_fcbba564cc12_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文节选
第一条（节选）　为了加强农村公路交通安全设施的建设管理，预防和减少交通事故，保护人民群众人身和财产安全，保障农村公路安全畅通，根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》、国务院《农村公路条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_80e786fd73f1_1 : Rule :=
  ⟨"加强农村公路交通安全设施的建设管理", "预防和减少交通事故", ["保护人民群众人身和财产安全", "保障农村公路安全畅通"], (some "根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》、国务院《农村公路条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_80e786fd73f1_1 (e : Evidence) :
    review check_80e786fd73f1_1 e = .allSupported ↔ aligned check_80e786fd73f1_1 e :=
  allSupported_iff check_80e786fd73f1_1 e
example : tests check_80e786fd73f1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第一条（节选）　为了保护焦作市北山生态环境，科学利用北山资源，推进生态文明建设，保障经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1083206f7556_1 : Rule :=
  ⟨"保护焦作市北山生态环境", "科学利用北山资源", ["推进生态文明建设", "保障经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1083206f7556_1 (e : Evidence) :
    review check_1083206f7556_1 e = .allSupported ↔ aligned check_1083206f7556_1 e :=
  allSupported_iff check_1083206f7556_1 e
example : tests check_1083206f7556_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第一条（节选）　为了加强国土空间规划管理，优化国土空间布局，推进生态文明建设，促进经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad3f4c51018f_1 : Rule :=
  ⟨"加强国土空间规划管理", "优化国土空间布局", ["推进生态文明建设", "促进经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ad3f4c51018f_1 (e : Evidence) :
    review check_ad3f4c51018f_1 e = .allSupported ↔ aligned check_ad3f4c51018f_1 e :=
  allSupported_iff check_ad3f4c51018f_1 e
example : tests check_ad3f4c51018f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，根据《中华人民共和国立法法》、《河南省地方立法条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2171a2ca3155_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", [], (some "根据《中华人民共和国立法法》、《河南省地方立法条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2171a2ca3155_1 (e : Evidence) :
    review check_2171a2ca3155_1 e = .allSupported ↔ aligned check_2171a2ca3155_1 e :=
  allSupported_iff check_2171a2ca3155_1 e
example : tests check_2171a2ca3155_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第一条（节选）　为了提高城乡社区治理水平，推进基层治理体系和治理能力现代化，促进社会和谐稳定，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0adaa575d7d1_1 : Rule :=
  ⟨"提高城乡社区治理水平", "推进基层治理体系和治理能力现代化", ["促进社会和谐稳定"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0adaa575d7d1_1 (e : Evidence) :
    review check_0adaa575d7d1_1 e = .allSupported ↔ aligned check_0adaa575d7d1_1 e :=
  allSupported_iff check_0adaa575d7d1_1 e
example : tests check_0adaa575d7d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美的城市工作、生活环境，根据国务院《城市市容和环境卫生管理条例》及有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_207f9aafe634_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美的城市工作、生活环境", [], (some "根据国务院《城市市容和环境卫生管理条例》及有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_207f9aafe634_1 (e : Evidence) :
    review check_207f9aafe634_1 e = .allSupported ↔ aligned check_207f9aafe634_1 e :=
  allSupported_iff check_207f9aafe634_1 e
example : tests check_207f9aafe634_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第一条（节选）　为了保护和改善大气环境，防治大气污染，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，全面推进美丽焦作建设，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0abe56a7124d_1 : Rule :=
  ⟨"保护和改善大气环境", "防治大气污染", ["保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "建设生态文明", "全面推进美丽焦作建设", "加快推进人与自然和谐共生的现代化"], (some "根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0abe56a7124d_1 (e : Evidence) :
    review check_0abe56a7124d_1 e = .allSupported ↔ aligned check_0abe56a7124d_1 e :=
  allSupported_iff check_0abe56a7124d_1 e
example : tests check_0abe56a7124d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第一条（节选）　为了加强大沙河保护，保障防洪安全，统筹推进沿河国土空间协调发展，促进生态文明建设和经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dbc64dfbe1ad_1 : Rule :=
  ⟨"加强大沙河保护", "保障防洪安全", ["统筹推进沿河国土空间协调发展", "促进生态文明建设和经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dbc64dfbe1ad_1 (e : Evidence) :
    review check_dbc64dfbe1ad_1 e = .allSupported ↔ aligned check_dbc64dfbe1ad_1 e :=
  allSupported_iff check_dbc64dfbe1ad_1 e
example : tests check_dbc64dfbe1ad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第一条（节选）　为了保护和发展太极拳，弘扬中华优秀传统文化，推进中国特色社会主义文化建设，根据《中华人民共和国非物质文化遗产法》《河南省非物质文化遗产保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_39c6edf11b33_1 : Rule :=
  ⟨"保护和发展太极拳", "弘扬中华优秀传统文化", ["推进中国特色社会主义文化建设"], (some "根据《中华人民共和国非物质文化遗产法》《河南省非物质文化遗产保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_39c6edf11b33_1 (e : Evidence) :
    review check_39c6edf11b33_1 e = .allSupported ↔ aligned check_39c6edf11b33_1 e :=
  allSupported_iff check_39c6edf11b33_1 e
example : tests check_39c6edf11b33_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，节约资源，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a155eacb85eb_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["节约资源", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a155eacb85eb_1 (e : Evidence) :
    review check_a155eacb85eb_1 e = .allSupported ↔ aligned check_a155eacb85eb_1 e :=
  allSupported_iff check_a155eacb85eb_1 e
example : tests check_a155eacb85eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
