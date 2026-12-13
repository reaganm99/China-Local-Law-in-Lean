import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第三十一条（节选）　社会服务的具体实施办法，由市人民政府制定。
办理事项与权限核对
-/
def check_35ace803d647_31 : Rule :=
  ⟨"社会服务的具体实施办法，", "市人民政府", none, "制定", false⟩
theorem rule_35ace803d647_31 (e : Evidence) :
    review check_35ace803d647_31 e = seen check_35ace803d647_31 ↔
    e.scope check_35ace803d647_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_35ace803d647_31.principal = .yes ∧ e.competent check_35ace803d647_31.principal check_35ace803d647_31.act = .yes ∧
    partnerStatus check_35ace803d647_31 e = .yes ∧ e.recorded check_35ace803d647_31.act = .yes :=
  seen_iff check_35ace803d647_31 e
example : tests check_35ace803d647_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第四十六条（节选）　已按照约定交付业主的物业，物业服务费由业主承担。
办理事项与权限核对
-/
def check_f8d46ccd85fa_46 : Rule :=
  ⟨"已按照约定交付业主的物业，物业服务费", "业主", none, "承担", false⟩
theorem rule_f8d46ccd85fa_46 (e : Evidence) :
    review check_f8d46ccd85fa_46 e = seen check_f8d46ccd85fa_46 ↔
    e.scope check_f8d46ccd85fa_46.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f8d46ccd85fa_46.principal = .yes ∧ e.competent check_f8d46ccd85fa_46.principal check_f8d46ccd85fa_46.act = .yes ∧
    partnerStatus check_f8d46ccd85fa_46 e = .yes ∧ e.recorded check_f8d46ccd85fa_46.act = .yes :=
  seen_iff check_f8d46ccd85fa_46 e
example : tests check_f8d46ccd85fa_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
