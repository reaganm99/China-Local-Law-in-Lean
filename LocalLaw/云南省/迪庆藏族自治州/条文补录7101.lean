import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
原文节选
第一条（节选）　为了规范迪庆藏族自治州（以下简称自治州）人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》、《中华人民共和国民族区域自治法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_301026d082de_1 : Rule :=
  ⟨"规范迪庆藏族自治州（以下简称自治州）人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》、《中华人民共和国民族区域自治法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定"), (some "结合自治州实际")⟩
theorem rule_301026d082de_1 (e : Evidence) :
    review check_301026d082de_1 e = .allSupported ↔ aligned check_301026d082de_1 e :=
  allSupported_iff check_301026d082de_1 e
example : tests check_301026d082de_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
