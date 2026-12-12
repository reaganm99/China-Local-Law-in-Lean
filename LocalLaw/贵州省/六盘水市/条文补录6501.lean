import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第四十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规，需要进一步明确具体含义或者法规制定后出现新的情况，需要明确适用依据的，由常务委员会负责解释。
明示承办与办理环节
-/
def check_d653614b330a_44 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，需要进一步明确具体含义或者法规制定后出现新的情况，需要明确适用依据的，", false, .standing, "常务委员会", .response, "负责解释"⟩
theorem rule_d653614b330a_44 (e : Evidence) :
    review check_d653614b330a_44 e = .matched ↔ confirmed check_d653614b330a_44 e :=
  matched_iff check_d653614b330a_44 e
example : tests check_d653614b330a_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第十四条（节选）　逾期不清除的，由防汛指挥机构组织强行清除，
明示承办与办理环节
-/
def check_39885dfe01e3_14 : Rule :=
  ⟨"逾期不清除的，", false, .agency, "防汛指挥机构", .operation, "组织强行清除"⟩
theorem rule_39885dfe01e3_14 (e : Evidence) :
    review check_39885dfe01e3_14 e = .matched ↔ confirmed check_39885dfe01e3_14 e :=
  matched_iff check_39885dfe01e3_14 e
example : tests check_39885dfe01e3_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第三十五条（节选）　违反本条例规定，在集中式饮用水水源保护区内造成饮用水污染事件的单位或者个人，由县级以上人民政府生态环境主管部门责令限期采取治理措施，
明示承办与办理环节
-/
def check_057b76f6d51c_35 : Rule :=
  ⟨"违反本条例规定，在集中式饮用水水源保护区内造成饮用水污染事件的单位或者个人，", false, .department, "县级以上人民政府生态环境主管部门", .order, "责令限期采取治理措施"⟩
theorem rule_057b76f6d51c_35 (e : Evidence) :
    review check_057b76f6d51c_35 e = .matched ↔ confirmed check_057b76f6d51c_35 e :=
  matched_iff check_057b76f6d51c_35 e
example : tests check_057b76f6d51c_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
