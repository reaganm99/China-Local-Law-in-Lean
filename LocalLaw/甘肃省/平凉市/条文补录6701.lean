import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第二十二条（节选）　古树名木应当划定保护范围。
同一记录办理事项核对
-/
def check_a498fa4a2b5b_22 : Rule :=
  ⟨"古树名木应当", false, .actDemarcate, "保护范围"⟩
theorem rule_a498fa4a2b5b_22 (e : Evidence) :
    review check_a498fa4a2b5b_22 e = .matched ↔ backed check_a498fa4a2b5b_22 e :=
  matched_iff check_a498fa4a2b5b_22 e
example : tests check_a498fa4a2b5b_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第二十九条（节选）　专门委员会审议法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_3b295c1678ae_29 : Rule :=
  ⟨"专门委员会审议法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_3b295c1678ae_29 (e : Evidence) :
    review check_3b295c1678ae_29 e = .matched ↔ backed check_3b295c1678ae_29 e :=
  matched_iff check_3b295c1678ae_29 e
example : tests check_3b295c1678ae_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第四十九条（节选）　立法规划和年度立法计划由常务委员会主任会议通过并向社会公布，年度立法计划应当报请省人民代表大会常务委员会法制工作机构和有关工作机构备案。
同一记录办理事项核对
-/
def check_3b295c1678ae_49 : Rule :=
  ⟨"立法规划和年度立法计划由常务委员会主任会议通过并向社会公布，年度立法计划应当", false, .actRequest, "省人民代表大会常务委员会法制工作机构和有关工作机构备案"⟩
theorem rule_3b295c1678ae_49 (e : Evidence) :
    review check_3b295c1678ae_49 e = .matched ↔ backed check_3b295c1678ae_49 e :=
  matched_iff check_3b295c1678ae_49 e
example : tests check_3b295c1678ae_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第四条（节选）　海绵城市建设管理应当遵循生态为本、自然循环，
同一记录办理事项核对
-/
def check_472b7fc01d59_4 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "生态为本、自然循环"⟩
theorem rule_472b7fc01d59_4 (e : Evidence) :
    review check_472b7fc01d59_4 e = .matched ↔ backed check_472b7fc01d59_4 e :=
  matched_iff check_472b7fc01d59_4 e
example : tests check_472b7fc01d59_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
