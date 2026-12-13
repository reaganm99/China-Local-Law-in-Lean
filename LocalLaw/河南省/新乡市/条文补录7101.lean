import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第一条（节选）　为了加强不可移动文物保护，促进不可移动文物合理利用，继承中华优秀历史文化遗产，根据《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b76e1a64b9a_1 : Rule :=
  ⟨"加强不可移动文物保护", "促进不可移动文物合理利用", ["继承中华优秀历史文化遗产"], (some "根据《中华人民共和国文物保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0b76e1a64b9a_1 (e : Evidence) :
    review check_0b76e1a64b9a_1 e = .allSupported ↔ aligned check_0b76e1a64b9a_1 e :=
  allSupported_iff check_0b76e1a64b9a_1 e
example : tests check_0b76e1a64b9a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第一条（节选）　为了加强中小学校、幼儿园的规划和建设，保证中小学校、幼儿园的规划和建设与经济社会发展和人口变化相适应，促进教育事业健康发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc5d833a08e2_1 : Rule :=
  ⟨"加强中小学校、幼儿园的规划和建设", "保证中小学校、幼儿园的规划和建设与经济社会发展和人口变化相适应", ["促进教育事业健康发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_bc5d833a08e2_1 (e : Evidence) :
    review check_bc5d833a08e2_1 e = .allSupported ↔ aligned check_bc5d833a08e2_1 e :=
  allSupported_iff check_bc5d833a08e2_1 e
example : tests check_bc5d833a08e2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第一条（节选）　为了加强传统村落保护，传承和弘扬中华优秀传统文化，推进乡村全面振兴，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1cb0576e86c9_1 : Rule :=
  ⟨"加强传统村落保护", "传承和弘扬中华优秀传统文化", ["推进乡村全面振兴"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1cb0576e86c9_1 (e : Evidence) :
    review check_1cb0576e86c9_1 e = .allSupported ↔ aligned check_1cb0576e86c9_1 e :=
  allSupported_iff check_1cb0576e86c9_1 e
example : tests check_1cb0576e86c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第一条（节选）　为了保护和修复北部矿山生态环境，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_01f1c77c94f8_1 : Rule :=
  ⟨"保护和修复北部矿山生态环境", "推进生态文明建设", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国矿产资源法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_01f1c77c94f8_1 (e : Evidence) :
    review check_01f1c77c94f8_1 e = .allSupported ↔ aligned check_01f1c77c94f8_1 e :=
  allSupported_iff check_01f1c77c94f8_1 e
example : tests check_01f1c77c94f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第一条（节选）　为了保护古树名木，传承历史文化，促进生态文明建设，根据《中华人民共和国森林法》、国务院《城市绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_41c80db29a2b_1 : Rule :=
  ⟨"保护古树名木", "传承历史文化", ["促进生态文明建设"], (some "根据《中华人民共和国森林法》、国务院《城市绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_41c80db29a2b_1 (e : Evidence) :
    review check_41c80db29a2b_1 e = .allSupported ↔ aligned check_41c80db29a2b_1 e :=
  allSupported_iff check_41c80db29a2b_1 e
example : tests check_41c80db29a2b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文节选
第一条（节选）　为了加强城市建筑垃圾管理，维护城市市容环境卫生，保护和改善生态环境，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc7c392e9bd1_1 : Rule :=
  ⟨"加强城市建筑垃圾管理", "维护城市市容环境卫生", ["保护和改善生态环境", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fc7c392e9bd1_1 (e : Evidence) :
    review check_fc7c392e9bd1_1 e = .allSupported ↔ aligned check_fc7c392e9bd1_1 e :=
  allSupported_iff check_fc7c392e9bd1_1 e
example : tests check_fc7c392e9bd1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第一条（节选）　为了促进本市城市绿化事业的发展，保护和改善生态环境，建设生态宜居的绿色城市，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb090d543ca6_1 : Rule :=
  ⟨"促进本市城市绿化事业的发展", "保护和改善生态环境", ["建设生态宜居的绿色城市"], (some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_bb090d543ca6_1 (e : Evidence) :
    review check_bb090d543ca6_1 e = .allSupported ↔ aligned check_bb090d543ca6_1 e :=
  allSupported_iff check_bb090d543ca6_1 e
example : tests check_bb090d543ca6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第一条（节选）　为了保护和改善大气环境，防治大气污染，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，全面推进美丽新乡建设，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_91996095d3f3_1 : Rule :=
  ⟨"保护和改善大气环境", "防治大气污染", ["保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "建设生态文明", "全面推进美丽新乡建设", "加快推进人与自然和谐共生的现代化"], (some "根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_91996095d3f3_1 (e : Evidence) :
    review check_91996095d3f3_1 e = .allSupported ↔ aligned check_91996095d3f3_1 e :=
  allSupported_iff check_91996095d3f3_1 e
example : tests check_91996095d3f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第一条（节选）　为了加强居民住宅区消防安全管理，预防火灾和减少火灾危害，保护人身、财产安全，根据《中华人民共和国消防法》《物业管理条例》《河南省消防条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_589576e42ca4_1 : Rule :=
  ⟨"加强居民住宅区消防安全管理", "预防火灾和减少火灾危害", ["保护人身、财产安全"], (some "根据《中华人民共和国消防法》《物业管理条例》《河南省消防条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_589576e42ca4_1 (e : Evidence) :
    review check_589576e42ca4_1 e = .allSupported ↔ aligned check_589576e42ca4_1 e :=
  allSupported_iff check_589576e42ca4_1 e
example : tests check_589576e42ca4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第一条（节选）　为了规范户外广告设置，提升城市品质，根据《中华人民共和国广告法》《中华人民共和国城乡规划法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fc66f68e80e6_1 : Rule :=
  ⟨"规范户外广告设置", "提升城市品质", [], (some "根据《中华人民共和国广告法》《中华人民共和国城乡规划法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fc66f68e80e6_1 (e : Evidence) :
    review check_fc66f68e80e6_1 e = .allSupported ↔ aligned check_fc66f68e80e6_1 e :=
  allSupported_iff check_fc66f68e80e6_1 e
example : tests check_fc66f68e80e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，促进文明行为养成，提升社会文明程度，根据《河南省文明行为促进条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7455332e5ef5_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "促进文明行为养成", ["提升社会文明程度"], (some "根据《河南省文明行为促进条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7455332e5ef5_1 (e : Evidence) :
    review check_7455332e5ef5_1 e = .allSupported ↔ aligned check_7455332e5ef5_1 e :=
  allSupported_iff check_7455332e5ef5_1 e
example : tests check_7455332e5ef5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第一条（节选）　为了加强河道保护与管理，保障河道防洪、排涝和供水功能，改善河道生态环境，发挥河道综合效益，实现人水和谐共生，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1804721f0bae_1 : Rule :=
  ⟨"加强河道保护与管理", "保障河道防洪、排涝和供水功能", ["改善河道生态环境", "发挥河道综合效益", "实现人水和谐共生"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1804721f0bae_1 (e : Evidence) :
    review check_1804721f0bae_1 e = .allSupported ↔ aligned check_1804721f0bae_1 e :=
  allSupported_iff check_1804721f0bae_1 e
example : tests check_1804721f0bae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第一条（节选）　为了加强和规范网格化服务管理，发挥网格在基层治理中的基础支撑作用，提升基层治理效能，构建共建共治共享的城乡基层治理格局，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b000c7a555cc_1 : Rule :=
  ⟨"加强和规范网格化服务管理", "发挥网格在基层治理中的基础支撑作用", ["提升基层治理效能", "构建共建共治共享的城乡基层治理格局"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b000c7a555cc_1 (e : Evidence) :
    review check_b000c7a555cc_1 e = .allSupported ↔ aligned check_b000c7a555cc_1 e :=
  allSupported_iff check_b000c7a555cc_1 e
example : tests check_b000c7a555cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第一条（节选）　为了加强集中供热管理，提高供热服务质量，维护热用户、热经营企业和热生产企业的合法权益，保障和改善民生，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_31d9dd2d0ee7_1 : Rule :=
  ⟨"加强集中供热管理", "提高供热服务质量", ["维护热用户、热经营企业和热生产企业的合法权益", "保障和改善民生"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_31d9dd2d0ee7_1 (e : Evidence) :
    review check_31d9dd2d0ee7_1 e = .allSupported ↔ aligned check_31d9dd2d0ee7_1 e :=
  allSupported_iff check_31d9dd2d0ee7_1 e
example : tests check_31d9dd2d0ee7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
