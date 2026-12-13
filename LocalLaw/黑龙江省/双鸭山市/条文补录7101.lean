import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《黑龙江省人民代表大会及其常务委员会立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_51f6c3c38542_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《黑龙江省人民代表大会及其常务委员会立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_51f6c3c38542_1 (e : Evidence) :
    review check_51f6c3c38542_1 e = .allSupported ↔ aligned check_51f6c3c38542_1 e :=
  allSupported_iff check_51f6c3c38542_1 e
example : tests check_51f6c3c38542_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第一条（节选）　为了规范住宅物业管理活动,维护业主、物业使用人、物业服务企业和其他管理人的合法权益，营造美好宜居环境，根据《中华人民共和国民法典》、《物业管理条例》和《黑龙江省住宅物业管理条例》等有关法律、法规，结合我市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a18a1f7e6601_1 : Rule :=
  ⟨"规范住宅物业管理活动,维护业主、物业使用人、物业服务企业和其他管理人的合法权益", "营造美好宜居环境", [], (some "根据《中华人民共和国民法典》、《物业管理条例》和《黑龙江省住宅物业管理条例》等有关法律、法规"), (some "结合我市实际")⟩
theorem rule_a18a1f7e6601_1 (e : Evidence) :
    review check_a18a1f7e6601_1 e = .allSupported ↔ aligned check_a18a1f7e6601_1 e :=
  allSupported_iff check_a18a1f7e6601_1 e
example : tests check_a18a1f7e6601_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第一条（节选）　为了防治煤矸石污染环境，促进煤矸石综合利用，推进生态文明建设，根据生态环保领域相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b9de4df9ca9e_1 : Rule :=
  ⟨"防治煤矸石污染环境", "促进煤矸石综合利用", ["推进生态文明建设"], (some "根据生态环保领域相关法律法规"), (some "结合本市实际")⟩
theorem rule_b9de4df9ca9e_1 (e : Evidence) :
    review check_b9de4df9ca9e_1 e = .allSupported ↔ aligned check_b9de4df9ca9e_1 e :=
  allSupported_iff check_b9de4df9ca9e_1 e
example : tests check_b9de4df9ca9e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第一条（节选）　为加强赫哲族鱼皮技艺的保护，弘扬民族优秀传统文化，根据《中华人民共和国非物质文化遗产法》、《黑龙江省非物质文化遗产条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_deaf38dfb11d_1 : Rule :=
  ⟨"加强赫哲族鱼皮技艺的保护", "弘扬民族优秀传统文化", [], (some "根据《中华人民共和国非物质文化遗产法》、《黑龙江省非物质文化遗产条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_deaf38dfb11d_1 (e : Evidence) :
    review check_deaf38dfb11d_1 e = .allSupported ↔ aligned check_deaf38dfb11d_1 e :=
  allSupported_iff check_deaf38dfb11d_1 e
example : tests check_deaf38dfb11d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文节选
第一条（节选）　为加强餐厨垃圾管理，防止环境污染,维护市容环境卫生，促进资源循环利用，根据《中华人民共和国固体废物污染环境防治法》《黑龙江省食品安全条例》《黑龙江省城市市容和环境卫生管理条例》等有关法律法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0a4ac5aa7591_1 : Rule :=
  ⟨"加强餐厨垃圾管理", "防止环境污染,维护市容环境卫生", ["促进资源循环利用"], (some "根据《中华人民共和国固体废物污染环境防治法》《黑龙江省食品安全条例》《黑龙江省城市市容和环境卫生管理条例》等有关法律法规规定"), (some "结合本市实际")⟩
theorem rule_0a4ac5aa7591_1 (e : Evidence) :
    review check_0a4ac5aa7591_1 e = .allSupported ↔ aligned check_0a4ac5aa7591_1 e :=
  allSupported_iff check_0a4ac5aa7591_1 e
example : tests check_0a4ac5aa7591_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
