import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对古树名木保护管理工作的领导，
加强工作
-/
def check_a498fa4a2b5b_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对古树名木保护管理工作的领导"⟩
theorem rule_a498fa4a2b5b_5 (e : Evidence) :
    review check_a498fa4a2b5b_5 e = .missing ↔ gap check_a498fa4a2b5b_5 e :=
  gap_iff check_a498fa4a2b5b_5 e
example : tests check_a498fa4a2b5b_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第四十五条（节选）　市、县（市、区）人民代表大会常务委员会应当加强基层立法联系点建设，
加强工作
-/
def check_3b295c1678ae_45 : Rule := ⟨"市、县（市、区）人民代表大会常务委员会", .strengthen, "基层立法联系点建设"⟩
theorem rule_3b295c1678ae_45 (e : Evidence) :
    review check_3b295c1678ae_45 e = .missing ↔ gap check_3b295c1678ae_45 e :=
  gap_iff check_3b295c1678ae_45 e
example : tests check_3b295c1678ae_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第五十九条（节选）　市人民代表大会专门委员会、常务委员会工作机构应当加强立法宣传工作，
加强工作
-/
def check_3b295c1678ae_59 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_3b295c1678ae_59 (e : Evidence) :
    review check_3b295c1678ae_59 e = .missing ↔ gap check_3b295c1678ae_59 e :=
  gap_iff check_3b295c1678ae_59 e
example : tests check_3b295c1678ae_59 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第十八条（节选）　停车设施运营单位应当加强客流高峰期间动态管理，
加强工作
-/
def check_32af51031136_18 : Rule := ⟨"停车设施运营单位", .strengthen, "客流高峰期间动态管理"⟩
theorem rule_32af51031136_18 (e : Evidence) :
    review check_32af51031136_18 e = .missing ↔ gap check_32af51031136_18 e :=
  gap_iff check_32af51031136_18 e
example : tests check_32af51031136_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对物业管理工作的领导，
加强工作
-/
def check_a9ee6ca36ba4_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对物业管理工作的领导"⟩
theorem rule_a9ee6ca36ba4_5 (e : Evidence) :
    review check_a9ee6ca36ba4_5 e = .missing ↔ gap check_a9ee6ca36ba4_5 e :=
  gap_iff check_a9ee6ca36ba4_5 e
example : tests check_a9ee6ca36ba4_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第十四条（节选）　市、县（市、区）人民政府应当组织生态环境、卫生健康、住房和城乡建设、水务等部门和供水单位监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况。
组织活动
-/
def check_a55d12502045_14 : Rule := ⟨"市、县（市、区）人民政府", .organize, "生态环境、卫生健康、住房和城乡建设、水务等部门和供水单位监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况"⟩
theorem rule_a55d12502045_14 (e : Evidence) :
    review check_a55d12502045_14 e = .missing ↔ gap check_a55d12502045_14 e :=
  gap_iff check_a55d12502045_14 e
example : tests check_a55d12502045_14 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当组织编制饮用水安全突发事件应急预案。
组织活动
-/
def check_a55d12502045_21 : Rule := ⟨"市、县（市、区）人民政府", .organize, "编制饮用水安全突发事件应急预案"⟩
theorem rule_a55d12502045_21 (e : Evidence) :
    review check_a55d12502045_21 e = .missing ↔ gap check_a55d12502045_21 e :=
  gap_iff check_a55d12502045_21 e
example : tests check_a55d12502045_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
