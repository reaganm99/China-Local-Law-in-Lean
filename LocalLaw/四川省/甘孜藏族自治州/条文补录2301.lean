import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第九条（节选）　申请列入年度立法计划的立法项目，提出项目的单位应当提交立项申请报告和法规建议稿，并明确拟提请自治州人民代表大会常务委员会审议的时间。
并列行为核对
-/
def check_a74a7de74706_9 : Rule := ⟨"申请列入年度立法计划的立法项目，提出项目的单位", "提交立项申请报告和法规建议稿", .none, "明确拟提请自治州人民代表大会常务委员会审议的时间"⟩
theorem rule_a74a7de74706_9 (e : Evidence) :
    review check_a74a7de74706_9 e = .met ↔ fulfilled check_a74a7de74706_9 e :=
  met_iff check_a74a7de74706_9 e
example : tests check_a74a7de74706_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第十五条（节选）　起草法规案应当加强调查研究，广泛听取有关机关、组织、人民代表大会代表等各方面意见，并按照有关规定，
并列行为核对
-/
def check_a74a7de74706_15 : Rule := ⟨"起草法规案", "加强调查研究，广泛听取有关机关、组织、人民代表大会代表等各方面意见", .none, "按照有关规定"⟩
theorem rule_a74a7de74706_15 (e : Evidence) :
    review check_a74a7de74706_15 e = .met ↔ fulfilled check_a74a7de74706_15 e :=
  met_iff check_a74a7de74706_15 e
example : tests check_a74a7de74706_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第二十三条（节选）　列入自治州人民代表大会会议议程的法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_a74a7de74706_23 : Rule := ⟨"列入自治州人民代表大会会议议程的法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_a74a7de74706_23 (e : Evidence) :
    review check_a74a7de74706_23 e = .met ↔ fulfilled check_a74a7de74706_23 e :=
  met_iff check_a74a7de74706_23 e
example : tests check_a74a7de74706_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
