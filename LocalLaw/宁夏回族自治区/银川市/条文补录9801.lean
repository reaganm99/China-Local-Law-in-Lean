import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第二十五条（节选）　常务委员会工作机构研究拟定法规解释草案，由主任会议提请常务委员会会议审议。
办理事项与权限核对
-/
def check_008ac7551bd8_25 : Rule :=
  ⟨"常务委员会工作机构研究拟定法规解释草案，", "主任会议", none, "提请常务委员会会议审议", false⟩
theorem rule_008ac7551bd8_25 (e : Evidence) :
    review check_008ac7551bd8_25 e = seen check_008ac7551bd8_25 ↔
    e.scope check_008ac7551bd8_25.context = .yes ∧ e.linked = .yes ∧
    e.actor check_008ac7551bd8_25.principal = .yes ∧ e.competent check_008ac7551bd8_25.principal check_008ac7551bd8_25.act = .yes ∧
    partnerStatus check_008ac7551bd8_25 e = .yes ∧ e.recorded check_008ac7551bd8_25.act = .yes :=
  seen_iff check_008ac7551bd8_25 e
example : tests check_008ac7551bd8_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第三条（节选）　开发区产业重点发展项目目录由开发区管委会制定并公布。
办理事项与权限核对
-/
def check_d8d1d272783e_3 : Rule :=
  ⟨"开发区产业重点发展项目目录", "开发区管委会", none, "制定并公布", false⟩
theorem rule_d8d1d272783e_3 (e : Evidence) :
    review check_d8d1d272783e_3 e = seen check_d8d1d272783e_3 ↔
    e.scope check_d8d1d272783e_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d8d1d272783e_3.principal = .yes ∧ e.competent check_d8d1d272783e_3.principal check_d8d1d272783e_3.act = .yes ∧
    partnerStatus check_d8d1d272783e_3 e = .yes ∧ e.recorded check_d8d1d272783e_3.act = .yes :=
  seen_iff check_d8d1d272783e_3 e
example : tests check_d8d1d272783e_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
