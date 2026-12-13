import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第四十一条（节选）　乡、民族乡、镇人民代表大会代表，如果被逮捕、受刑事审判或者被采取法律规定的其他限制人身自由的措施，执行机关应当立即报告乡、民族乡、镇人民代表大会。
履行时间限定核对
-/
def check_6407868738d0_41 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表，如果被逮捕、受刑事审判或者被采取法律规定的其他限制人身自由的措施，执行机关应当", "报告乡、民族乡、镇人民代表大会", .immediate, none⟩
theorem rule_6407868738d0_41 (e : Evidence) :
    review check_6407868738d0_41 e = .met ↔ fulfilled check_6407868738d0_41 e :=
  met_iff check_6407868738d0_41 e
example : tests check_6407868738d0_41 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第十二条（节选）　河道堤防上已建的涵、闸、泵站和埋设的穿堤管道缆线等建筑物及其设施，河道主管机关应当定期检查，
履行时间限定核对
-/
def check_4345d7e6c99b_12 : Rule :=
  ⟨"河道堤防上已建的涵、闸、泵站和埋设的穿堤管道缆线等建筑物及其设施，河道主管机关应当", "检查", .periodic, none⟩
theorem rule_4345d7e6c99b_12 (e : Evidence) :
    review check_4345d7e6c99b_12 e = .met ↔ fulfilled check_4345d7e6c99b_12 e :=
  met_iff check_4345d7e6c99b_12 e
example : tests check_4345d7e6c99b_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
