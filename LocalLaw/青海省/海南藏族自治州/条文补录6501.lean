import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第十三条（节选）　规定自治州行政区域特别重大事项的地方性法规，应当由州人民代表大会通过。
明示承办与办理环节
-/
def check_ce90999cf0a1_13 : Rule :=
  ⟨"规定自治州行政区域特别重大事项的地方性法规，应当", false, .assembly, "州人民代表大会", .approval, "通过"⟩
theorem rule_ce90999cf0a1_13 (e : Evidence) :
    review check_ce90999cf0a1_13 e = .matched ↔ confirmed check_ce90999cf0a1_13 e :=
  matched_iff check_ce90999cf0a1_13 e
example : tests check_ce90999cf0a1_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第十七条（节选）　立法规划和立法计划草案由常务委员会法制工作委员会提请主任会议研究，
明示承办与办理环节
-/
def check_ce90999cf0a1_17 : Rule :=
  ⟨"立法规划和立法计划草案", false, .committee, "常务委员会法制工作委员会", .submission, "提请主任会议研究"⟩
theorem rule_ce90999cf0a1_17 (e : Evidence) :
    review check_ce90999cf0a1_17 e = .matched ↔ confirmed check_ce90999cf0a1_17 e :=
  matched_iff check_ce90999cf0a1_17 e
example : tests check_ce90999cf0a1_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第五十条（节选）　州人民代表大会制定的自治条例、单行条例，州人民代表大会及其常务委员会制定的地方性法规，如果条文本身需要进一步明确具体含义或者因新的情况需要明确适用依据的，由常务委员会负责解释。
明示承办与办理环节
-/
def check_ce90999cf0a1_50 : Rule :=
  ⟨"州人民代表大会制定的自治条例、单行条例，州人民代表大会及其常务委员会制定的地方性法规，如果条文本身需要进一步明确具体含义或者因新的情况需要明确适用依据的，", false, .standing, "常务委员会", .response, "负责解释"⟩
theorem rule_ce90999cf0a1_50 (e : Evidence) :
    review check_ce90999cf0a1_50 e = .matched ↔ confirmed check_ce90999cf0a1_50 e :=
  matched_iff check_ce90999cf0a1_50 e
example : tests check_ce90999cf0a1_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第二十七条（节选）　对不符合水库注册登记条件的涝池，其所有者、管理者应当加强安全运行管理，具体管理办法由各县人民政府制定。
明示承办与办理环节
-/
def check_cc3f7da3c0f6_27 : Rule :=
  ⟨"对不符合水库注册登记条件的涝池，其所有者、管理者应当加强安全运行管理，具体管理办法", false, .government, "各县人民政府", .drafting, "制定"⟩
theorem rule_cc3f7da3c0f6_27 (e : Evidence) :
    review check_cc3f7da3c0f6_27 e = .matched ↔ confirmed check_cc3f7da3c0f6_27 e :=
  matched_iff check_cc3f7da3c0f6_27 e
example : tests check_cc3f7da3c0f6_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
