import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第五十四条（节选）　县级以上人民政府市场监管、体育行政等部门按照职责对体育市场进行监督管理。
授权范围和办理记录
-/
def check_d998ad322815_54 : Rule :=
  ⟨"县级以上人民政府市场监管、体育行政等部门", .authorization, "按照职责", "对体育市场进行监督管理"⟩
theorem rule_d998ad322815_54 (e : Evidence) :
    review check_d998ad322815_54 e = .recorded ↔ e.scope check_d998ad322815_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d998ad322815_54 e = .yes ∧ e.record check_d998ad322815_54.action = .yes ∧
      e.follows check_d998ad322815_54.basis check_d998ad322815_54.action = .yes :=
  recorded_iff check_d998ad322815_54 e
example : tests check_d998ad322815_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第二十六条（节选）　宁夏商检机构接受对外贸易关系人的申请，依照有关法律、行政法规的规定，签发普惠制原产地证、一般原产地证。
明示办理依据和办理记录
-/
def check_f48e19602511_26 : Rule :=
  ⟨"宁夏商检机构接受对外贸易关系人的申请，", .standard, "依照有关法律、行政法规的规定", "签发普惠制原产地证、一般原产地证"⟩
theorem rule_f48e19602511_26 (e : Evidence) :
    review check_f48e19602511_26 e = .recorded ↔ e.scope check_f48e19602511_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f48e19602511_26 e = .yes ∧ e.record check_f48e19602511_26.action = .yes ∧
      e.follows check_f48e19602511_26.basis check_f48e19602511_26.action = .yes :=
  recorded_iff check_f48e19602511_26 e
example : tests check_f48e19602511_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
