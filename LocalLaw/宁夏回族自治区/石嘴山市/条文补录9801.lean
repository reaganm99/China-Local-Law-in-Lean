import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第十四条（节选）　对于不可移动的工业遗产等集中成片、工业风貌保存完整，具有一定规模、能反映出某一历史时期或者某种产业类型的典型风貌特色、有较高历史价值的区域，可以由市人民政府依法进行区域性整体保护与利用。
可选办理事项与权限核对
-/
def check_5d52a1278cf9_14 : Rule :=
  ⟨"对于不可移动的工业遗产等集中成片、工业风貌保存完整，具有一定规模、能反映出某一历史时期或者某种产业类型的典型风貌特色、有较高历史价值的区域，可以", "市人民政府", none, "依法进行区域性整体保护与利用", true⟩
theorem rule_5d52a1278cf9_14 (e : Evidence) :
    review check_5d52a1278cf9_14 e = seen check_5d52a1278cf9_14 ↔
    e.scope check_5d52a1278cf9_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5d52a1278cf9_14.principal = .yes ∧ e.competent check_5d52a1278cf9_14.principal check_5d52a1278cf9_14.act = .yes ∧
    partnerStatus check_5d52a1278cf9_14 e = .yes ∧ e.recorded check_5d52a1278cf9_14.act = .yes :=
  seen_iff check_5d52a1278cf9_14 e
example : tests check_5d52a1278cf9_14 =
    [.optionUsed, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .optionUsed, .optionUsed, .optionNotUsed, .pending] := by rfl

end LocalLaw.Supplement
