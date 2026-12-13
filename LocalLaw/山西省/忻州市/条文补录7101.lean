import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第一条（节选）　为了加强乡村人居环境治理，建设生态宜居的乡村人居环境，根据法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e42f7b6b9aee_1 : Rule :=
  ⟨"加强乡村人居环境治理", "建设生态宜居的乡村人居环境", [], (some "根据法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_e42f7b6b9aee_1 (e : Evidence) :
    review check_e42f7b6b9aee_1 e = .allSupported ↔ aligned check_e42f7b6b9aee_1 e :=
  allSupported_iff check_e42f7b6b9aee_1 e
example : tests check_e42f7b6b9aee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第一条（节选）　为了加强五台山风景名胜区的管理，有效保护和利用风景名胜资源与世界文化景观遗产，促进经济社会可持续发展，根据有关法律、法规的规定，结合当地实际，制定本条例。
并列立法目的与制定依据
-/
def check_0862ef7bf1b2_1 : Rule :=
  ⟨"加强五台山风景名胜区的管理", "有效保护和利用风景名胜资源与世界文化景观遗产", ["促进经济社会可持续发展"], (some "根据有关法律、法规的规定"), (some "结合当地实际")⟩
theorem rule_0862ef7bf1b2_1 (e : Evidence) :
    review check_0862ef7bf1b2_1 e = .allSupported ↔ aligned check_0862ef7bf1b2_1 e :=
  allSupported_iff check_0862ef7bf1b2_1 e
example : tests check_0862ef7bf1b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第一条（节选）　为了健全忻州市人民代表大会常务委员会（以下简称常务委员会）议事程序，保障和规范其行使职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律，结合工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_8c9aadab148a_1 : Rule :=
  ⟨"健全忻州市人民代表大会常务委员会（以下简称常务委员会）议事程序", "保障和规范其行使职权", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律"), (some "结合工作实际")⟩
theorem rule_8c9aadab148a_1 (e : Evidence) :
    review check_8c9aadab148a_1 e = .allSupported ↔ aligned check_8c9aadab148a_1 e :=
  allSupported_iff check_8c9aadab148a_1 e
example : tests check_8c9aadab148a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第一条（节选）　为了保障忻州市人民代表大会（以下简称代表大会）依法行使职权，提高议事质量和效率，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，结合本市实际，制定本规则。
并列立法目的与制定依据
-/
def check_7984eee300de_1 : Rule :=
  ⟨"保障忻州市人民代表大会（以下简称代表大会）依法行使职权", "提高议事质量和效率", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定"), (some "结合本市实际")⟩
theorem rule_7984eee300de_1 (e : Evidence) :
    review check_7984eee300de_1 e = .allSupported ↔ aligned check_7984eee300de_1 e :=
  allSupported_iff check_7984eee300de_1 e
example : tests check_7984eee300de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第一条（节选）　为了加强对代县历史文化名城的保护，继承优秀历史文化遗产，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》等法律、法规，结合代县实际，制定本条例。
并列立法目的与制定依据
-/
def check_726f3aaf580b_1 : Rule :=
  ⟨"加强对代县历史文化名城的保护", "继承优秀历史文化遗产", [], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合代县实际")⟩
theorem rule_726f3aaf580b_1 (e : Evidence) :
    review check_726f3aaf580b_1 e = .allSupported ↔ aligned check_726f3aaf580b_1 e :=
  allSupported_iff check_726f3aaf580b_1 e
example : tests check_726f3aaf580b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市农村自建房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34
原文节选
第一条（节选）　为规范农村自建房屋管理，保障农村自建房屋安全，改善村民居住环境，提升乡村风貌，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_43854c23a3e5_1 : Rule :=
  ⟨"规范农村自建房屋管理", "保障农村自建房屋安全", ["改善村民居住环境", "提升乡村风貌"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_43854c23a3e5_1 (e : Evidence) :
    review check_43854c23a3e5_1 e = .allSupported ↔ aligned check_43854c23a3e5_1 e :=
  allSupported_iff check_43854c23a3e5_1 e
example : tests check_43854c23a3e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第一条（节选）　为了规范本市地方立法活动，健全立法制度，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《山西省地方立法条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d7404f1a78c8_1 : Rule :=
  ⟨"规范本市地方立法活动", "健全立法制度", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《山西省地方立法条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d7404f1a78c8_1 (e : Evidence) :
    review check_d7404f1a78c8_1 e = .allSupported ↔ aligned check_d7404f1a78c8_1 e :=
  allSupported_iff check_d7404f1a78c8_1 e
example : tests check_d7404f1a78c8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文节选
第一条（节选）　为了规范家政服务活动，维护家政服务各方的合法权益，促进家政服务业健康发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bbe16b5affee_1 : Rule :=
  ⟨"规范家政服务活动", "维护家政服务各方的合法权益", ["促进家政服务业健康发展"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_bbe16b5affee_1 (e : Evidence) :
    review check_bbe16b5affee_1 e = .allSupported ↔ aligned check_bbe16b5affee_1 e :=
  allSupported_iff check_bbe16b5affee_1 e
example : tests check_bbe16b5affee_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第一条（节选）　为了规范户外广告设施和招牌设置管理，提升城市品质和景观风貌，维护公共利益和公共安全，根据《中华人民共和国广告法》《中华人民共和国城乡规划法》《城市市容和环境卫生管理条例》等法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_67704c2485db_1 : Rule :=
  ⟨"规范户外广告设施和招牌设置管理", "提升城市品质和景观风貌", ["维护公共利益和公共安全"], (some "根据《中华人民共和国广告法》《中华人民共和国城乡规划法》《城市市容和环境卫生管理条例》等法律、法规规定"), (some "结合本市实际")⟩
theorem rule_67704c2485db_1 (e : Evidence) :
    review check_67704c2485db_1 e = .allSupported ↔ aligned check_67704c2485db_1 e :=
  allSupported_iff check_67704c2485db_1 e
example : tests check_67704c2485db_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第一条（节选）　为了促进有机旱作农业绿色、健康、可持续、高质量发展，实现生态友好、产业增效、农民增收，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9ee8a9e03da_1 : Rule :=
  ⟨"促进有机旱作农业绿色、健康、可持续、高质量发展", "实现生态友好、产业增效、农民增收", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f9ee8a9e03da_1 (e : Evidence) :
    review check_f9ee8a9e03da_1 e = .allSupported ↔ aligned check_f9ee8a9e03da_1 e :=
  allSupported_iff check_f9ee8a9e03da_1 e
example : tests check_f9ee8a9e03da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第一条（节选）　为了加强机动车停车管理，规范停车秩序，改善交通环境，促进停车场的规划与建设，依据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e15bc0ea569d_1 : Rule :=
  ⟨"加强机动车停车管理", "规范停车秩序", ["改善交通环境", "促进停车场的规划与建设"], (some "依据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e15bc0ea569d_1 (e : Evidence) :
    review check_e15bc0ea569d_1 e = .allSupported ↔ aligned check_e15bc0ea569d_1 e :=
  allSupported_iff check_e15bc0ea569d_1 e
example : tests check_e15bc0ea569d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第一条（节选）　为了促进杂粮产业高质量发展，提升杂粮产品质量，推进杂粮全产业链开发，依据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b000d7eace51_1 : Rule :=
  ⟨"促进杂粮产业高质量发展", "提升杂粮产品质量", ["推进杂粮全产业链开发"], (some "依据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b000d7eace51_1 (e : Evidence) :
    review check_b000d7eace51_1 e = .allSupported ↔ aligned check_b000d7eace51_1 e :=
  allSupported_iff check_b000d7eace51_1 e
example : tests check_b000d7eace51_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第一条（节选）　为了促进法兰产业高质量发展，培育壮大创新型产业集群，构建现代法兰产业体系，根据有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_30a8bf37de5d_1 : Rule :=
  ⟨"促进法兰产业高质量发展", "培育壮大创新型产业集群", ["构建现代法兰产业体系"], (some "根据有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_30a8bf37de5d_1 (e : Evidence) :
    review check_30a8bf37de5d_1 e = .allSupported ↔ aligned check_30a8bf37de5d_1 e :=
  allSupported_iff check_30a8bf37de5d_1 e
example : tests check_30a8bf37de5d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第一条（节选）　为了促进和规范温泉康养产业高质量发展，满足人民群众多样化、高品质的健康生活需求，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f3026c79a05e_1 : Rule :=
  ⟨"促进和规范温泉康养产业高质量发展", "满足人民群众多样化、高品质的健康生活需求", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f3026c79a05e_1 (e : Evidence) :
    review check_f3026c79a05e_1 e = .allSupported ↔ aligned check_f3026c79a05e_1 e :=
  allSupported_iff check_f3026c79a05e_1 e
example : tests check_f3026c79a05e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第一条（节选）　为了加强电动车管理，维护道路交通秩序，预防和减少道路交通事故，保障人民群众生命、财产安全，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b9a31a5a3abc_1 : Rule :=
  ⟨"加强电动车管理", "维护道路交通秩序", ["预防和减少道路交通事故", "保障人民群众生命、财产安全"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b9a31a5a3abc_1 (e : Evidence) :
    review check_b9a31a5a3abc_1 e = .allSupported ↔ aligned check_b9a31a5a3abc_1 e :=
  allSupported_iff check_b9a31a5a3abc_1 e
example : tests check_b9a31a5a3abc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第一条（节选）　为了加强节约用水管理，科学合理利用水资源，保障经济社会可持续发展，根据《中华人民共和国水法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7661bf7ace8c_1 : Rule :=
  ⟨"加强节约用水管理", "科学合理利用水资源", ["保障经济社会可持续发展"], (some "根据《中华人民共和国水法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7661bf7ace8c_1 (e : Evidence) :
    review check_7661bf7ace8c_1 e = .allSupported ↔ aligned check_7661bf7ace8c_1 e :=
  allSupported_iff check_7661bf7ace8c_1 e
example : tests check_7661bf7ace8c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第一条（节选）　为了弘扬黄酒历史文化，传承黄酒酿制技艺，促进忻州市黄酒产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7661b942355_1 : Rule :=
  ⟨"弘扬黄酒历史文化", "传承黄酒酿制技艺", ["促进忻州市黄酒产业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c7661b942355_1 (e : Evidence) :
    review check_c7661b942355_1 e = .allSupported ↔ aligned check_c7661b942355_1 e :=
  allSupported_iff check_c7661b942355_1 e
example : tests check_c7661b942355_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
