import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第一条（节选）　为了改善乡村人居环境，建设美丽宜居乡村，全面推进乡村振兴，根据《中华人民共和国乡村振兴促进法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_89e75b2d1ba3_1 : Rule :=
  ⟨"改善乡村人居环境", "建设美丽宜居乡村", ["全面推进乡村振兴"], (some "根据《中华人民共和国乡村振兴促进法》等法律法规"), (some "结合本市实际")⟩
theorem rule_89e75b2d1ba3_1 (e : Evidence) :
    review check_89e75b2d1ba3_1 e = .allSupported ↔ aligned check_89e75b2d1ba3_1 e :=
  allSupported_iff check_89e75b2d1ba3_1 e
example : tests check_89e75b2d1ba3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第一条（节选）　为了规范地方立法活动，完善立法程序，提高立法质量，根据《中华人民共和国立法法》等有关法律、行政法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3315e9bdf69c_1 : Rule :=
  ⟨"规范地方立法活动", "完善立法程序", ["提高立法质量"], (some "根据《中华人民共和国立法法》等有关法律、行政法规的规定"), (some "结合本市实际")⟩
theorem rule_3315e9bdf69c_1 (e : Evidence) :
    review check_3315e9bdf69c_1 e = .allSupported ↔ aligned check_3315e9bdf69c_1 e :=
  allSupported_iff check_3315e9bdf69c_1 e
example : tests check_3315e9bdf69c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四平市农田水网条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601636452174a
原文节选
第一条（节选）　为加强农田水网管理，确保农田水网畅通，提高农业抵御自然灾害和综合生产能力，依据《农田水利条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce6e5b1b7f3e_1 : Rule :=
  ⟨"加强农田水网管理", "确保农田水网畅通", ["提高农业抵御自然灾害和综合生产能力"], (some "依据《农田水利条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_ce6e5b1b7f3e_1 (e : Evidence) :
    review check_ce6e5b1b7f3e_1 e = .allSupported ↔ aligned check_ce6e5b1b7f3e_1 e :=
  allSupported_iff check_ce6e5b1b7f3e_1 e
example : tests check_ce6e5b1b7f3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文节选
第一条（节选）　为了加强城乡规划监察工作，保障城乡规划的实施，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_238cbec332b4_1 : Rule :=
  ⟨"加强城乡规划监察工作", "保障城乡规划的实施", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_238cbec332b4_1 (e : Evidence) :
    review check_238cbec332b4_1 e = .allSupported ↔ aligned check_238cbec332b4_1 e :=
  allSupported_iff check_238cbec332b4_1 e
example : tests check_238cbec332b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四平市城市环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92
原文节选
第一条（节选）　为了加强和改善城市环境卫生管理，创造整洁、优美的城市环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9322af48ef0a_1 : Rule :=
  ⟨"加强和改善城市环境卫生管理", "创造整洁、优美的城市环境", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_9322af48ef0a_1 (e : Evidence) :
    review check_9322af48ef0a_1 e = .allSupported ↔ aligned check_9322af48ef0a_1 e :=
  allSupported_iff check_9322af48ef0a_1 e
example : tests check_9322af48ef0a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第一条（节选）　为了发展城市绿化事业，改善和保护生态环境，建设生态宜居城市，根据有关法律、法规，制定本条例。
并列立法目的与制定依据
-/
def check_3161adc50523_1 : Rule :=
  ⟨"发展城市绿化事业", "改善和保护生态环境", ["建设生态宜居城市"], (some "根据有关法律、法规"), none⟩
theorem rule_3161adc50523_1 (e : Evidence) :
    review check_3161adc50523_1 e = .allSupported ↔ aligned check_3161adc50523_1 e :=
  allSupported_iff check_3161adc50523_1 e
example : tests check_3161adc50523_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第一条（节选）　为了规范挖掘活动，提升市域治理能力，维护城市市容环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8fee130c769f_1 : Rule :=
  ⟨"规范挖掘活动", "提升市域治理能力", ["维护城市市容环境"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_8fee130c769f_1 (e : Evidence) :
    review check_8fee130c769f_1 e = .allSupported ↔ aligned check_8fee130c769f_1 e :=
  allSupported_iff check_8fee130c769f_1 e
example : tests check_8fee130c769f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文节选
第一条（节选）　为了加强市区饮用水水源地保护，防治水环境污染，保障饮用水安全，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5058bfab234b_1 : Rule :=
  ⟨"加强市区饮用水水源地保护", "防治水环境污染", ["保障饮用水安全"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_5058bfab234b_1 (e : Evidence) :
    review check_5058bfab234b_1 e = .allSupported ↔ aligned check_5058bfab234b_1 e :=
  allSupported_iff check_5058bfab234b_1 e
example : tests check_5058bfab234b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第一条（节选）　为了加强机动车停车治理，规范停车秩序，改善停车环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c5f4d9d4e108_1 : Rule :=
  ⟨"加强机动车停车治理", "规范停车秩序", ["改善停车环境"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_c5f4d9d4e108_1 (e : Evidence) :
    review check_c5f4d9d4e108_1 e = .allSupported ↔ aligned check_c5f4d9d4e108_1 e :=
  allSupported_iff check_c5f4d9d4e108_1 e
example : tests check_c5f4d9d4e108_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四平市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
原文节选
第一条（节选）　为了加强河道管理，改善河道生态环境，保障河道安全，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_88d1553d1381_1 : Rule :=
  ⟨"加强河道管理", "改善河道生态环境", ["保障河道安全"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_88d1553d1381_1 (e : Evidence) :
    review check_88d1553d1381_1 e = .allSupported ↔ aligned check_88d1553d1381_1 e :=
  allSupported_iff check_88d1553d1381_1 e
example : tests check_88d1553d1381_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a36d492f36ba
原文节选
第一条（节选）　为规范海绵城市建设管理，提升城市蓄水、渗水和涵养水的能力，形成生态、安全、可持续的城市水循环系统，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_15444477d86f_1 : Rule :=
  ⟨"规范海绵城市建设管理", "提升城市蓄水、渗水和涵养水的能力", ["形成生态、安全、可持续的城市水循环系统"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_15444477d86f_1 (e : Evidence) :
    review check_15444477d86f_1 e = .allSupported ↔ aligned check_15444477d86f_1 e :=
  allSupported_iff check_15444477d86f_1 e
example : tests check_15444477d86f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第一条（节选）　为了加强物质文化遗产保护管理，促进物质文化遗产资源合理利用，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_acbcc32b65b7_1 : Rule :=
  ⟨"加强物质文化遗产保护管理", "促进物质文化遗产资源合理利用", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_acbcc32b65b7_1 (e : Evidence) :
    review check_acbcc32b65b7_1 e = .allSupported ↔ aligned check_acbcc32b65b7_1 e :=
  allSupported_iff check_acbcc32b65b7_1 e
example : tests check_acbcc32b65b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《四平市黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
原文节选
第一条（节选）　为了防止黑土地数量减少、质量下降，促进黑土地资源可持续利用，提高粮食产量，保障国家粮食安全，根据《中华人民共和国黑土地保护法》《吉林省黑土地保护条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fb7463be5e37_1 : Rule :=
  ⟨"防止黑土地数量减少、质量下降", "促进黑土地资源可持续利用", ["提高粮食产量", "保障国家粮食安全"], (some "根据《中华人民共和国黑土地保护法》《吉林省黑土地保护条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_fb7463be5e37_1 (e : Evidence) :
    review check_fb7463be5e37_1 e = .allSupported ↔ aligned check_fb7463be5e37_1 e :=
  allSupported_iff check_fb7463be5e37_1 e
example : tests check_fb7463be5e37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
