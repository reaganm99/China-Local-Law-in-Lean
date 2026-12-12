import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_5da7cfe53458_31 : Rule := ⟨"列入市人民代表大会会议议程的法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_5da7cfe53458_31 (e : Evidence) :
    review check_5da7cfe53458_31 e = .met ↔ fulfilled check_5da7cfe53458_31 e :=
  met_iff check_5da7cfe53458_31 e
example : tests check_5da7cfe53458_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第二十二条（节选）　在涑水河流域内建设可能造成水土流失的项目，建设单位应当依法编制水土保持方案，并按照批准的水土保持方案采取水土流失预防和治理措施。
并列行为核对
-/
def check_9e1b5bf1216a_22 : Rule := ⟨"在涑水河流域内建设可能造成水土流失的项目，建设单位", "依法编制水土保持方案", .none, "按照批准的水土保持方案采取水土流失预防和治理措施"⟩
theorem rule_9e1b5bf1216a_22 (e : Evidence) :
    review check_9e1b5bf1216a_22 e = .met ↔ fulfilled check_9e1b5bf1216a_22 e :=
  met_iff check_9e1b5bf1216a_22 e
example : tests check_9e1b5bf1216a_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第八条（节选）　电动自行车销售者应当履行进货检查验收义务，验明合格证明和强制性产品认证标识，建立进货台账和销售台账，并将销售车辆符合强制性国家标准、获得强制性产品认证等有关信息在销售场所显著位置公示。
并列行为核对
-/
def check_d2a646298fb4_8 : Rule := ⟨"电动自行车销售者", "履行进货检查验收义务，验明合格证明和强制性产品认证标识，建立进货台账和销售台账", .none, "将销售车辆符合强制性国家标准、获得强制性产品认证等有关信息在销售场所显著位置公示"⟩
theorem rule_d2a646298fb4_8 (e : Evidence) :
    review check_d2a646298fb4_8 e = .met ↔ fulfilled check_d2a646298fb4_8 e :=
  met_iff check_d2a646298fb4_8 e
example : tests check_d2a646298fb4_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第二十三条（节选）　发掘出土的文物，考古发掘单位应当登记造册，妥善保管，并按照有关规定及时移交。
并列行为核对
-/
def check_66cb47dcb11d_23 : Rule := ⟨"发掘出土的文物，考古发掘单位", "登记造册，妥善保管", .none, "按照有关规定及时移交"⟩
theorem rule_66cb47dcb11d_23 (e : Evidence) :
    review check_66cb47dcb11d_23 e = .met ↔ fulfilled check_66cb47dcb11d_23 e :=
  met_iff check_66cb47dcb11d_23 e
example : tests check_66cb47dcb11d_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
