import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第五十九条（节选）　为维护法制统一和适应改革发展需要，有下列情形之一的，制定机关应当组织人员进行自治条例、单行条例、地方性法规清理：（一）全国人民代表大会常务委员会、国务院等明确要求进行清理的；（二）国家制定、修改或者废止法律、行政法规后，需要修改或者废止的；（三）不适应经济社会发展需要的；（四）其他需要进行清理的情形。
列举情形择一核对
-/
def check_ce90999cf0a1_59 : Rule := ⟨"为维护法制统一和适应改革发展需要，有", "下列情形之一的，制定机关应当组织人员进行自治条例、单行条例、地方性法规清理",
    "全国人民代表大会常务委员会、国务院等明确要求进行清理的", "国家制定、修改或者废止法律、行政法规后，需要修改或者废止的", ["不适应经济社会发展需要的", "其他需要进行清理的情形"], some "其他需要进行清理的情形"⟩
theorem rule_ce90999cf0a1_59 (e : Evidence) :
    review check_ce90999cf0a1_59 e = .triggered ↔ hit check_ce90999cf0a1_59 e :=
  hit_iff check_ce90999cf0a1_59 e
example : tests check_ce90999cf0a1_59 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
