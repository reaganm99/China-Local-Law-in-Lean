import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文节选
第十一条（节选）　纳入六枝河保护范围的河道，已完成河道划界的，按照划定的范围进行保护及管理。
明示办理依据和办理记录
-/
def check_e150380bf383_11 : Rule :=
  ⟨"纳入六枝河保护范围的河道，已完成河道划界的，", .standard, "按照划定的范围", "进行保护及管理"⟩
theorem rule_e150380bf383_11 (e : Evidence) :
    review check_e150380bf383_11 e = .recorded ↔ e.scope check_e150380bf383_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e150380bf383_11 e = .yes ∧ e.record check_e150380bf383_11.action = .yes ∧
      e.follows check_e150380bf383_11.basis check_e150380bf383_11.action = .yes :=
  recorded_iff check_e150380bf383_11 e
example : tests check_e150380bf383_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第五十七条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_d653614b330a_57 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_d653614b330a_57 (e : Evidence) :
    review check_d653614b330a_57 e = .recorded ↔ e.scope check_d653614b330a_57.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d653614b330a_57 e = .yes ∧ e.record check_d653614b330a_57.action = .yes ∧
      e.follows check_d653614b330a_57.basis check_d653614b330a_57.action = .yes :=
  recorded_iff check_d653614b330a_57 e
example : tests check_d653614b330a_57 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第五十九条（节选）　对地方性法规、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_d653614b330a_59 : Rule :=
  ⟨"对地方性法规、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_d653614b330a_59 (e : Evidence) :
    review check_d653614b330a_59 e = .recorded ↔ e.scope check_d653614b330a_59.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d653614b330a_59 e = .yes ∧ e.record check_d653614b330a_59.action = .yes ∧
      e.follows check_d653614b330a_59.basis check_d653614b330a_59.action = .yes :=
  recorded_iff check_d653614b330a_59 e
example : tests check_d653614b330a_59 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第三十一条（节选）　其他支流滨河绿地保护与管理范围按照城市相关规划划定的绿带范围确定。
明示办理依据和办理记录
-/
def check_39885dfe01e3_31 : Rule :=
  ⟨"其他支流滨河绿地保护与管理范围", .standard, "按照城市相关规划划定的绿带范围", "确定"⟩
theorem rule_39885dfe01e3_31 (e : Evidence) :
    review check_39885dfe01e3_31 e = .recorded ↔ e.scope check_39885dfe01e3_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_39885dfe01e3_31 e = .yes ∧ e.record check_39885dfe01e3_31.action = .yes ∧
      e.follows check_39885dfe01e3_31.basis check_39885dfe01e3_31.action = .yes :=
  recorded_iff check_39885dfe01e3_31 e
example : tests check_39885dfe01e3_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
