import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第一条（节选）　为了规范宜宾市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规，结合宜宾市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6debdb6cee23_1 : Rule :=
  ⟨"规范宜宾市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《四川省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合宜宾市实际")⟩
theorem rule_6debdb6cee23_1 (e : Evidence) :
    review check_6debdb6cee23_1 e = .allSupported ↔ aligned check_6debdb6cee23_1 e :=
  allSupported_iff check_6debdb6cee23_1 e
example : tests check_6debdb6cee23_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第一条（节选）　为了保护和改善农村人居生活环境，建设美丽宜居幸福乡村，促进乡村振兴，根据《中华人民共和国生态环境法典》等法律、法规的规定，结合宜宾市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b4f1c5c264b9_1 : Rule :=
  ⟨"保护和改善农村人居生活环境", "建设美丽宜居幸福乡村", ["促进乡村振兴"], (some "根据《中华人民共和国生态环境法典》等法律、法规的规定"), (some "结合宜宾市实际")⟩
theorem rule_b4f1c5c264b9_1 (e : Evidence) :
    review check_b4f1c5c264b9_1 e = .allSupported ↔ aligned check_b4f1c5c264b9_1 e :=
  allSupported_iff check_b4f1c5c264b9_1 e
example : tests check_b4f1c5c264b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第一条（节选）　为了加强南广河流域生态环境保护和修复，促进资源合理高效利用，保障生态安全，推进绿色发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律法规，结合宜宾市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3e0cae0666fa_1 : Rule :=
  ⟨"加强南广河流域生态环境保护和修复", "促进资源合理高效利用", ["保障生态安全", "推进绿色发展", "实现人与自然和谐共生"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律法规"), (some "结合宜宾市实际")⟩
theorem rule_3e0cae0666fa_1 (e : Evidence) :
    review check_3e0cae0666fa_1 e = .allSupported ↔ aligned check_3e0cae0666fa_1 e :=
  allSupported_iff check_3e0cae0666fa_1 e
example : tests check_3e0cae0666fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第一条（节选）　为了加强机动车停车管理，规范停车秩序，保障城镇交通安全、有序、畅通，根据《中华人民共和国城乡规划法》、《中华人民共和国道路交通安全法》等法律法规，结合宜宾市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2cebf5a3fb07_1 : Rule :=
  ⟨"加强机动车停车管理", "规范停车秩序", ["保障城镇交通安全、有序、畅通"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国道路交通安全法》等法律法规"), (some "结合宜宾市实际")⟩
theorem rule_2cebf5a3fb07_1 (e : Evidence) :
    review check_2cebf5a3fb07_1 e = .allSupported ↔ aligned check_2cebf5a3fb07_1 e :=
  allSupported_iff check_2cebf5a3fb07_1 e
example : tests check_2cebf5a3fb07_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第一条（节选）　为了加强李庄古镇的保护与管理，传承优秀历史文化遗产，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、法规，结合宜宾市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d25f127fa427_1 : Rule :=
  ⟨"加强李庄古镇的保护与管理", "传承优秀历史文化遗产", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合宜宾市实际")⟩
theorem rule_d25f127fa427_1 (e : Evidence) :
    review check_d25f127fa427_1 e = .allSupported ↔ aligned check_d25f127fa427_1 e :=
  allSupported_iff check_d25f127fa427_1 e
example : tests check_d25f127fa427_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第一条（节选）　为了规范电动自行车管理，维护道路交通秩序，预防和减少安全事故，保护公民生命财产安全，根据《中华人民共和国道路交通安全法》、《中华人民共和国消防法》、《中华人民共和国产品质量法》等有关法律法规，结合宜宾市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9c7c73fd3ca0_1 : Rule :=
  ⟨"规范电动自行车管理", "维护道路交通秩序", ["预防和减少安全事故", "保护公民生命财产安全"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国消防法》、《中华人民共和国产品质量法》等有关法律法规"), (some "结合宜宾市实际")⟩
theorem rule_9c7c73fd3ca0_1 (e : Evidence) :
    review check_9c7c73fd3ca0_1 e = .allSupported ↔ aligned check_9c7c73fd3ca0_1 e :=
  allSupported_iff check_9c7c73fd3ca0_1 e
example : tests check_9c7c73fd3ca0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第一条（节选）　为了传承和弘扬宜宾白酒历史文化，保护宜宾白酒传统工艺和白酒酿造生态环境，促进宜宾经济社会发展，根据《中华人民共和国生态环境法典》、《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等法律、法规，结合宜宾市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bfd71880517c_1 : Rule :=
  ⟨"传承和弘扬宜宾白酒历史文化", "保护宜宾白酒传统工艺和白酒酿造生态环境", ["促进宜宾经济社会发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等法律、法规"), (some "结合宜宾市实际")⟩
theorem rule_bfd71880517c_1 (e : Evidence) :
    review check_bfd71880517c_1 e = .allSupported ↔ aligned check_bfd71880517c_1 e :=
  allSupported_iff check_bfd71880517c_1 e
example : tests check_bfd71880517c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第一条（节选）　为了保护翠屏山生态环境，合理利用翠屏山自然资源、人文资源，改善人居环境，促进生态文明建设和经济社会可持续发展，依据有关法律法规，结合宜宾市实际，制定本条例。
并列立法目的与制定依据
-/
def check_17c773133541_1 : Rule :=
  ⟨"保护翠屏山生态环境", "合理利用翠屏山自然资源、人文资源", ["改善人居环境", "促进生态文明建设和经济社会可持续发展"], (some "依据有关法律法规"), (some "结合宜宾市实际")⟩
theorem rule_17c773133541_1 (e : Evidence) :
    review check_17c773133541_1 e = .allSupported ↔ aligned check_17c773133541_1 e :=
  allSupported_iff check_17c773133541_1 e
example : tests check_17c773133541_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第一条（节选）　为了加强蜀南竹海风景名胜区管理，有效保护和合理利用风景名胜资源，根据有关法律法规，结合宜宾市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f07a1a038f03_1 : Rule :=
  ⟨"加强蜀南竹海风景名胜区管理", "有效保护和合理利用风景名胜资源", [], (some "根据有关法律法规"), (some "结合宜宾市实际")⟩
theorem rule_f07a1a038f03_1 (e : Evidence) :
    review check_f07a1a038f03_1 e = .allSupported ↔ aligned check_f07a1a038f03_1 e :=
  allSupported_iff check_f07a1a038f03_1 e
example : tests check_f07a1a038f03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第一条（节选）　为了依法治理违法建设，维护国土空间规划建设秩序，改善人居环境，根据《中华人民共和国城乡规划法》《四川省城乡规划条例》《四川省人民代表大会常务委员会关于制止和查处违法建设的决定》等法律、法规，结合宜宾市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dbf9364c4ded_1 : Rule :=
  ⟨"依法治理违法建设", "维护国土空间规划建设秩序", ["改善人居环境"], (some "根据《中华人民共和国城乡规划法》《四川省城乡规划条例》《四川省人民代表大会常务委员会关于制止和查处违法建设的决定》等法律、法规"), (some "结合宜宾市实际")⟩
theorem rule_dbf9364c4ded_1 (e : Evidence) :
    review check_dbf9364c4ded_1 e = .allSupported ↔ aligned check_dbf9364c4ded_1 e :=
  allSupported_iff check_dbf9364c4ded_1 e
example : tests check_dbf9364c4ded_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
