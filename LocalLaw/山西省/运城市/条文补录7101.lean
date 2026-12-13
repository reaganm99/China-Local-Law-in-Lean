import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，健全立法制度，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》、《山西省地方立法条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5da7cfe53458_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "健全立法制度", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》、《山西省地方立法条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_5da7cfe53458_1 (e : Evidence) :
    review check_5da7cfe53458_1 e = .allSupported ↔ aligned check_5da7cfe53458_1 e :=
  allSupported_iff check_5da7cfe53458_1 e
example : tests check_5da7cfe53458_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第一条（节选）　为了加强伍姓湖的保护和利用，防治水污染，推进生态文明建设，推动高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_20af533136c1_1 : Rule :=
  ⟨"加强伍姓湖的保护和利用", "防治水污染", ["推进生态文明建设", "推动高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_20af533136c1_1 (e : Evidence) :
    review check_20af533136c1_1 e = .allSupported ↔ aligned check_20af533136c1_1 e :=
  allSupported_iff check_20af533136c1_1 e
example : tests check_20af533136c1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第一条（节选）　为了加强农村环境卫生管理，建立农村环境卫生长效管理机制，改善农村人居环境，提高农村居民生产生活质量，根据《中华人民共和国生态环境法典》和有关法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_d49ce57f65e5_1 : Rule :=
  ⟨"加强农村环境卫生管理", "建立农村环境卫生长效管理机制", ["改善农村人居环境", "提高农村居民生产生活质量"], (some "根据《中华人民共和国生态环境法典》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d49ce57f65e5_1 (e : Evidence) :
    review check_d49ce57f65e5_1 e = .allSupported ↔ aligned check_d49ce57f65e5_1 e :=
  allSupported_iff check_d49ce57f65e5_1 e
example : tests check_d49ce57f65e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《运城市古堆泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
原文节选
第一条（节选）　为了加强古堆泉水资源的保护和管理，合理利用水资源，根据《中华人民共和国水法》《地下水管理条例》和《山西省泉域水资源保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a5a2842ebe55_1 : Rule :=
  ⟨"加强古堆泉水资源的保护和管理", "合理利用水资源", [], (some "根据《中华人民共和国水法》《地下水管理条例》和《山西省泉域水资源保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a5a2842ebe55_1 (e : Evidence) :
    review check_a5a2842ebe55_1 e = .allSupported ↔ aligned check_a5a2842ebe55_1 e :=
  allSupported_iff check_a5a2842ebe55_1 e
example : tests check_a5a2842ebe55_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第一条（节选）　为了加强城市建筑垃圾管理，维护城市市容和环境卫生，保护和改善生态环境，推动高质量发展，根据《中华人民共和国固体废物污染环境防治法》和有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0896c1ab7523_1 : Rule :=
  ⟨"加强城市建筑垃圾管理", "维护城市市容和环境卫生", ["保护和改善生态环境", "推动高质量发展"], (some "根据《中华人民共和国固体废物污染环境防治法》和有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_0896c1ab7523_1 (e : Evidence) :
    review check_0896c1ab7523_1 e = .allSupported ↔ aligned check_0896c1ab7523_1 e :=
  allSupported_iff check_0896c1ab7523_1 e
example : tests check_0896c1ab7523_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d04c33921bfa_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_d04c33921bfa_1 (e : Evidence) :
    review check_d04c33921bfa_1 e = .allSupported ↔ aligned check_d04c33921bfa_1 e :=
  allSupported_iff check_d04c33921bfa_1 e
example : tests check_d04c33921bfa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文节选
第一条（节选）　为了规范和加强居民住宅区消防安全管理，预防火灾和减少火灾危害，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《山西省消防条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f236c8fc8fb0_1 : Rule :=
  ⟨"规范和加强居民住宅区消防安全管理", "预防火灾和减少火灾危害", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《山西省消防条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f236c8fc8fb0_1 (e : Evidence) :
    review check_f236c8fc8fb0_1 e = .allSupported ↔ aligned check_f236c8fc8fb0_1 e :=
  allSupported_iff check_f236c8fc8fb0_1 e
example : tests check_f236c8fc8fb0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文节选
第一条（节选）　为了加强机动车停车场的规划与建设，规范机动车停车场的使用与管理，改善城市交通环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_91f42dcfaf89_1 : Rule :=
  ⟨"加强机动车停车场的规划与建设", "规范机动车停车场的使用与管理", ["改善城市交通环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_91f42dcfaf89_1 (e : Evidence) :
    review check_91f42dcfaf89_1 e = .allSupported ↔ aligned check_91f42dcfaf89_1 e :=
  allSupported_iff check_91f42dcfaf89_1 e
example : tests check_91f42dcfaf89_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第一条（节选）　为了加强涑水河流域生态修复与保护，规范流域开发、利用、治理等活动，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国水法》《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9e1b5bf1216a_1 : Rule :=
  ⟨"加强涑水河流域生态修复与保护", "规范流域开发、利用、治理等活动", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9e1b5bf1216a_1 (e : Evidence) :
    review check_9e1b5bf1216a_1 e = .allSupported ↔ aligned check_9e1b5bf1216a_1 e :=
  allSupported_iff check_9e1b5bf1216a_1 e
example : tests check_9e1b5bf1216a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，预防、减少交通事故和火灾事故，保障人民群众生命和财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国消防法》《中华人民共和国道路交通安全法实施条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d2a646298fb4_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["预防、减少交通事故和火灾事故", "保障人民群众生命和财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国消防法》《中华人民共和国道路交通安全法实施条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d2a646298fb4_1 (e : Evidence) :
    review check_d2a646298fb4_1 e = .allSupported ↔ aligned check_d2a646298fb4_1 e :=
  allSupported_iff check_d2a646298fb4_1 e
example : tests check_d2a646298fb4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_06d3b005f081_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_06d3b005f081_1 (e : Evidence) :
    review check_06d3b005f081_1 e = .allSupported ↔ aligned check_06d3b005f081_1 e :=
  allSupported_iff check_06d3b005f081_1 e
example : tests check_06d3b005f081_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文节选
第一条（节选）　为了加强盐湖的整体保护和利用，发挥盐湖在经济、社会、文化、生态发展中的独特作用，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4e761cd0c6ec_1 : Rule :=
  ⟨"加强盐湖的整体保护和利用", "发挥盐湖在经济、社会、文化、生态发展中的独特作用", [], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_4e761cd0c6ec_1 (e : Evidence) :
    review check_4e761cd0c6ec_1 e = .allSupported ↔ aligned check_4e761cd0c6ec_1 e :=
  allSupported_iff check_4e761cd0c6ec_1 e
example : tests check_4e761cd0c6ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第一条（节选）　为了加强对蒲津渡与蒲州故城遗址（以下简称遗址）的保护，传承中华民族优秀历史文化遗产，根据《中华人民共和国文物保护法》、《山西省文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_66cb47dcb11d_1 : Rule :=
  ⟨"加强对蒲津渡与蒲州故城遗址（以下简称遗址）的保护", "传承中华民族优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》、《山西省文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_66cb47dcb11d_1 (e : Evidence) :
    review check_66cb47dcb11d_1 e = .allSupported ↔ aligned check_66cb47dcb11d_1 e :=
  allSupported_iff check_66cb47dcb11d_1 e
example : tests check_66cb47dcb11d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
