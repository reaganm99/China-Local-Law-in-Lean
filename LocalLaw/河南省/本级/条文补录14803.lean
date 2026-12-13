import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第三十七条（节选）　不属于本部门职责的，应当及时移交有权处理的部门处理。
履行时间限定核对
-/
def check_b94ffa642ef2_37 : Rule :=
  ⟨"不属于本部门职责的，应当", "移交有权处理的部门处理", .timely, none⟩
theorem rule_b94ffa642ef2_37 (e : Evidence) :
    review check_b94ffa642ef2_37 e = .met ↔ fulfilled check_b94ffa642ef2_37 e :=
  met_iff check_b94ffa642ef2_37 e
example : tests check_b94ffa642ef2_37 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
