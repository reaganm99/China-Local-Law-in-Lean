import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第二十九条（节选）　对历史建筑进行外部修缮、装饰、添加设施以及改变历史建筑结构或者使用性质，应当编制修缮方案，
同一记录办理事项核对
-/
def check_9c8f83b0b965_29 : Rule :=
  ⟨"对历史建筑进行外部修缮、装饰、添加设施以及改变历史建筑结构或者使用性质，应当", false, .actPrepare, "修缮方案"⟩
theorem rule_9c8f83b0b965_29 (e : Evidence) :
    review check_9c8f83b0b965_29 e = .matched ↔ backed check_9c8f83b0b965_29 e :=
  matched_iff check_9c8f83b0b965_29 e
example : tests check_9c8f83b0b965_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
