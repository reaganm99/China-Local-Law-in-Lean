import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第十七条（节选）　列入市人大常委会会议议程的议案或者报告，在交付表决前，提案机关或者提案人要求撤回的，应当书面说明理由，
履行方式限定核对
-/
def check_e38eebb4a9e8_17 : Rule :=
  ⟨"列入市人大常委会会议议程的议案或者报告，在交付表决前，提案机关或者提案人要求撤回的，应当", "说明理由", .written, none⟩
theorem rule_e38eebb4a9e8_17 (e : Evidence) :
    review check_e38eebb4a9e8_17 e = .met ↔ fulfilled check_e38eebb4a9e8_17 e :=
  met_iff check_e38eebb4a9e8_17 e
example : tests check_e38eebb4a9e8_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第十六条（节选）　栽培、整修或者其他作业留下的渣土、枝叶等，管理单位、个人或者作业者应当及时清除。
履行时间限定核对
-/
def check_706c2240a204_16 : Rule :=
  ⟨"栽培、整修或者其他作业留下的渣土、枝叶等，管理单位、个人或者作业者应当", "清除", .timely, none⟩
theorem rule_706c2240a204_16 (e : Evidence) :
    review check_706c2240a204_16 e = .met ↔ fulfilled check_706c2240a204_16 e :=
  met_iff check_706c2240a204_16 e
example : tests check_706c2240a204_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文节选
第十一条（节选）　符合林木采伐技术规程的，审核发放采伐许可证的部门应当及时核发采伐许可证，
履行时间限定核对
-/
def check_fcf47e6b22a1_11 : Rule :=
  ⟨"符合林木采伐技术规程的，审核发放采伐许可证的部门应当", "核发采伐许可证", .timely, none⟩
theorem rule_fcf47e6b22a1_11 (e : Evidence) :
    review check_fcf47e6b22a1_11 e = .met ↔ fulfilled check_fcf47e6b22a1_11 e :=
  met_iff check_fcf47e6b22a1_11 e
example : tests check_fcf47e6b22a1_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第二十六条（节选）　公民、法人和其他组织有权向有关部门举报非税收入征收、管理、使用中的违法行为，有关部门应当及时调查、核实和处理。
履行时间限定核对
-/
def check_2626df5d829c_26 : Rule :=
  ⟨"公民、法人和其他组织有权向有关部门举报非税收入征收、管理、使用中的违法行为，有关部门应当", "调查、核实和处理", .timely, none⟩
theorem rule_2626df5d829c_26 (e : Evidence) :
    review check_2626df5d829c_26 e = .met ↔ fulfilled check_2626df5d829c_26 e :=
  met_iff check_2626df5d829c_26 e
example : tests check_2626df5d829c_26 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
