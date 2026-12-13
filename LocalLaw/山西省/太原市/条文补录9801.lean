import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第十三条（节选）　管理单位不明确的城市桥梁，由所在地辖区人民政府负责管理，并向城市桥梁行政主管部门备案。
办理事项与权限核对
-/
def check_51625aff058f_13 : Rule :=
  ⟨"管理单位不明确的城市桥梁，", "所在地辖区人民政府", none, "负责管理，并向城市桥梁行政主管部门备案", false⟩
theorem rule_51625aff058f_13 (e : Evidence) :
    review check_51625aff058f_13 e = seen check_51625aff058f_13 ↔
    e.scope check_51625aff058f_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_51625aff058f_13.principal = .yes ∧ e.competent check_51625aff058f_13.principal check_51625aff058f_13.act = .yes ∧
    partnerStatus check_51625aff058f_13 e = .yes ∧ e.recorded check_51625aff058f_13.act = .yes :=
  seen_iff check_51625aff058f_13 e
example : tests check_51625aff058f_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第十二条（节选）　城乡结合部或者行政辖区的接壤地区责任不清的，以及对责任人的确定存在争议的，由市市容环境卫生主管部门予以确定。
办理事项与权限核对
-/
def check_978e1ca95937_12 : Rule :=
  ⟨"城乡结合部或者行政辖区的接壤地区责任不清的，以及对责任人的确定存在争议的，", "市市容环境卫生主管部门", none, "予以确定", false⟩
theorem rule_978e1ca95937_12 (e : Evidence) :
    review check_978e1ca95937_12 e = seen check_978e1ca95937_12 ↔
    e.scope check_978e1ca95937_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_978e1ca95937_12.principal = .yes ∧ e.competent check_978e1ca95937_12.principal check_978e1ca95937_12.act = .yes ∧
    partnerStatus check_978e1ca95937_12 e = .yes ∧ e.recorded check_978e1ca95937_12.act = .yes :=
  seen_iff check_978e1ca95937_12 e
example : tests check_978e1ca95937_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
