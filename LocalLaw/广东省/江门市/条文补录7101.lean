import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《江门市侨乡广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
原文节选
第一条（节选）　为了推动江门侨乡广府菜传承发展，弘扬广府菜饮食文化，促进粤菜产业持续健康发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a0ddec8975c2_1 : Rule :=
  ⟨"推动江门侨乡广府菜传承发展", "弘扬广府菜饮食文化", ["促进粤菜产业持续健康发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_a0ddec8975c2_1 (e : Evidence) :
    review check_a0ddec8975c2_1 e = .allSupported ↔ aligned check_a0ddec8975c2_1 e :=
  allSupported_iff check_a0ddec8975c2_1 e
example : tests check_a0ddec8975c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第一条（节选）　为规范地方立法活动，提高地方立法质量，发挥立法的引领和推动作用，保障和发展社会主义民主，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3fd52927ae36_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", ["发挥立法的引领和推动作用", "保障和发展社会主义民主"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_3fd52927ae36_1 (e : Evidence) :
    review check_3fd52927ae36_1 e = .allSupported ↔ aligned check_3fd52927ae36_1 e :=
  allSupported_iff check_3fd52927ae36_1 e
example : tests check_3fd52927ae36_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第一条（节选）　为了促进华侨华人在本市开展文化交流合作活动，推进华侨华人文化交流合作重要平台建设，根据《粤港澳大湾区发展规划纲要》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_145441482432_1 : Rule :=
  ⟨"促进华侨华人在本市开展文化交流合作活动", "推进华侨华人文化交流合作重要平台建设", [], (some "根据《粤港澳大湾区发展规划纲要》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_145441482432_1 (e : Evidence) :
    review check_145441482432_1 e = .allSupported ↔ aligned check_145441482432_1 e :=
  allSupported_iff check_145441482432_1 e
example : tests check_145441482432_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第一条（节选）　为了加强对本市历史文化街区和历史建筑的保护和管理，传承和弘扬侨乡优秀历史文化，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0e2108622560_1 : Rule :=
  ⟨"加强对本市历史文化街区和历史建筑的保护和管理", "传承和弘扬侨乡优秀历史文化", [], (some "根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_0e2108622560_1 (e : Evidence) :
    review check_0e2108622560_1 e = .allSupported ↔ aligned check_0e2108622560_1 e :=
  allSupported_iff check_0e2108622560_1 e
example : tests check_0e2108622560_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江门市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4920e5f2fb1
原文节选
第一条（节选）　为了加强江门市与珠海市、中山市的固体废物污染协同防治，推进区域固体废物综合治理，保障公众健康，维护生态安全，促进经济社会高质量和可持续发展，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_f2f44e37ceb2_1 : Rule :=
  ⟨"加强江门市与珠海市、中山市的固体废物污染协同防治", "推进区域固体废物综合治理", ["保障公众健康", "维护生态安全", "促进经济社会高质量和可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f2f44e37ceb2_1 (e : Evidence) :
    review check_f2f44e37ceb2_1 e = .allSupported ↔ aligned check_f2f44e37ceb2_1 e :=
  allSupported_iff check_f2f44e37ceb2_1 e
example : tests check_f2f44e37ceb2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造清洁、优美、文明的城市环境，保障人民身体健康，根据国务院《城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d5a316941c3b_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造清洁、优美、文明的城市环境", ["保障人民身体健康"], (some "根据国务院《城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d5a316941c3b_1 (e : Evidence) :
    review check_d5a316941c3b_1 e = .allSupported ↔ aligned check_d5a316941c3b_1 e :=
  allSupported_iff check_d5a316941c3b_1 e
example : tests check_d5a316941c3b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第一条（节选）　为了加强和规范居家社区养老服务工作，满足老年人养老服务需求，促进养老服务事业健康发展，根据《中华人民共和国老年人权益保障法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_84d14424f208_1 : Rule :=
  ⟨"加强和规范居家社区养老服务工作", "满足老年人养老服务需求", ["促进养老服务事业健康发展"], (some "根据《中华人民共和国老年人权益保障法》等法律法规"), (some "结合本市实际")⟩
theorem rule_84d14424f208_1 (e : Evidence) :
    review check_84d14424f208_1 e = .allSupported ↔ aligned check_84d14424f208_1 e :=
  allSupported_iff check_84d14424f208_1 e
example : tests check_84d14424f208_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第一条（节选）　为了加强户外广告设施和招牌设置管理，创造整洁、优美、安全的市容环境，根据《中华人民共和国城乡规划法》《中华人民共和国广告法》《城市市容和环境卫生管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b2525276af1_1 : Rule :=
  ⟨"加强户外广告设施和招牌设置管理", "创造整洁、优美、安全的市容环境", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国广告法》《城市市容和环境卫生管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_4b2525276af1_1 (e : Evidence) :
    review check_4b2525276af1_1 e = .allSupported ↔ aligned check_4b2525276af1_1 e :=
  allSupported_iff check_4b2525276af1_1 e
example : tests check_4b2525276af1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第一条（节选）　为了防治扬尘污染，改善环境空气质量，保障公众健康，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_03891d383d89_1 : Rule :=
  ⟨"防治扬尘污染", "改善环境空气质量", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_03891d383d89_1 (e : Evidence) :
    review check_03891d383d89_1 e = .allSupported ↔ aligned check_03891d383d89_1 e :=
  allSupported_iff check_03891d383d89_1 e
example : tests check_03891d383d89_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第一条（节选）　为了继承和弘扬新会陈皮文化，保证新会陈皮的质量和特色，促进新会陈皮产业持续健康发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff05701a1763_1 : Rule :=
  ⟨"继承和弘扬新会陈皮文化", "保证新会陈皮的质量和特色", ["促进新会陈皮产业持续健康发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_ff05701a1763_1 (e : Evidence) :
    review check_ff05701a1763_1 e = .allSupported ↔ aligned check_ff05701a1763_1 e :=
  allSupported_iff check_ff05701a1763_1 e
example : tests check_ff05701a1763_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第一条（节选）　为了加强江门市海上丝绸之路史迹保护，促进合理利用，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a943fb54a33d_1 : Rule :=
  ⟨"加强江门市海上丝绸之路史迹保护", "促进合理利用", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a943fb54a33d_1 (e : Evidence) :
    review check_a943fb54a33d_1 e = .allSupported ↔ aligned check_a943fb54a33d_1 e :=
  allSupported_iff check_a943fb54a33d_1 e
example : tests check_a943fb54a33d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，预防和减少道路交通事故、火灾事故，保护人身、财产安全，根据《中华人民共和国道路交通安全法》、《中华人民共和国产品质量法》、《中华人民共和国消防法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ad1a04685be_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["预防和减少道路交通事故、火灾事故", "保护人身、财产安全"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国产品质量法》、《中华人民共和国消防法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_0ad1a04685be_1 (e : Evidence) :
    review check_0ad1a04685be_1 e = .allSupported ↔ aligned check_0ad1a04685be_1 e :=
  allSupported_iff check_0ad1a04685be_1 e
example : tests check_0ad1a04685be_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文节选
第一条（节选）　为了保护和改善潭江流域水质，防治水污染，促进经济社会可持续发展，根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed93aaefa81e_1 : Rule :=
  ⟨"保护和改善潭江流域水质", "防治水污染", ["促进经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_ed93aaefa81e_1 (e : Evidence) :
    review check_ed93aaefa81e_1 e = .allSupported ↔ aligned check_ed93aaefa81e_1 e :=
  allSupported_iff check_ed93aaefa81e_1 e
example : tests check_ed93aaefa81e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文节选
第一条（节选）　为了加强门楼号牌的管理，实现门楼号牌地址信息的规范化，适应城乡建设管理和人民生产生活的需要，根据《地名管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27c11633c76a_1 : Rule :=
  ⟨"加强门楼号牌的管理", "实现门楼号牌地址信息的规范化", ["适应城乡建设管理和人民生产生活的需要"], (some "根据《地名管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_27c11633c76a_1 (e : Evidence) :
    review check_27c11633c76a_1 e = .allSupported ↔ aligned check_27c11633c76a_1 e :=
  allSupported_iff check_27c11633c76a_1 e
example : tests check_27c11633c76a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
