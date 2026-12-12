import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第九条（节选）　法规案未能按时提请审议的，提案人应当向主任会议报告并说明情况。
并列行为核对
-/
def check_fa2edce6597d_9 : Rule := ⟨"法规案未能按时提请审议的，提案人", "向主任会议报告", .none, "说明情况"⟩
theorem rule_fa2edce6597d_9 (e : Evidence) :
    review check_fa2edce6597d_9 e = .met ↔ fulfilled check_fa2edce6597d_9 e :=
  met_iff check_fa2edce6597d_9 e
example : tests check_fa2edce6597d_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第四十四条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_fa2edce6597d_44 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_fa2edce6597d_44 (e : Evidence) :
    review check_fa2edce6597d_44 e = .met ↔ fulfilled check_fa2edce6597d_44 e :=
  met_iff check_fa2edce6597d_44 e
example : tests check_fa2edce6597d_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第四十二条（节选）　业主公共收益由物业服务人管理的，应当单独列账，独立核算，并定期向业主大会、业主委员会报告收支情况。
并列时效核对
-/
def check_9f9e3262f5df_42 : Rule := ⟨"业主公共收益由物业服务人管理的，", "单独列账，独立核算", .timing "定期", "向业主大会、业主委员会报告收支情况"⟩
theorem rule_9f9e3262f5df_42 (e : Evidence) :
    review check_9f9e3262f5df_42 e = .met ↔ fulfilled check_9f9e3262f5df_42 e :=
  met_iff check_9f9e3262f5df_42 e
example : tests check_9f9e3262f5df_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第四条（节选）　市、县（市、区）人民政府应当履行本行政区域内古银杏树保护管理的主体责任，组织编制古银杏树及群落保护规划，并将古银杏树保护经费列入同级财政预算。
并列行为核对
-/
def check_c530c4d65959_4 : Rule := ⟨"市、县（市、区）人民政府", "履行本行政区域内古银杏树保护管理的主体责任，组织编制古银杏树及群落保护规划", .none, "将古银杏树保护经费列入同级财政预算"⟩
theorem rule_c530c4d65959_4 (e : Evidence) :
    review check_c530c4d65959_4 e = .met ↔ fulfilled check_c530c4d65959_4 e :=
  met_iff check_c530c4d65959_4 e
example : tests check_c530c4d65959_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第二十四条（节选）　县（市、区）人民政府应当根据省人民政府下达的重点水污染物排放总量控制指标，组织制定并实施府澴河流域重点水污染物排放总量控制方案。
并列行为核对
-/
def check_df40b98d88bb_24 : Rule := ⟨"县（市、区）人民政府", "根据省人民政府下达的重点水污染物排放总量控制指标，组织制定", .none, "实施府澴河流域重点水污染物排放总量控制方案"⟩
theorem rule_df40b98d88bb_24 (e : Evidence) :
    review check_df40b98d88bb_24 e = .met ↔ fulfilled check_df40b98d88bb_24 e :=
  met_iff check_df40b98d88bb_24 e
example : tests check_df40b98d88bb_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第十一条（节选）　市、县（市、区）人民政府应当公告本行政区域内历史遗留矿山目录，根据国土空间生态修复规划组织制定历史遗留矿山生态修复计划，并将承担的历史遗留矿山生态修复经费列入本级财政预算。
并列行为核对
-/
def check_36ecfb962fd3_11 : Rule := ⟨"市、县（市、区）人民政府", "公告本行政区域内历史遗留矿山目录，根据国土空间生态修复规划组织制定历史遗留矿山生态修复计划", .none, "将承担的历史遗留矿山生态修复经费列入本级财政预算"⟩
theorem rule_36ecfb962fd3_11 (e : Evidence) :
    review check_36ecfb962fd3_11 e = .met ↔ fulfilled check_36ecfb962fd3_11 e :=
  met_iff check_36ecfb962fd3_11 e
example : tests check_36ecfb962fd3_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
