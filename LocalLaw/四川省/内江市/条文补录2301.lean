import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第十二条（节选）　申请列入年度立法计划的立法项目，提出项目的单位应当提交立项申请报告和地方性法规建议稿，并明确拟提请市人民代表大会常务委员会审议的时间。
并列行为核对
-/
def check_0ce8f41ab7e1_12 : Rule := ⟨"申请列入年度立法计划的立法项目，提出项目的单位", "提交立项申请报告和地方性法规建议稿", .none, "明确拟提请市人民代表大会常务委员会审议的时间"⟩
theorem rule_0ce8f41ab7e1_12 (e : Evidence) :
    review check_0ce8f41ab7e1_12 e = .met ↔ fulfilled check_0ce8f41ab7e1_12 e :=
  met_iff check_0ce8f41ab7e1_12 e
example : tests check_0ce8f41ab7e1_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第十六条（节选）　市人民代表大会常务委员会制定年度立法计划应当加强与省人民代表大会常务委员会法制工作机构沟通，并在每年11月底前将下一年度立法计划书面报送省人民代表大会常务委员会。
并列行为核对
-/
def check_0ce8f41ab7e1_16 : Rule := ⟨"市人民代表大会常务委员会制定年度立法计划", "加强与省人民代表大会常务委员会法制工作机构沟通", .none, "在每年11月底前将下一年度立法计划书面报送省人民代表大会常务委员会"⟩
theorem rule_0ce8f41ab7e1_16 (e : Evidence) :
    review check_0ce8f41ab7e1_16 e = .met ↔ fulfilled check_0ce8f41ab7e1_16 e :=
  met_iff check_0ce8f41ab7e1_16 e
example : tests check_0ce8f41ab7e1_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第二十一条（节选）　起草地方性法规草案应当加强调查研究，广泛听取有关机关、组织、市人民代表大会代表等各方面意见，并按照有关规定，
并列行为核对
-/
def check_0ce8f41ab7e1_21 : Rule := ⟨"起草地方性法规草案", "加强调查研究，广泛听取有关机关、组织、市人民代表大会代表等各方面意见", .none, "按照有关规定"⟩
theorem rule_0ce8f41ab7e1_21 (e : Evidence) :
    review check_0ce8f41ab7e1_21 e = .met ↔ fulfilled check_0ce8f41ab7e1_21 e :=
  met_iff check_0ce8f41ab7e1_21 e
example : tests check_0ce8f41ab7e1_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第二十二条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，一并报送论证情况、听证情况、立法风险评估情况、条文依据等材料。
并列行为核对
-/
def check_0ce8f41ab7e1_22 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明，一", .none, "报送论证情况、听证情况、立法风险评估情况、条文依据等材料"⟩
theorem rule_0ce8f41ab7e1_22 (e : Evidence) :
    review check_0ce8f41ab7e1_22 e = .met ↔ fulfilled check_0ce8f41ab7e1_22 e :=
  met_iff check_0ce8f41ab7e1_22 e
example : tests check_0ce8f41ab7e1_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_0ce8f41ab7e1_30 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_0ce8f41ab7e1_30 (e : Evidence) :
    review check_0ce8f41ab7e1_30 e = .met ↔ fulfilled check_0ce8f41ab7e1_30 e :=
  met_iff check_0ce8f41ab7e1_30 e
example : tests check_0ce8f41ab7e1_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第八条（节选）　因城市基础设施建设等公共利益需要占用滨水绿地的，应当按照法定程序向社会公布，征求规划地段内利害关系人的意见，并报原审批机关批准。
并列行为核对
-/
def check_01d02694f337_8 : Rule := ⟨"因城市基础设施建设等公共利益需要占用滨水绿地的，", "按照法定程序向社会公布，征求规划地段内利害关系人的意见", .none, "报原审批机关批准"⟩
theorem rule_01d02694f337_8 (e : Evidence) :
    review check_01d02694f337_8 e = .met ↔ fulfilled check_01d02694f337_8 e :=
  met_iff check_01d02694f337_8 e
example : tests check_01d02694f337_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第十一条（节选）　市、县（市、区）人民政府城市园林绿化行政主管部门对各单位的园林绿地建设应当监督检查，并给予技术指导。
并列行为核对
-/
def check_01d02694f337_11 : Rule := ⟨"市、县（市、区）人民政府城市园林绿化行政主管部门对各单位的园林绿地建设", "监督检查", .none, "给予技术指导"⟩
theorem rule_01d02694f337_11 (e : Evidence) :
    review check_01d02694f337_11 e = .met ↔ fulfilled check_01d02694f337_11 e :=
  met_iff check_01d02694f337_11 e
example : tests check_01d02694f337_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第十七条（节选）　再生资源、物业管理、餐饮住宿、物流快递等相关行业协会应当将生活垃圾源头减量、分类工作纳入行业自律规范，引导并督促会员单位开展生活垃圾分类工作。
并列行为核对
-/
def check_d0bb90d4f38e_17 : Rule := ⟨"再生资源、物业管理、餐饮住宿、物流快递等相关行业协会", "将生活垃圾源头减量、分类工作纳入行业自律规范，引导", .none, "督促会员单位开展生活垃圾分类工作"⟩
theorem rule_d0bb90d4f38e_17 (e : Evidence) :
    review check_d0bb90d4f38e_17 e = .met ↔ fulfilled check_d0bb90d4f38e_17 e :=
  met_iff check_d0bb90d4f38e_17 e
example : tests check_d0bb90d4f38e_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
