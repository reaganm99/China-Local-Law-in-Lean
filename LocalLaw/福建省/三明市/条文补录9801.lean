import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第八条（节选）　万寿岩遗址保护范围和建设控制地带的界线根据万寿岩遗址保护规划确定，由市人民政府设立保护标志和界桩，并向社会公告四至范围和坐标。
办理事项与权限核对
-/
def check_c289e5bf08d1_8 : Rule :=
  ⟨"万寿岩遗址保护范围和建设控制地带的界线根据万寿岩遗址保护规划确定，", "市人民政府", none, "设立保护标志和界桩，并向社会公告四至范围和坐标", false⟩
theorem rule_c289e5bf08d1_8 (e : Evidence) :
    review check_c289e5bf08d1_8 e = seen check_c289e5bf08d1_8 ↔
    e.scope check_c289e5bf08d1_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c289e5bf08d1_8.principal = .yes ∧ e.competent check_c289e5bf08d1_8.principal check_c289e5bf08d1_8.act = .yes ∧
    partnerStatus check_c289e5bf08d1_8 e = .yes ∧ e.recorded check_c289e5bf08d1_8.act = .yes :=
  seen_iff check_c289e5bf08d1_8 e
example : tests check_c289e5bf08d1_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第三十三条（节选）　常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会的审议意见报告或者常务委员会有关工作机构的初步审查报告，由分组会议进行审议。
办理事项与权限核对
-/
def check_098a6b3f1848_33 : Rule :=
  ⟨"常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会的审议意见报告或者常务委员会有关工作机构的初步审查报告，", "分组会议", none, "进行审议", false⟩
theorem rule_098a6b3f1848_33 (e : Evidence) :
    review check_098a6b3f1848_33 e = seen check_098a6b3f1848_33 ↔
    e.scope check_098a6b3f1848_33.context = .yes ∧ e.linked = .yes ∧
    e.actor check_098a6b3f1848_33.principal = .yes ∧ e.competent check_098a6b3f1848_33.principal check_098a6b3f1848_33.act = .yes ∧
    partnerStatus check_098a6b3f1848_33 e = .yes ∧ e.recorded check_098a6b3f1848_33.act = .yes :=
  seen_iff check_098a6b3f1848_33 e
example : tests check_098a6b3f1848_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
