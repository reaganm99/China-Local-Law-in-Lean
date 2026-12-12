import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第四十一条（节选）　违反本条例第二十五条规定，未及时清理宠物在城市道路或者其他公共场所排泄的粪便的，由市容环境卫生行政主管部门责令清除，
明示承办与办理环节
-/
def check_5e148edcf900_41 : Rule :=
  ⟨"违反本条例第二十五条规定，未及时清理宠物在城市道路或者其他公共场所排泄的粪便的，", false, .department, "市容环境卫生行政主管部门", .order, "责令清除"⟩
theorem rule_5e148edcf900_41 (e : Evidence) :
    review check_5e148edcf900_41 e = .matched ↔ confirmed check_5e148edcf900_41 e :=
  matched_iff check_5e148edcf900_41 e
example : tests check_5e148edcf900_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第十四条（节选）　核定公布为市级、县级文物保护单位的旧石器时代遗址，由核定公布该文物保护单位的人民政府划定保护范围，
明示承办与办理环节
-/
def check_751e73347d25_14 : Rule :=
  ⟨"核定公布为市级、县级文物保护单位的旧石器时代遗址，", false, .government, "核定公布该文物保护单位的人民政府", .decision, "划定保护范围"⟩
theorem rule_751e73347d25_14 (e : Evidence) :
    review check_751e73347d25_14 e = .matched ↔ confirmed check_751e73347d25_14 e :=
  matched_iff check_751e73347d25_14 e
example : tests check_751e73347d25_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第十四条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_a34a827487c2_14 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_a34a827487c2_14 (e : Evidence) :
    review check_a34a827487c2_14 e = .matched ↔ confirmed check_a34a827487c2_14 e :=
  matched_iff check_a34a827487c2_14 e
example : tests check_a34a827487c2_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第六十一条（节选）　市人民代表大会及其常务委员会制定的地方性法规实施后需要进一步明确具体含义，或者出现新的情况，需要明确适用依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_a34a827487c2_61 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规实施后需要进一步明确具体含义，或者出现新的情况，需要明确适用依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_a34a827487c2_61 (e : Evidence) :
    review check_a34a827487c2_61 e = .matched ↔ confirmed check_a34a827487c2_61 e :=
  matched_iff check_a34a827487c2_61 e
example : tests check_a34a827487c2_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
