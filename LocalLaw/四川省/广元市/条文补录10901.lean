import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第五条（节选）　市人民代表大会及其常务委员会根据广元市的具体情况和实际需要，对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
所据情况和办理记录
-/
def check_b6c931c2d55c_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .circumstance, "根据广元市的具体情况和实际需要", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_b6c931c2d55c_5 (e : Evidence) :
    review check_b6c931c2d55c_5 e = .recorded ↔ e.scope check_b6c931c2d55c_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b6c931c2d55c_5 e = .yes ∧ e.record check_b6c931c2d55c_5.action = .yes ∧
      e.follows check_b6c931c2d55c_5.basis check_b6c931c2d55c_5.action = .yes :=
  recorded_iff check_b6c931c2d55c_5 e
example : tests check_b6c931c2d55c_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第五十五条（节选）　市人民代表大会常务委员会对市人民政府规章的备案审查依照《四川省各级人民代表大会常务委员会规范性文件备案审查条例》处理。
明示办理依据和办理记录
-/
def check_b6c931c2d55c_55 : Rule :=
  ⟨"市人民代表大会常务委员会对市人民政府规章的备案审查", .standard, "依照《四川省各级人民代表大会常务委员会规范性文件备案审查条例》", "处理"⟩
theorem rule_b6c931c2d55c_55 (e : Evidence) :
    review check_b6c931c2d55c_55 e = .recorded ↔ e.scope check_b6c931c2d55c_55.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b6c931c2d55c_55 e = .yes ∧ e.record check_b6c931c2d55c_55.action = .yes ∧
      e.follows check_b6c931c2d55c_55.basis check_b6c931c2d55c_55.action = .yes :=
  recorded_iff check_b6c931c2d55c_55 e
example : tests check_b6c931c2d55c_55 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第五十七条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_b6c931c2d55c_57 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_b6c931c2d55c_57 (e : Evidence) :
    review check_b6c931c2d55c_57 e = .recorded ↔ e.scope check_b6c931c2d55c_57.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b6c931c2d55c_57 e = .yes ∧ e.record check_b6c931c2d55c_57.action = .yes ∧
      e.follows check_b6c931c2d55c_57.basis check_b6c931c2d55c_57.action = .yes :=
  recorded_iff check_b6c931c2d55c_57 e
example : tests check_b6c931c2d55c_57 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第十一条（节选）　新建、改建、扩建的建设项目绿地率依法按照国家、省的规定和标准执行。
明示办理依据和办理记录
-/
def check_861956b7227f_11 : Rule :=
  ⟨"新建、改建、扩建的建设项目绿地率依法", .standard, "按照国家、省的规定和标准", "执行"⟩
theorem rule_861956b7227f_11 (e : Evidence) :
    review check_861956b7227f_11 e = .recorded ↔ e.scope check_861956b7227f_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_861956b7227f_11 e = .yes ∧ e.record check_861956b7227f_11.action = .yes ∧
      e.follows check_861956b7227f_11.basis check_861956b7227f_11.action = .yes :=
  recorded_iff check_861956b7227f_11 e
example : tests check_861956b7227f_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
