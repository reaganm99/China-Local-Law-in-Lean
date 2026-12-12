import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文节选
第十五条（节选）　违反本条第二款规定，临时占用城市绿地超过批准时间的，由综合行政执法部门责令限期改正；
明示承办与办理环节
-/
def check_18d95c5a4659_15 : Rule :=
  ⟨"违反本条第二款规定，临时占用城市绿地超过批准时间的，", false, .department, "综合行政执法部门", .order, "责令限期改正"⟩
theorem rule_18d95c5a4659_15 (e : Evidence) :
    review check_18d95c5a4659_15 e = .matched ↔ confirmed check_18d95c5a4659_15 e :=
  matched_iff check_18d95c5a4659_15 e
example : tests check_18d95c5a4659_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第十六条（节选）　第二款、第三款规定的公筷公勺和分餐配备使用规定，由市精神文明建设委员会办事机构制定并公布。
明示承办与办理环节
-/
def check_96feec3a0e45_16 : Rule :=
  ⟨"第二款、第三款规定的公筷公勺和分餐配备使用规定，", false, .agency, "市精神文明建设委员会办事机构", .drafting, "制定并公布"⟩
theorem rule_96feec3a0e45_16 (e : Evidence) :
    review check_96feec3a0e45_16 e = .matched ↔ confirmed check_96feec3a0e45_16 e :=
  matched_iff check_96feec3a0e45_16 e
example : tests check_96feec3a0e45_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
