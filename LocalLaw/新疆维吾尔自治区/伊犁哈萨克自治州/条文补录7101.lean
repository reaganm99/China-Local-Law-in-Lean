import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第一条（节选）　为了规范自治州人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量和效率，发挥立法的引领和推动作用，保障和发展社会主义民主，全面推进依法治州，建设法治伊犁，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律的规定，结合自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_de809fdb6188_1 : Rule :=
  ⟨"规范自治州人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量和效率", "发挥立法的引领和推动作用", "保障和发展社会主义民主", "全面推进依法治州", "建设法治伊犁"], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律的规定"), (some "结合自治州实际")⟩
theorem rule_de809fdb6188_1 (e : Evidence) :
    review check_de809fdb6188_1 e = .allSupported ↔ aligned check_de809fdb6188_1 e :=
  allSupported_iff check_de809fdb6188_1 e
example : tests check_de809fdb6188_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第一条（节选）　为了规范自治州人民代表大会会议程序，提高议事质量和效率，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，结合自治州人民代表大会工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_e565cc57b887_1 : Rule :=
  ⟨"规范自治州人民代表大会会议程序", "提高议事质量和效率", [], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定"), (some "结合自治州人民代表大会工作实际")⟩
theorem rule_e565cc57b887_1 (e : Evidence) :
    review check_e565cc57b887_1 e = .allSupported ↔ aligned check_e565cc57b887_1 e :=
  allSupported_iff check_e565cc57b887_1 e
example : tests check_e565cc57b887_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
