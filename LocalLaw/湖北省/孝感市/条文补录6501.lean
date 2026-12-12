import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第六条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会制定，
明示承办与办理环节
-/
def check_94b268257578_6 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .drafting, "制定"⟩
theorem rule_94b268257578_6 (e : Evidence) :
    review check_94b268257578_6 e = .matched ↔ confirmed check_94b268257578_6 e :=
  matched_iff check_94b268257578_6 e
example : tests check_94b268257578_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第四十七条（节选）　市人民代表大会及其常务委员会通过的地方性法规由常务委员会解释。
明示承办与办理环节
-/
def check_94b268257578_47 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_94b268257578_47 (e : Evidence) :
    review check_94b268257578_47 e = .matched ↔ confirmed check_94b268257578_47 e :=
  matched_iff check_94b268257578_47 e
example : tests check_94b268257578_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第十六条（节选）　城市设计由城乡规划主管部门组织编制，
明示承办与办理环节
-/
def check_1e8de67a4b4a_16 : Rule :=
  ⟨"城市设计", false, .department, "城乡规划主管部门", .operation, "组织编制"⟩
theorem rule_1e8de67a4b4a_16 (e : Evidence) :
    review check_1e8de67a4b4a_16 e = .matched ↔ confirmed check_1e8de67a4b4a_16 e :=
  matched_iff check_1e8de67a4b4a_16 e
example : tests check_1e8de67a4b4a_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第二十四条（节选）　建设项目用地范围内有树木的，自然资源主管部门在土地使用权出让或者划拨前应当告知城市绿化主管部门，由城市绿化主管部门提出对树木的处置、保护意见。
明示承办与办理环节
-/
def check_9a0586dae762_24 : Rule :=
  ⟨"建设项目用地范围内有树木的，自然资源主管部门在土地使用权出让或者划拨前应当告知城市绿化主管部门，", false, .department, "城市绿化主管部门", .drafting, "提出对树木的处置、保护意见"⟩
theorem rule_9a0586dae762_24 (e : Evidence) :
    review check_9a0586dae762_24 e = .matched ↔ confirmed check_9a0586dae762_24 e :=
  matched_iff check_9a0586dae762_24 e
example : tests check_9a0586dae762_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
