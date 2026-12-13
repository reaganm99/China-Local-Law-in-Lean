import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第四十二条（节选）　有下列行为之一的，由文化行政主管部门对非物质文化遗产代表性项目保护单位或者代表性传承人责令其限期整改；逾期不改正的，可以变更其保护单位、取消代表性传承人资格：（一）无正当理由不履行义务的；（二）歪曲非物质文化遗产代表性项目内涵的；（三）贬损非物质文化遗产代表性项目价值的；（四）滥用非物质文化遗产代表性项目或者过度开发的。
列举行为择一核对
-/
def check_008e04bcb31b_42 : Rule := ⟨"有", "下列行为之一的，由文化行政主管部门对非物质文化遗产代表性项目保护单位或者代表性传承人责令其限期整改；逾期不改正的，可以变更其保护单位、取消代表性传承人资格",
    "无正当理由不履行义务的", "歪曲非物质文化遗产代表性项目内涵的", ["贬损非物质文化遗产代表性项目价值的", "滥用非物质文化遗产代表性项目或者过度开发的"], none⟩
theorem rule_008e04bcb31b_42 (e : Evidence) :
    review check_008e04bcb31b_42 e = .triggered ↔ hit check_008e04bcb31b_42 e :=
  hit_iff check_008e04bcb31b_42 e
example : tests check_008e04bcb31b_42 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
