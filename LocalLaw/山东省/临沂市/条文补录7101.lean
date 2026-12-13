import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场活力，推动经济高质量发展，根据国务院《优化营商环境条例》《山东省优化营商环境条例》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4042fff46363_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场活力", "推动经济高质量发展"], (some "根据国务院《优化营商环境条例》《山东省优化营商环境条例》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_4042fff46363_1 (e : Evidence) :
    review check_4042fff46363_1 e = .allSupported ↔ aligned check_4042fff46363_1 e :=
  allSupported_iff check_4042fff46363_1 e
example : tests check_4042fff46363_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第一条（节选）　为了实施乡村振兴战略，推进健康乡村建设，提高村民健康水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a2182ab675fe_1 : Rule :=
  ⟨"实施乡村振兴战略", "推进健康乡村建设", ["提高村民健康水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a2182ab675fe_1 (e : Evidence) :
    review check_a2182ab675fe_1 e = .allSupported ↔ aligned check_a2182ab675fe_1 e :=
  allSupported_iff check_a2182ab675fe_1 e
example : tests check_a2182ab675fe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第一条（节选）　为了积极应对人口老龄化，规范养老服务工作，完善养老服务体系，促进养老服务事业健康发展，根据《中华人民共和国老年人权益保障法》《山东省老年人权益保障条例》《山东省养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dfa819ccc36d_1 : Rule :=
  ⟨"积极应对人口老龄化", "规范养老服务工作", ["完善养老服务体系", "促进养老服务事业健康发展"], (some "根据《中华人民共和国老年人权益保障法》《山东省老年人权益保障条例》《山东省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_dfa819ccc36d_1 (e : Evidence) :
    review check_dfa819ccc36d_1 e = .allSupported ↔ aligned check_dfa819ccc36d_1 e :=
  allSupported_iff check_dfa819ccc36d_1 e
example : tests check_dfa819ccc36d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第一条（节选）　为了规范制定地方性法规活动，保证地方性法规质量，发挥地方立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《山东省制定和批准地方性法规条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a839ff582847_1 : Rule :=
  ⟨"规范制定地方性法规活动", "保证地方性法规质量", ["发挥地方立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《山东省制定和批准地方性法规条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_a839ff582847_1 (e : Evidence) :
    review check_a839ff582847_1 e = .allSupported ↔ aligned check_a839ff582847_1 e :=
  allSupported_iff check_a839ff582847_1 e
example : tests check_a839ff582847_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b
原文节选
第一条（节选）　为了加强单用途预付消费卡管理，保护消费者的合法权益，维护市场秩序，防范社会风险，根据《中华人民共和国消费者权益保护法》《中华人民共和国消费者权益保护法实施条例》和《山东省消费者权益保护条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_dc396c7c52fb_1 : Rule :=
  ⟨"加强单用途预付消费卡管理", "保护消费者的合法权益", ["维护市场秩序", "防范社会风险"], (some "根据《中华人民共和国消费者权益保护法》《中华人民共和国消费者权益保护法实施条例》和《山东省消费者权益保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_dc396c7c52fb_1 (e : Evidence) :
    review check_dc396c7c52fb_1 e = .allSupported ↔ aligned check_dc396c7c52fb_1 e :=
  allSupported_iff check_dc396c7c52fb_1 e
example : tests check_dc396c7c52fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第一条（节选）　为了加强城镇容貌和环境卫生管理，创造和维护整洁、优美、文明、宜居的环境，提高居民生活质量，根据《城市市容和环境卫生管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0321c164980a_1 : Rule :=
  ⟨"加强城镇容貌和环境卫生管理", "创造和维护整洁、优美、文明、宜居的环境", ["提高居民生活质量"], (some "根据《城市市容和环境卫生管理条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0321c164980a_1 (e : Evidence) :
    review check_0321c164980a_1 e = .allSupported ↔ aligned check_0321c164980a_1 e :=
  allSupported_iff check_0321c164980a_1 e
example : tests check_0321c164980a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》《山东省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e9af02c37e22_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》《山东省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e9af02c37e22_1 (e : Evidence) :
    review check_e9af02c37e22_1 e = .allSupported ↔ aligned check_e9af02c37e22_1 e :=
  allSupported_iff check_e9af02c37e22_1 e
example : tests check_e9af02c37e22_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第一条（节选）　为了全面实施乡村振兴战略，推进新时代农村精神文明建设，培育文明乡风、良好家风、淳朴民风，提升村民文明素养和乡村社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5697bfb4a235_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "推进新时代农村精神文明建设", ["培育文明乡风、良好家风、淳朴民风", "提升村民文明素养和乡村社会文明水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5697bfb4a235_1 (e : Evidence) :
    review check_5697bfb4a235_1 e = .allSupported ↔ aligned check_5697bfb4a235_1 e :=
  allSupported_iff check_5697bfb4a235_1 e
example : tests check_5697bfb4a235_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第一条（节选）　为了服务和保障乡村振兴战略的实施，推动乡村治理体系和治理能力现代化，建设法治乡村，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a625f311ba97_1 : Rule :=
  ⟨"服务和保障乡村振兴战略的实施", "推动乡村治理体系和治理能力现代化", ["建设法治乡村"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a625f311ba97_1 (e : Evidence) :
    review check_a625f311ba97_1 e = .allSupported ↔ aligned check_a625f311ba97_1 e :=
  allSupported_iff check_a625f311ba97_1 e
example : tests check_a625f311ba97_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业使用人和物业服务人等相关主体的合法权益，建设和谐宜居社区，根据《中华人民共和国民法典》《物业管理条例》和《山东省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_690be2bd64f6_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业使用人和物业服务人等相关主体的合法权益", ["建设和谐宜居社区"], (some "根据《中华人民共和国民法典》《物业管理条例》和《山东省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_690be2bd64f6_1 (e : Evidence) :
    review check_690be2bd64f6_1 e = .allSupported ↔ aligned check_690be2bd64f6_1 e :=
  allSupported_iff check_690be2bd64f6_1 e
example : tests check_690be2bd64f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第一条（节选）　为了促进电力事业发展，保障电力建设、供应使用和安全运行，维护电力投资者、经营者和使用者合法权益，根据《中华人民共和国电力法》《电力供应与使用条例》《电力设施保护条例》和《山东省电力设施和电能保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a47a0798b4f2_1 : Rule :=
  ⟨"促进电力事业发展", "保障电力建设、供应使用和安全运行", ["维护电力投资者、经营者和使用者合法权益"], (some "根据《中华人民共和国电力法》《电力供应与使用条例》《电力设施保护条例》和《山东省电力设施和电能保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a47a0798b4f2_1 (e : Evidence) :
    review check_a47a0798b4f2_1 e = .allSupported ↔ aligned check_a47a0798b4f2_1 e :=
  allSupported_iff check_a47a0798b4f2_1 e
example : tests check_a47a0798b4f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第一条（节选）　为了加强电梯安全工作，预防和减少电梯安全事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》和《山东省特种设备安全条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_43edd8188fe4_1 : Rule :=
  ⟨"加强电梯安全工作", "预防和减少电梯安全事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》和《山东省特种设备安全条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_43edd8188fe4_1 (e : Evidence) :
    review check_43edd8188fe4_1 e = .allSupported ↔ aligned check_43edd8188fe4_1 e :=
  allSupported_iff check_43edd8188fe4_1 e
example : tests check_43edd8188fe4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第一条（节选）　为了加强红色文化的保护与传承，弘扬沂蒙精神，加强爱国主义和革命传统教育，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8f262eb76525_1 : Rule :=
  ⟨"加强红色文化的保护与传承", "弘扬沂蒙精神", ["加强爱国主义和革命传统教育", "培育和践行社会主义核心价值观"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8f262eb76525_1 (e : Evidence) :
    review check_8f262eb76525_1 e = .allSupported ↔ aligned check_8f262eb76525_1 e :=
  allSupported_iff check_8f262eb76525_1 e
example : tests check_8f262eb76525_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第一条（节选）　为了建设美丽乡村，推动乡村全面振兴，促进经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_43f16a4da418_1 : Rule :=
  ⟨"建设美丽乡村", "推动乡村全面振兴", ["促进经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_43f16a4da418_1 (e : Evidence) :
    review check_43f16a4da418_1 e = .allSupported ↔ aligned check_43f16a4da418_1 e :=
  allSupported_iff check_43f16a4da418_1 e
example : tests check_43f16a4da418_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第一条（节选）　为了加强蒙山生态环境保护，合理利用蒙山资源，推进生态文明建设，促进经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_211ac0401dbe_1 : Rule :=
  ⟨"加强蒙山生态环境保护", "合理利用蒙山资源", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_211ac0401dbe_1 (e : Evidence) :
    review check_211ac0401dbe_1 e = .allSupported ↔ aligned check_211ac0401dbe_1 e :=
  allSupported_iff check_211ac0401dbe_1 e
example : tests check_211ac0401dbe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》《中华人民共和国水法》《山东省水资源条例》《山东省水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_24b216551924_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障饮用水安全", ["维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》《山东省水资源条例》《山东省水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_24b216551924_1 (e : Evidence) :
    review check_24b216551924_1 e = .allSupported ↔ aligned check_24b216551924_1 e :=
  allSupported_iff check_24b216551924_1 e
example : tests check_24b216551924_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
