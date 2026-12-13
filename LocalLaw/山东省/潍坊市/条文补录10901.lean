import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第二十条（节选）　省级以上热线事项或者其他相关事项办理时限按照相应规定执行。
明示办理依据和办理记录
-/
def check_fd39b590c43e_20 : Rule :=
  ⟨"省级以上热线事项或者其他相关事项办理时限", .standard, "按照相应规定", "执行"⟩
theorem rule_fd39b590c43e_20 (e : Evidence) :
    review check_fd39b590c43e_20 e = .recorded ↔ e.scope check_fd39b590c43e_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fd39b590c43e_20 e = .yes ∧ e.record check_fd39b590c43e_20.action = .yes ∧
      e.follows check_fd39b590c43e_20.basis check_fd39b590c43e_20.action = .yes :=
  recorded_iff check_fd39b590c43e_20 e
example : tests check_fd39b590c43e_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第五十三条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和地方立法工作的意见。
所据情况和办理记录
-/
def check_644c50a64345_53 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和地方立法工作的意见"⟩
theorem rule_644c50a64345_53 (e : Evidence) :
    review check_644c50a64345_53 e = .recorded ↔ e.scope check_644c50a64345_53.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_644c50a64345_53 e = .yes ∧ e.record check_644c50a64345_53.action = .yes ∧
      e.follows check_644c50a64345_53.basis check_644c50a64345_53.action = .yes :=
  recorded_iff check_644c50a64345_53 e
example : tests check_644c50a64345_53 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第三条（节选）　海岸带的具体界线范围由市人民政府依据海岸带保护治理与开发利用的实际情况划定，在全市海岸带保护专项规划中予以明确，并向社会公布。
所据情况和办理记录
-/
def check_52b38420a9d9_3 : Rule :=
  ⟨"海岸带的具体界线范围由市人民政府", .circumstance, "依据海岸带保护治理与开发利用的实际情况", "划定，在全市海岸带保护专项规划中予以明确，并向社会公布"⟩
theorem rule_52b38420a9d9_3 (e : Evidence) :
    review check_52b38420a9d9_3 e = .recorded ↔ e.scope check_52b38420a9d9_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_52b38420a9d9_3 e = .yes ∧ e.record check_52b38420a9d9_3.action = .yes ∧
      e.follows check_52b38420a9d9_3.basis check_52b38420a9d9_3.action = .yes :=
  recorded_iff check_52b38420a9d9_3 e
example : tests check_52b38420a9d9_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第二十条（节选）　（三）运行和维护管理单位不明确的，按照谁使用、谁维护的原则确定。
明示办理依据和办理记录
-/
def check_4d56495935c9_20 : Rule :=
  ⟨"（三）运行和维护管理单位不明确的，", .standard, "按照谁使用、谁维护的原则", "确定"⟩
theorem rule_4d56495935c9_20 (e : Evidence) :
    review check_4d56495935c9_20 e = .recorded ↔ e.scope check_4d56495935c9_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4d56495935c9_20 e = .yes ∧ e.record check_4d56495935c9_20.action = .yes ∧
      e.follows check_4d56495935c9_20.basis check_4d56495935c9_20.action = .yes :=
  recorded_iff check_4d56495935c9_20 e
example : tests check_4d56495935c9_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
