import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领、推动和保障作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《黑龙江省人民代表大会及其常务委员会立法条例》等法律、法规的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d623301e6458_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领、推动和保障作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《黑龙江省人民代表大会及其常务委员会立法条例》等法律、法规的有关规定"), (some "结合本市实际")⟩
theorem rule_d623301e6458_1 (e : Evidence) :
    review check_d623301e6458_1 e = .allSupported ↔ aligned check_d623301e6458_1 e :=
  allSupported_iff check_d623301e6458_1 e
example : tests check_d623301e6458_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第一条（节选）　为了保护倭肯河流域水环境，防治水污染，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f04aee2ba23_1 : Rule :=
  ⟨"保护倭肯河流域水环境", "防治水污染", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4f04aee2ba23_1 (e : Evidence) :
    review check_4f04aee2ba23_1 e = .allSupported ↔ aligned check_4f04aee2ba23_1 e :=
  allSupported_iff check_4f04aee2ba23_1 e
example : tests check_4f04aee2ba23_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第一条（节选）　为了加强城市公园的规划、建设和保护，规范城市公园的管理与服务，改善城市生态和人居环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8541475737e4_1 : Rule :=
  ⟨"加强城市公园的规划、建设和保护", "规范城市公园的管理与服务", ["改善城市生态和人居环境"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8541475737e4_1 (e : Evidence) :
    review check_8541475737e4_1 e = .allSupported ↔ aligned check_8541475737e4_1 e :=
  allSupported_iff check_8541475737e4_1 e
example : tests check_8541475737e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第一条（节选）　为了加强机动车停车管理，规范机动车停车秩序，改善停车环境与道路交通状况，根据《中华人民共和国道路交通安全法》《黑龙江省道路交通安全条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_db33760e3529_1 : Rule :=
  ⟨"加强机动车停车管理", "规范机动车停车秩序", ["改善停车环境与道路交通状况"], (some "根据《中华人民共和国道路交通安全法》《黑龙江省道路交通安全条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_db33760e3529_1 (e : Evidence) :
    review check_db33760e3529_1 e = .allSupported ↔ aligned check_db33760e3529_1 e :=
  allSupported_iff check_db33760e3529_1 e
example : tests check_db33760e3529_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第一条（节选）　为了防治煤矸石污染环境，促进煤矸石综合利用，推进生态文明建设，根据《中华人民共和国生态环境法典》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2a112754cd8e_1 : Rule :=
  ⟨"防治煤矸石污染环境", "促进煤矸石综合利用", ["推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2a112754cd8e_1 (e : Evidence) :
    review check_2a112754cd8e_1 e = .allSupported ↔ aligned check_2a112754cd8e_1 e :=
  allSupported_iff check_2a112754cd8e_1 e
example : tests check_2a112754cd8e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第一条（节选）　为了建设宜居宜业和美乡村，推动乡村全面振兴，根据《中华人民共和国乡村振兴促进法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e0e6eb9a73f8_1 : Rule :=
  ⟨"建设宜居宜业和美乡村", "推动乡村全面振兴", [], (some "根据《中华人民共和国乡村振兴促进法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e0e6eb9a73f8_1 (e : Evidence) :
    review check_e0e6eb9a73f8_1 e = .allSupported ↔ aligned check_e0e6eb9a73f8_1 e :=
  allSupported_iff check_e0e6eb9a73f8_1 e
example : tests check_e0e6eb9a73f8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
