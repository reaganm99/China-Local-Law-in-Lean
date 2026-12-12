import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第六十条（节选）　违反本条例第四十五条规定的，由县级以上有关行政主管部门责令拆除，
明示承办与办理环节
-/
def check_0373655375c3_60 : Rule :=
  ⟨"违反本条例第四十五条规定的，", false, .department, "县级以上有关行政主管部门", .order, "责令拆除"⟩
theorem rule_0373655375c3_60 (e : Evidence) :
    review check_0373655375c3_60 e = .matched ↔ confirmed check_0373655375c3_60 e :=
  matched_iff check_0373655375c3_60 e
example : tests check_0373655375c3_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第四十七条（节选）　违反本条例规定，在历史建筑上刻划、涂污的，由韩城市自然资源和规划主管部门责令恢复原状或者采取其他补救措施，
明示承办与办理环节
-/
def check_8710586137b1_47 : Rule :=
  ⟨"违反本条例规定，在历史建筑上刻划、涂污的，", false, .department, "韩城市自然资源和规划主管部门", .order, "责令恢复原状或者采取其他补救措施"⟩
theorem rule_8710586137b1_47 (e : Evidence) :
    review check_8710586137b1_47 e = .matched ↔ confirmed check_8710586137b1_47 e :=
  matched_iff check_8710586137b1_47 e
example : tests check_8710586137b1_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
