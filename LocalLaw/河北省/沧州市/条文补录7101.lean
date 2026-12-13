import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第一条（节选）　为了加强公共停车场规划和建设，规范停车秩序，提升停车服务水平，保障城市道路安全畅通，根据《中华人民共和国道路交通安全法》《河北省实施〈中华人民共和国道路交通安全法〉办法》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_86ce3c6480e9_1 : Rule :=
  ⟨"加强公共停车场规划和建设", "规范停车秩序", ["提升停车服务水平", "保障城市道路安全畅通"], (some "根据《中华人民共和国道路交通安全法》《河北省实施〈中华人民共和国道路交通安全法〉办法》等法律法规"), (some "结合本市实际")⟩
theorem rule_86ce3c6480e9_1 (e : Evidence) :
    review check_86ce3c6480e9_1 e = .allSupported ↔ aligned check_86ce3c6480e9_1 e :=
  allSupported_iff check_86ce3c6480e9_1 e
example : tests check_86ce3c6480e9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第一条（节选）　为了加强地下水保护和管理，防治地下水超采和污染，保障地下水可持续利用，推进生态文明建设，根据《中华人民共和国水法》《地下水管理条例》和《河北省地下水管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f5e44d2c5062_1 : Rule :=
  ⟨"加强地下水保护和管理", "防治地下水超采和污染", ["保障地下水可持续利用", "推进生态文明建设"], (some "根据《中华人民共和国水法》《地下水管理条例》和《河北省地下水管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f5e44d2c5062_1 (e : Evidence) :
    review check_f5e44d2c5062_1 e = .allSupported ↔ aligned check_f5e44d2c5062_1 e :=
  allSupported_iff check_f5e44d2c5062_1 e
example : tests check_f5e44d2c5062_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第一条（节选）　为了规范我市公共汽车客运活动，保障运营安全，提高服务质量，引导绿色出行，根据《中华人民共和国道路交通安全法》、《城市公共交通条例》、《河北省道路运输条例》等法律、法规，结合我市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d18274ccfc10_1 : Rule :=
  ⟨"规范我市公共汽车客运活动", "保障运营安全", ["提高服务质量", "引导绿色出行"], (some "根据《中华人民共和国道路交通安全法》、《城市公共交通条例》、《河北省道路运输条例》等法律、法规"), (some "结合我市实际")⟩
theorem rule_d18274ccfc10_1 (e : Evidence) :
    review check_d18274ccfc10_1 e = .allSupported ↔ aligned check_d18274ccfc10_1 e :=
  allSupported_iff check_d18274ccfc10_1 e
example : tests check_d18274ccfc10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文节选
第一条（节选）　为了加强建筑垃圾管理，维护城市市容环境，保护和改善生态环境，根据《中华人民共和国固体废物污染环境防治法》《河北省城市市容和环境卫生条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_449bf207f876_1 : Rule :=
  ⟨"加强建筑垃圾管理", "维护城市市容环境", ["保护和改善生态环境"], (some "根据《中华人民共和国固体废物污染环境防治法》《河北省城市市容和环境卫生条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_449bf207f876_1 (e : Evidence) :
    review check_449bf207f876_1 e = .allSupported ↔ aligned check_449bf207f876_1 e :=
  allSupported_iff check_449bf207f876_1 e
example : tests check_449bf207f876_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第一条（节选）　为了加强和规范城市绿化建设管理，改善和保护生态环境，建设生态宜居园林城市，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_aa8f62a46f6d_1 : Rule :=
  ⟨"加强和规范城市绿化建设管理", "改善和保护生态环境", ["建设生态宜居园林城市"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_aa8f62a46f6d_1 (e : Evidence) :
    review check_aa8f62a46f6d_1 e = .allSupported ↔ aligned check_aa8f62a46f6d_1 e :=
  allSupported_iff check_aa8f62a46f6d_1 e
example : tests check_aa8f62a46f6d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沧州市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
原文节选
第一条（节选）　为保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续性发展，根据《中华人民共和国大气污染防治法》《河北省大气污染防治条例》等有关法律法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_c1b8c3268ce2_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续性发展"], (some "根据《中华人民共和国大气污染防治法》《河北省大气污染防治条例》等有关法律法规的规定"), (some "结合本市实际")⟩
theorem rule_c1b8c3268ce2_1 (e : Evidence) :
    review check_c1b8c3268ce2_1 e = .allSupported ↔ aligned check_c1b8c3268ce2_1 e :=
  allSupported_iff check_c1b8c3268ce2_1 e
example : tests check_c1b8c3268ce2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第一条（节选）　为了加强大运河文化遗产保护，促进大运河文化传承和利用，根据《中华人民共和国文物保护法》等有关法律、法规和国家相关规划纲要的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_123e0dc55969_1 : Rule :=
  ⟨"加强大运河文化遗产保护", "促进大运河文化传承和利用", [], (some "根据《中华人民共和国文物保护法》等有关法律、法规和国家相关规划纲要的规定"), (some "结合本市实际")⟩
theorem rule_123e0dc55969_1 (e : Evidence) :
    review check_123e0dc55969_1 e = .allSupported ↔ aligned check_123e0dc55969_1 e :=
  allSupported_iff check_123e0dc55969_1 e
example : tests check_123e0dc55969_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文节选
第一条（节选）　为了促进快递业健康发展，规范快递运营服务，维护用户合法权益，加强对快递业的监督管理，根据《中华人民共和国邮政法》《快递暂行条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0f20c2466ad0_1 : Rule :=
  ⟨"促进快递业健康发展", "规范快递运营服务", ["维护用户合法权益", "加强对快递业的监督管理"], (some "根据《中华人民共和国邮政法》《快递暂行条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_0f20c2466ad0_1 (e : Evidence) :
    review check_0f20c2466ad0_1 e = .allSupported ↔ aligned check_0f20c2466ad0_1 e :=
  allSupported_iff check_0f20c2466ad0_1 e
example : tests check_0f20c2466ad0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第一条（节选）　为了加强全市爱国卫生工作，提高社会健康管理水平，保障人民群众身体健康，促进经济社会协调发展，根据有关法律、法规的规定，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb1eab8ac1fa_1 : Rule :=
  ⟨"加强全市爱国卫生工作", "提高社会健康管理水平", ["保障人民群众身体健康", "促进经济社会协调发展"], (some "根据有关法律、法规的规定"), (some "结合我市实际")⟩
theorem rule_bb1eab8ac1fa_1 (e : Evidence) :
    review check_bb1eab8ac1fa_1 e = .allSupported ↔ aligned check_bb1eab8ac1fa_1 e :=
  allSupported_iff check_bb1eab8ac1fa_1 e
example : tests check_bb1eab8ac1fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第一条（节选）　为了加强电梯安全工作，预防和减少电梯事故，保障人民群众生命和财产安全，根据《中华人民共和国安全生产法》、《中华人民共和国特种设备安全法》、《特种设备安全监察条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_729e86370a9c_1 : Rule :=
  ⟨"加强电梯安全工作", "预防和减少电梯事故", ["保障人民群众生命和财产安全"], (some "根据《中华人民共和国安全生产法》、《中华人民共和国特种设备安全法》、《特种设备安全监察条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_729e86370a9c_1 (e : Evidence) :
    review check_729e86370a9c_1 e = .allSupported ↔ aligned check_729e86370a9c_1 e :=
  allSupported_iff check_729e86370a9c_1 e
example : tests check_729e86370a9c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第一条（节选）　为了加强餐厨垃圾管理，保障食品安全和公众身体健康，维护环境卫生，推进生态文明建设，促进资源循环利用，根据《中华人民共和国固体废物污染环境防治法》《河北省固体废物污染环境防治条例》《河北省城乡生活垃圾分类管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d81d5b50af1_1 : Rule :=
  ⟨"加强餐厨垃圾管理", "保障食品安全和公众身体健康", ["维护环境卫生", "推进生态文明建设", "促进资源循环利用"], (some "根据《中华人民共和国固体废物污染环境防治法》《河北省固体废物污染环境防治条例》《河北省城乡生活垃圾分类管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5d81d5b50af1_1 (e : Evidence) :
    review check_5d81d5b50af1_1 e = .allSupported ↔ aligned check_5d81d5b50af1_1 e :=
  allSupported_iff check_5d81d5b50af1_1 e
example : tests check_5d81d5b50af1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
