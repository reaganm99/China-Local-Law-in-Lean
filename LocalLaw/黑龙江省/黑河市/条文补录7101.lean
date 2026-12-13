import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，提高立法质量，发挥立法的引领、推动和保障作用，全面推进依法治市，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《黑龙江省人民代表大会及其常务委员会立法条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d1e809aaf680_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["提高立法质量", "发挥立法的引领、推动和保障作用", "全面推进依法治市"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《黑龙江省人民代表大会及其常务委员会立法条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d1e809aaf680_1 (e : Evidence) :
    review check_d1e809aaf680_1 e = .allSupported ↔ aligned check_d1e809aaf680_1 e :=
  allSupported_iff check_d1e809aaf680_1 e
example : tests check_d1e809aaf680_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第一条（节选）　为了坚持和完善人民代表大会制度，健全市人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障和规范其行使职权，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律规定，结合工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_b1cd00625b3f_1 : Rule :=
  ⟨"坚持和完善人民代表大会制度", "健全市人民代表大会常务委员会（以下简称常务委员会）的议事程序", ["保障和规范其行使职权"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律规定"), (some "结合工作实际")⟩
theorem rule_b1cd00625b3f_1 (e : Evidence) :
    review check_b1cd00625b3f_1 e = .allSupported ↔ aligned check_b1cd00625b3f_1 e :=
  allSupported_iff check_b1cd00625b3f_1 e
example : tests check_b1cd00625b3f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第一条（节选）　为了规范寒区试车产业服务工作，优化寒区试车产业服务环境，促进寒区试车产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_886aef6abb1e_1 : Rule :=
  ⟨"规范寒区试车产业服务工作", "优化寒区试车产业服务环境", ["促进寒区试车产业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_886aef6abb1e_1 (e : Evidence) :
    review check_886aef6abb1e_1 e = .allSupported ↔ aligned check_886aef6abb1e_1 e :=
  allSupported_iff check_886aef6abb1e_1 e
example : tests check_886aef6abb1e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造和维护整洁、有序、优美、文明的城市环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0667f4dd3dec_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造和维护整洁、有序、优美、文明的城市环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0667f4dd3dec_1 (e : Evidence) :
    review check_0667f4dd3dec_1 e = .allSupported ↔ aligned check_0667f4dd3dec_1 e :=
  allSupported_iff check_0667f4dd3dec_1 e
example : tests check_0667f4dd3dec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第一条（节选）　为了规范网格化管理服务，提升基层社会治理效能，推进市域社会治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0b076f2f1946_1 : Rule :=
  ⟨"规范网格化管理服务", "提升基层社会治理效能", ["推进市域社会治理体系和治理能力现代化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0b076f2f1946_1 (e : Evidence) :
    review check_0b076f2f1946_1 e = .allSupported ↔ aligned check_0b076f2f1946_1 e :=
  allSupported_iff check_0b076f2f1946_1 e
example : tests check_0b076f2f1946_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，根据《中华人民共和国水污染防治法》和《黑龙江省水污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a86f8e2c5bfa_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", [], (some "根据《中华人民共和国水污染防治法》和《黑龙江省水污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a86f8e2c5bfa_1 (e : Evidence) :
    review check_a86f8e2c5bfa_1 e = .allSupported ↔ aligned check_a86f8e2c5bfa_1 e :=
  allSupported_iff check_a86f8e2c5bfa_1 e
example : tests check_a86f8e2c5bfa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
