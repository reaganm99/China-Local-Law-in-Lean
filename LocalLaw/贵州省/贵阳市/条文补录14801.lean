import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第十五条（节选）　综合行政执法部门、乡镇人民政府对违法建设实施查封或者强制拆除，应当通知违法建设当事人限期清理违法建设内的物品，
同一记录办理事项核对
-/
def check_00a22f5ba829_15 : Rule :=
  ⟨"综合行政执法部门、乡镇人民政府对违法建设实施查封或者强制拆除，应当", false, .actNotify, "违法建设当事人限期清理违法建设内的物品"⟩
theorem rule_00a22f5ba829_15 (e : Evidence) :
    review check_00a22f5ba829_15 e = .matched ↔ backed check_00a22f5ba829_15 e :=
  matched_iff check_00a22f5ba829_15 e
example : tests check_00a22f5ba829_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
