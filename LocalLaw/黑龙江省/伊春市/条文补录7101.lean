import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领、推动和保障作用，全面推进依法治市，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《黑龙江省人民代表大会及其常务委员会立法条例》等有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b49fe23c210b_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领、推动和保障作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《黑龙江省人民代表大会及其常务委员会立法条例》等有关规定"), (some "结合本市实际")⟩
theorem rule_b49fe23c210b_1 (e : Evidence) :
    review check_b49fe23c210b_1 e = .allSupported ↔ aligned check_b49fe23c210b_1 e :=
  allSupported_iff check_b49fe23c210b_1 e
example : tests check_b49fe23c210b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，保护生态资源，建设森林城市，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《黑龙江省城乡规划条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e661935c6fa3_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "保护生态资源", "建设森林城市", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《黑龙江省城乡规划条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e661935c6fa3_1 (e : Evidence) :
    review check_e661935c6fa3_1 e = .allSupported ↔ aligned check_e661935c6fa3_1 e :=
  allSupported_iff check_e661935c6fa3_1 e
example : tests check_e661935c6fa3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文节选
第一条（节选）　为了加强餐厨废弃物管理，维护城市市容环境卫生，保障食品安全和公众身体健康，促进资源节约与循环利用，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7e07b7ef9d38_1 : Rule :=
  ⟨"加强餐厨废弃物管理", "维护城市市容环境卫生", ["保障食品安全和公众身体健康", "促进资源节约与循环利用"], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7e07b7ef9d38_1 (e : Evidence) :
    review check_7e07b7ef9d38_1 e = .allSupported ↔ aligned check_7e07b7ef9d38_1 e :=
  allSupported_iff check_7e07b7ef9d38_1 e
example : tests check_7e07b7ef9d38_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
