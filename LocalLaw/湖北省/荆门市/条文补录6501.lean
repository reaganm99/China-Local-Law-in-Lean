import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第五十条（节选）　市人民代表大会及其常务委员会通过的地方性法规由常务委员会解释。
明示承办与办理环节
-/
def check_fcaf3647d60e_50 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_fcaf3647d60e_50 (e : Evidence) :
    review check_fcaf3647d60e_50 e = .matched ↔ confirmed check_fcaf3647d60e_50 e :=
  matched_iff check_fcaf3647d60e_50 e
example : tests check_fcaf3647d60e_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第四十条（节选）　本条例第十八条、第二十二条规定的城市主要街道和重点区域，由县级以上人民政府确定并公布。
明示承办与办理环节
-/
def check_0369012b6af4_40 : Rule :=
  ⟨"本条例第十八条、第二十二条规定的城市主要街道和重点区域，", false, .government, "县级以上人民政府", .decision, "确定并公布"⟩
theorem rule_0369012b6af4_40 (e : Evidence) :
    review check_0369012b6af4_40 e = .matched ↔ confirmed check_0369012b6af4_40 e :=
  matched_iff check_0369012b6af4_40 e
example : tests check_0369012b6af4_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第二十二条（节选）　加装电梯应当由具备相应资质的单位实施电梯维护保养。
明示承办与办理环节
-/
def check_4f107cc1857d_22 : Rule :=
  ⟨"加装电梯应当", false, .unit, "具备相应资质的单位", .operation, "实施电梯维护保养"⟩
theorem rule_4f107cc1857d_22 (e : Evidence) :
    review check_4f107cc1857d_22 e = .matched ↔ confirmed check_4f107cc1857d_22 e :=
  matched_iff check_4f107cc1857d_22 e
example : tests check_4f107cc1857d_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
