import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第一条（节选）　为了加强中小学校、幼儿园规划建设，保障中小学校、幼儿园规划建设与经济社会发展和人口变化相适应，促进教育事业优先、均衡发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_937947e8bcaf_1 : Rule :=
  ⟨"加强中小学校、幼儿园规划建设", "保障中小学校、幼儿园规划建设与经济社会发展和人口变化相适应", ["促进教育事业优先、均衡发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_937947e8bcaf_1 (e : Evidence) :
    review check_937947e8bcaf_1 e = .allSupported ↔ aligned check_937947e8bcaf_1 e :=
  allSupported_iff check_937947e8bcaf_1 e
example : tests check_937947e8bcaf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第一条（节选）　为了加强乡村绿化建设和管护，建设宜居宜业和美乡村，保护和改善生态环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9fe9c63433b4_1 : Rule :=
  ⟨"加强乡村绿化建设和管护", "建设宜居宜业和美乡村", ["保护和改善生态环境"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_9fe9c63433b4_1 (e : Evidence) :
    review check_9fe9c63433b4_1 e = .allSupported ↔ aligned check_9fe9c63433b4_1 e :=
  allSupported_iff check_9fe9c63433b4_1 e
example : tests check_9fe9c63433b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》和《山西省地方立法条例》等有关法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d5f91d80b5c7_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》和《山西省地方立法条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d5f91d80b5c7_1 (e : Evidence) :
    review check_d5f91d80b5c7_1 e = .allSupported ↔ aligned check_d5f91d80b5c7_1 e :=
  allSupported_iff check_d5f91d80b5c7_1 e
example : tests check_d5f91d80b5c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第一条（节选）　为规范住宅物业管理活动，维护业主、物业服务人等相关主体的合法权益，营造和谐宜居环境，根据《中华人民共和国民法典》、《物业管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_704841aea4cf_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护业主、物业服务人等相关主体的合法权益", ["营造和谐宜居环境"], (some "根据《中华人民共和国民法典》、《物业管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_704841aea4cf_1 (e : Evidence) :
    review check_704841aea4cf_1 e = .allSupported ↔ aligned check_704841aea4cf_1 e :=
  allSupported_iff check_704841aea4cf_1 e
example : tests check_704841aea4cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第一条（节选）　为了加强停车管理，改善停车环境，规范停车秩序，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c0ab153d938a_1 : Rule :=
  ⟨"加强停车管理", "改善停车环境", ["规范停车秩序"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c0ab153d938a_1 (e : Evidence) :
    review check_c0ab153d938a_1 e = .allSupported ↔ aligned check_c0ab153d938a_1 e :=
  allSupported_iff check_c0ab153d938a_1 e
example : tests check_c0ab153d938a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第一条（节选）　为了保护古树名木，传承历史文化，促进生态文明建设，根据《中华人民共和国森林法》、《城市绿化条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b1187f136563_1 : Rule :=
  ⟨"保护古树名木", "传承历史文化", ["促进生态文明建设"], (some "根据《中华人民共和国森林法》、《城市绿化条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_b1187f136563_1 (e : Evidence) :
    review check_b1187f136563_1 e = .allSupported ↔ aligned check_b1187f136563_1 e :=
  allSupported_iff check_b1187f136563_1 e
example : tests check_b1187f136563_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第一条（节选）　为了发展城市绿化事业，保护和改善生态环境，建设生态宜居城市，根据《中华人民共和国城乡规划法》《城市绿化条例》等有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a7dab256e405_1 : Rule :=
  ⟨"发展城市绿化事业", "保护和改善生态环境", ["建设生态宜居城市"], (some "根据《中华人民共和国城乡规划法》《城市绿化条例》等有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_a7dab256e405_1 (e : Evidence) :
    review check_a7dab256e405_1 e = .allSupported ↔ aligned check_a7dab256e405_1 e :=
  allSupported_iff check_a7dab256e405_1 e
example : tests check_a7dab256e405_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国大气污染防治法》、《山西省大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b0b99f4349c8_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国大气污染防治法》、《山西省大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_b0b99f4349c8_1 (e : Evidence) :
    review check_b0b99f4349c8_1 e = .allSupported ↔ aligned check_b0b99f4349c8_1 e :=
  allSupported_iff check_b0b99f4349c8_1 e
example : tests check_b0b99f4349c8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第一条（节选）　为了促进工业固体废物的综合利用，节约资源、保护环境，根据《中华人民共和国循环经济促进法》、《中华人民共和国固体废物污染环境防治法》、《山西省固体废物污染环境防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4bb120028fc_1 : Rule :=
  ⟨"促进工业固体废物的综合利用", "节约资源、保护环境", [], (some "根据《中华人民共和国循环经济促进法》、《中华人民共和国固体废物污染环境防治法》、《山西省固体废物污染环境防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f4bb120028fc_1 (e : Evidence) :
    review check_f4bb120028fc_1 e = .allSupported ↔ aligned check_f4bb120028fc_1 e :=
  allSupported_iff check_f4bb120028fc_1 e
example : tests check_f4bb120028fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织和志愿服务对象的合法权益，鼓励和规范志愿服务，促进志愿服务事业健康发展，培育和践行社会主义核心价值观，根据《志愿服务条例》和《山西省志愿服务条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7909668449e0_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织和志愿服务对象的合法权益", "鼓励和规范志愿服务", ["促进志愿服务事业健康发展", "培育和践行社会主义核心价值观"], (some "根据《志愿服务条例》和《山西省志愿服务条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_7909668449e0_1 (e : Evidence) :
    review check_7909668449e0_1 e = .allSupported ↔ aligned check_7909668449e0_1 e :=
  allSupported_iff check_7909668449e0_1 e
example : tests check_7909668449e0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第一条（节选）　为了加强扬尘污染防治，保护和改善大气环境质量，保障公众健康，依据《中华人民共和国环境保护法》、《中华人民共和国大气污染防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c3575f281dbf_1 : Rule :=
  ⟨"加强扬尘污染防治", "保护和改善大气环境质量", ["保障公众健康"], (some "依据《中华人民共和国环境保护法》、《中华人民共和国大气污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c3575f281dbf_1 (e : Evidence) :
    review check_c3575f281dbf_1 e = .allSupported ↔ aligned check_c3575f281dbf_1 e :=
  allSupported_iff check_c3575f281dbf_1 e
example : tests check_c3575f281dbf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第一条（节选）　为了控制和查处违法建设，保障城乡规划实施，提高人居环境质量，根据《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_100b8614b602_1 : Rule :=
  ⟨"控制和查处违法建设", "保障城乡规划实施", ["提高人居环境质量"], (some "根据《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_100b8614b602_1 (e : Evidence) :
    review check_100b8614b602_1 e = .allSupported ↔ aligned check_100b8614b602_1 e :=
  allSupported_iff check_100b8614b602_1 e
example : tests check_100b8614b602_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第一条（节选）　为了防治机动车及非道路移动机械排气污染，保护和改善大气环境，保障公众健康，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5b4100ec8d2b_1 : Rule :=
  ⟨"防治机动车及非道路移动机械排气污染", "保护和改善大气环境", ["保障公众健康"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_5b4100ec8d2b_1 (e : Evidence) :
    review check_5b4100ec8d2b_1 e = .allSupported ↔ aligned check_5b4100ec8d2b_1 e :=
  allSupported_iff check_5b4100ec8d2b_1 e
example : tests check_5b4100ec8d2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文节选
第一条（节选）　为了加强村民自建房用作经营场所质量安全管理，保障人民群众生命财产安全，依据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5dbc1ac5490f_1 : Rule :=
  ⟨"加强村民自建房用作经营场所质量安全管理", "保障人民群众生命财产安全", [], (some "依据有关法律法规"), (some "结合本市实际")⟩
theorem rule_5dbc1ac5490f_1 (e : Evidence) :
    review check_5dbc1ac5490f_1 e = .allSupported ↔ aligned check_5dbc1ac5490f_1 e :=
  allSupported_iff check_5dbc1ac5490f_1 e
example : tests check_5dbc1ac5490f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第一条（节选）　为了加强柳林泉域水资源保护和管理，合理开发利用泉域水资源，改善水生态环境，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《山西省泉域水资源保护条例》以及有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_df5ebb7a5476_1 : Rule :=
  ⟨"加强柳林泉域水资源保护和管理", "合理开发利用泉域水资源", ["改善水生态环境"], (some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《山西省泉域水资源保护条例》以及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_df5ebb7a5476_1 (e : Evidence) :
    review check_df5ebb7a5476_1 e = .allSupported ↔ aligned check_df5ebb7a5476_1 e :=
  allSupported_iff check_df5ebb7a5476_1 e
example : tests check_df5ebb7a5476_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文节选
第一条（节选）　为了加强横泉水库饮用水水源保护，保障饮用水安全，保护公众健康，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d1f860fe7ac5_1 : Rule :=
  ⟨"加强横泉水库饮用水水源保护", "保障饮用水安全", ["保护公众健康"], (some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_d1f860fe7ac5_1 (e : Evidence) :
    review check_d1f860fe7ac5_1 e = .allSupported ↔ aligned check_d1f860fe7ac5_1 e :=
  allSupported_iff check_d1f860fe7ac5_1 e
example : tests check_d1f860fe7ac5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第一条（节选）　为了预防和治理水土流失，保护和改善生态环境，促进水土资源开发利用与经济建设协调发展，根据《中华人民共和国水土保持法》、《中华人民共和国黄河保护法》、《山西省实施〈中华人民共和国水土保持法〉办法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c433522ff25f_1 : Rule :=
  ⟨"预防和治理水土流失", "保护和改善生态环境", ["促进水土资源开发利用与经济建设协调发展"], (some "根据《中华人民共和国水土保持法》、《中华人民共和国黄河保护法》、《山西省实施〈中华人民共和国水土保持法〉办法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_c433522ff25f_1 (e : Evidence) :
    review check_c433522ff25f_1 e = .allSupported ↔ aligned check_c433522ff25f_1 e :=
  allSupported_iff check_c433522ff25f_1 e
example : tests check_c433522ff25f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第一条（节选）　为了保护和改善水环境，防治水污染，保护水生态，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国水污染防治法》、《山西省水污染防治条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9920f949fbf_1 : Rule :=
  ⟨"保护和改善水环境", "防治水污染", ["保护水生态", "保障饮用水安全", "维护公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国水污染防治法》、《山西省水污染防治条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_f9920f949fbf_1 (e : Evidence) :
    review check_f9920f949fbf_1 e = .allSupported ↔ aligned check_f9920f949fbf_1 e :=
  allSupported_iff check_f9920f949fbf_1 e
example : tests check_f9920f949fbf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通有序、安全、畅通，保障公民、法人和其他组织的合法权益，根据《中华人民共和国道路交通安全法》、《中华人民共和国产品质量法》、《中华人民共和国道路交通安全法实施条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a5576143d476_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通有序、安全、畅通", ["保障公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国产品质量法》、《中华人民共和国道路交通安全法实施条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_a5576143d476_1 (e : Evidence) :
    review check_a5576143d476_1 e = .allSupported ↔ aligned check_a5576143d476_1 e :=
  allSupported_iff check_a5576143d476_1 e
example : tests check_a5576143d476_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第一条（节选）　为了加强电梯使用安全管理，预防和减少事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b33ce7ed29b7_1 : Rule :=
  ⟨"加强电梯使用安全管理", "预防和减少事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》等法律法规"), (some "结合本市实际")⟩
theorem rule_b33ce7ed29b7_1 (e : Evidence) :
    review check_b33ce7ed29b7_1 e = .allSupported ↔ aligned check_b33ce7ed29b7_1 e :=
  allSupported_iff check_b33ce7ed29b7_1 e
example : tests check_b33ce7ed29b7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第一条（节选）　为了加强临县碛口古镇的保护和管理，继承优秀历史文化遗产，促进经济社会和谐发展，根据国务院《历史文化名城名镇名村保护条例》等有关法律法规的规定，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_f835dac31e6c_1 : Rule :=
  ⟨"加强临县碛口古镇的保护和管理", "继承优秀历史文化遗产", ["促进经济社会和谐发展"], (some "根据国务院《历史文化名城名镇名村保护条例》等有关法律法规的规定"), (some "结合实际")⟩
theorem rule_f835dac31e6c_1 (e : Evidence) :
    review check_f835dac31e6c_1 e = .allSupported ↔ aligned check_f835dac31e6c_1 e :=
  allSupported_iff check_f835dac31e6c_1 e
example : tests check_f835dac31e6c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第一条（节选）　为了保护和培育林草资源，巩固绿化成果，维护生态安全，促进经济社会和生态环境持续协调发展，根据《中华人民共和国森林法》、《中华人民共和国草原法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8d38ffc76a67_1 : Rule :=
  ⟨"保护和培育林草资源", "巩固绿化成果", ["维护生态安全", "促进经济社会和生态环境持续协调发展"], (some "根据《中华人民共和国森林法》、《中华人民共和国草原法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8d38ffc76a67_1 (e : Evidence) :
    review check_8d38ffc76a67_1 e = .allSupported ↔ aligned check_8d38ffc76a67_1 e :=
  allSupported_iff check_8d38ffc76a67_1 e
example : tests check_8d38ffc76a67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第一条（节选）　为了继承和弘扬优秀传统文化，加强非物质文化遗产保护工作，根据《中华人民共和国非物质文化遗产法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee9e0fdf7f8b_1 : Rule :=
  ⟨"继承和弘扬优秀传统文化", "加强非物质文化遗产保护工作", [], (some "根据《中华人民共和国非物质文化遗产法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ee9e0fdf7f8b_1 (e : Evidence) :
    review check_ee9e0fdf7f8b_1 e = .allSupported ↔ aligned check_ee9e0fdf7f8b_1 e :=
  allSupported_iff check_ee9e0fdf7f8b_1 e
example : tests check_ee9e0fdf7f8b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
