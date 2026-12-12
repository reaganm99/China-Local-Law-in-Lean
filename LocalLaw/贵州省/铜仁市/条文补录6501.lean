import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文节选
第二十六条（节选）　违反本条例第十一条第一款规定的，由县级人民政府水行政主管部门责令限期拆除；
明示承办与办理环节
-/
def check_d65ba0f938fb_26 : Rule :=
  ⟨"违反本条例第十一条第一款规定的，", false, .department, "县级人民政府水行政主管部门", .order, "责令限期拆除"⟩
theorem rule_d65ba0f938fb_26 (e : Evidence) :
    review check_d65ba0f938fb_26 e = .matched ↔ confirmed check_d65ba0f938fb_26 e :=
  matched_iff check_d65ba0f938fb_26 e
example : tests check_d65ba0f938fb_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会制定的地方性法规，需要进一步明确具体含义或者制定后出现新的情况，需要明确适用依据的，由常务委员会负责解释。
明示承办与办理环节
-/
def check_dfa8fd5d6c45_43 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，需要进一步明确具体含义或者制定后出现新的情况，需要明确适用依据的，", false, .standing, "常务委员会", .response, "负责解释"⟩
theorem rule_dfa8fd5d6c45_43 (e : Evidence) :
    review check_dfa8fd5d6c45_43 e = .matched ↔ confirmed check_dfa8fd5d6c45_43 e :=
  matched_iff check_dfa8fd5d6c45_43 e
example : tests check_dfa8fd5d6c45_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第二十八条（节选）　本条例规定的有关备案登记程序、通行管理、道路交通安全知识培训等，由市人民政府制定具体实施办法。
明示承办与办理环节
-/
def check_a1ac5bac45f4_28 : Rule :=
  ⟨"本条例规定的有关备案登记程序、通行管理、道路交通安全知识培训等，", false, .government, "市人民政府", .drafting, "制定具体实施办法"⟩
theorem rule_a1ac5bac45f4_28 (e : Evidence) :
    review check_a1ac5bac45f4_28 e = .matched ↔ confirmed check_a1ac5bac45f4_28 e :=
  matched_iff check_a1ac5bac45f4_28 e
example : tests check_a1ac5bac45f4_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第四十五条（节选）　违反本条例第二十六条第一款规定的，由县级人民政府自然资源主管部门责令停止违法行为、恢复生态，
明示承办与办理环节
-/
def check_93fc3bbf704f_45 : Rule :=
  ⟨"违反本条例第二十六条第一款规定的，", false, .department, "县级人民政府自然资源主管部门", .order, "责令停止违法行为、恢复生态"⟩
theorem rule_93fc3bbf704f_45 (e : Evidence) :
    review check_93fc3bbf704f_45 e = .matched ↔ confirmed check_93fc3bbf704f_45 e :=
  matched_iff check_93fc3bbf704f_45 e
example : tests check_93fc3bbf704f_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
