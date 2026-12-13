import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第一条（节选）　为了规范雅安市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a796ffe9ec2_1 : Rule :=
  ⟨"规范雅安市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6a796ffe9ec2_1 (e : Evidence) :
    review check_6a796ffe9ec2_1 e = .allSupported ↔ aligned check_6a796ffe9ec2_1 e :=
  allSupported_iff check_6a796ffe9ec2_1 e
example : tests check_6a796ffe9ec2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第一条（节选）　为了加强公共停车场管理，规范停车秩序，保障道路交通安全畅通，根据《中华人民共和国道路交通安全法》、《四川省〈中华人民共和国道路交通安全法〉实施办法》、《四川省城乡环境综合治理条例》等法律法规，结合雅安市实际，制定本规定。
并列立法目的与制定依据
-/
def check_27469e382ad1_1 : Rule :=
  ⟨"加强公共停车场管理", "规范停车秩序", ["保障道路交通安全畅通"], (some "根据《中华人民共和国道路交通安全法》、《四川省〈中华人民共和国道路交通安全法〉实施办法》、《四川省城乡环境综合治理条例》等法律法规"), (some "结合雅安市实际")⟩
theorem rule_27469e382ad1_1 (e : Evidence) :
    review check_27469e382ad1_1 e = .allSupported ↔ aligned check_27469e382ad1_1 e :=
  allSupported_iff check_27469e382ad1_1 e
example : tests check_27469e382ad1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第一条（节选）　为了巩固提升地震灾后重建成果，规范新村聚居点管理，加强农村社区和幸福美丽新村建设，促进社会和谐，根据有关法律法规，结合雅安市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4242d7f52e37_1 : Rule :=
  ⟨"巩固提升地震灾后重建成果", "规范新村聚居点管理", ["加强农村社区和幸福美丽新村建设", "促进社会和谐"], (some "根据有关法律法规"), (some "结合雅安市实际")⟩
theorem rule_4242d7f52e37_1 (e : Evidence) :
    review check_4242d7f52e37_1 e = .allSupported ↔ aligned check_4242d7f52e37_1 e :=
  allSupported_iff check_4242d7f52e37_1 e
example : tests check_4242d7f52e37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《雅安市电动车停放充电消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3
原文节选
第一条（节选）　为了加强电动车停放、充电消防安全管理，预防火灾事故发生，维护公共安全，根据《中华人民共和国消防法》、《四川省消防条例》、《四川省物业管理条例》等法律、法规的规定，结合雅安市实际，制定本规定。
并列立法目的与制定依据
-/
def check_8a7b007d5b76_1 : Rule :=
  ⟨"加强电动车停放、充电消防安全管理", "预防火灾事故发生", ["维护公共安全"], (some "根据《中华人民共和国消防法》、《四川省消防条例》、《四川省物业管理条例》等法律、法规的规定"), (some "结合雅安市实际")⟩
theorem rule_8a7b007d5b76_1 (e : Evidence) :
    review check_8a7b007d5b76_1 e = .allSupported ↔ aligned check_8a7b007d5b76_1 e :=
  allSupported_iff check_8a7b007d5b76_1 e
example : tests check_8a7b007d5b76_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
原文节选
第一条（节选）　为了有效应对自然灾害风险，规范应急避险工作，保障人民生命安全，根据《中华人民共和国突发事件应对法》、《自然灾害救助条例》、《地质灾害防治条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_fadea460627b_1 : Rule :=
  ⟨"有效应对自然灾害风险", "规范应急避险工作", ["保障人民生命安全"], (some "根据《中华人民共和国突发事件应对法》、《自然灾害救助条例》、《地质灾害防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_fadea460627b_1 (e : Evidence) :
    review check_fadea460627b_1 e = .allSupported ↔ aligned check_fadea460627b_1 e :=
  allSupported_iff check_fadea460627b_1 e
example : tests check_fadea460627b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第一条（节选）　为了保护和发展蒙顶山茶文化，促进蒙顶山茶产业高质量发展，根据《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_38cd5cd7c107_1 : Rule :=
  ⟨"保护和发展蒙顶山茶文化", "促进蒙顶山茶产业高质量发展", [], (some "根据《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等法律、法规"), (some "结合本市实际情况")⟩
theorem rule_38cd5cd7c107_1 (e : Evidence) :
    review check_38cd5cd7c107_1 e = .allSupported ↔ aligned check_38cd5cd7c107_1 e :=
  allSupported_iff check_38cd5cd7c107_1 e
example : tests check_38cd5cd7c107_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第一条（节选）　为了保护和改善青衣江流域水环境，推进全省绿色发展先行市建设，根据相关法律、法规的规定，结合雅安实际，制定本条例。
并列立法目的与制定依据
-/
def check_8eb83104e554_1 : Rule :=
  ⟨"保护和改善青衣江流域水环境", "推进全省绿色发展先行市建设", [], (some "根据相关法律、法规的规定"), (some "结合雅安实际")⟩
theorem rule_8eb83104e554_1 (e : Evidence) :
    review check_8eb83104e554_1 e = .allSupported ↔ aligned check_8eb83104e554_1 e :=
  allSupported_iff check_8eb83104e554_1 e
example : tests check_8eb83104e554_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
