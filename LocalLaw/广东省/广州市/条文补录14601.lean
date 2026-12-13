import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州市南沙人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b69e3e61752
原文节选
第十六条（节选）　南沙区人民政府应当设立绿色通道，为本行政区域内单位和人才办理往来港澳商务签注、人才签注等提供便捷服务。
适用语境与履行义务
-/
def check_8a8bb6c8741e_16 : Rule :=
  ⟨"南沙区人民政府", "南沙区人民政府", "", "设立绿色通道，为本行政区域内单位和人才办理往来港澳商务签注、人才签注等提供便捷服务", .duty⟩
theorem rule_8a8bb6c8741e_16 (e : Evidence) :
    review check_8a8bb6c8741e_16 e = outcome check_8a8bb6c8741e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a8bb6c8741e_16.context = .yes ∧ e.party check_8a8bb6c8741e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a8bb6c8741e_16.action = .yes ∧ qualification check_8a8bb6c8741e_16 e = .yes :=
  review_iff check_8a8bb6c8741e_16 e
example : tests check_8a8bb6c8741e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第三十六条（节选）　符合担任人民陪审员条件的香港、澳门永久性居民中的中国公民可以经依法任命后，作为人民陪审员参与南沙新区涉港澳民商事案件的审理。
适用语境与选择办理
-/
def check_2779f59e98d6_36 : Rule :=
  ⟨"符合担任人民陪审员条件的香港、澳门永久性居民中的中国公民", "符合担任人民陪审员条件的香港、澳门永久性居民中的中国公民", "", "经依法任命后，作为人民陪审员参与南沙新区涉港澳民商事案件的审理", .choice⟩
theorem rule_2779f59e98d6_36 (e : Evidence) :
    review check_2779f59e98d6_36 e = outcome check_2779f59e98d6_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_2779f59e98d6_36.context = .yes ∧ e.party check_2779f59e98d6_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2779f59e98d6_36.action = .yes ∧ qualification check_2779f59e98d6_36 e = .yes :=
  review_iff check_2779f59e98d6_36 e
example : tests check_2779f59e98d6_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第七十六条（节选）　人力资源社会保障、民政部门应当建设社会保障信息平台，拓展社会保障数字化服务应用，推进社会保险待遇享受资格智能化识别及认证，推动电子社会保障卡在民生服务领域一卡通应用，应用数字化技术提高慈善、救助、福利、志愿服务等社会工作服务水平。
适用语境与履行义务
-/
def check_7fd2a85a6232_76 : Rule :=
  ⟨"人力资源社会保障、民政部门", "人力资源社会保障、民政部门", "", "建设社会保障信息平台，拓展社会保障数字化服务应用，推进社会保险待遇享受资格智能化识别及认证，推动电子社会保障卡在民生服务领域一卡通应用，应用数字化技术提高慈善、救助、福利、志愿服务等社会工作服务水平", .duty⟩
theorem rule_7fd2a85a6232_76 (e : Evidence) :
    review check_7fd2a85a6232_76 e = outcome check_7fd2a85a6232_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fd2a85a6232_76.context = .yes ∧ e.party check_7fd2a85a6232_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fd2a85a6232_76.action = .yes ∧ qualification check_7fd2a85a6232_76 e = .yes :=
  review_iff check_7fd2a85a6232_76 e
example : tests check_7fd2a85a6232_76 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第六十二条（节选）　林业、水务、海洋、生态环境等行政主管部门可以在其法定权限内，依法委托具备法定条件的管护责任单位实施本规定第五十五条、第五十六条、第五十七条规定的处罚。
适用语境与选择办理
-/
def check_67d15eb20b3b_62 : Rule :=
  ⟨"林业、水务、海洋、生态环境等行政主管部门", "林业、水务、海洋、生态环境等行政主管部门", "", "在其法定权限内，依法委托具备法定条件的管护责任单位实施本规定第五十五条、第五十六条、第五十七条规定的处罚", .choice⟩
theorem rule_67d15eb20b3b_62 (e : Evidence) :
    review check_67d15eb20b3b_62 e = outcome check_67d15eb20b3b_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_67d15eb20b3b_62.context = .yes ∧ e.party check_67d15eb20b3b_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67d15eb20b3b_62.action = .yes ∧ qualification check_67d15eb20b3b_62 e = .yes :=
  review_iff check_67d15eb20b3b_62 e
example : tests check_67d15eb20b3b_62 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第三十六条（节选）　市、区人民政府应当成立行政复议调解中心，负责办理行政复议案件过程中的行政争议调解工作。
适用语境与履行义务
-/
def check_ebb6bed89426_36 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "成立行政复议调解中心，负责办理行政复议案件过程中的行政争议调解工作", .duty⟩
theorem rule_ebb6bed89426_36 (e : Evidence) :
    review check_ebb6bed89426_36 e = outcome check_ebb6bed89426_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb6bed89426_36.context = .yes ∧ e.party check_ebb6bed89426_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb6bed89426_36.action = .yes ∧ qualification check_ebb6bed89426_36 e = .yes :=
  review_iff check_ebb6bed89426_36 e
example : tests check_ebb6bed89426_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第二十一条（节选）　行政机关、检察机关和审判机关应当通过全市统一的信息共享平台共享预防职务犯罪工作的相关信息。
适用语境与履行义务
-/
def check_d5f65e098446_21 : Rule :=
  ⟨"行政机关、检察机关和审判机关", "行政机关、检察机关和审判机关", "", "通过全市统一的信息共享平台共享预防职务犯罪工作的相关信息", .duty⟩
theorem rule_d5f65e098446_21 (e : Evidence) :
    review check_d5f65e098446_21 e = outcome check_d5f65e098446_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5f65e098446_21.context = .yes ∧ e.party check_d5f65e098446_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5f65e098446_21.action = .yes ∧ qualification check_d5f65e098446_21 e = .yes :=
  review_iff check_d5f65e098446_21 e
example : tests check_d5f65e098446_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
