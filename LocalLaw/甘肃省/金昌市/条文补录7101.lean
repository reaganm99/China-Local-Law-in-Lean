import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第一条（节选）　为了改善人居环境，建设宜居宜业和美乡村，推进生态文明建设，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a0cacbf064b_1 : Rule :=
  ⟨"改善人居环境", "建设宜居宜业和美乡村", ["推进生态文明建设"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_5a0cacbf064b_1 (e : Evidence) :
    review check_5a0cacbf064b_1 e = .allSupported ↔ aligned check_5a0cacbf064b_1 e :=
  allSupported_iff check_5a0cacbf064b_1 e
example : tests check_5a0cacbf064b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥地方立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《甘肃省地方立法条例》等法律法规，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_a7ab5fc4ae73_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥地方立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《甘肃省地方立法条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_a7ab5fc4ae73_1 (e : Evidence) :
    review check_a7ab5fc4ae73_1 e = .allSupported ↔ aligned check_a7ab5fc4ae73_1 e :=
  allSupported_iff check_a7ab5fc4ae73_1 e
example : tests check_a7ab5fc4ae73_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、有序、美丽、宜居的生活和工作环境，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_70b5883bd33c_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、有序、美丽、宜居的生活和工作环境", [], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_70b5883bd33c_1 (e : Evidence) :
    review check_70b5883bd33c_1 e = .allSupported ↔ aligned check_70b5883bd33c_1 e :=
  allSupported_iff check_70b5883bd33c_1 e
example : tests check_70b5883bd33c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第一条（节选）　为了规范城市生活垃圾分类管理，改善人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_640436e9e365_1 : Rule :=
  ⟨"规范城市生活垃圾分类管理", "改善人居环境", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_640436e9e365_1 (e : Evidence) :
    review check_640436e9e365_1 e = .allSupported ↔ aligned check_640436e9e365_1 e :=
  allSupported_iff check_640436e9e365_1 e
example : tests check_640436e9e365_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第一条（节选）　为了加强对市政公用设施的规划、建设、保护和管理，充分发挥市政公用设施公共服务功能，方便群众生产生活，促进经济社会发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf855e6c3864_1 : Rule :=
  ⟨"加强对市政公用设施的规划、建设、保护和管理", "充分发挥市政公用设施公共服务功能", ["方便群众生产生活", "促进经济社会发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cf855e6c3864_1 (e : Evidence) :
    review check_cf855e6c3864_1 e = .allSupported ↔ aligned check_cf855e6c3864_1 e :=
  allSupported_iff check_cf855e6c3864_1 e
example : tests check_cf855e6c3864_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务人的合法权益，营造文明健康的人居环境，促进社会和谐稳定发展，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_376494846322_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务人的合法权益", ["营造文明健康的人居环境", "促进社会和谐稳定发展"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_376494846322_1 (e : Evidence) :
    review check_376494846322_1 e = .allSupported ↔ aligned check_376494846322_1 e :=
  allSupported_iff check_376494846322_1 e
example : tests check_376494846322_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
