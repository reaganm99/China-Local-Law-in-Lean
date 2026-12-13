import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第一条（节选）　为进一步优化要素配置，激发创新创业活力，培育和发展新业态，推动梅州高质量发展，加快建设赣闽粤原中央苏区对接融入粤港澳大湾区振兴发展先行区，根据《中华人民共和国民营经济促进法》、《广东省科技创新条例》等法律法规，结合梅州实际，制定本条例。
并列立法目的与制定依据
-/
def check_ca920355f6b8_1 : Rule :=
  ⟨"进一步优化要素配置", "激发创新创业活力", ["培育和发展新业态", "推动梅州高质量发展", "加快建设赣闽粤原中央苏区对接融入粤港澳大湾区振兴发展先行区"], (some "根据《中华人民共和国民营经济促进法》、《广东省科技创新条例》等法律法规"), (some "结合梅州实际")⟩
theorem rule_ca920355f6b8_1 (e : Evidence) :
    review check_ca920355f6b8_1 e = .allSupported ↔ aligned check_ca920355f6b8_1 e :=
  allSupported_iff check_ca920355f6b8_1 e
example : tests check_ca920355f6b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第一条（节选）　为了规范农村生活垃圾的管理，保护和改善农村人居环境，推进生态宜居美丽乡村建设，根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cf4c0f4f1741_1 : Rule :=
  ⟨"规范农村生活垃圾的管理", "保护和改善农村人居环境", ["推进生态宜居美丽乡村建设"], (some "根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_cf4c0f4f1741_1 (e : Evidence) :
    review check_cf4c0f4f1741_1 e = .allSupported ↔ aligned check_cf4c0f4f1741_1 e :=
  allSupported_iff check_cf4c0f4f1741_1 e
example : tests check_cf4c0f4f1741_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_91a94061c1d1_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等有关法律"), (some "结合本市实际")⟩
theorem rule_91a94061c1d1_1 (e : Evidence) :
    review check_91a94061c1d1_1 e = .allSupported ↔ aligned check_91a94061c1d1_1 e :=
  allSupported_iff check_91a94061c1d1_1 e
example : tests check_91a94061c1d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第一条（节选）　为了规范城市市容和环境卫生管理，创造整洁、优美、文明的城市环境，保障公民身体健康，根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国大气污染防治法》《城市市容和环境卫生管理条例》等相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e4f9fb83b21e_1 : Rule :=
  ⟨"规范城市市容和环境卫生管理", "创造整洁、优美、文明的城市环境", ["保障公民身体健康"], (some "根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国大气污染防治法》《城市市容和环境卫生管理条例》等相关法律法规"), (some "结合本市实际")⟩
theorem rule_e4f9fb83b21e_1 (e : Evidence) :
    review check_e4f9fb83b21e_1 e = .allSupported ↔ aligned check_e4f9fb83b21e_1 e :=
  allSupported_iff check_e4f9fb83b21e_1 e
example : tests check_e4f9fb83b21e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第一条（节选）　为了加强客家围龙屋保护，传承客家优秀传统文化，根据《中华人民共和国文物保护法》《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_45641bf89798_1 : Rule :=
  ⟨"加强客家围龙屋保护", "传承客家优秀传统文化", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_45641bf89798_1 (e : Evidence) :
    review check_45641bf89798_1 e = .allSupported ↔ aligned check_45641bf89798_1 e :=
  allSupported_iff check_45641bf89798_1 e
example : tests check_45641bf89798_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第一条（节选）　为了加强森林火源管理，消除森林火灾隐患，保障人民群众生命财产安全，保护森林资源，维护生态安全，根据《中华人民共和国森林法》《森林防火条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a80f99b64eb_1 : Rule :=
  ⟨"加强森林火源管理", "消除森林火灾隐患", ["保障人民群众生命财产安全", "保护森林资源", "维护生态安全"], (some "根据《中华人民共和国森林法》《森林防火条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_5a80f99b64eb_1 (e : Evidence) :
    review check_5a80f99b64eb_1 e = .allSupported ↔ aligned check_5a80f99b64eb_1 e :=
  allSupported_iff check_5a80f99b64eb_1 e
example : tests check_5a80f99b64eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第一条（节选）　为了贯彻落实习近平生态文明思想，加快推进海绵城市建设，规范海绵城市建设管理工作，保护和改善城市生态环境，推动绿色发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_28e0f18d3994_1 : Rule :=
  ⟨"贯彻落实习近平生态文明思想", "加快推进海绵城市建设", ["规范海绵城市建设管理工作", "保护和改善城市生态环境", "推动绿色发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_28e0f18d3994_1 (e : Evidence) :
    review check_28e0f18d3994_1 e = .allSupported ↔ aligned check_28e0f18d3994_1 e :=
  allSupported_iff check_28e0f18d3994_1 e
example : tests check_28e0f18d3994_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第一条（节选）　为了加强红色资源的保护、管理和利用，传承和弘扬苏区精神，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《烈士褒扬条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dc5c40e35aa3_1 : Rule :=
  ⟨"加强红色资源的保护、管理和利用", "传承和弘扬苏区精神", ["培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《烈士褒扬条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_dc5c40e35aa3_1 (e : Evidence) :
    review check_dc5c40e35aa3_1 e = .allSupported ↔ aligned check_dc5c40e35aa3_1 e :=
  allSupported_iff check_dc5c40e35aa3_1 e
example : tests check_dc5c40e35aa3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
