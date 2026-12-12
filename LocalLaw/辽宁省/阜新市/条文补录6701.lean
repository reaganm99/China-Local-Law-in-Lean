import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第四十三条（节选）　常务委员会会议审议地方性法规案，应当安排充足的时间，
同一记录办理事项核对
-/
def check_d7aad9c26b2b_43 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，应当", false, .actArrange, "充足的时间"⟩
theorem rule_d7aad9c26b2b_43 (e : Evidence) :
    review check_d7aad9c26b2b_43 e = .matched ↔ backed check_d7aad9c26b2b_43 e :=
  matched_iff check_d7aad9c26b2b_43 e
example : tests check_d7aad9c26b2b_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阜新市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47
原文节选
第九条（节选）　公民应当遵守公共秩序，
同一记录办理事项核对
-/
def check_a14bdb803209_9 : Rule :=
  ⟨"公民应当", false, .actObserve, "公共秩序"⟩
theorem rule_a14bdb803209_9 (e : Evidence) :
    review check_a14bdb803209_9 e = .matched ↔ backed check_a14bdb803209_9 e :=
  matched_iff check_a14bdb803209_9 e
example : tests check_a14bdb803209_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阜新市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47
原文节选
第十六条（节选）　公民参观展览、观看文艺演出和体育赛事时，应当遵守场馆规定，
同一记录办理事项核对
-/
def check_a14bdb803209_16 : Rule :=
  ⟨"公民参观展览、观看文艺演出和体育赛事时，应当", false, .actObserve, "场馆规定"⟩
theorem rule_a14bdb803209_16 (e : Evidence) :
    review check_a14bdb803209_16 e = .matched ↔ backed check_a14bdb803209_16 e :=
  matched_iff check_a14bdb803209_16 e
example : tests check_a14bdb803209_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
