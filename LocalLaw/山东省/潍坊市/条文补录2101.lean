import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第三十六条（节选）　市、县（市、区）人民政府可以邀请人大代表、政协委员、民主党派成员、无党派人士、专家学者、企业家代表、媒体记者、行业协会商会负责人和群众代表担任社会监督员，对优化营商环境工作进行常态化监督。
许可条件与完整事项
-/
def check_a219ed69cdee_36 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .none, "邀请人大代表、政协委员、民主党派成员、无党派人士、专家学者、企业家代表、媒体记者、行业协会商会负责人和群众代表担任社会监督员，对优化营商环境工作进行常态化监督"⟩
theorem rule_a219ed69cdee_36 (e : Evidence) :
    review check_a219ed69cdee_36 e = .allowed ↔ established check_a219ed69cdee_36 e :=
  established_iff check_a219ed69cdee_36 e
example : tests check_a219ed69cdee_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第七条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
许可条件与完整事项
-/
def check_644c50a64345_7 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据本市的具体情况和实际需要", none, .none, "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_644c50a64345_7 (e : Evidence) :
    review check_644c50a64345_7 e = .allowed ↔ established check_644c50a64345_7 e :=
  established_iff check_644c50a64345_7 e
example : tests check_644c50a64345_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第十五条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_644c50a64345_15 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_644c50a64345_15 (e : Evidence) :
    review check_644c50a64345_15 e = .allowed ↔ established check_644c50a64345_15 e :=
  established_iff check_644c50a64345_15 e
example : tests check_644c50a64345_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第二十九条（节选）　有关的专门委员会审议地方性法规案时，可以邀请法制委员会和其他有关的专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_644c50a64345_29 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请法制委员会和其他有关的专门委员会的成员列席会议，发表意见"⟩
theorem rule_644c50a64345_29 (e : Evidence) :
    review check_644c50a64345_29 e = .allowed ↔ established check_644c50a64345_29 e :=
  established_iff check_644c50a64345_29 e
example : tests check_644c50a64345_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第八条（节选）　市人民政府可以结合实际需要，科学编制本市海洋牧场发展规划。
许可条件与依据
-/
def check_ffb29b320ede_8 : Rule := ⟨.may, none, some "市人民政府", .basis "结合实际需要", "科学编制本市海洋牧场发展规划"⟩
theorem rule_ffb29b320ede_8 (e : Evidence) :
    review check_ffb29b320ede_8 e = .allowed ↔ established check_ffb29b320ede_8 e :=
  established_iff check_ffb29b320ede_8 e
example : tests check_ffb29b320ede_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第九条（节选）　市人民政府经依法批准，可以组织市住房城乡建设、自然资源和规划、城市管理、水行政、生态环境等部门依法制定海绵城市建设的技术规范和标准。
许可条件与完整事项
-/
def check_4d56495935c9_9 : Rule := ⟨.may, some "市人民政府经依法批准", none, .none, "组织市住房城乡建设、自然资源和规划、城市管理、水行政、生态环境等部门依法制定海绵城市建设的技术规范和标准"⟩
theorem rule_4d56495935c9_9 (e : Evidence) :
    review check_4d56495935c9_9 e = .allowed ↔ established check_4d56495935c9_9 e :=
  established_iff check_4d56495935c9_9 e
example : tests check_4d56495935c9_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第十四条（节选）　市、县（市、区）人民政府可以根据不可移动红色文化资源保护的需要，对保护范围和建设控制地带内的房屋、林木等依法进行征收，按照规定给予补偿。
许可条件与依据
-/
def check_0aed0c475d80_14 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .basis "根据不可移动红色文化资源保护的需要", "对保护范围和建设控制地带内的房屋、林木等依法进行征收，按照规定给予补偿"⟩
theorem rule_0aed0c475d80_14 (e : Evidence) :
    review check_0aed0c475d80_14 e = .allowed ↔ established check_0aed0c475d80_14 e :=
  established_iff check_0aed0c475d80_14 e
example : tests check_0aed0c475d80_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
