import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进法治随州建设，根据宪法、地方组织法、立法法和我省立法条例的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa2edce6597d_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进法治随州建设"], (some "根据宪法、地方组织法、立法法和我省立法条例的有关规定"), (some "结合本市实际")⟩
theorem rule_fa2edce6597d_1 (e : Evidence) :
    review check_fa2edce6597d_1 e = .allSupported ↔ aligned check_fa2edce6597d_1 e :=
  allSupported_iff check_fa2edce6597d_1 e
example : tests check_fa2edce6597d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第一条（节选）　为了规范物业服务和管理活动，维护业主、物业使用人、物业服务人的合法权益，营造良好的居住环境，根据《中华人民共和国民法典》、《物业管理条例》和《湖北省物业服务和管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9f9e3262f5df_1 : Rule :=
  ⟨"规范物业服务和管理活动", "维护业主、物业使用人、物业服务人的合法权益", ["营造良好的居住环境"], (some "根据《中华人民共和国民法典》、《物业管理条例》和《湖北省物业服务和管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9f9e3262f5df_1 (e : Evidence) :
    review check_9f9e3262f5df_1 e = .allSupported ↔ aligned check_9f9e3262f5df_1 e :=
  allSupported_iff check_9f9e3262f5df_1 e
example : tests check_9f9e3262f5df_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第一条（节选）　为了加强对历史文化街区和历史建筑的保护，促进城市建设与历史文化保护的协调发展，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9c8f83b0b965_1 : Rule :=
  ⟨"加强对历史文化街区和历史建筑的保护", "促进城市建设与历史文化保护的协调发展", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_9c8f83b0b965_1 (e : Evidence) :
    review check_9c8f83b0b965_1 e = .allSupported ↔ aligned check_9c8f83b0b965_1 e :=
  allSupported_iff check_9c8f83b0b965_1 e
example : tests check_9c8f83b0b965_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第一条（节选）　为加强古银杏树保护管理，发挥古银杏树所承载的历史、文化、生态、科研、经济等价值，促进生态文明建设和经济社会协调发展，根据《中华人民共和国森林法》《中华人民共和国野生植物保护条例》《城市绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c530c4d65959_1 : Rule :=
  ⟨"加强古银杏树保护管理", "发挥古银杏树所承载的历史、文化、生态、科研、经济等价值", ["促进生态文明建设和经济社会协调发展"], (some "根据《中华人民共和国森林法》《中华人民共和国野生植物保护条例》《城市绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c530c4d65959_1 (e : Evidence) :
    review check_c530c4d65959_1 e = .allSupported ↔ aligned check_c530c4d65959_1 e :=
  allSupported_iff check_c530c4d65959_1 e
example : tests check_c530c4d65959_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文节选
第一条（节选）　为了加强饮用水水源保护，维护公众身体健康和生命安全，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2700e951775a_1 : Rule :=
  ⟨"加强饮用水水源保护", "维护公众身体健康和生命安全", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2700e951775a_1 (e : Evidence) :
    review check_2700e951775a_1 e = .allSupported ↔ aligned check_2700e951775a_1 e :=
  allSupported_iff check_2700e951775a_1 e
example : tests check_2700e951775a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第一条（节选）　为了加强府澴河流域生态环境保护，推进流域综合治理，促进高质量发展，根据《中华人民共和国长江保护法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_df40b98d88bb_1 : Rule :=
  ⟨"加强府澴河流域生态环境保护", "推进流域综合治理", ["促进高质量发展"], (some "根据《中华人民共和国长江保护法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_df40b98d88bb_1 (e : Evidence) :
    review check_df40b98d88bb_1 e = .allSupported ↔ aligned check_df40b98d88bb_1 e :=
  allSupported_iff check_df40b98d88bb_1 e
example : tests check_df40b98d88bb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第一条（节选）　为加强曾随文化遗址的保护、管理和利用，继承和发扬优秀历史文化，促进经济社会协调发展，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》、《湖北省实施〈中华人民共和国文物保护法〉办法》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8fa10b9555eb_1 : Rule :=
  ⟨"加强曾随文化遗址的保护、管理和利用", "继承和发扬优秀历史文化", ["促进经济社会协调发展"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》、《湖北省实施〈中华人民共和国文物保护法〉办法》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_8fa10b9555eb_1 (e : Evidence) :
    review check_8fa10b9555eb_1 e = .allSupported ↔ aligned check_8fa10b9555eb_1 e :=
  allSupported_iff check_8fa10b9555eb_1 e
example : tests check_8fa10b9555eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第一条（节选）　为了加强机动车停车管理，合理引导停车需求，规范停车秩序，保障城市交通安全、有序和畅通，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_daadd49ada24_1 : Rule :=
  ⟨"加强机动车停车管理", "合理引导停车需求", ["规范停车秩序", "保障城市交通安全、有序和畅通"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_daadd49ada24_1 (e : Evidence) :
    review check_daadd49ada24_1 e = .allSupported ↔ aligned check_daadd49ada24_1 e :=
  allSupported_iff check_daadd49ada24_1 e
example : tests check_daadd49ada24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第一条（节选）　为了规范电动自行车管理，维护道路交通秩序，引导文明出行，预防和减少交通、火灾等安全事故，保障人民群众生命和财产安全，根据《中华人民共和国道路交通安全法》、《湖北省实施〈中华人民共和国道路交通安全法〉办法》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fb02ac69ccf7_1 : Rule :=
  ⟨"规范电动自行车管理", "维护道路交通秩序", ["引导文明出行", "预防和减少交通、火灾等安全事故", "保障人民群众生命和财产安全"], (some "根据《中华人民共和国道路交通安全法》、《湖北省实施〈中华人民共和国道路交通安全法〉办法》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_fb02ac69ccf7_1 (e : Evidence) :
    review check_fb02ac69ccf7_1 e = .allSupported ↔ aligned check_fb02ac69ccf7_1 e :=
  allSupported_iff check_fb02ac69ccf7_1 e
example : tests check_fb02ac69ccf7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第一条（节选）　为了修复矿山生态，推进生态文明建设，促进经济社会和生态环境协调可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_36ecfb962fd3_1 : Rule :=
  ⟨"修复矿山生态", "推进生态文明建设", ["促进经济社会和生态环境协调可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_36ecfb962fd3_1 (e : Evidence) :
    review check_36ecfb962fd3_1 e = .allSupported ↔ aligned check_36ecfb962fd3_1 e :=
  allSupported_iff check_36ecfb962fd3_1 e
example : tests check_36ecfb962fd3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
