import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第一条（节选）　为了全面实施乡村振兴战略，创造和谐稳定的乡村社会环境，促进农业全面升级、农村全面进步、农民全面发展，加快实现农业农村现代化，根据《中华人民共和国乡村振兴促进法》和有关法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf45ff4b7389_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "创造和谐稳定的乡村社会环境", ["促进农业全面升级、农村全面进步、农民全面发展", "加快实现农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》和有关法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_bf45ff4b7389_1 (e : Evidence) :
    review check_bf45ff4b7389_1 e = .allSupported ↔ aligned check_bf45ff4b7389_1 e :=
  allSupported_iff check_bf45ff4b7389_1 e
example : tests check_bf45ff4b7389_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第一条（节选）　为了规范自治区人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量和效率，发挥立法的引领和推动作用，保障和发展社会主义民主，全面推进依法治疆，建设法治新疆，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律的规定，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_a43a4efdddf9_1 : Rule :=
  ⟨"规范自治区人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量和效率", "发挥立法的引领和推动作用", "保障和发展社会主义民主", "全面推进依法治疆", "建设法治新疆"], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律的规定"), (some "结合自治区实际")⟩
theorem rule_a43a4efdddf9_1 (e : Evidence) :
    review check_a43a4efdddf9_1 e = .allSupported ↔ aligned check_a43a4efdddf9_1 e :=
  allSupported_iff check_a43a4efdddf9_1 e
example : tests check_a43a4efdddf9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第一条（节选）　为了规范自治区人民代表大会会议程序，提高议事质量和效率，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律规定，结合自治区人民代表大会工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_f8fbae7d799a_1 : Rule :=
  ⟨"规范自治区人民代表大会会议程序", "提高议事质量和效率", [], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律规定"), (some "结合自治区人民代表大会工作实际")⟩
theorem rule_f8fbae7d799a_1 (e : Evidence) :
    review check_f8fbae7d799a_1 e = .allSupported ↔ aligned check_f8fbae7d799a_1 e :=
  allSupported_iff check_f8fbae7d799a_1 e
example : tests check_f8fbae7d799a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第一条（节选）　为了规范和促进矛盾纠纷多元化解工作，保障人民群众合法权益，完善社会治理体系，维护社会和谐稳定，根据有关法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_ddd6bba47abd_1 : Rule :=
  ⟨"规范和促进矛盾纠纷多元化解工作", "保障人民群众合法权益", ["完善社会治理体系", "维护社会和谐稳定"], (some "根据有关法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_ddd6bba47abd_1 (e : Evidence) :
    review check_ddd6bba47abd_1 e = .allSupported ↔ aligned check_ddd6bba47abd_1 e :=
  allSupported_iff check_ddd6bba47abd_1 e
example : tests check_ddd6bba47abd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第一条（节选）　为了全面促进科技创新，深入实施科教兴疆战略、人才强区战略、创新驱动发展战略，培育和发展新质生产力，建设科技强区，推动科技创新支撑和引领经济社会高质量发展，根据《中华人民共和国科学技术进步法》等有关法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_a983a44f3999_1 : Rule :=
  ⟨"全面促进科技创新", "深入实施科教兴疆战略、人才强区战略、创新驱动发展战略", ["培育和发展新质生产力", "建设科技强区", "推动科技创新支撑和引领经济社会高质量发展"], (some "根据《中华人民共和国科学技术进步法》等有关法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_a983a44f3999_1 (e : Evidence) :
    review check_a983a44f3999_1 e = .allSupported ↔ aligned check_a983a44f3999_1 e :=
  allSupported_iff check_a983a44f3999_1 e
example : tests check_a983a44f3999_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第一条（节选）　为了规范通信设施建设，加强通信设施保护，保障通信设施安全畅通，促进经济社会发展，根据《中华人民共和国电信条例》和有关法律、法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_3afcb192b6e7_1 : Rule :=
  ⟨"规范通信设施建设", "加强通信设施保护", ["保障通信设施安全畅通", "促进经济社会发展"], (some "根据《中华人民共和国电信条例》和有关法律、法规"), (some "结合自治区实际")⟩
theorem rule_3afcb192b6e7_1 (e : Evidence) :
    review check_3afcb192b6e7_1 e = .allSupported ↔ aligned check_3afcb192b6e7_1 e :=
  allSupported_iff check_3afcb192b6e7_1 e
example : tests check_3afcb192b6e7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第一条（节选）　为了促进和保障霍尔果斯经济开发区建设与发展，规范管理，根据国家有关法律法规，结合本地实际，制定本条例。
并列立法目的与制定依据
-/
def check_8dbf4e1cf7ea_1 : Rule :=
  ⟨"促进和保障霍尔果斯经济开发区建设与发展", "规范管理", [], (some "根据国家有关法律法规"), (some "结合本地实际")⟩
theorem rule_8dbf4e1cf7ea_1 (e : Evidence) :
    review check_8dbf4e1cf7ea_1 e = .allSupported ↔ aligned check_8dbf4e1cf7ea_1 e :=
  allSupported_iff check_8dbf4e1cf7ea_1 e
example : tests check_8dbf4e1cf7ea_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
