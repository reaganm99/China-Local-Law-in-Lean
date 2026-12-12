import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第十五条（节选）　申请列入年度立法计划的立法项目，提出项目的单位应当提交立项申请报告和地方性法规建议稿，并明确拟提请市人民代表大会常务委员会审议的时间。
并列行为核对
-/
def check_6a796ffe9ec2_15 : Rule := ⟨"申请列入年度立法计划的立法项目，提出项目的单位", "提交立项申请报告和地方性法规建议稿", .none, "明确拟提请市人民代表大会常务委员会审议的时间"⟩
theorem rule_6a796ffe9ec2_15 (e : Evidence) :
    review check_6a796ffe9ec2_15 e = .met ↔ fulfilled check_6a796ffe9ec2_15 e :=
  met_iff check_6a796ffe9ec2_15 e
example : tests check_6a796ffe9ec2_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第二十三条（节选）　起草地方性法规草案应当进行深入的调查研究和科学论证，广泛听取有关机关、组织、基层立法联系点、市人民代表大会代表等各方面意见，并按照有关规定，
并列行为核对
-/
def check_6a796ffe9ec2_23 : Rule := ⟨"起草地方性法规草案", "进行深入的调查研究和科学论证，广泛听取有关机关、组织、基层立法联系点、市人民代表大会代表等各方面意见", .none, "按照有关规定"⟩
theorem rule_6a796ffe9ec2_23 (e : Evidence) :
    review check_6a796ffe9ec2_23 e = .met ↔ fulfilled check_6a796ffe9ec2_23 e :=
  met_iff check_6a796ffe9ec2_23 e
example : tests check_6a796ffe9ec2_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第二十四条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供论证情况、听证情况等必要的参阅资料。
并列行为核对
-/
def check_6a796ffe9ec2_24 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供论证情况、听证情况等必要的参阅资料"⟩
theorem rule_6a796ffe9ec2_24 (e : Evidence) :
    review check_6a796ffe9ec2_24 e = .met ↔ fulfilled check_6a796ffe9ec2_24 e :=
  met_iff check_6a796ffe9ec2_24 e
example : tests check_6a796ffe9ec2_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第三十四条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_6a796ffe9ec2_34 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_6a796ffe9ec2_34 (e : Evidence) :
    review check_6a796ffe9ec2_34 e = .met ↔ fulfilled check_6a796ffe9ec2_34 e :=
  met_iff check_6a796ffe9ec2_34 e
example : tests check_6a796ffe9ec2_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第二十三条（节选）　县级河长制办公室应当将村级河（湖）长姓名、义务、巡查保护水域、联系方式等基本信息纳入河（湖）长管理系统并采取适当方式公开。
并列行为核对
-/
def check_8ed7f38ad01a_23 : Rule := ⟨"县级河长制办公室", "将村级河（湖）长姓名、义务、巡查保护水域、联系方式等基本信息纳入河（湖）长管理系统", .none, "采取适当方式公开"⟩
theorem rule_8ed7f38ad01a_23 (e : Evidence) :
    review check_8ed7f38ad01a_23 e = .met ↔ fulfilled check_8ed7f38ad01a_23 e :=
  met_iff check_8ed7f38ad01a_23 e
example : tests check_8ed7f38ad01a_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
