import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第一条（节选）　为了保护和合理开发利用乡村旅游资源，保障旅游者、旅游经营者和从业人员的合法权益，促进乡村旅游持续健康发展，推动乡村振兴战略落地落实，根据《中华人民共和国乡村振兴促进法》、《中华人民共和国旅游法》、《河北省旅游条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3a90b009dca9_1 : Rule :=
  ⟨"保护和合理开发利用乡村旅游资源", "保障旅游者、旅游经营者和从业人员的合法权益", ["促进乡村旅游持续健康发展", "推动乡村振兴战略落地落实"], (some "根据《中华人民共和国乡村振兴促进法》、《中华人民共和国旅游法》、《河北省旅游条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_3a90b009dca9_1 (e : Evidence) :
    review check_3a90b009dca9_1 e = .allSupported ↔ aligned check_3a90b009dca9_1 e :=
  allSupported_iff check_3a90b009dca9_1 e
example : tests check_3a90b009dca9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第一条（节选）　为了规范本市地方立法活动，健全立法制度，提高地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《河北省地方立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_76f97ed2bf2d_1 : Rule :=
  ⟨"规范本市地方立法活动", "健全立法制度", ["提高地方立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《河北省地方立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_76f97ed2bf2d_1 (e : Evidence) :
    review check_76f97ed2bf2d_1 e = .allSupported ↔ aligned check_76f97ed2bf2d_1 e :=
  allSupported_iff check_76f97ed2bf2d_1 e
example : tests check_76f97ed2bf2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第一条（节选）　为了保护和改善生态环境，防治土壤污染，推动土壤资源永续利用，保障农产品质量安全和人居环境安全，推进京津冀水源涵养功能区、国家生态文明建设先行区建设，根据《中华人民共和国生态环境法典》、《河北省土壤污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4d5eaad957ba_1 : Rule :=
  ⟨"保护和改善生态环境", "防治土壤污染", ["推动土壤资源永续利用", "保障农产品质量安全和人居环境安全", "推进京津冀水源涵养功能区、国家生态文明建设先行区建设"], (some "根据《中华人民共和国生态环境法典》、《河北省土壤污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4d5eaad957ba_1 (e : Evidence) :
    review check_4d5eaad957ba_1 e = .allSupported ↔ aligned check_4d5eaad957ba_1 e :=
  allSupported_iff check_4d5eaad957ba_1 e
example : tests check_4d5eaad957ba_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明的城市环境，根据国务院《城市市容和环境卫生管理条例》《河北省城市市容和环境卫生管理条例》及有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_08bf0beaa2b4_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》《河北省城市市容和环境卫生管理条例》及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_08bf0beaa2b4_1 (e : Evidence) :
    review check_08bf0beaa2b4_1 e = .allSupported ↔ aligned check_08bf0beaa2b4_1 e :=
  allSupported_iff check_08bf0beaa2b4_1 e
example : tests check_08bf0beaa2b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第一条（节选）　为了规范基层矛盾纠纷排查化解工作，保障人民群众合法权益，维护社会和谐稳定，推进基层治理体系和治理能力现代化，保障法治承德、平安承德建设，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c6a337a87b6d_1 : Rule :=
  ⟨"规范基层矛盾纠纷排查化解工作", "保障人民群众合法权益", ["维护社会和谐稳定", "推进基层治理体系和治理能力现代化", "保障法治承德、平安承德建设"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_c6a337a87b6d_1 (e : Evidence) :
    review check_c6a337a87b6d_1 e = .allSupported ↔ aligned check_c6a337a87b6d_1 e :=
  allSupported_iff check_c6a337a87b6d_1 e
example : tests check_c6a337a87b6d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第一条（节选）　为了保护和改善生态环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》、《中华人民共和国大气污染防治法》、《河北省大气污染防治条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6aecc2db863b_1 : Rule :=
  ⟨"保护和改善生态环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国大气污染防治法》、《河北省大气污染防治条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_6aecc2db863b_1 (e : Evidence) :
    review check_6aecc2db863b_1 e = .allSupported ↔ aligned check_6aecc2db863b_1 e :=
  allSupported_iff check_6aecc2db863b_1 e
example : tests check_6aecc2db863b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第一条（节选）　为了促进居家养老服务事业健康发展，满足居家老年人的养老服务需求，提高老年人生活质量，根据《中华人民共和国老年人权益保障法》、《河北省居家养老服务条例》、《河北省养老服务条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_20d0fb88607a_1 : Rule :=
  ⟨"促进居家养老服务事业健康发展", "满足居家老年人的养老服务需求", ["提高老年人生活质量"], (some "根据《中华人民共和国老年人权益保障法》、《河北省居家养老服务条例》、《河北省养老服务条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_20d0fb88607a_1 (e : Evidence) :
    review check_20d0fb88607a_1 e = .allSupported ↔ aligned check_20d0fb88607a_1 e :=
  allSupported_iff check_20d0fb88607a_1 e
example : tests check_20d0fb88607a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第一条（节选）　为了加强对工业遗产的保护与利用，传承和展示承德工业文明，弘扬历史文化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e2179c0ff4c_1 : Rule :=
  ⟨"加强对工业遗产的保护与利用", "传承和展示承德工业文明", ["弘扬历史文化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0e2179c0ff4c_1 (e : Evidence) :
    review check_0e2179c0ff4c_1 e = .allSupported ↔ aligned check_0e2179c0ff4c_1 e :=
  allSupported_iff check_0e2179c0ff4c_1 e
example : tests check_0e2179c0ff4c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文节选
第一条（节选）　为了促进快递业健康发展，加强快递业的监督管理，保障快递安全，保护快递用户合法权益，根据《中华人民共和国邮政法》、《快递暂行条例》、《河北省邮政条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac6330a8d3fd_1 : Rule :=
  ⟨"促进快递业健康发展", "加强快递业的监督管理", ["保障快递安全", "保护快递用户合法权益"], (some "根据《中华人民共和国邮政法》、《快递暂行条例》、《河北省邮政条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ac6330a8d3fd_1 (e : Evidence) :
    review check_ac6330a8d3fd_1 e = .allSupported ↔ aligned check_ac6330a8d3fd_1 e :=
  allSupported_iff check_ac6330a8d3fd_1 e
example : tests check_ac6330a8d3fd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第一条（节选）　为了规范旅游市场秩序，维护旅游者、旅游经营者和旅游从业人员的合法权益，促进我市旅游业持续健康发展和国际生态旅游城市建设，依据《中华人民共和国旅游法》《河北省旅游条例》等相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c421be4ed2c_1 : Rule :=
  ⟨"规范旅游市场秩序", "维护旅游者、旅游经营者和旅游从业人员的合法权益", ["促进我市旅游业持续健康发展和国际生态旅游城市建设"], (some "依据《中华人民共和国旅游法》《河北省旅游条例》等相关法律法规"), (some "结合本市实际")⟩
theorem rule_6c421be4ed2c_1 (e : Evidence) :
    review check_6c421be4ed2c_1 e = .allSupported ↔ aligned check_6c421be4ed2c_1 e :=
  allSupported_iff check_6c421be4ed2c_1 e
example : tests check_6c421be4ed2c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第一条（节选）　为了规范停车场的管理，改善城市停车环境，维护交通秩序，提升城市管理水平，根据《中华人民共和国道路交通安全法》《河北省实施〈中华人民共和国道路交通安全法〉办法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7715a93d7ca0_1 : Rule :=
  ⟨"规范停车场的管理", "改善城市停车环境", ["维护交通秩序", "提升城市管理水平"], (some "根据《中华人民共和国道路交通安全法》《河北省实施〈中华人民共和国道路交通安全法〉办法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_7715a93d7ca0_1 (e : Evidence) :
    review check_7715a93d7ca0_1 e = .allSupported ↔ aligned check_7715a93d7ca0_1 e :=
  allSupported_iff check_7715a93d7ca0_1 e
example : tests check_7715a93d7ca0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第一条（节选）　为了加强和规范本行政区域内水源涵养保护工作，推进水源涵养功能区建设，实现京津冀协同发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_29d50d881d55_1 : Rule :=
  ⟨"加强和规范本行政区域内水源涵养保护工作", "推进水源涵养功能区建设", ["实现京津冀协同发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_29d50d881d55_1 (e : Evidence) :
    review check_29d50d881d55_1 e = .allSupported ↔ aligned check_29d50d881d55_1 e :=
  allSupported_iff check_29d50d881d55_1 e
example : tests check_29d50d881d55_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第一条（节选）　为了加强爱国卫生工作，提升社会健康综合治理能力，提高人民健康水平，促进文明、健康承德建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aab4eb1745e5_1 : Rule :=
  ⟨"加强爱国卫生工作", "提升社会健康综合治理能力", ["提高人民健康水平", "促进文明、健康承德建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_aab4eb1745e5_1 (e : Evidence) :
    review check_aab4eb1745e5_1 e = .allSupported ↔ aligned check_aab4eb1745e5_1 e :=
  allSupported_iff check_aab4eb1745e5_1 e
example : tests check_aab4eb1745e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第一条（节选）　为了规范社会信用管理，促进社会信用体系建设，营造诚实守信的社会环境，提高全社会的诚信意识和信用水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c9bfc578c8ab_1 : Rule :=
  ⟨"规范社会信用管理", "促进社会信用体系建设", ["营造诚实守信的社会环境", "提高全社会的诚信意识和信用水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c9bfc578c8ab_1 (e : Evidence) :
    review check_c9bfc578c8ab_1 e = .allSupported ↔ aligned check_c9bfc578c8ab_1 e :=
  allSupported_iff check_c9bfc578c8ab_1 e
example : tests check_c9bfc578c8ab_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第一条（节选）　为了促进全市节约用水，保障水安全，推进生态文明建设，推动经济社会高质量发展，根据《中华人民共和国水法》、《节约用水条例》、《河北省节约用水条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3a026e843f07_1 : Rule :=
  ⟨"促进全市节约用水", "保障水安全", ["推进生态文明建设", "推动经济社会高质量发展"], (some "根据《中华人民共和国水法》、《节约用水条例》、《河北省节约用水条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_3a026e843f07_1 (e : Evidence) :
    review check_3a026e843f07_1 e = .allSupported ↔ aligned check_3a026e843f07_1 e :=
  allSupported_iff check_3a026e843f07_1 e
example : tests check_3a026e843f07_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第一条（节选）　为了加强非物质文化遗产保护，传承和弘扬中华优秀传统文化，根据《中华人民共和国非物质文化遗产法》、《河北省非物质文化遗产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e1996166b936_1 : Rule :=
  ⟨"加强非物质文化遗产保护", "传承和弘扬中华优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》、《河北省非物质文化遗产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e1996166b936_1 (e : Evidence) :
    review check_e1996166b936_1 e = .allSupported ↔ aligned check_e1996166b936_1 e :=
  allSupported_iff check_e1996166b936_1 e
example : tests check_e1996166b936_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
