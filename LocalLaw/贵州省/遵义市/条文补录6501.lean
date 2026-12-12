import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第四十一条（节选）　针对同一个法规的修正案，由主任会议决定，
明示承办与办理环节
-/
def check_125278d274f5_41 : Rule :=
  ⟨"针对同一个法规的修正案，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_125278d274f5_41 (e : Evidence) :
    review check_125278d274f5_41 e = .matched ↔ confirmed check_125278d274f5_41 e :=
  matched_iff check_125278d274f5_41 e
example : tests check_125278d274f5_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第四十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规，需要进一步明确具体含义或者法规制定后出现新的情况，需要明确适用依据的，由市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_125278d274f5_44 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，需要进一步明确具体含义或者法规制定后出现新的情况，需要明确适用依据的，", false, .standing, "市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_125278d274f5_44 (e : Evidence) :
    review check_125278d274f5_44 e = .matched ↔ confirmed check_125278d274f5_44 e :=
  matched_iff check_125278d274f5_44 e
example : tests check_125278d274f5_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第十八条（节选）　一级保护区内已建成的与供水设施和保护水源无关的项目或者建（构）筑物、二级保护区内已建成的排放污染物的项目，由县级以上人民政府责令拆除或者关闭。
明示承办与办理环节
-/
def check_45ea263bbe27_18 : Rule :=
  ⟨"一级保护区内已建成的与供水设施和保护水源无关的项目或者建（构）筑物、二级保护区内已建成的排放污染物的项目，", false, .government, "县级以上人民政府", .order, "责令拆除或者关闭"⟩
theorem rule_45ea263bbe27_18 (e : Evidence) :
    review check_45ea263bbe27_18 e = .matched ↔ confirmed check_45ea263bbe27_18 e :=
  matched_iff check_45ea263bbe27_18 e
example : tests check_45ea263bbe27_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第十二条（节选）　文物保护工程应当由取得文物保护工程相应资质的单位实施。
明示承办与办理环节
-/
def check_8fba0bbacc4f_12 : Rule :=
  ⟨"文物保护工程应当", false, .unit, "取得文物保护工程相应资质的单位", .operation, "实施"⟩
theorem rule_8fba0bbacc4f_12 (e : Evidence) :
    review check_8fba0bbacc4f_12 e = .matched ↔ confirmed check_8fba0bbacc4f_12 e :=
  matched_iff check_8fba0bbacc4f_12 e
example : tests check_8fba0bbacc4f_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
