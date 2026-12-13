import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第一条（节选）　为了规范自治州人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量和效率，发挥立法的引领和推动作用，保障和发展社会主义民主，全面推进依法治州，建设法治博州，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律、法规，结合自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_1d541eeecafa_1 : Rule :=
  ⟨"规范自治州人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量和效率", "发挥立法的引领和推动作用", "保障和发展社会主义民主", "全面推进依法治州", "建设法治博州"], (some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律、法规"), (some "结合自治州实际")⟩
theorem rule_1d541eeecafa_1 (e : Evidence) :
    review check_1d541eeecafa_1 e = .allSupported ↔ aligned check_1d541eeecafa_1 e :=
  allSupported_iff check_1d541eeecafa_1 e
example : tests check_1d541eeecafa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第一条（节选）　为了规范语言文字的使用，加强语言文字工作的监督与管理，促进各民族之间语言文字的学习、交流，根据《中华人民共和国民族区域自治法》《中华人民共和国国家通用语言文字法》《新疆维吾尔自治区语言文字工作条例》等法律法规，结合自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_31e098dac39d_1 : Rule :=
  ⟨"规范语言文字的使用", "加强语言文字工作的监督与管理", ["促进各民族之间语言文字的学习、交流"], (some "根据《中华人民共和国民族区域自治法》《中华人民共和国国家通用语言文字法》《新疆维吾尔自治区语言文字工作条例》等法律法规"), (some "结合自治州实际")⟩
theorem rule_31e098dac39d_1 (e : Evidence) :
    review check_31e098dac39d_1 e = .allSupported ↔ aligned check_31e098dac39d_1 e :=
  allSupported_iff check_31e098dac39d_1 e
example : tests check_31e098dac39d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
