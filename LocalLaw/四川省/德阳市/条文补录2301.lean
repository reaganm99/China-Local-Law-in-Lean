import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第十五条（节选）　申请列入年度立法计划的审议项目，还应当提交地方性法规草案建议稿，并明确拟提请常务委员会审议的时间。
并列行为核对
-/
def check_bf0f55f0c6b3_15 : Rule := ⟨"申请列入年度立法计划的审议项目，还", "提交地方性法规草案建议稿", .none, "明确拟提请常务委员会审议的时间"⟩
theorem rule_bf0f55f0c6b3_15 (e : Evidence) :
    review check_bf0f55f0c6b3_15 e = .met ↔ fulfilled check_bf0f55f0c6b3_15 e :=
  met_iff check_bf0f55f0c6b3_15 e
example : tests check_bf0f55f0c6b3_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第十七条（节选）　立法规划草案和年度立法计划草案经常务委员会主任会议通过后，应当向社会公布，印发常务委员会会议，并在每年11月底前将下一年度立法计划书面报送省人民代表大会常务委员会。
并列行为核对
-/
def check_bf0f55f0c6b3_17 : Rule := ⟨"立法规划草案和年度立法计划草案经常务委员会主任会议通过后，", "向社会公布，印发常务委员会会议", .none, "在每年11月底前将下一年度立法计划书面报送省人民代表大会常务委员会"⟩
theorem rule_bf0f55f0c6b3_17 (e : Evidence) :
    review check_bf0f55f0c6b3_17 e = .met ↔ fulfilled check_bf0f55f0c6b3_17 e :=
  met_iff check_bf0f55f0c6b3_17 e
example : tests check_bf0f55f0c6b3_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第二十二条（节选）　起草地方性法规草案，应当加强调查研究，广泛听取有关机关、组织、市人民代表大会代表、专家等各方面意见，并按照有关规定，
并列行为核对
-/
def check_bf0f55f0c6b3_22 : Rule := ⟨"起草地方性法规草案，", "加强调查研究，广泛听取有关机关、组织、市人民代表大会代表、专家等各方面意见", .none, "按照有关规定"⟩
theorem rule_bf0f55f0c6b3_22 (e : Evidence) :
    review check_bf0f55f0c6b3_22 e = .met ↔ fulfilled check_bf0f55f0c6b3_22 e :=
  met_iff check_bf0f55f0c6b3_22 e
example : tests check_bf0f55f0c6b3_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第二十三条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供论证、听证等必要的参阅材料。
并列行为核对
-/
def check_bf0f55f0c6b3_23 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供论证、听证等必要的参阅材料"⟩
theorem rule_bf0f55f0c6b3_23 (e : Evidence) :
    review check_bf0f55f0c6b3_23 e = .met ↔ fulfilled check_bf0f55f0c6b3_23 e :=
  met_iff check_bf0f55f0c6b3_23 e
example : tests check_bf0f55f0c6b3_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_bf0f55f0c6b3_30 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_bf0f55f0c6b3_30 (e : Evidence) :
    review check_bf0f55f0c6b3_30 e = .met ↔ fulfilled check_bf0f55f0c6b3_30 e :=
  met_iff check_bf0f55f0c6b3_30 e
example : tests check_bf0f55f0c6b3_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第二十五条（节选）　石油、化工、制药、电子、装备制造、工业涂装、包装印刷、家具制造等使用有机溶剂的企业以及储油储气库、加油加气站等，应当依法加强挥发性有机物的无组织排放管控，建立并实施泄漏检测与修复制度，
并列行为核对
-/
def check_2f28138581ab_25 : Rule := ⟨"石油、化工、制药、电子、装备制造、工业涂装、包装印刷、家具制造等使用有机溶剂的企业以及储油储气库、加油加气站等，", "依法加强挥发性有机物的无组织排放管控，建立", .none, "实施泄漏检测与修复制度"⟩
theorem rule_2f28138581ab_25 (e : Evidence) :
    review check_2f28138581ab_25 e = .met ↔ fulfilled check_2f28138581ab_25 e :=
  met_iff check_2f28138581ab_25 e
example : tests check_2f28138581ab_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
