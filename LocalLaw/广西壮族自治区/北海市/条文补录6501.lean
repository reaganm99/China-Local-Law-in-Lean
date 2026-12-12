import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第二十九条（节选）　违反本条例第十一条规定，未按照批准的绿地率标准建设附属绿化用地的，由综合行政执法部门责令停止施工、限期改正或者采取其他补救措施；
明示承办与办理环节
-/
def check_5beb8b9688e2_29 : Rule :=
  ⟨"违反本条例第十一条规定，未按照批准的绿地率标准建设附属绿化用地的，", false, .department, "综合行政执法部门", .order, "责令停止施工、限期改正或者采取其他补救措施"⟩
theorem rule_5beb8b9688e2_29 (e : Evidence) :
    review check_5beb8b9688e2_29 e = .matched ↔ confirmed check_5beb8b9688e2_29 e :=
  matched_iff check_5beb8b9688e2_29 e
example : tests check_5beb8b9688e2_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第四十一条（节选）　暂不付表决的法规案，经过修改或者协调，法规草案中的重大问题得到解决的，由主任会议决定提请常务委员会会议继续审议，
明示承办与办理环节
-/
def check_321b9ca12ad7_41 : Rule :=
  ⟨"暂不付表决的法规案，经过修改或者协调，法规草案中的重大问题得到解决的，", false, .meeting, "主任会议", .decision, "决定提请常务委员会会议继续审议"⟩
theorem rule_321b9ca12ad7_41 (e : Evidence) :
    review check_321b9ca12ad7_41 e = .matched ↔ confirmed check_321b9ca12ad7_41 e :=
  matched_iff check_321b9ca12ad7_41 e
example : tests check_321b9ca12ad7_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第五十五条（节选）　市人民代表大会及其常务委员会制定的地方性法规实施后需要进一步明确具体含义，或者出现新的情况，需要明确适用依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_321b9ca12ad7_55 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规实施后需要进一步明确具体含义，或者出现新的情况，需要明确适用依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_321b9ca12ad7_55 (e : Evidence) :
    review check_321b9ca12ad7_55 e = .matched ↔ confirmed check_321b9ca12ad7_55 e :=
  matched_iff check_321b9ca12ad7_55 e
example : tests check_321b9ca12ad7_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
