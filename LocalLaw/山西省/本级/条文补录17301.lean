import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第二条（节选）　本办法所称科学技术普及（以下简称科普）是指以公众易于理解、接受和参与的方式，普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神、提高科学素质的活动。
地方用语在完整释义下的个案归类
-/
def check_af2c12cd3728_2 : Rule :=
  ⟨"科学技术普及（以下简称科普）", "以公众易于理解、接受和参与的方式，普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神、提高科学素质的活动"⟩
theorem rule_af2c12cd3728_2 (e : Review) :
    assess check_af2c12cd3728_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_af2c12cd3728_2.term = .yes ∧
      ((e.description check_af2c12cd3728_2.meaning = .yes ∧ e.usage check_af2c12cd3728_2.term = .no) ∨
       (e.description check_af2c12cd3728_2.meaning = .no ∧ e.usage check_af2c12cd3728_2.term = .yes)) :=
  conflict_iff check_af2c12cd3728_2 e
example : tests check_af2c12cd3728_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第二条（节选）　本条例所称抗旱，是指动员组织社会力量，采取工程措施或者其他措施，预防和减轻因干旱灾害引起的对生活、生产和生态造成影响的活动。
地方用语在完整释义下的个案归类
-/
def check_8f1c61244536_2 : Rule :=
  ⟨"抗旱", "动员组织社会力量，采取工程措施或者其他措施，预防和减轻因干旱灾害引起的对生活、生产和生态造成影响的活动"⟩
theorem rule_8f1c61244536_2 (e : Review) :
    assess check_8f1c61244536_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8f1c61244536_2.term = .yes ∧
      ((e.description check_8f1c61244536_2.meaning = .yes ∧ e.usage check_8f1c61244536_2.term = .no) ∨
       (e.description check_8f1c61244536_2.meaning = .no ∧ e.usage check_8f1c61244536_2.term = .yes)) :=
  conflict_iff check_8f1c61244536_2 e
example : tests check_8f1c61244536_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第三条（节选）　本条例所称清真食品，是指按照回族、维吾尔族、哈萨克族、东乡族、柯尔克孜族、撒拉族、塔吉克族、乌兹别克族、保安族、塔塔尔族等少数民族（以下简称具有清真饮食习惯的少数民族）的饮食习惯，生产、储藏、运输和销售的食品。
地方用语在完整释义下的个案归类
-/
def check_81b35950058a_3 : Rule :=
  ⟨"清真食品", "按照回族、维吾尔族、哈萨克族、东乡族、柯尔克孜族、撒拉族、塔吉克族、乌兹别克族、保安族、塔塔尔族等少数民族（以下简称具有清真饮食习惯的少数民族）的饮食习惯，生产、储藏、运输和销售的食品"⟩
theorem rule_81b35950058a_3 (e : Review) :
    assess check_81b35950058a_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_81b35950058a_3.term = .yes ∧
      ((e.description check_81b35950058a_3.meaning = .yes ∧ e.usage check_81b35950058a_3.term = .no) ∨
       (e.description check_81b35950058a_3.meaning = .no ∧ e.usage check_81b35950058a_3.term = .yes)) :=
  conflict_iff check_81b35950058a_3 e
example : tests check_81b35950058a_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第二条（节选）　本条例所称见义勇为人员，是指非因法定职责，为保护国家利益、公共利益或者他人的人身、财产安全，挺身而出同违法犯罪行为作斗争和抢险、救灾、救人，事迹突出的人员。
地方用语在完整释义下的个案归类
-/
def check_bc1593e02c5e_2 : Rule :=
  ⟨"见义勇为人员", "非因法定职责，为保护国家利益、公共利益或者他人的人身、财产安全，挺身而出同违法犯罪行为作斗争和抢险、救灾、救人，事迹突出的人员"⟩
theorem rule_bc1593e02c5e_2 (e : Review) :
    assess check_bc1593e02c5e_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bc1593e02c5e_2.term = .yes ∧
      ((e.description check_bc1593e02c5e_2.meaning = .yes ∧ e.usage check_bc1593e02c5e_2.term = .no) ∨
       (e.description check_bc1593e02c5e_2.meaning = .no ∧ e.usage check_bc1593e02c5e_2.term = .yes)) :=
  conflict_iff check_bc1593e02c5e_2 e
example : tests check_bc1593e02c5e_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
