import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第六十三条（节选）　为了维护法制统一和适应改革发展需要，有下列情形之一的，市人民代表大会常务委员会应当组织进行地方性法规清理：（一）法律、行政法规、本省地方性法规制定、修改或者废止后，地方性法规与上位法不一致的；（二）全国人民代表大会常务委员会、国务院、省人民代表大会常务委员会要求进行清理的；（三）国家政策发生重大调整或者管理体制、管理事项发生重大变化的；（四）地方性法规不适应经济社会发展需要的；（五）其他需要进行清理的情形。
列举情形择一核对
-/
def check_8dabf71afec6_63 : Rule := ⟨"为了维护法制统一和适应改革发展需要，有", "下列情形之一的，市人民代表大会常务委员会应当组织进行地方性法规清理",
    "法律、行政法规、本省地方性法规制定、修改或者废止后，地方性法规与上位法不一致的", "全国人民代表大会常务委员会、国务院、省人民代表大会常务委员会要求进行清理的", ["国家政策发生重大调整或者管理体制、管理事项发生重大变化的", "地方性法规不适应经济社会发展需要的", "其他需要进行清理的情形"], some "其他需要进行清理的情形"⟩
theorem rule_8dabf71afec6_63 (e : Evidence) :
    review check_8dabf71afec6_63 e = .triggered ↔ hit check_8dabf71afec6_63 e :=
  hit_iff check_8dabf71afec6_63 e
example : tests check_8dabf71afec6_63 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
