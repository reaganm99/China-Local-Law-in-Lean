import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第三十三条（节选）　市场管理费由工商行政管理部门对进入市场交易的经营者按照规定的范围和标准收取，并出具财政部门统一监制的专用票据。
办理事项与权限核对
-/
def check_301cf70e3713_33 : Rule :=
  ⟨"市场管理费", "工商行政管理部门对进入市场交易的经营者", none, "按照规定的范围和标准收取，并出具财政部门统一监制的专用票据", false⟩
theorem rule_301cf70e3713_33 (e : Evidence) :
    review check_301cf70e3713_33 e = seen check_301cf70e3713_33 ↔
    e.scope check_301cf70e3713_33.context = .yes ∧ e.linked = .yes ∧
    e.actor check_301cf70e3713_33.principal = .yes ∧ e.competent check_301cf70e3713_33.principal check_301cf70e3713_33.act = .yes ∧
    partnerStatus check_301cf70e3713_33 e = .yes ∧ e.recorded check_301cf70e3713_33.act = .yes :=
  seen_iff check_301cf70e3713_33 e
example : tests check_301cf70e3713_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第十八条（节选）　房地产权属证书、登记证明由市政府统一制作。
办理事项与权限核对
-/
def check_449cd5692bdf_18 : Rule :=
  ⟨"房地产权属证书、登记证明", "市政府", none, "统一制作", false⟩
theorem rule_449cd5692bdf_18 (e : Evidence) :
    review check_449cd5692bdf_18 e = seen check_449cd5692bdf_18 ↔
    e.scope check_449cd5692bdf_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_449cd5692bdf_18.principal = .yes ∧ e.competent check_449cd5692bdf_18.principal check_449cd5692bdf_18.act = .yes ∧
    partnerStatus check_449cd5692bdf_18 e = .yes ∧ e.recorded check_449cd5692bdf_18.act = .yes :=
  seen_iff check_449cd5692bdf_18 e
example : tests check_449cd5692bdf_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第十条（节选）　珠海港港口总体规划和各港区规划由规划主管部门及港口主管部门按照各自的职能监督实施。
办理事项与权限核对
-/
def check_4ad8bd349c7e_10 : Rule :=
  ⟨"珠海港港口总体规划和各港区规划", "规划主管部门及港口主管部门", none, "按照各自的职能监督实施", false⟩
theorem rule_4ad8bd349c7e_10 (e : Evidence) :
    review check_4ad8bd349c7e_10 e = seen check_4ad8bd349c7e_10 ↔
    e.scope check_4ad8bd349c7e_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4ad8bd349c7e_10.principal = .yes ∧ e.competent check_4ad8bd349c7e_10.principal check_4ad8bd349c7e_10.act = .yes ∧
    partnerStatus check_4ad8bd349c7e_10 e = .yes ∧ e.recorded check_4ad8bd349c7e_10.act = .yes :=
  seen_iff check_4ad8bd349c7e_10 e
example : tests check_4ad8bd349c7e_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
