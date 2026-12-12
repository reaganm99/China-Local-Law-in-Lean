import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第八条（节选）　市、县（市）人民政府每届任期内应当组织开展历史建筑普查工作和检查、评估工作,并将普查和检查、评估情况向本级人民代表大会常务委员会报告。
并列行为核对
-/
def check_7f35c026810a_8 : Rule := ⟨"市、县（市）人民政府每届任期内", "组织开展历史建筑普查工作和检查、评估工作,", .none, "将普查和检查、评估情况向本级人民代表大会常务委员会报告"⟩
theorem rule_7f35c026810a_8 (e : Evidence) :
    review check_7f35c026810a_8 e = .met ↔ fulfilled check_7f35c026810a_8 e :=
  met_iff check_7f35c026810a_8 e
example : tests check_7f35c026810a_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第十一条（节选）　市、县（市）人民政府住房和城乡建设主管部门应当会同同级文化、自然资源主管部门,编制包含历史建筑保护范围、维护修缮要求等内容的历史建筑保护图则，向社会公示征求意见后，报本级人民政府批准并予以公布。
并列行为核对
-/
def check_7f35c026810a_11 : Rule := ⟨"市、县（市）人民政府住房和城乡建设主管部门", "会同同级文化、自然资源主管部门,编制包含历史建筑保护范围、维护修缮要求等内容的历史建筑保护图则，向社会公示征求意见后，报本级人民政府批准", .none, "予以公布"⟩
theorem rule_7f35c026810a_11 (e : Evidence) :
    review check_7f35c026810a_11 e = .met ↔ fulfilled check_7f35c026810a_11 e :=
  met_iff check_7f35c026810a_11 e
example : tests check_7f35c026810a_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第九条（节选）　产生工业固体废物的单位委托他人运输、利用、处置工业固体废物的，应当对受托方的主体资格和技术能力进行核实，依法签订书面合同，并在合同中约定污染防治要求。
并列行为核对
-/
def check_d6def982a399_9 : Rule := ⟨"产生工业固体废物的单位委托他人运输、利用、处置工业固体废物的，", "对受托方的主体资格和技术能力进行核实，依法签订书面合同", .none, "在合同中约定污染防治要求"⟩
theorem rule_d6def982a399_9 (e : Evidence) :
    review check_d6def982a399_9 e = .met ↔ fulfilled check_d6def982a399_9 e :=
  met_iff check_d6def982a399_9 e
example : tests check_d6def982a399_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第三十七条（节选）　施工产生的建筑垃圾应当定点堆放，及时清运并按照规定地点倾倒，
并列行为核对
-/
def check_61f000019b6e_37 : Rule := ⟨"施工产生的建筑垃圾", "定点堆放，及时清运", .none, "按照规定地点倾倒"⟩
theorem rule_61f000019b6e_37 (e : Evidence) :
    review check_61f000019b6e_37 e = .met ↔ fulfilled check_61f000019b6e_37 e :=
  met_iff check_61f000019b6e_37 e
example : tests check_61f000019b6e_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第三十八条（节选）　公共收益应当单独分类列账，独立核算，每半年公布一次经营所得收支情况，并接受业主监督。
并列行为核对
-/
def check_5bcb7bb5ae93_38 : Rule := ⟨"公共收益", "单独分类列账，独立核算，每半年公布一次经营所得收支情况", .none, "接受业主监督"⟩
theorem rule_5bcb7bb5ae93_38 (e : Evidence) :
    review check_5bcb7bb5ae93_38 e = .met ↔ fulfilled check_5bcb7bb5ae93_38 e :=
  met_iff check_5bcb7bb5ae93_38 e
example : tests check_5bcb7bb5ae93_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_ea03e2b1a720_23 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_ea03e2b1a720_23 (e : Evidence) :
    review check_ea03e2b1a720_23 e = .met ↔ fulfilled check_ea03e2b1a720_23 e :=
  met_iff check_ea03e2b1a720_23 e
example : tests check_ea03e2b1a720_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
