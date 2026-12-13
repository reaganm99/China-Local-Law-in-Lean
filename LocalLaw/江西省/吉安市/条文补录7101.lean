import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护业主和物业服务人的合法权益，改善人民群众的生活环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和《江西省物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a557d4ea7abe_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护业主和物业服务人的合法权益", ["改善人民群众的生活环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《江西省物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a557d4ea7abe_1 (e : Evidence) :
    review check_a557d4ea7abe_1 e = .allSupported ↔ aligned check_a557d4ea7abe_1 e :=
  allSupported_iff check_a557d4ea7abe_1 e
example : tests check_a557d4ea7abe_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明、宜居的城市环境，根据国务院《城市市容和环境卫生管理条例》和其他有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c7b31f3f7b5_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明、宜居的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》和其他有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8c7b31f3f7b5_1 (e : Evidence) :
    review check_8c7b31f3f7b5_1 e = .allSupported ↔ aligned check_8c7b31f3f7b5_1 e :=
  allSupported_iff check_8c7b31f3f7b5_1 e
example : tests check_8c7b31f3f7b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第一条（节选）　为了保护和改善生态环境，防治工业固体废物污染环境，合理利用资源，保障公众健康，维护生态安全，根据《中华人民共和国环境保护法》、《中华人民共和国固体废物污染环境防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eae65785ef36_1 : Rule :=
  ⟨"保护和改善生态环境", "防治工业固体废物污染环境", ["合理利用资源", "保障公众健康", "维护生态安全"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国固体废物污染环境防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_eae65785ef36_1 (e : Evidence) :
    review check_eae65785ef36_1 e = .allSupported ↔ aligned check_eae65785ef36_1 e :=
  allSupported_iff check_eae65785ef36_1 e
example : tests check_eae65785ef36_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第一条（节选）　为了保护水库水质，保障用水安全，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水法》和《中华人民共和国水污染防治法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_63b72d68c5c6_1 : Rule :=
  ⟨"保护水库水质", "保障用水安全", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水法》和《中华人民共和国水污染防治法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_63b72d68c5c6_1 (e : Evidence) :
    review check_63b72d68c5c6_1 e = .allSupported ↔ aligned check_63b72d68c5c6_1 e :=
  allSupported_iff check_63b72d68c5c6_1 e
example : tests check_63b72d68c5c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第一条（节选）　为了规范本市立法活动，健全立法制度，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，建设法治吉安，根据《中华人民共和国立法法》《江西省立法条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_66c67b599b06_1 : Rule :=
  ⟨"规范本市立法活动", "健全立法制度", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市", "建设法治吉安"], (some "根据《中华人民共和国立法法》《江西省立法条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_66c67b599b06_1 (e : Evidence) :
    review check_66c67b599b06_1 e = .allSupported ↔ aligned check_66c67b599b06_1 e :=
  allSupported_iff check_66c67b599b06_1 e
example : tests check_66c67b599b06_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第一条（节选）　为了加强江西武功山风景名胜区---吉安武功山景区（以下简称吉安武功山景区）的管理，有效保护和合理利用风景名胜资源，促进区域协同发展，根据《中华人民共和国旅游法》和国务院《风景名胜区条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c5f80e3536d_1 : Rule :=
  ⟨"加强江西武功山风景名胜区---吉安武功山景区（以下简称吉安武功山景区）的管理", "有效保护和合理利用风景名胜资源", ["促进区域协同发展"], (some "根据《中华人民共和国旅游法》和国务院《风景名胜区条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1c5f80e3536d_1 (e : Evidence) :
    review check_1c5f80e3536d_1 e = .allSupported ↔ aligned check_1c5f80e3536d_1 e :=
  allSupported_iff check_1c5f80e3536d_1 e
example : tests check_1c5f80e3536d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
