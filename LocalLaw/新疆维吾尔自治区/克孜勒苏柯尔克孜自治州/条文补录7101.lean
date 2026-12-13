import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第一条（节选）　为了规范自治州人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量和效率，发挥立法的引领和推动作用，全面推进依法治州，建设法治克州，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律、法规的规定，结合自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8464127ec6a_1 : Rule :=
  ⟨"规范自治州人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量和效率", "发挥立法的引领和推动作用", "全面推进依法治州", "建设法治克州"], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律、法规的规定"), (some "结合自治州实际")⟩
theorem rule_f8464127ec6a_1 (e : Evidence) :
    review check_f8464127ec6a_1 e = .allSupported ↔ aligned check_f8464127ec6a_1 e :=
  allSupported_iff check_f8464127ec6a_1 e
example : tests check_f8464127ec6a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第一条（节选）　为了保障自治州人民代表大会依法行使职权，规范自治州人民代表大会议事程序，提高议事质量和效率，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律规定，结合自治州实际，制定本规则。
并列立法目的与制定依据
-/
def check_073362df1073_1 : Rule :=
  ⟨"保障自治州人民代表大会依法行使职权", "规范自治州人民代表大会议事程序", ["提高议事质量和效率"], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律规定"), (some "结合自治州实际")⟩
theorem rule_073362df1073_1 (e : Evidence) :
    review check_073362df1073_1 e = .allSupported ↔ aligned check_073362df1073_1 e :=
  allSupported_iff check_073362df1073_1 e
example : tests check_073362df1073_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
