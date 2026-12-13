import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领、推动和保障作用，全面推进依法治市，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《黑龙江省人民代表大会及其常务委员会立法条例》等法律法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_90be3d8a3bbb_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领、推动和保障作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《黑龙江省人民代表大会及其常务委员会立法条例》等法律法规的有关规定"), (some "结合本市实际")⟩
theorem rule_90be3d8a3bbb_1 (e : Evidence) :
    review check_90be3d8a3bbb_1 e = .allSupported ↔ aligned check_90be3d8a3bbb_1 e :=
  allSupported_iff check_90be3d8a3bbb_1 e
example : tests check_90be3d8a3bbb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，创造整洁、优美、文明、宜居的区域中心城市环境，根据《城市市容和环境卫生管理条例》《黑龙江省城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a084b2183d8e_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明、宜居的区域中心城市环境", [], (some "根据《城市市容和环境卫生管理条例》《黑龙江省城市市容和环境卫生管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_a084b2183d8e_1 (e : Evidence) :
    review check_a084b2183d8e_1 e = .allSupported ↔ aligned check_a084b2183d8e_1 e :=
  allSupported_iff check_a084b2183d8e_1 e
example : tests check_a084b2183d8e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第一条（节选）　为了加强城市机动车停车管理，规范机动车停车秩序，改善机动车停车环境，保障城市交通安全畅通，根据《中华人民共和国道路交通安全法》、《黑龙江省道路交通安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8f469c6285a3_1 : Rule :=
  ⟨"加强城市机动车停车管理", "规范机动车停车秩序", ["改善机动车停车环境", "保障城市交通安全畅通"], (some "根据《中华人民共和国道路交通安全法》、《黑龙江省道路交通安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8f469c6285a3_1 (e : Evidence) :
    review check_8f469c6285a3_1 e = .allSupported ↔ aligned check_8f469c6285a3_1 e :=
  allSupported_iff check_8f469c6285a3_1 e
example : tests check_8f469c6285a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，改善人民群众的生活和工作环境，根据国务院《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1e496df3e292_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["改善人民群众的生活和工作环境"], (some "根据国务院《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1e496df3e292_1 (e : Evidence) :
    review check_1e496df3e292_1 e = .allSupported ↔ aligned check_1e496df3e292_1 e :=
  allSupported_iff check_1e496df3e292_1 e
example : tests check_1e496df3e292_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9bdb0fbea7b_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f9bdb0fbea7b_1 (e : Evidence) :
    review check_f9bdb0fbea7b_1 e = .allSupported ↔ aligned check_f9bdb0fbea7b_1 e :=
  allSupported_iff check_f9bdb0fbea7b_1 e
example : tests check_f9bdb0fbea7b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第一条（节选）　为了加强红色文化资源的保护、管理和利用，传承红色基因，弘扬红色文化，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》、《中华人民共和国英雄烈士保护法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1215724c5a0a_1 : Rule :=
  ⟨"加强红色文化资源的保护、管理和利用", "传承红色基因", ["弘扬红色文化", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国英雄烈士保护法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1215724c5a0a_1 (e : Evidence) :
    review check_1215724c5a0a_1 e = .allSupported ↔ aligned check_1215724c5a0a_1 e :=
  allSupported_iff check_1215724c5a0a_1 e
example : tests check_1215724c5a0a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
