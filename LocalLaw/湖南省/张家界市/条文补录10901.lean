import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第二十一条（节选）　收费管理按照价格主管部门制定的停车服务收费相关政策执行。
明示办理依据和办理记录
-/
def check_ccf69c6c2aaf_21 : Rule :=
  ⟨"收费管理", .standard, "按照价格主管部门制定的停车服务收费相关政策", "执行"⟩
theorem rule_ccf69c6c2aaf_21 (e : Evidence) :
    review check_ccf69c6c2aaf_21 e = .recorded ↔ e.scope check_ccf69c6c2aaf_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ccf69c6c2aaf_21 e = .yes ∧ e.record check_ccf69c6c2aaf_21.action = .yes ∧
      e.follows check_ccf69c6c2aaf_21.basis check_ccf69c6c2aaf_21.action = .yes :=
  recorded_iff check_ccf69c6c2aaf_21 e
example : tests check_ccf69c6c2aaf_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
