import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第一条（节选）　为了规范自治州的立法活动，建立健全立法工作机制，提高立法质量和效率，发挥立法的引领和推动作用，根据《中华人民共和国宪法》、《中华人民共和国民族区域自治法》、《中华人民共和国立法法》和《甘肃省地方立法条例》的有关规定，结合自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_e170ceb835b4_1 : Rule :=
  ⟨"规范自治州的立法活动", "建立健全立法工作机制", ["提高立法质量和效率", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国宪法》、《中华人民共和国民族区域自治法》、《中华人民共和国立法法》和《甘肃省地方立法条例》的有关规定"), (some "结合自治州实际")⟩
theorem rule_e170ceb835b4_1 (e : Evidence) :
    review check_e170ceb835b4_1 e = .allSupported ↔ aligned check_e170ceb835b4_1 e :=
  allSupported_iff check_e170ceb835b4_1 e
example : tests check_e170ceb835b4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
