import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理相关主体的合法权益，保障物业的依法、安全、合理使用，构建共建共治共享和谐宜居社区，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a7d2d527fada_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理相关主体的合法权益", ["保障物业的依法、安全、合理使用", "构建共建共治共享和谐宜居社区"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a7d2d527fada_1 (e : Evidence) :
    review check_a7d2d527fada_1 e = .allSupported ↔ aligned check_a7d2d527fada_1 e :=
  allSupported_iff check_a7d2d527fada_1 e
example : tests check_a7d2d527fada_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文节选
第一条（节选）　为了加强四方井水库饮用水水源保护，防止水污染，保障饮用水安全，维护公众身体健康，根据《中华人民共和国水污染防治法》《中华人民共和国水法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8c1344660cc4_1 : Rule :=
  ⟨"加强四方井水库饮用水水源保护", "防止水污染", ["保障饮用水安全", "维护公众身体健康"], (some "根据《中华人民共和国水污染防治法》《中华人民共和国水法》等法律法规"), (some "结合本市实际")⟩
theorem rule_8c1344660cc4_1 (e : Evidence) :
    review check_8c1344660cc4_1 e = .allSupported ↔ aligned check_8c1344660cc4_1 e :=
  allSupported_iff check_8c1344660cc4_1 e
example : tests check_8c1344660cc4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第一条（节选）　为了规范城区农贸市场建设和管理，维护农贸市场开办者、场内经营者和消费者合法权益，提升农贸市场服务水平，促进农贸市场健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b3ff1089132b_1 : Rule :=
  ⟨"规范城区农贸市场建设和管理", "维护农贸市场开办者、场内经营者和消费者合法权益", ["提升农贸市场服务水平", "促进农贸市场健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b3ff1089132b_1 (e : Evidence) :
    review check_b3ff1089132b_1 e = .allSupported ↔ aligned check_b3ff1089132b_1 e :=
  allSupported_iff check_b3ff1089132b_1 e
example : tests check_b3ff1089132b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、有序、优美、文明、宜居的城市环境，根据国务院《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_55eb2ab81a46_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、有序、优美、文明、宜居的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_55eb2ab81a46_1 (e : Evidence) :
    review check_55eb2ab81a46_1 e = .allSupported ↔ aligned check_55eb2ab81a46_1 e :=
  allSupported_iff check_55eb2ab81a46_1 e
example : tests check_55eb2ab81a46_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第一条（节选）　为加强温汤地热水资源保护，发挥地热水资源的综合效益，保障地热水资源科学合理开发和可持续利用，根据《中华人民共和国矿产资源法》《中华人民共和国水法》《中华人民共和国环境保护法》等法律法规，结合本地实际，制定本条例。
并列立法目的与制定依据
-/
def check_5d64c4002b64_1 : Rule :=
  ⟨"加强温汤地热水资源保护", "发挥地热水资源的综合效益", ["保障地热水资源科学合理开发和可持续利用"], (some "根据《中华人民共和国矿产资源法》《中华人民共和国水法》《中华人民共和国环境保护法》等法律法规"), (some "结合本地实际")⟩
theorem rule_5d64c4002b64_1 (e : Evidence) :
    review check_5d64c4002b64_1 e = .allSupported ↔ aligned check_5d64c4002b64_1 e :=
  allSupported_iff check_5d64c4002b64_1 e
example : tests check_5d64c4002b64_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第一条（节选）　为了规范生活垃圾分类管理，改善城乡人居生活环境，推进生态文明建设，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》《江西省生活垃圾管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7f6cc3eec192_1 : Rule :=
  ⟨"规范生活垃圾分类管理", "改善城乡人居生活环境", ["推进生态文明建设"], (some "根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》《江西省生活垃圾管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7f6cc3eec192_1 (e : Evidence) :
    review check_7f6cc3eec192_1 e = .allSupported ↔ aligned check_7f6cc3eec192_1 e :=
  allSupported_iff check_7f6cc3eec192_1 e
example : tests check_7f6cc3eec192_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量，发挥立法的引领和推动作用，建设法治宜春，根据《中华人民共和国立法法》《江西省立法条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c51bdda93d44_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "建设法治宜春"], (some "根据《中华人民共和国立法法》《江西省立法条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_c51bdda93d44_1 (e : Evidence) :
    review check_c51bdda93d44_1 e = .allSupported ↔ aligned check_c51bdda93d44_1 e :=
  allSupported_iff check_c51bdda93d44_1 e
example : tests check_c51bdda93d44_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第一条（节选）　为了加强江西武功山风景名胜区-宜春明月山景区（以下简称宜春明月山景区）的管理，有效保护和合理利用风景名胜资源，促进区域协同发展，根据《中华人民共和国旅游法》和国务院《风景名胜区条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_18a097ee3813_1 : Rule :=
  ⟨"加强江西武功山风景名胜区-宜春明月山景区（以下简称宜春明月山景区）的管理", "有效保护和合理利用风景名胜资源", ["促进区域协同发展"], (some "根据《中华人民共和国旅游法》和国务院《风景名胜区条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_18a097ee3813_1 (e : Evidence) :
    review check_18a097ee3813_1 e = .allSupported ↔ aligned check_18a097ee3813_1 e :=
  allSupported_iff check_18a097ee3813_1 e
example : tests check_18a097ee3813_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
