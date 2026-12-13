import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文节选
第一条（节选）　为了规范人事任免工作，保障三沙市人民代表大会常务委员会（以下简称市人大常委会）依法行使人事任免权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_6d38f7a3b3a0_1 : Rule :=
  ⟨"规范人事任免工作", "保障三沙市人民代表大会常务委员会（以下简称市人大常委会）依法行使人事任免权", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律"), (some "结合本市实际")⟩
theorem rule_6d38f7a3b3a0_1 (e : Evidence) :
    review check_6d38f7a3b3a0_1 e = .allSupported ↔ aligned check_6d38f7a3b3a0_1 e :=
  allSupported_iff check_6d38f7a3b3a0_1 e
example : tests check_6d38f7a3b3a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，发挥立法的引领和推动作用，全面推进依法治市，建设法治三沙，根据《中华人民共和国宪法》、《中华人民共和国立法法》、《海南省制定与批准地方性法规条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_31c058ae6067_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市", "建设法治三沙"], (some "根据《中华人民共和国宪法》、《中华人民共和国立法法》、《海南省制定与批准地方性法规条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_31c058ae6067_1 (e : Evidence) :
    review check_31c058ae6067_1 e = .allSupported ↔ aligned check_31c058ae6067_1 e :=
  allSupported_iff check_31c058ae6067_1 e
example : tests check_31c058ae6067_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第一条（节选）　为了保障用水需求和用水安全，保护生态环境，促进三沙市经济社会可持续发展，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国海岛保护法》等法律法规，结合西沙群岛实际，制定本规定。
并列立法目的与制定依据
-/
def check_625b6affa2c4_1 : Rule :=
  ⟨"保障用水需求和用水安全", "保护生态环境", ["促进三沙市经济社会可持续发展"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国海岛保护法》等法律法规"), (some "结合西沙群岛实际")⟩
theorem rule_625b6affa2c4_1 (e : Evidence) :
    review check_625b6affa2c4_1 e = .allSupported ↔ aligned check_625b6affa2c4_1 e :=
  allSupported_iff check_625b6affa2c4_1 e
example : tests check_625b6affa2c4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第一条（节选）　为了保护西沙群岛海龟资源，保护和改善海龟栖息地和产卵场的生态环境，减少人类活动对海龟生存条件的干扰和破坏，根据《中华人民共和国野生动物保护法》《中华人民共和国水生野生动物保护实施条例》等有关法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_3158c292a873_1 : Rule :=
  ⟨"保护西沙群岛海龟资源", "保护和改善海龟栖息地和产卵场的生态环境", ["减少人类活动对海龟生存条件的干扰和破坏"], (some "根据《中华人民共和国野生动物保护法》《中华人民共和国水生野生动物保护实施条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_3158c292a873_1 (e : Evidence) :
    review check_3158c292a873_1 e = .allSupported ↔ aligned check_3158c292a873_1 e :=
  allSupported_iff check_3158c292a873_1 e
example : tests check_3158c292a873_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文节选
第一条（节选）　为加强西沙群岛爱国卫生工作，促进环境卫生持续改善，提升社会文明卫生素质，提高全民健康水平，根据有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_42d0ff8b8187_1 : Rule :=
  ⟨"加强西沙群岛爱国卫生工作", "促进环境卫生持续改善", ["提升社会文明卫生素质", "提高全民健康水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_42d0ff8b8187_1 (e : Evidence) :
    review check_42d0ff8b8187_1 e = .allSupported ↔ aligned check_42d0ff8b8187_1 e :=
  allSupported_iff check_42d0ff8b8187_1 e
example : tests check_42d0ff8b8187_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第一条（节选）　为加强生活垃圾分类管理，改善人居环境，维护海域及岛礁生态安全，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《海南省生活垃圾管理条例》等有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_1ce80707bce2_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["维护海域及岛礁生态安全", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《海南省生活垃圾管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1ce80707bce2_1 (e : Evidence) :
    review check_1ce80707bce2_1 e = .allSupported ↔ aligned check_1ce80707bce2_1 e :=
  allSupported_iff check_1ce80707bce2_1 e
example : tests check_1ce80707bce2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
