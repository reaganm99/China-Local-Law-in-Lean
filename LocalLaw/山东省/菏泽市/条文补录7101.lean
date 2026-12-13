import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第一条（节选）　为了加强12345政务服务便民热线的建设和管理，规范运转流程，提高为民服务和社会治理水平，维护公民、法人和其他组织（以下统称诉求人）的合法权益，依据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_53de64e33115_1 : Rule :=
  ⟨"加强12345政务服务便民热线的建设和管理", "规范运转流程", ["提高为民服务和社会治理水平", "维护公民、法人和其他组织（以下统称诉求人）的合法权益"], (some "依据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_53de64e33115_1 (e : Evidence) :
    review check_53de64e33115_1 e = .allSupported ↔ aligned check_53de64e33115_1 e :=
  allSupported_iff check_53de64e33115_1 e
example : tests check_53de64e33115_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第一条（节选）　为了优化营商环境，保护各类市场主体的合法权益，激发创新创业活力，促进本市经济社会高质量发展，根据国务院《优化营商环境条例》《山东省优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a599f01b7f1_1 : Rule :=
  ⟨"优化营商环境", "保护各类市场主体的合法权益", ["激发创新创业活力", "促进本市经济社会高质量发展"], (some "根据国务院《优化营商环境条例》《山东省优化营商环境条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0a599f01b7f1_1 (e : Evidence) :
    review check_0a599f01b7f1_1 e = .allSupported ↔ aligned check_0a599f01b7f1_1 e :=
  allSupported_iff check_0a599f01b7f1_1 e
example : tests check_0a599f01b7f1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第一条（节选）　为了促进儿童友好城市建设，推动城市高质量发展，保护儿童身心健康，保障儿童合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6fca230784dc_1 : Rule :=
  ⟨"促进儿童友好城市建设", "推动城市高质量发展", ["保护儿童身心健康", "保障儿童合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6fca230784dc_1 (e : Evidence) :
    review check_6fca230784dc_1 e = .allSupported ↔ aligned check_6fca230784dc_1 e :=
  allSupported_iff check_6fca230784dc_1 e
example : tests check_6fca230784dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第一条（节选）　为了规范地方立法活动，保证地方性法规质量，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《山东省地方立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa0e2ee84748_1 : Rule :=
  ⟨"规范地方立法活动", "保证地方性法规质量", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《山东省地方立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_fa0e2ee84748_1 (e : Evidence) :
    review check_fa0e2ee84748_1 e = .allSupported ↔ aligned check_fa0e2ee84748_1 e :=
  allSupported_iff check_fa0e2ee84748_1 e
example : tests check_fa0e2ee84748_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第一条（节选）　为了保护和改善土壤生态环境，预防和治理土壤污染，推动土壤资源永续利用，保障公众健康和生命安全，推进生态文明建设，根据《中华人民共和国生态环境法典》《山东省土壤污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b2a94ee0afa3_1 : Rule :=
  ⟨"保护和改善土壤生态环境", "预防和治理土壤污染", ["推动土壤资源永续利用", "保障公众健康和生命安全", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》《山东省土壤污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b2a94ee0afa3_1 (e : Evidence) :
    review check_b2a94ee0afa3_1 e = .allSupported ↔ aligned check_b2a94ee0afa3_1 e :=
  allSupported_iff check_b2a94ee0afa3_1 e
example : tests check_b2a94ee0afa3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第一条（节选）　为了加强城乡规划管理，保障城乡规划实施，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《山东省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9565b474d907_1 : Rule :=
  ⟨"加强城乡规划管理", "保障城乡规划实施", ["促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《山东省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9565b474d907_1 (e : Evidence) :
    review check_9565b474d907_1 e = .allSupported ↔ aligned check_9565b474d907_1 e :=
  allSupported_iff check_9565b474d907_1 e
example : tests check_9565b474d907_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第一条（节选）　为了加强城镇容貌和环境卫生管理，创造整洁优美城镇环境，促进城镇文明建设，提高居民生活质量，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8a8b041c14cb_1 : Rule :=
  ⟨"加强城镇容貌和环境卫生管理", "创造整洁优美城镇环境", ["促进城镇文明建设", "提高居民生活质量"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8a8b041c14cb_1 (e : Evidence) :
    review check_8a8b041c14cb_1 e = .allSupported ↔ aligned check_8a8b041c14cb_1 e :=
  allSupported_iff check_8a8b041c14cb_1 e
example : tests check_8a8b041c14cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》《山东省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27cc98f88101_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《山东省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_27cc98f88101_1 (e : Evidence) :
    review check_27cc98f88101_1 e = .allSupported ↔ aligned check_27cc98f88101_1 e :=
  allSupported_iff check_27cc98f88101_1 e
example : tests check_27cc98f88101_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第一条（节选）　为了保护和合理开发利用旅游资源，满足人民群众多样化、多层次旅游需求，促进旅游业持续健康发展，根据《中华人民共和国旅游法》《山东省旅游条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_309a301c4f9c_1 : Rule :=
  ⟨"保护和合理开发利用旅游资源", "满足人民群众多样化、多层次旅游需求", ["促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》《山东省旅游条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_309a301c4f9c_1 (e : Evidence) :
    review check_309a301c4f9c_1 e = .allSupported ↔ aligned check_309a301c4f9c_1 e :=
  allSupported_iff check_309a301c4f9c_1 e
example : tests check_309a301c4f9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第一条（节选）　为了保护和改善水环境，防治水污染，保障水生态安全，维护公众健康，推进菏泽生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》《山东省水污染防治条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0556c9396557_1 : Rule :=
  ⟨"保护和改善水环境", "防治水污染", ["保障水生态安全", "维护公众健康", "推进菏泽生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《山东省水污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0556c9396557_1 (e : Evidence) :
    review check_0556c9396557_1 e = .allSupported ↔ aligned check_0556c9396557_1 e :=
  allSupported_iff check_0556c9396557_1 e
example : tests check_0556c9396557_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人、物业服务人的合法权益，改善人民群众的居住和工作环境，促进和谐宜居社区建设，构建共建共治共享的社会治理格局，根据《中华人民共和国民法典》、国务院《物业管理条例》和《山东省物业管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1eda1e2d04f7_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人、物业服务人的合法权益", ["改善人民群众的居住和工作环境", "促进和谐宜居社区建设", "构建共建共治共享的社会治理格局"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《山东省物业管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1eda1e2d04f7_1 (e : Evidence) :
    review check_1eda1e2d04f7_1 e = .allSupported ↔ aligned check_1eda1e2d04f7_1 e :=
  allSupported_iff check_1eda1e2d04f7_1 e
example : tests check_1eda1e2d04f7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强菏泽非物质文化遗产保护、保存工作，根据《中华人民共和国非物质文化遗产法》《山东省非物质文化遗产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_051a3892848a_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强菏泽非物质文化遗产保护、保存工作", [], (some "根据《中华人民共和国非物质文化遗产法》《山东省非物质文化遗产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_051a3892848a_1 (e : Evidence) :
    review check_051a3892848a_1 e = .allSupported ↔ aligned check_051a3892848a_1 e :=
  allSupported_iff check_051a3892848a_1 e
example : tests check_051a3892848a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文节选
第一条（节选）　为了加强餐厨废弃物管理，保障食品安全，维护城乡环境卫生，促进资源循环利用，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e7f621587c86_1 : Rule :=
  ⟨"加强餐厨废弃物管理", "保障食品安全", ["维护城乡环境卫生", "促进资源循环利用"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_e7f621587c86_1 (e : Evidence) :
    review check_e7f621587c86_1 e = .allSupported ↔ aligned check_e7f621587c86_1 e :=
  allSupported_iff check_e7f621587c86_1 e
example : tests check_e7f621587c86_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第一条（节选）　为了加强黄河水资源节约集约利用，提高用水效率，保护和改善生态环境，推动经济社会高质量发展，根据《中华人民共和国水法》《中华人民共和国黄河保护法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dcde4a77fc55_1 : Rule :=
  ⟨"加强黄河水资源节约集约利用", "提高用水效率", ["保护和改善生态环境", "推动经济社会高质量发展"], (some "根据《中华人民共和国水法》《中华人民共和国黄河保护法》等法律法规"), (some "结合本市实际")⟩
theorem rule_dcde4a77fc55_1 (e : Evidence) :
    review check_dcde4a77fc55_1 e = .allSupported ↔ aligned check_dcde4a77fc55_1 e :=
  allSupported_iff check_dcde4a77fc55_1 e
example : tests check_dcde4a77fc55_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
