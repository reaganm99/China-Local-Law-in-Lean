import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第十六条（节选）　新建中小学校、幼儿园生均用地面积按照不低于国家、省制定的标准执行，并进行弹性规划设计以满足人口动态变化需求。
明示办理依据和办理记录
-/
def check_0262f14c67f1_16 : Rule :=
  ⟨"新建中小学校、幼儿园生均用地面积", .standard, "按照不低于国家、省制定的标准", "执行，并进行弹性规划设计以满足人口动态变化需求"⟩
theorem rule_0262f14c67f1_16 (e : Evidence) :
    review check_0262f14c67f1_16 e = .recorded ↔ e.scope check_0262f14c67f1_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0262f14c67f1_16 e = .yes ∧ e.record check_0262f14c67f1_16.action = .yes ∧
      e.follows check_0262f14c67f1_16.basis check_0262f14c67f1_16.action = .yes :=
  recorded_iff check_0262f14c67f1_16 e
example : tests check_0262f14c67f1_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第五十七条（节选）　对地方性法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_ff67299ea24b_57 : Rule :=
  ⟨"对地方性法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_ff67299ea24b_57 (e : Evidence) :
    review check_ff67299ea24b_57 e = .recorded ↔ e.scope check_ff67299ea24b_57.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ff67299ea24b_57 e = .yes ∧ e.record check_ff67299ea24b_57.action = .yes ∧
      e.follows check_ff67299ea24b_57.basis check_ff67299ea24b_57.action = .yes :=
  recorded_iff check_ff67299ea24b_57 e
example : tests check_ff67299ea24b_57 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第五十九条（节选）　市人民代表大会及其常务委员会修改、废止法规，依照山西省地方立法条例第六章和本条例规定的程序报请批准。
明示办理依据和办理记录
-/
def check_ff67299ea24b_59 : Rule :=
  ⟨"市人民代表大会及其常务委员会修改、废止法规，", .standard, "依照山西省地方立法条例第六章和本条例规定的程序", "报请批准"⟩
theorem rule_ff67299ea24b_59 (e : Evidence) :
    review check_ff67299ea24b_59 e = .recorded ↔ e.scope check_ff67299ea24b_59.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ff67299ea24b_59 e = .yes ∧ e.record check_ff67299ea24b_59.action = .yes ∧
      e.follows check_ff67299ea24b_59.basis check_ff67299ea24b_59.action = .yes :=
  recorded_iff check_ff67299ea24b_59 e
example : tests check_ff67299ea24b_59 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第六十七条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_ff67299ea24b_67 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_ff67299ea24b_67 (e : Evidence) :
    review check_ff67299ea24b_67 e = .recorded ↔ e.scope check_ff67299ea24b_67.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ff67299ea24b_67 e = .yes ∧ e.record check_ff67299ea24b_67.action = .yes ∧
      e.follows check_ff67299ea24b_67.basis check_ff67299ea24b_67.action = .yes :=
  recorded_iff check_ff67299ea24b_67 e
example : tests check_ff67299ea24b_67 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第十条（节选）　漳泽湖保护区天际线管控范围内建筑高度按照漳泽湖生态保护与修复规划的有关规定执行。
明示办理依据和办理记录
-/
def check_a782ba9ca328_10 : Rule :=
  ⟨"漳泽湖保护区天际线管控范围内建筑高度", .standard, "按照漳泽湖生态保护与修复规划的有关规定", "执行"⟩
theorem rule_a782ba9ca328_10 (e : Evidence) :
    review check_a782ba9ca328_10 e = .recorded ↔ e.scope check_a782ba9ca328_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a782ba9ca328_10 e = .yes ∧ e.record check_a782ba9ca328_10.action = .yes ∧
      e.follows check_a782ba9ca328_10.basis check_a782ba9ca328_10.action = .yes :=
  recorded_iff check_a782ba9ca328_10 e
example : tests check_a782ba9ca328_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第八条（节选）　国家工作人员依法履行职责、执行公务表现突出的，按照国家有关规定给予表彰和奖励。
明示办理依据和办理记录
-/
def check_510a1c28f8af_8 : Rule :=
  ⟨"国家工作人员依法履行职责、执行公务表现突出的，", .standard, "按照国家有关规定", "给予表彰和奖励"⟩
theorem rule_510a1c28f8af_8 (e : Evidence) :
    review check_510a1c28f8af_8 e = .recorded ↔ e.scope check_510a1c28f8af_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_510a1c28f8af_8 e = .yes ∧ e.record check_510a1c28f8af_8.action = .yes ∧
      e.follows check_510a1c28f8af_8.basis check_510a1c28f8af_8.action = .yes :=
  recorded_iff check_510a1c28f8af_8 e
example : tests check_510a1c28f8af_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
