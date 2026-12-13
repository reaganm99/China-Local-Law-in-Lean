import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，维护社会主义法制的统一，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_239aa8b2b51d_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["维护社会主义法制的统一", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和《湖南省地方立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_239aa8b2b51d_1 (e : Evidence) :
    review check_239aa8b2b51d_1 e = .allSupported ↔ aligned check_239aa8b2b51d_1 e :=
  allSupported_iff check_239aa8b2b51d_1 e
example : tests check_239aa8b2b51d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第一条（节选）　为规范农村村民住房建设及其管理，节约集约利用土地，改善农村人居环境，促进乡村振兴，根据相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_22518f8f11f9_1 : Rule :=
  ⟨"规范农村村民住房建设及其管理", "节约集约利用土地", ["改善农村人居环境", "促进乡村振兴"], (some "根据相关法律法规"), (some "结合本市实际")⟩
theorem rule_22518f8f11f9_1 (e : Evidence) :
    review check_22518f8f11f9_1 e = .allSupported ↔ aligned check_22518f8f11f9_1 e :=
  allSupported_iff check_22518f8f11f9_1 e
example : tests check_22518f8f11f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第一条（节选）　为了加强本市城市规划区内的山体水体保护工作，维护城市生态环境和自然景观，创造良好的人居环境，促进城市可持续发展，根据《中华人民共和国城乡规划法》、《中华人民共和国环境保护法》等法律法规，制定本条例。
并列立法目的与制定依据
-/
def check_0aa0c0866e5c_1 : Rule :=
  ⟨"加强本市城市规划区内的山体水体保护工作", "维护城市生态环境和自然景观", ["创造良好的人居环境", "促进城市可持续发展"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国环境保护法》等法律法规"), none⟩
theorem rule_0aa0c0866e5c_1 (e : Evidence) :
    review check_0aa0c0866e5c_1 e = .allSupported ↔ aligned check_0aa0c0866e5c_1 e :=
  allSupported_iff check_0aa0c0866e5c_1 e
example : tests check_0aa0c0866e5c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第一条（节选）　为了保护安化黑茶文化遗产，继承和弘扬安化黑茶文化，促进安化黑茶产业健康可持续发展，根据《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等法律法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b9782f5cf34_1 : Rule :=
  ⟨"保护安化黑茶文化遗产", "继承和弘扬安化黑茶文化", ["促进安化黑茶产业健康可持续发展"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等法律法规"), (some "结合我市实际")⟩
theorem rule_7b9782f5cf34_1 (e : Evidence) :
    review check_7b9782f5cf34_1 e = .allSupported ↔ aligned check_7b9782f5cf34_1 e :=
  allSupported_iff check_7b9782f5cf34_1 e
example : tests check_7b9782f5cf34_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《湖南省环境保护条例》《湖南省大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_729396205fcc_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《湖南省环境保护条例》《湖南省大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_729396205fcc_1 (e : Evidence) :
    review check_729396205fcc_1 e = .allSupported ↔ aligned check_729396205fcc_1 e :=
  allSupported_iff check_729396205fcc_1 e
example : tests check_729396205fcc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第一条（节选）　为了规范生活垃圾分类管理，提高生活垃圾减量化、资源化、无害化水平，改善城乡环境，促进生态文明建设，根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》、国务院《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b431ce82e03_1 : Rule :=
  ⟨"规范生活垃圾分类管理", "提高生活垃圾减量化、资源化、无害化水平", ["改善城乡环境", "促进生态文明建设"], (some "根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》、国务院《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6b431ce82e03_1 (e : Evidence) :
    review check_6b431ce82e03_1 e = .allSupported ↔ aligned check_6b431ce82e03_1 e :=
  allSupported_iff check_6b431ce82e03_1 e
example : tests check_6b431ce82e03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第一条（节选）　为了防治畜禽、水产养殖污染，推进畜禽、水产养殖废弃物的综合利用和无害化处理，保护和改善生态环境，促进畜禽、水产养殖业转型升级和持续健康发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》、国务院《畜禽规模养殖污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dde632f7bb66_1 : Rule :=
  ⟨"防治畜禽、水产养殖污染", "推进畜禽、水产养殖废弃物的综合利用和无害化处理", ["保护和改善生态环境", "促进畜禽、水产养殖业转型升级和持续健康发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》、国务院《畜禽规模养殖污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_dde632f7bb66_1 (e : Evidence) :
    review check_dde632f7bb66_1 e = .allSupported ↔ aligned check_dde632f7bb66_1 e :=
  allSupported_iff check_dde632f7bb66_1 e
example : tests check_dde632f7bb66_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第一条（节选）　为了加强资江流域生态环境保护与修复，保障生态安全，实现人与自然和谐共生，根据《中华人民共和国长江保护法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3903067399c5_1 : Rule :=
  ⟨"加强资江流域生态环境保护与修复", "保障生态安全", ["实现人与自然和谐共生"], (some "根据《中华人民共和国长江保护法》等法律法规"), (some "结合本市实际")⟩
theorem rule_3903067399c5_1 (e : Evidence) :
    review check_3903067399c5_1 e = .allSupported ↔ aligned check_3903067399c5_1 e :=
  allSupported_iff check_3903067399c5_1 e
example : tests check_3903067399c5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
