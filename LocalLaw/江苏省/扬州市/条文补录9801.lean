import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第六十四条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会会议的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
办理事项与权限核对
-/
def check_3416fc61315e_64 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，", "法制委员会", none, "根据常务委员会会议的审议意见进行审议、修改，提出地方性法规解释草案表决稿", false⟩
theorem rule_3416fc61315e_64 (e : Evidence) :
    review check_3416fc61315e_64 e = seen check_3416fc61315e_64 ↔
    e.scope check_3416fc61315e_64.context = .yes ∧ e.linked = .yes ∧
    e.actor check_3416fc61315e_64.principal = .yes ∧ e.competent check_3416fc61315e_64.principal check_3416fc61315e_64.act = .yes ∧
    partnerStatus check_3416fc61315e_64 e = .yes ∧ e.recorded check_3416fc61315e_64.act = .yes :=
  seen_iff check_3416fc61315e_64 e
example : tests check_3416fc61315e_64 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第十条（节选）　高邮湖控制线漫水闸、高邮河湖调度闸、瓜洲闸、泗源沟闸等闸站，由市水行政主管部门负责水情调度。
办理事项与权限核对
-/
def check_dbd6dfd775c8_10 : Rule :=
  ⟨"高邮湖控制线漫水闸、高邮河湖调度闸、瓜洲闸、泗源沟闸等闸站，", "市水行政主管部门", none, "负责水情调度", false⟩
theorem rule_dbd6dfd775c8_10 (e : Evidence) :
    review check_dbd6dfd775c8_10 e = seen check_dbd6dfd775c8_10 ↔
    e.scope check_dbd6dfd775c8_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_dbd6dfd775c8_10.principal = .yes ∧ e.competent check_dbd6dfd775c8_10.principal check_dbd6dfd775c8_10.act = .yes ∧
    partnerStatus check_dbd6dfd775c8_10 e = .yes ∧ e.recorded check_dbd6dfd775c8_10.act = .yes :=
  seen_iff check_dbd6dfd775c8_10 e
example : tests check_dbd6dfd775c8_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第二十四条（节选）　其他单位、区域、场所生活垃圾分类收集容器的配置和更新维护由管理责任人负责。
办理事项与权限核对
-/
def check_de53272b50a8_24 : Rule :=
  ⟨"其他单位、区域、场所生活垃圾分类收集容器的配置和更新维护", "管理责任人", none, "负责", false⟩
theorem rule_de53272b50a8_24 (e : Evidence) :
    review check_de53272b50a8_24 e = seen check_de53272b50a8_24 ↔
    e.scope check_de53272b50a8_24.context = .yes ∧ e.linked = .yes ∧
    e.actor check_de53272b50a8_24.principal = .yes ∧ e.competent check_de53272b50a8_24.principal check_de53272b50a8_24.act = .yes ∧
    partnerStatus check_de53272b50a8_24 e = .yes ∧ e.recorded check_de53272b50a8_24.act = .yes :=
  seen_iff check_de53272b50a8_24 e
example : tests check_de53272b50a8_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
