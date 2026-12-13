import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第一条（节选）　为了充分发挥市场在资源配置中的决定性作用，更好发挥政府作用，着力创造更加公平、更有活力的市场环境，推动经济高质量发展，根据国务院《优化营商环境条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_485ca466dd1f_1 : Rule :=
  ⟨"充分发挥市场在资源配置中的决定性作用", "更好发挥政府作用", ["着力创造更加公平、更有活力的市场环境", "推动经济高质量发展"], (some "根据国务院《优化营商环境条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_485ca466dd1f_1 (e : Evidence) :
    review check_485ca466dd1f_1 e = .allSupported ↔ aligned check_485ca466dd1f_1 e :=
  allSupported_iff check_485ca466dd1f_1 e
example : tests check_485ca466dd1f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第一条（节选）　为了规范立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_689b32c685c6_1 : Rule :=
  ⟨"规范立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的规定"), (some "结合本市实际")⟩
theorem rule_689b32c685c6_1 (e : Evidence) :
    review check_689b32c685c6_1 e = .allSupported ↔ aligned check_689b32c685c6_1 e :=
  allSupported_iff check_689b32c685c6_1 e
example : tests check_689b32c685c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第一条（节选）　为了保护和改善品清湖生态环境，保护品清湖海洋资源，防治污染损害，保障品清湖生态安全和公众健康，推进生态文明建设，促进经济社会可持续发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国海域使用管理法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_413127287423_1 : Rule :=
  ⟨"保护和改善品清湖生态环境", "保护品清湖海洋资源", ["防治污染损害", "保障品清湖生态安全和公众健康", "推进生态文明建设", "促进经济社会可持续发展", "实现人与自然和谐共生"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国海域使用管理法》等法律法规"), (some "结合本市实际")⟩
theorem rule_413127287423_1 (e : Evidence) :
    review check_413127287423_1 e = .allSupported ↔ aligned check_413127287423_1 e :=
  allSupported_iff check_413127287423_1 e
example : tests check_413127287423_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕尾市城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be
原文节选
第一条（节选）　为了规范城乡生活垃圾分类管理，保护和改善城乡环境，推进生态文明和社会文明建设，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6bcbf1f710e4_1 : Rule :=
  ⟨"规范城乡生活垃圾分类管理", "保护和改善城乡环境", ["推进生态文明和社会文明建设"], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_6bcbf1f710e4_1 (e : Evidence) :
    review check_6bcbf1f710e4_1 e = .allSupported ↔ aligned check_6bcbf1f710e4_1 e :=
  allSupported_iff check_6bcbf1f710e4_1 e
example : tests check_6bcbf1f710e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第一条（节选）　为了加强城乡电力线、通信线、广播电视线及其附属设施（以下统称三线）管理，规范三线建设，保障三线安全运行，提升城乡人居环境品质，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ff37d4643af_1 : Rule :=
  ⟨"加强城乡电力线、通信线、广播电视线及其附属设施（以下统称三线）管理", "规范三线建设", ["保障三线安全运行", "提升城乡人居环境品质"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_7ff37d4643af_1 (e : Evidence) :
    review check_7ff37d4643af_1 e = .allSupported ↔ aligned check_7ff37d4643af_1 e :=
  allSupported_iff check_7ff37d4643af_1 e
example : tests check_7ff37d4643af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明的城市环境，根据《城市市容和环境卫生管理条例》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_54e14f82404f_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明的城市环境", [], (some "根据《城市市容和环境卫生管理条例》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_54e14f82404f_1 (e : Evidence) :
    review check_54e14f82404f_1 e = .allSupported ↔ aligned check_54e14f82404f_1 e :=
  allSupported_iff check_54e14f82404f_1 e
example : tests check_54e14f82404f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第一条（节选）　为了规范城市管理，提高城市管理和公共服务水平，建设文明和谐、宜居宜业宜游的现代化滨海城市，推进城市治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a24f30ef88c4_1 : Rule :=
  ⟨"规范城市管理", "提高城市管理和公共服务水平", ["建设文明和谐、宜居宜业宜游的现代化滨海城市", "推进城市治理体系和治理能力现代化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a24f30ef88c4_1 (e : Evidence) :
    review check_a24f30ef88c4_1 e = .allSupported ↔ aligned check_a24f30ef88c4_1 e :=
  allSupported_iff check_a24f30ef88c4_1 e
example : tests check_a24f30ef88c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第一条（节选）　为防治扬尘污染，保护和改善大气环境质量，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6f3808e8ec6e_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境质量", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_6f3808e8ec6e_1 (e : Evidence) :
    review check_6f3808e8ec6e_1 e = .allSupported ↔ aligned check_6f3808e8ec6e_1 e :=
  allSupported_iff check_6f3808e8ec6e_1 e
example : tests check_6f3808e8ec6e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第一条（节选）　为了保护水生态环境，防治水污染，保障公众健康，促进经济社会与环境协调发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf13a5c89a4c_1 : Rule :=
  ⟨"保护水生态环境", "防治水污染", ["保障公众健康", "促进经济社会与环境协调发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律法规"), (some "结合本市实际")⟩
theorem rule_bf13a5c89a4c_1 (e : Evidence) :
    review check_bf13a5c89a4c_1 e = .allSupported ↔ aligned check_bf13a5c89a4c_1 e :=
  allSupported_iff check_bf13a5c89a4c_1 e
example : tests check_bf13a5c89a4c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第一条（节选）　为了加强海砂资源保护、利用与管理，保障海域生态安全，发挥海砂资源在经济、社会、文化和生态文明建设中的作用，根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》、《中华人民共和国海域使用管理法》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6e496d53be81_1 : Rule :=
  ⟨"加强海砂资源保护、利用与管理", "保障海域生态安全", ["发挥海砂资源在经济、社会、文化和生态文明建设中的作用"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》、《中华人民共和国海域使用管理法》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_6e496d53be81_1 (e : Evidence) :
    review check_6e496d53be81_1 e = .allSupported ↔ aligned check_6e496d53be81_1 e :=
  allSupported_iff check_6e496d53be81_1 e
example : tests check_6e496d53be81_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第一条（节选）　为了促进现代化海洋牧场发展，加强海洋生态环境保护，推动海洋经济高质量发展，推进海洋强市建设，根据《中华人民共和国生态环境法典》、《中华人民共和国渔业法》、《中华人民共和国海域使用管理法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b1902ca1f376_1 : Rule :=
  ⟨"促进现代化海洋牧场发展", "加强海洋生态环境保护", ["推动海洋经济高质量发展", "推进海洋强市建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国渔业法》、《中华人民共和国海域使用管理法》等法律法规"), (some "结合本市实际")⟩
theorem rule_b1902ca1f376_1 (e : Evidence) :
    review check_b1902ca1f376_1 e = .allSupported ↔ aligned check_b1902ca1f376_1 e :=
  allSupported_iff check_b1902ca1f376_1 e
example : tests check_b1902ca1f376_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第一条（节选）　为了促进电力事业的发展，加强电力设施的规划、建设和保护，维护供用电秩序和社会公共安全，根据《中华人民共和国电力法》《电力设施保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a0db946e73b_1 : Rule :=
  ⟨"促进电力事业的发展", "加强电力设施的规划、建设和保护", ["维护供用电秩序和社会公共安全"], (some "根据《中华人民共和国电力法》《电力设施保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_0a0db946e73b_1 (e : Evidence) :
    review check_0a0db946e73b_1 e = .allSupported ↔ aligned check_0a0db946e73b_1 e :=
  allSupported_iff check_0a0db946e73b_1 e
example : tests check_0a0db946e73b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第一条（节选）　为了规范和促进本市矛盾纠纷预防化解工作，保障人民群众合法权益，维护社会和谐稳定，完善社会治理体系，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9cb46f0e8a75_1 : Rule :=
  ⟨"规范和促进本市矛盾纠纷预防化解工作", "保障人民群众合法权益", ["维护社会和谐稳定", "完善社会治理体系"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_9cb46f0e8a75_1 (e : Evidence) :
    review check_9cb46f0e8a75_1 e = .allSupported ↔ aligned check_9cb46f0e8a75_1 e :=
  allSupported_iff check_9cb46f0e8a75_1 e
example : tests check_9cb46f0e8a75_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
