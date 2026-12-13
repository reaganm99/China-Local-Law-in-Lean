import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第十条（节选）　常务委员会举行会议时，召开全体会议、分组会议，根据需要召开联组会议。
所据情况和办理记录
-/
def check_f389d2a4726d_10 : Rule :=
  ⟨"常务委员会举行会议时，召开全体会议、分组会议，", .circumstance, "根据需要", "召开联组会议"⟩
theorem rule_f389d2a4726d_10 (e : Evidence) :
    review check_f389d2a4726d_10 e = .recorded ↔ e.scope check_f389d2a4726d_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f389d2a4726d_10 e = .yes ∧ e.record check_f389d2a4726d_10.action = .yes ∧
      e.follows check_f389d2a4726d_10.basis check_f389d2a4726d_10.action = .yes :=
  recorded_iff check_f389d2a4726d_10 e
example : tests check_f389d2a4726d_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第二十六条（节选）　市人民代表大会审议地方性法规，按照《通化市地方立法条例》执行。
明示办理依据和办理记录
-/
def check_cad2e06e1f75_26 : Rule :=
  ⟨"市人民代表大会审议地方性法规，", .standard, "按照《通化市地方立法条例》", "执行"⟩
theorem rule_cad2e06e1f75_26 (e : Evidence) :
    review check_cad2e06e1f75_26 e = .recorded ↔ e.scope check_cad2e06e1f75_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cad2e06e1f75_26 e = .yes ∧ e.record check_cad2e06e1f75_26.action = .yes ∧
      e.follows check_cad2e06e1f75_26.basis check_cad2e06e1f75_26.action = .yes :=
  recorded_iff check_cad2e06e1f75_26 e
example : tests check_cad2e06e1f75_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第七十七条（节选）　居（村）民委员会工作人员有上述行为的，按照有关规定执行。
明示办理依据和办理记录
-/
def check_60b93c32470a_77 : Rule :=
  ⟨"居（村）民委员会工作人员有上述行为的，", .standard, "按照有关规定", "执行"⟩
theorem rule_60b93c32470a_77 (e : Evidence) :
    review check_60b93c32470a_77 e = .recorded ↔ e.scope check_60b93c32470a_77.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_60b93c32470a_77 e = .yes ∧ e.record check_60b93c32470a_77.action = .yes ∧
      e.follows check_60b93c32470a_77.basis check_60b93c32470a_77.action = .yes :=
  recorded_iff check_60b93c32470a_77 e
example : tests check_60b93c32470a_77 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第五十七条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_1eeca84e8c15_57 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出地方性法规解释草案表决稿"⟩
theorem rule_1eeca84e8c15_57 (e : Evidence) :
    review check_1eeca84e8c15_57 e = .recorded ↔ e.scope check_1eeca84e8c15_57.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1eeca84e8c15_57 e = .yes ∧ e.record check_1eeca84e8c15_57.action = .yes ∧
      e.follows check_1eeca84e8c15_57.basis check_1eeca84e8c15_57.action = .yes :=
  recorded_iff check_1eeca84e8c15_57 e
example : tests check_1eeca84e8c15_57 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第六十七条（节选）　市人民政府规章的制定，依照《中华人民共和国立法法》、《规章制定程序条例》执行。
明示办理依据和办理记录
-/
def check_1eeca84e8c15_67 : Rule :=
  ⟨"市人民政府规章的制定，", .standard, "依照《中华人民共和国立法法》、《规章制定程序条例》", "执行"⟩
theorem rule_1eeca84e8c15_67 (e : Evidence) :
    review check_1eeca84e8c15_67 e = .recorded ↔ e.scope check_1eeca84e8c15_67.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1eeca84e8c15_67 e = .yes ∧ e.record check_1eeca84e8c15_67.action = .yes ∧
      e.follows check_1eeca84e8c15_67.basis check_1eeca84e8c15_67.action = .yes :=
  recorded_iff check_1eeca84e8c15_67 e
example : tests check_1eeca84e8c15_67 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第三十六条（节选）　县级以上人民政府及其城乡规划主管部门按照属地管理原则加强对城乡规划的监督检查。
明示办理依据和办理记录
-/
def check_b6e1b55a61ba_36 : Rule :=
  ⟨"县级以上人民政府及其城乡规划主管部门", .standard, "按照属地管理原则", "加强对城乡规划的监督检查"⟩
theorem rule_b6e1b55a61ba_36 (e : Evidence) :
    review check_b6e1b55a61ba_36 e = .recorded ↔ e.scope check_b6e1b55a61ba_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b6e1b55a61ba_36 e = .yes ∧ e.record check_b6e1b55a61ba_36.action = .yes ∧
      e.follows check_b6e1b55a61ba_36.basis check_b6e1b55a61ba_36.action = .yes :=
  recorded_iff check_b6e1b55a61ba_36 e
example : tests check_b6e1b55a61ba_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
