import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第三十二条（节选）　具有保护价值但尚未确定为优秀历史建筑的建（构）筑物，面临被拆除、损毁、破坏等情形的，市房屋主管部门发现或者接到报告后，应当立即会同市规划、文物主管部门到现场进行查勘，
履行时间限定核对
-/
def check_a8199ea501d2_32 : Rule :=
  ⟨"具有保护价值但尚未确定为优秀历史建筑的建（构）筑物，面临被拆除、损毁、破坏等情形的，市房屋主管部门发现或者接到报告后，应当", "会同市规划、文物主管部门到现场进行查勘", .immediate, none⟩
theorem rule_a8199ea501d2_32 (e : Evidence) :
    review check_a8199ea501d2_32 e = .met ↔ fulfilled check_a8199ea501d2_32 e :=
  met_iff check_a8199ea501d2_32 e
example : tests check_a8199ea501d2_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《武汉市机关、团体、企业、事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236de6f52370
原文节选
第八条（节选）　发现工作人员不适合在要害部门（部位）工作，应当及时调离。
履行时间限定核对
-/
def check_b0afc697cd86_8 : Rule :=
  ⟨"发现工作人员不适合在要害部门（部位）工作，应当", "调离", .timely, none⟩
theorem rule_b0afc697cd86_8 (e : Evidence) :
    review check_b0afc697cd86_8 e = .met ↔ fulfilled check_b0afc697cd86_8 e :=
  met_iff check_b0afc697cd86_8 e
example : tests check_b0afc697cd86_8 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第三十条（节选）　公民、法人和其他组织应当主动了解气象灾害信息，
履行方式限定核对
-/
def check_319b0441d5e1_30 : Rule :=
  ⟨"公民、法人和其他组织应当", "了解气象灾害信息", .proactive, none⟩
theorem rule_319b0441d5e1_30 (e : Evidence) :
    review check_319b0441d5e1_30 e = .met ↔ fulfilled check_319b0441d5e1_30 e :=
  met_iff check_319b0441d5e1_30 e
example : tests check_319b0441d5e1_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
