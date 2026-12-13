import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法程序，健全完善地方立法制度，提高立法质量，维护法制统一，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律法规，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_c3732a083d8c_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法程序", "健全完善地方立法制度", ["提高立法质量", "维护法制统一", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律法规"), (some "结合本市实际")⟩
theorem rule_c3732a083d8c_1 (e : Evidence) :
    review check_c3732a083d8c_1 e = .allSupported ↔ aligned check_c3732a083d8c_1 e :=
  allSupported_iff check_c3732a083d8c_1 e
example : tests check_c3732a083d8c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第一条（节选）　为了规范本市住宅物业管理服务活动，维护业主和物业服务人的合法权益，营造良好的居住环境，促进社会和谐稳定，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a0ee6a018fa7_1 : Rule :=
  ⟨"规范本市住宅物业管理服务活动", "维护业主和物业服务人的合法权益", ["营造良好的居住环境", "促进社会和谐稳定"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a0ee6a018fa7_1 (e : Evidence) :
    review check_a0ee6a018fa7_1 e = .allSupported ↔ aligned check_a0ee6a018fa7_1 e :=
  allSupported_iff check_a0ee6a018fa7_1 e
example : tests check_a0ee6a018fa7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文节选
第一条（节选）　为了加强农田防护林建设、管理和保护，更好发挥农田防护林在保障耕地和粮食安全中的重要作用，促进农业高质量发展，推进生态文明建设和乡村振兴，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e13c6e9a5fe4_1 : Rule :=
  ⟨"加强农田防护林建设、管理和保护", "更好发挥农田防护林在保障耕地和粮食安全中的重要作用", ["促进农业高质量发展", "推进生态文明建设和乡村振兴"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e13c6e9a5fe4_1 (e : Evidence) :
    review check_e13c6e9a5fe4_1 e = .allSupported ↔ aligned check_e13c6e9a5fe4_1 e :=
  allSupported_iff check_e13c6e9a5fe4_1 e
example : tests check_e13c6e9a5fe4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第一条（节选）　为了加强城市建筑垃圾管理，推进建筑垃圾综合利用，维护城市市容和环境卫生，保护和改善生态环境，根据《中华人民共和国生态环境法典》《城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_331d1c6e4aec_1 : Rule :=
  ⟨"加强城市建筑垃圾管理", "推进建筑垃圾综合利用", ["维护城市市容和环境卫生", "保护和改善生态环境"], (some "根据《中华人民共和国生态环境法典》《城市市容和环境卫生管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_331d1c6e4aec_1 (e : Evidence) :
    review check_331d1c6e4aec_1 e = .allSupported ↔ aligned check_331d1c6e4aec_1 e :=
  allSupported_iff check_331d1c6e4aec_1 e
example : tests check_331d1c6e4aec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第一条（节选）　为了有效防治扬尘污染，改善大气环境质量，保障公众身体健康，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b82deb6ddfb_1 : Rule :=
  ⟨"有效防治扬尘污染", "改善大气环境质量", ["保障公众身体健康"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7b82deb6ddfb_1 (e : Evidence) :
    review check_7b82deb6ddfb_1 e = .allSupported ↔ aligned check_7b82deb6ddfb_1 e :=
  allSupported_iff check_7b82deb6ddfb_1 e
example : tests check_7b82deb6ddfb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第一条（节选）　为了规范电动车管理，维护道路交通秩序，预防和减少安全事故，保护人民群众生命财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dd769864939c_1 : Rule :=
  ⟨"规范电动车管理", "维护道路交通秩序", ["预防和减少安全事故", "保护人民群众生命财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dd769864939c_1 (e : Evidence) :
    review check_dd769864939c_1 e = .allSupported ↔ aligned check_dd769864939c_1 e :=
  allSupported_iff check_dd769864939c_1 e
example : tests check_dd769864939c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮用水安全，维护人民群众生命健康，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》《中华人民共和国水法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d34ae0a35ec_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障饮用水安全", ["维护人民群众生命健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_0d34ae0a35ec_1 (e : Evidence) :
    review check_0d34ae0a35ec_1 e = .allSupported ↔ aligned check_0d34ae0a35ec_1 e :=
  allSupported_iff check_0d34ae0a35ec_1 e
example : tests check_0d34ae0a35ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
