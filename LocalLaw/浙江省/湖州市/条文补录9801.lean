import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第三十一条（节选）　湖笔从业人员弄虚作假取得湖笔制作技艺传承人认定的，由市文化广电旅游主管部门取消认定。
办理事项与权限核对
-/
def check_c360b4b296aa_31 : Rule :=
  ⟨"湖笔从业人员弄虚作假取得湖笔制作技艺传承人认定的，", "市文化广电旅游主管部门", none, "取消认定", false⟩
theorem rule_c360b4b296aa_31 (e : Evidence) :
    review check_c360b4b296aa_31 e = seen check_c360b4b296aa_31 ↔
    e.scope check_c360b4b296aa_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c360b4b296aa_31.principal = .yes ∧ e.competent check_c360b4b296aa_31.principal check_c360b4b296aa_31.act = .yes ∧
    partnerStatus check_c360b4b296aa_31 e = .yes ∧ e.recorded check_c360b4b296aa_31.act = .yes :=
  seen_iff check_c360b4b296aa_31 e
example : tests check_c360b4b296aa_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
