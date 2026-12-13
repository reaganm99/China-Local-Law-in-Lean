import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第一条（节选）　为了促进英德红茶产业高质量发展，保障和提升英德红茶品质，加强英德红茶品牌保护，传承英德红茶文化，推动英德红茶产业科技创新，根据《中华人民共和国农业法》、《中华人民共和国乡村振兴促进法》、《中华人民共和国食品安全法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_91177504fb57_1 : Rule :=
  ⟨"促进英德红茶产业高质量发展", "保障和提升英德红茶品质", ["加强英德红茶品牌保护", "传承英德红茶文化", "推动英德红茶产业科技创新"], (some "根据《中华人民共和国农业法》、《中华人民共和国乡村振兴促进法》、《中华人民共和国食品安全法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_91177504fb57_1 (e : Evidence) :
    review check_91177504fb57_1 e = .allSupported ↔ aligned check_91177504fb57_1 e :=
  allSupported_iff check_91177504fb57_1 e
example : tests check_91177504fb57_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_90a8829823c6_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律、法规"), (some "结合本市实际情况")⟩
theorem rule_90a8829823c6_1 (e : Evidence) :
    review check_90a8829823c6_1 e = .allSupported ↔ aligned check_90a8829823c6_1 e :=
  allSupported_iff check_90a8829823c6_1 e
example : tests check_90a8829823c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第一条（节选）　为了加强市域社会治理，推进市域社会治理现代化，规范城乡基层网格化服务管理工作，营造共建共治共享的社会治理格局，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8b3dcc4daedd_1 : Rule :=
  ⟨"加强市域社会治理", "推进市域社会治理现代化", ["规范城乡基层网格化服务管理工作", "营造共建共治共享的社会治理格局"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8b3dcc4daedd_1 (e : Evidence) :
    review check_8b3dcc4daedd_1 e = .allSupported ↔ aligned check_8b3dcc4daedd_1 e :=
  allSupported_iff check_8b3dcc4daedd_1 e
example : tests check_8b3dcc4daedd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文节选
第一条（节选）　为了加强城乡建筑垃圾管理，促进建筑垃圾综合利用，保障城乡环境卫生，保护和改善生态环境，根据《中华人民共和国固体废物污染环境防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2fe13f818a82_1 : Rule :=
  ⟨"加强城乡建筑垃圾管理", "促进建筑垃圾综合利用", ["保障城乡环境卫生", "保护和改善生态环境"], (some "根据《中华人民共和国固体废物污染环境防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2fe13f818a82_1 (e : Evidence) :
    review check_2fe13f818a82_1 e = .allSupported ↔ aligned check_2fe13f818a82_1 e :=
  allSupported_iff check_2fe13f818a82_1 e
example : tests check_2fe13f818a82_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、文明、宜居的城市环境，根据《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e48ce5b602c7_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、文明、宜居的城市环境", [], (some "根据《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e48ce5b602c7_1 (e : Evidence) :
    review check_e48ce5b602c7_1 e = .allSupported ↔ aligned check_e48ce5b602c7_1 e :=
  allSupported_iff check_e48ce5b602c7_1 e
example : tests check_e48ce5b602c7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第一条（节选）　为了规范城市生活垃圾管理，改善人居环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6192db53dcf2_1 : Rule :=
  ⟨"规范城市生活垃圾管理", "改善人居环境", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6192db53dcf2_1 (e : Evidence) :
    review check_6192db53dcf2_1 e = .allSupported ↔ aligned check_6192db53dcf2_1 e :=
  allSupported_iff check_6192db53dcf2_1 e
example : tests check_6192db53dcf2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第一条（节选）　为了促进耕地资源可持续利用，推动农业高质量发展，统筹推进乡村振兴和城乡融合发展，根据《中华人民共和国土地管理法》《中华人民共和国乡村振兴促进法》《中华人民共和国土地管理法实施条例》等法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c8a1bde6f8be_1 : Rule :=
  ⟨"促进耕地资源可持续利用", "推动农业高质量发展", ["统筹推进乡村振兴和城乡融合发展"], (some "根据《中华人民共和国土地管理法》《中华人民共和国乡村振兴促进法》《中华人民共和国土地管理法实施条例》等法律、行政法规"), (some "结合本市实际")⟩
theorem rule_c8a1bde6f8be_1 (e : Evidence) :
    review check_c8a1bde6f8be_1 e = .allSupported ↔ aligned check_c8a1bde6f8be_1 e :=
  allSupported_iff check_c8a1bde6f8be_1 e
example : tests check_c8a1bde6f8be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第一条（节选）　为了继承和弘扬优秀传统文化，加强非物质文化遗产保护工作，根据《中华人民共和国非物质文化遗产法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c8746c05a9b6_1 : Rule :=
  ⟨"继承和弘扬优秀传统文化", "加强非物质文化遗产保护工作", [], (some "根据《中华人民共和国非物质文化遗产法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c8746c05a9b6_1 (e : Evidence) :
    review check_c8746c05a9b6_1 e = .allSupported ↔ aligned check_c8746c05a9b6_1 e :=
  allSupported_iff check_c8746c05a9b6_1 e
example : tests check_c8746c05a9b6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第一条（节选）　为了保障饮用水安全，防治水污染，保护公众健康，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《中华人民共和国水法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cddae4f5473_1 : Rule :=
  ⟨"保障饮用水安全", "防治水污染", ["保护公众健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》《中华人民共和国水法》等法律法规"), (some "结合本市实际")⟩
theorem rule_7cddae4f5473_1 (e : Evidence) :
    review check_7cddae4f5473_1 e = .allSupported ↔ aligned check_7cddae4f5473_1 e :=
  allSupported_iff check_7cddae4f5473_1 e
example : tests check_7cddae4f5473_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
