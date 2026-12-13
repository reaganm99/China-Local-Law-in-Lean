import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，维护市场主体合法权益，促进经济社会高质量发展，根据国务院《优化营商环境条例》《江西省优化营商环境条例》和有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_cb71a0211777_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场主体活力", ["维护市场主体合法权益", "促进经济社会高质量发展"], (some "根据国务院《优化营商环境条例》《江西省优化营商环境条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cb71a0211777_1 (e : Evidence) :
    review check_cb71a0211777_1 e = .allSupported ↔ aligned check_cb71a0211777_1 e :=
  allSupported_iff check_cb71a0211777_1 e
example : tests check_cb71a0211777_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第一条（节选）　为了保护鹰潭市信江饮用水水源，改善饮用水水质，保障饮用水安全，根据《中华人民共和国水污染防治法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b61346a612a5_1 : Rule :=
  ⟨"保护鹰潭市信江饮用水水源", "改善饮用水水质", ["保障饮用水安全"], (some "根据《中华人民共和国水污染防治法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b61346a612a5_1 (e : Evidence) :
    review check_b61346a612a5_1 e = .allSupported ↔ aligned check_b61346a612a5_1 e :=
  allSupported_iff check_b61346a612a5_1 e
example : tests check_b61346a612a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹰潭市大上清宫遗址保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9
原文节选
第一条（节选）　为了加强对大上清宫遗址的保护管理，继承和弘扬优秀历史文化，发挥文化遗产在经济社会发展中的作用，根据《中华人民共和国文物保护法》《江西省文物保护条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_af2cd6381c2d_1 : Rule :=
  ⟨"加强对大上清宫遗址的保护管理", "继承和弘扬优秀历史文化", ["发挥文化遗产在经济社会发展中的作用"], (some "根据《中华人民共和国文物保护法》《江西省文物保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_af2cd6381c2d_1 (e : Evidence) :
    review check_af2cd6381c2d_1 e = .allSupported ↔ aligned check_af2cd6381c2d_1 e :=
  allSupported_iff check_af2cd6381c2d_1 e
example : tests check_af2cd6381c2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文节选
第一条（节选）　为了防治建设工地扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，根据《中华人民共和国大气污染防治法》《江西省大气污染防治条例》等法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_344396f4155e_1 : Rule :=
  ⟨"防治建设工地扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国大气污染防治法》《江西省大气污染防治条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_344396f4155e_1 (e : Evidence) :
    review check_344396f4155e_1 e = .allSupported ↔ aligned check_344396f4155e_1 e :=
  allSupported_iff check_344396f4155e_1 e
example : tests check_344396f4155e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第一条（节选）　为了规范海绵城市规划建设管理，保护和改善城市生态环境，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d0f5bd8db979_1 : Rule :=
  ⟨"规范海绵城市规划建设管理", "保护和改善城市生态环境", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_d0f5bd8db979_1 (e : Evidence) :
    review check_d0f5bd8db979_1 e = .allSupported ↔ aligned check_d0f5bd8db979_1 e :=
  allSupported_iff check_d0f5bd8db979_1 e
example : tests check_d0f5bd8db979_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第一条（节选）　为了保护和改善生态环境，防治耕地污染，保障农产品质量安全和公众健康，推进耕地资源永续利用，根据《中华人民共和国土壤污染防治法》、《江西省土壤污染防治条例》等有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_b9c1d544fdb0_1 : Rule :=
  ⟨"保护和改善生态环境", "防治耕地污染", ["保障农产品质量安全和公众健康", "推进耕地资源永续利用"], (some "根据《中华人民共和国土壤污染防治法》、《江西省土壤污染防治条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b9c1d544fdb0_1 (e : Evidence) :
    review check_b9c1d544fdb0_1 e = .allSupported ↔ aligned check_b9c1d544fdb0_1 e :=
  allSupported_iff check_b9c1d544fdb0_1 e
example : tests check_b9c1d544fdb0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
