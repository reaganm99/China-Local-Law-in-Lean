import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，提高立法质量，发挥立法的引领、推动和保障作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《黑龙江省人民代表大会及其常务委员会立法条例》等法律法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b2cfa1cf6481_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["提高立法质量", "发挥立法的引领、推动和保障作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《黑龙江省人民代表大会及其常务委员会立法条例》等法律法规的有关规定"), (some "结合本市实际")⟩
theorem rule_b2cfa1cf6481_1 (e : Evidence) :
    review check_b2cfa1cf6481_1 e = .allSupported ↔ aligned check_b2cfa1cf6481_1 e :=
  allSupported_iff check_b2cfa1cf6481_1 e
example : tests check_b2cfa1cf6481_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《黑龙江省城乡规划条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f83da281729f_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《黑龙江省城乡规划条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f83da281729f_1 (e : Evidence) :
    review check_f83da281729f_1 e = .allSupported ↔ aligned check_f83da281729f_1 e :=
  allSupported_iff check_f83da281729f_1 e
example : tests check_f83da281729f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第一条（节选）　为加强城市公共厕所管理，提高城市公共服务水平，根据《城市市容和环境卫生管理条例》《黑龙江省城市市容和环境卫生管理条例》和其他有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_1f9db7944e8a_1 : Rule :=
  ⟨"加强城市公共厕所管理", "提高城市公共服务水平", [], (some "根据《城市市容和环境卫生管理条例》《黑龙江省城市市容和环境卫生管理条例》和其他有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1f9db7944e8a_1 (e : Evidence) :
    review check_1f9db7944e8a_1 e = .allSupported ↔ aligned check_1f9db7944e8a_1 e :=
  allSupported_iff check_1f9db7944e8a_1 e
example : tests check_1f9db7944e8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文节选
第一条（节选）　为了加强居民住宅区消防安全管理，预防火灾和减少火灾危害，保护人身、财产安全，根据《中华人民共和国消防法》、《黑龙江省消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c95a34ffa890_1 : Rule :=
  ⟨"加强居民住宅区消防安全管理", "预防火灾和减少火灾危害", ["保护人身、财产安全"], (some "根据《中华人民共和国消防法》、《黑龙江省消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c95a34ffa890_1 (e : Evidence) :
    review check_c95a34ffa890_1 e = .allSupported ↔ aligned check_c95a34ffa890_1 e :=
  allSupported_iff check_c95a34ffa890_1 e
example : tests check_c95a34ffa890_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第一条（节选）　为加强建筑垃圾管理，促进建筑垃圾减量化、资源化、无害化处理，保护和改善生态环境，根据固体废物、市容环境卫生等相关领域法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c926536c027_1 : Rule :=
  ⟨"加强建筑垃圾管理", "促进建筑垃圾减量化、资源化、无害化处理", ["保护和改善生态环境"], (some "根据固体废物、市容环境卫生等相关领域法律法规"), (some "结合本市实际")⟩
theorem rule_2c926536c027_1 (e : Evidence) :
    review check_2c926536c027_1 e = .allSupported ↔ aligned check_2c926536c027_1 e :=
  allSupported_iff check_2c926536c027_1 e
example : tests check_2c926536c027_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文节选
第一条（节选）　为加强餐厨垃圾管理，维护市容环境卫生，保障食品安全，促进资源循环利用，根据《中华人民共和国生态环境法典》、《黑龙江省食品安全条例》、《黑龙江省城市市容和环境卫生管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_98797d239613_1 : Rule :=
  ⟨"加强餐厨垃圾管理", "维护市容环境卫生", ["保障食品安全", "促进资源循环利用"], (some "根据《中华人民共和国生态环境法典》、《黑龙江省食品安全条例》、《黑龙江省城市市容和环境卫生管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_98797d239613_1 (e : Evidence) :
    review check_98797d239613_1 e = .allSupported ↔ aligned check_98797d239613_1 e :=
  allSupported_iff check_98797d239613_1 e
example : tests check_98797d239613_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文节选
第一条（节选）　为了加强地表水饮用水水源保护，保障饮用水水源安全，根据《中华人民共和国生态环境法典》、《黑龙江省水污染防治条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3fd96715f185_1 : Rule :=
  ⟨"加强地表水饮用水水源保护", "保障饮用水水源安全", [], (some "根据《中华人民共和国生态环境法典》、《黑龙江省水污染防治条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_3fd96715f185_1 (e : Evidence) :
    review check_3fd96715f185_1 e = .allSupported ↔ aligned check_3fd96715f185_1 e :=
  allSupported_iff check_3fd96715f185_1 e
example : tests check_3fd96715f185_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
