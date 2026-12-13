import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第一条（节选）　为了加强中小学校、幼儿园规划建设，保障中小学校、幼儿园规划建设与经济社会发展、城乡人口变化相适应，构建优质均衡的基本公共教育服务体系，促进教育事业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0262f14c67f1_1 : Rule :=
  ⟨"加强中小学校、幼儿园规划建设", "保障中小学校、幼儿园规划建设与经济社会发展、城乡人口变化相适应", ["构建优质均衡的基本公共教育服务体系", "促进教育事业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0262f14c67f1_1 (e : Evidence) :
    review check_0262f14c67f1_1 e = .allSupported ↔ aligned check_0262f14c67f1_1 e :=
  allSupported_iff check_0262f14c67f1_1 e
example : tests check_0262f14c67f1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第一条（节选）　为了加强和规范农村自建房管理，提高农村自建房建造质量，保障农村自建房安全，引导村民集约、节约利用土地资源，改善村民居住环境和条件，促进美丽乡村建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c6a002628e8d_1 : Rule :=
  ⟨"加强和规范农村自建房管理", "提高农村自建房建造质量", ["保障农村自建房安全", "引导村民集约、节约利用土地资源", "改善村民居住环境和条件", "促进美丽乡村建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c6a002628e8d_1 (e : Evidence) :
    review check_c6a002628e8d_1 e = .allSupported ↔ aligned check_c6a002628e8d_1 e :=
  allSupported_iff check_c6a002628e8d_1 e
example : tests check_c6a002628e8d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第一条（节选）　为了规范本市地方立法活动，完善立法程序，提高立法质量，根据《中华人民共和国立法法》、《山西省地方立法条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff67299ea24b_1 : Rule :=
  ⟨"规范本市地方立法活动", "完善立法程序", ["提高立法质量"], (some "根据《中华人民共和国立法法》、《山西省地方立法条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_ff67299ea24b_1 (e : Evidence) :
    review check_ff67299ea24b_1 e = .allSupported ↔ aligned check_ff67299ea24b_1 e :=
  allSupported_iff check_ff67299ea24b_1 e
example : tests check_ff67299ea24b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第一条（节选）　为了加强城市照明管理，完善城市照明功能，改善城市照明环境，保证城市照明安全，促进能源节约，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d4a65dce4aa6_1 : Rule :=
  ⟨"加强城市照明管理", "完善城市照明功能", ["改善城市照明环境", "保证城市照明安全", "促进能源节约"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d4a65dce4aa6_1 (e : Evidence) :
    review check_d4a65dce4aa6_1 e = .allSupported ↔ aligned check_d4a65dce4aa6_1 e :=
  allSupported_iff check_d4a65dce4aa6_1 e
example : tests check_d4a65dce4aa6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第一条（节选）　为保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《山西省大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7d1c0d672e3e_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《山西省大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_7d1c0d672e3e_1 (e : Evidence) :
    review check_7d1c0d672e3e_1 e = .allSupported ↔ aligned check_7d1c0d672e3e_1 e :=
  allSupported_iff check_7d1c0d672e3e_1 e
example : tests check_7d1c0d672e3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第一条（节选）　为了保护和改善漳河流域生态环境，规范流域治理、保护、开发、利用等活动，保障流域用水安全和生态健康，促进流域生态保护和高质量发展，根据《中华人民共和国水法》《中华人民共和国水污染防治法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c4f8107887d8_1 : Rule :=
  ⟨"保护和改善漳河流域生态环境", "规范流域治理、保护、开发、利用等活动", ["保障流域用水安全和生态健康", "促进流域生态保护和高质量发展"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c4f8107887d8_1 (e : Evidence) :
    review check_c4f8107887d8_1 e = .allSupported ↔ aligned check_c4f8107887d8_1 e :=
  allSupported_iff check_c4f8107887d8_1 e
example : tests check_c4f8107887d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第一条（节选）　为了保护和改善漳泽湖的生态功能，推进生态文明建设，促进经济社会高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a782ba9ca328_1 : Rule :=
  ⟨"保护和改善漳泽湖的生态功能", "推进生态文明建设", ["促进经济社会高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_a782ba9ca328_1 (e : Evidence) :
    review check_a782ba9ca328_1 e = .allSupported ↔ aligned check_a782ba9ca328_1 e :=
  allSupported_iff check_a782ba9ca328_1 e
example : tests check_a782ba9ca328_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善城乡人居环境，推进生态文明建设，根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_49cfae28f287_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善城乡人居环境", ["推进生态文明建设"], (some "根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_49cfae28f287_1 (e : Evidence) :
    review check_49cfae28f287_1 e = .allSupported ↔ aligned check_49cfae28f287_1 e :=
  allSupported_iff check_49cfae28f287_1 e
example : tests check_49cfae28f287_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第一条（节选）　为了加强电动车管理，维护道路交通秩序，预防和减少安全事故，保障人民群众生命财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国消防法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f3ddab4cf500_1 : Rule :=
  ⟨"加强电动车管理", "维护道路交通秩序", ["预防和减少安全事故", "保障人民群众生命财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国消防法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f3ddab4cf500_1 (e : Evidence) :
    review check_f3ddab4cf500_1 e = .allSupported ↔ aligned check_f3ddab4cf500_1 e :=
  allSupported_iff check_f3ddab4cf500_1 e
example : tests check_f3ddab4cf500_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，促进经济社会高质量发展，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c8d1b7493e21_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c8d1b7493e21_1 (e : Evidence) :
    review check_c8d1b7493e21_1 e = .allSupported ↔ aligned check_c8d1b7493e21_1 e :=
  allSupported_iff check_c8d1b7493e21_1 e
example : tests check_c8d1b7493e21_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第一条（节选）　为了弘扬社会主义核心价值观，维护见义勇为人员合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_510a1c28f8af_1 : Rule :=
  ⟨"弘扬社会主义核心价值观", "维护见义勇为人员合法权益", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_510a1c28f8af_1 (e : Evidence) :
    review check_510a1c28f8af_1 e = .allSupported ↔ aligned check_510a1c28f8af_1 e :=
  allSupported_iff check_510a1c28f8af_1 e
example : tests check_510a1c28f8af_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第一条（节选）　为了加强辛安泉饮用水水源地保护，保障饮用水安全，保护公众健康，促进经济社会可持续发展，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《地下水管理条例》、《山西省水污染防治条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2d76088cec0c_1 : Rule :=
  ⟨"加强辛安泉饮用水水源地保护", "保障饮用水安全", ["保护公众健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《地下水管理条例》、《山西省水污染防治条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2d76088cec0c_1 (e : Evidence) :
    review check_2d76088cec0c_1 e = .allSupported ↔ aligned check_2d76088cec0c_1 e :=
  allSupported_iff check_2d76088cec0c_1 e
example : tests check_2d76088cec0c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
