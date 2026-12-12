import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第六十四条（节选）　本条例所称山体，是指符合下列条件之一的山地和丘陵：（一）反映城市自然山水格局；（二）承载城市居民共同历史记忆；（三）具有防洪排涝、饮用水水源保护、生态修复等功能；（四）其他具有特殊生态、经济、社会或者文化价值。
列举条件择一核对
-/
def check_cff42ec3936d_64 : Rule := ⟨"本条例所称山体，是指符合", "下列条件之一的山地和丘陵",
    "反映城市自然山水格局", "承载城市居民共同历史记忆", ["具有防洪排涝、饮用水水源保护、生态修复等功能", "其他具有特殊生态、经济、社会或者文化价值"], some "其他具有特殊生态、经济、社会或者文化价值"⟩
theorem rule_cff42ec3936d_64 (e : Evidence) :
    review check_cff42ec3936d_64 e = .triggered ↔ hit check_cff42ec3936d_64 e :=
  hit_iff check_cff42ec3936d_64 e
example : tests check_cff42ec3936d_64 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
