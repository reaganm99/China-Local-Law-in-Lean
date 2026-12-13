import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第一条（节选）　为了加强中小学校、幼儿园规划建设，保障中小学校、幼儿园规划建设与当地经济社会发展相适应，促进教育事业高质量发展，根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e9d104412a2_1 : Rule :=
  ⟨"加强中小学校、幼儿园规划建设", "保障中小学校、幼儿园规划建设与当地经济社会发展相适应", ["促进教育事业高质量发展"], (some "根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2e9d104412a2_1 (e : Evidence) :
    review check_2e9d104412a2_1 e = .allSupported ↔ aligned check_2e9d104412a2_1 e :=
  allSupported_iff check_2e9d104412a2_1 e
example : tests check_2e9d104412a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第一条（节选）　为了加强中小学校幼儿园餐饮管理，保障学生和教职工在校集中用餐的食品安全与营养健康，根据《中华人民共和国食品安全法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1074fba9df06_1 : Rule :=
  ⟨"加强中小学校幼儿园餐饮管理", "保障学生和教职工在校集中用餐的食品安全与营养健康", [], (some "根据《中华人民共和国食品安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1074fba9df06_1 (e : Evidence) :
    review check_1074fba9df06_1 e = .allSupported ↔ aligned check_1074fba9df06_1 e :=
  allSupported_iff check_1074fba9df06_1 e
example : tests check_1074fba9df06_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第一条（节选）　为了持续优化营商环境，激发市场活力，增强发展内生动力，促进经济社会高质量发展，根据国务院《优化营商环境条例》《河南省优化营商环境条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d031c4f9c2b2_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场活力", ["增强发展内生动力", "促进经济社会高质量发展"], (some "根据国务院《优化营商环境条例》《河南省优化营商环境条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d031c4f9c2b2_1 (e : Evidence) :
    review check_d031c4f9c2b2_1 e = .allSupported ↔ aligned check_d031c4f9c2b2_1 e :=
  allSupported_iff check_d031c4f9c2b2_1 e
example : tests check_d031c4f9c2b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文节选
第一条（节选）　为了规范农村生活垃圾治理，改善农村人居环境，推进美丽乡村建设，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_31768060d934_1 : Rule :=
  ⟨"规范农村生活垃圾治理", "改善农村人居环境", ["推进美丽乡村建设"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_31768060d934_1 (e : Evidence) :
    review check_31768060d934_1 e = .allSupported ↔ aligned check_31768060d934_1 e :=
  allSupported_iff check_31768060d934_1 e
example : tests check_31768060d934_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第一条（节选）　为了加强城市供水管理，保障城市供水安全，提高城市供水服务水平，根据《中华人民共和国水法》、国务院《供水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_065526bfbc6a_1 : Rule :=
  ⟨"加强城市供水管理", "保障城市供水安全", ["提高城市供水服务水平"], (some "根据《中华人民共和国水法》、国务院《供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_065526bfbc6a_1 (e : Evidence) :
    review check_065526bfbc6a_1 e = .allSupported ↔ aligned check_065526bfbc6a_1 e :=
  allSupported_iff check_065526bfbc6a_1 e
example : tests check_065526bfbc6a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第一条（节选）　为了规范城市公共汽车客运活动，保障运营安全，提升服务水平，维护乘客、经营者及从业人员的合法权益，促进城市公共汽车客运事业健康有序发展，依据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a33f5a33cc2b_1 : Rule :=
  ⟨"规范城市公共汽车客运活动", "保障运营安全", ["提升服务水平", "维护乘客、经营者及从业人员的合法权益", "促进城市公共汽车客运事业健康有序发展"], (some "依据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a33f5a33cc2b_1 (e : Evidence) :
    review check_a33f5a33cc2b_1 e = .allSupported ↔ aligned check_a33f5a33cc2b_1 e :=
  allSupported_iff check_a33f5a33cc2b_1 e
example : tests check_a33f5a33cc2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第一条（节选）　为了加强城市市容环境卫生管理，创造整洁、优美、文明的城市宜居环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6e0584873b33_1 : Rule :=
  ⟨"加强城市市容环境卫生管理", "创造整洁、优美、文明的城市宜居环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6e0584873b33_1 (e : Evidence) :
    review check_6e0584873b33_1 e = .allSupported ↔ aligned check_6e0584873b33_1 e :=
  allSupported_iff check_6e0584873b33_1 e
example : tests check_6e0584873b33_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文节选
第一条（节选）　为了加强居民住宅区消防安全管理，预防火灾和减少火灾危害，保护人身、财产安全，根据《中华人民共和国消防法》《河南省消防条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_3a3abd587f2f_1 : Rule :=
  ⟨"加强居民住宅区消防安全管理", "预防火灾和减少火灾危害", ["保护人身、财产安全"], (some "根据《中华人民共和国消防法》《河南省消防条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3a3abd587f2f_1 (e : Evidence) :
    review check_3a3abd587f2f_1 e = .allSupported ↔ aligned check_3a3abd587f2f_1 e :=
  allSupported_iff check_3a3abd587f2f_1 e
example : tests check_3a3abd587f2f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《驻马店市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
原文节选
第一条（节选）　为了加强电梯安全管理，预防电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a070b3695fb3_1 : Rule :=
  ⟨"加强电梯安全管理", "预防电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a070b3695fb3_1 (e : Evidence) :
    review check_a070b3695fb3_1 e = .allSupported ↔ aligned check_a070b3695fb3_1 e :=
  allSupported_iff check_a070b3695fb3_1 e
example : tests check_a070b3695fb3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文节选
第一条（节选）　为了加强对本市饮用水水源的保护，防治水污染，保障饮用水安全，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_21aab0de83b8_1 : Rule :=
  ⟨"加强对本市饮用水水源的保护", "防治水污染", ["保障饮用水安全"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_21aab0de83b8_1 (e : Evidence) :
    review check_21aab0de83b8_1 e = .allSupported ↔ aligned check_21aab0de83b8_1 e :=
  allSupported_iff check_21aab0de83b8_1 e
example : tests check_21aab0de83b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
