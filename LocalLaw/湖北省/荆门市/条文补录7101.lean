import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，建设法治荆门，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和其他法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fcaf3647d60e_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市", "建设法治荆门"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和其他法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_fcaf3647d60e_1 (e : Evidence) :
    review check_fcaf3647d60e_1 e = .allSupported ↔ aligned check_fcaf3647d60e_1 e :=
  allSupported_iff check_fcaf3647d60e_1 e
example : tests check_fcaf3647d60e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第一条（节选）　为了防治农业面源污染，保护和改善农业生态环境，推进乡村振兴战略实施，建设生态宜居的美丽乡村，根据《中华人民共和国生态环境法典》、《中华人民共和国农业法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ac4e1145cbad_1 : Rule :=
  ⟨"防治农业面源污染", "保护和改善农业生态环境", ["推进乡村振兴战略实施", "建设生态宜居的美丽乡村"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国农业法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ac4e1145cbad_1 (e : Evidence) :
    review check_ac4e1145cbad_1 e = .allSupported ↔ aligned check_ac4e1145cbad_1 e :=
  allSupported_iff check_ac4e1145cbad_1 e
example : tests check_ac4e1145cbad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文节选
第一条（节选）　为了规范城市建筑垃圾管理，维护城市容貌和环境卫生，保护和改善生态环境，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7d02ce5c07da_1 : Rule :=
  ⟨"规范城市建筑垃圾管理", "维护城市容貌和环境卫生", ["保护和改善生态环境"], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7d02ce5c07da_1 (e : Evidence) :
    review check_7d02ce5c07da_1 e = .allSupported ↔ aligned check_7d02ce5c07da_1 e :=
  allSupported_iff check_7d02ce5c07da_1 e
example : tests check_7d02ce5c07da_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第一条（节选）　为了规范城市管理，提升城市治理水平，优化城市人居环境，推动城市高质量发展，结合本市实际，制定本条例。
并列立法目的及地方背景
-/
def check_0369012b6af4_1 : Rule :=
  ⟨"规范城市管理", "提升城市治理水平", ["优化城市人居环境", "推动城市高质量发展"], none, (some "结合本市实际")⟩
theorem rule_0369012b6af4_1 (e : Evidence) :
    review check_0369012b6af4_1 e = .allSupported ↔ aligned check_0369012b6af4_1 e :=
  allSupported_iff check_0369012b6af4_1 e
example : tests check_0369012b6af4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第一条（节选）　为了加强屈家岭遗址保护，弘扬屈家岭文化，传承中华文明，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f8ef39a9961_1 : Rule :=
  ⟨"加强屈家岭遗址保护", "弘扬屈家岭文化", ["传承中华文明"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7f8ef39a9961_1 (e : Evidence) :
    review check_7f8ef39a9961_1 e = .allSupported ↔ aligned check_7f8ef39a9961_1 e :=
  allSupported_iff check_7f8ef39a9961_1 e
example : tests check_7f8ef39a9961_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第一条（节选）　为了规范既有住宅加装电梯活动，完善既有住宅的使用功能，改善居民居住条件，推进无障碍环境建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f107cc1857d_1 : Rule :=
  ⟨"规范既有住宅加装电梯活动", "完善既有住宅的使用功能", ["改善居民居住条件", "推进无障碍环境建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4f107cc1857d_1 (e : Evidence) :
    review check_4f107cc1857d_1 e = .allSupported ↔ aligned check_4f107cc1857d_1 e :=
  allSupported_iff check_4f107cc1857d_1 e
example : tests check_4f107cc1857d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第一条（节选）　为了规范民用建筑装饰装修活动，加强民用建筑装饰装修市场监督管理，保障民用建筑装饰装修工程质量和安全，维护公共利益和当事人的合法权益，根据《中华人民共和国建筑法》、《建设工程质量管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b688ea95188a_1 : Rule :=
  ⟨"规范民用建筑装饰装修活动", "加强民用建筑装饰装修市场监督管理", ["保障民用建筑装饰装修工程质量和安全", "维护公共利益和当事人的合法权益"], (some "根据《中华人民共和国建筑法》、《建设工程质量管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b688ea95188a_1 (e : Evidence) :
    review check_b688ea95188a_1 e = .allSupported ↔ aligned check_b688ea95188a_1 e :=
  allSupported_iff check_b688ea95188a_1 e
example : tests check_b688ea95188a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第一条（节选）　为了保护和改善沮漳河流域生态环境，推进流域综合治理和统筹发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ba0116bd5c90_1 : Rule :=
  ⟨"保护和改善沮漳河流域生态环境", "推进流域综合治理和统筹发展", ["实现人与自然和谐共生"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ba0116bd5c90_1 (e : Evidence) :
    review check_ba0116bd5c90_1 e = .allSupported ↔ aligned check_ba0116bd5c90_1 e :=
  allSupported_iff check_ba0116bd5c90_1 e
example : tests check_ba0116bd5c90_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第一条（节选）　为了加强长湖流域的水资源保护和水污染防治，保护与修复生态环境，推进长湖流域综合治理和统筹发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《中华人民共和国河道管理条例》、《湖北省湖泊保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_855748727ad2_1 : Rule :=
  ⟨"加强长湖流域的水资源保护和水污染防治", "保护与修复生态环境", ["推进长湖流域综合治理和统筹发展", "实现人与自然和谐共生"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《中华人民共和国河道管理条例》、《湖北省湖泊保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_855748727ad2_1 (e : Evidence) :
    review check_855748727ad2_1 e = .allSupported ↔ aligned check_855748727ad2_1 e :=
  allSupported_iff check_855748727ad2_1 e
example : tests check_855748727ad2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
