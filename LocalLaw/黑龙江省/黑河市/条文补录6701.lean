import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第二十七条（节选）　修改法规的，还应当提交修改前后的对照文本。
同一记录办理事项核对
-/
def check_d1e809aaf680_27 : Rule :=
  ⟨"修改法规的，还应当", false, .actSubmit, "修改前后的对照文本"⟩
theorem rule_d1e809aaf680_27 (e : Evidence) :
    review check_d1e809aaf680_27 e = .matched ↔ backed check_d1e809aaf680_27 e :=
  matched_iff check_d1e809aaf680_27 e
example : tests check_d1e809aaf680_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第七十一条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_d1e809aaf680_71 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_d1e809aaf680_71 (e : Evidence) :
    review check_d1e809aaf680_71 e = .matched ↔ backed check_d1e809aaf680_71 e :=
  matched_iff check_d1e809aaf680_71 e
example : tests check_d1e809aaf680_71 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第十一条（节选）　网格应当配备网格长、网格员。
同一记录办理事项核对
-/
def check_0b076f2f1946_11 : Rule :=
  ⟨"网格应当", false, .actEquip, "网格长、网格员"⟩
theorem rule_0b076f2f1946_11 (e : Evidence) :
    review check_0b076f2f1946_11 e = .matched ↔ backed check_0b076f2f1946_11 e :=
  matched_iff check_0b076f2f1946_11 e
example : tests check_0b076f2f1946_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第十八条（节选）　确实无法避开的，建设单位应当落实环境影响评价提出的环境风险防范要求，
同一记录办理事项核对
-/
def check_a86f8e2c5bfa_18 : Rule :=
  ⟨"确实无法避开的，建设单位应当", false, .actImplement, "环境影响评价提出的环境风险防范要求"⟩
theorem rule_a86f8e2c5bfa_18 (e : Evidence) :
    review check_a86f8e2c5bfa_18 e = .matched ↔ backed check_a86f8e2c5bfa_18 e :=
  matched_iff check_a86f8e2c5bfa_18 e
example : tests check_a86f8e2c5bfa_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
