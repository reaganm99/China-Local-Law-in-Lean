import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第九条（节选）　县人民代表大会常务委员会、镇人民代表大会主席团应当每年组织开展本条例实施情况的监督检查，
履行时间限定核对
-/
def check_452a65d7b3fd_9 : Rule :=
  ⟨"县人民代表大会常务委员会、镇人民代表大会主席团应当", "组织开展本条例实施情况的监督检查", .annual, none⟩
theorem rule_452a65d7b3fd_9 (e : Evidence) :
    review check_452a65d7b3fd_9 e = .met ↔ fulfilled check_452a65d7b3fd_9 e :=
  met_iff check_452a65d7b3fd_9 e
example : tests check_452a65d7b3fd_9 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
