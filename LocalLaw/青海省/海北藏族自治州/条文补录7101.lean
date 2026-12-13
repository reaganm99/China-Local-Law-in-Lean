import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第一条（节选）　为了规范州人民代表大会及其常务委员会的立法活动，健全立法制度，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国民族区域自治法》《中华人民共和国立法法》等有关规定，结合本州实际，制定本条例。
并列立法目的与制定依据
-/
def check_8a2adb595eb6_1 : Rule :=
  ⟨"规范州人民代表大会及其常务委员会的立法活动", "健全立法制度", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国民族区域自治法》《中华人民共和国立法法》等有关规定"), (some "结合本州实际")⟩
theorem rule_8a2adb595eb6_1 (e : Evidence) :
    review check_8a2adb595eb6_1 e = .allSupported ↔ aligned check_8a2adb595eb6_1 e :=
  allSupported_iff check_8a2adb595eb6_1 e
example : tests check_8a2adb595eb6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第一条（节选）　为了推进社会治理现代化，完善社会治理体系和提升社会治理能力，建设平安海北，根据有关法律法规，结合本州实际，制定本条例。
并列立法目的与制定依据
-/
def check_70dc30a3bc9b_1 : Rule :=
  ⟨"推进社会治理现代化", "完善社会治理体系和提升社会治理能力", ["建设平安海北"], (some "根据有关法律法规"), (some "结合本州实际")⟩
theorem rule_70dc30a3bc9b_1 (e : Evidence) :
    review check_70dc30a3bc9b_1 e = .allSupported ↔ aligned check_70dc30a3bc9b_1 e :=
  allSupported_iff check_70dc30a3bc9b_1 e
example : tests check_70dc30a3bc9b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
