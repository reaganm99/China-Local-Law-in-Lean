import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第四十七条（节选）　实行酬金制的物业服务企业还应当移交物业管理期间账本、凭证等主要财务资料的复印件。
同一记录办理事项核对
-/
def check_74c4a0b62f43_47 : Rule :=
  ⟨"实行酬金制的物业服务企业还应当", false, .actTransfer, "物业管理期间账本、凭证等主要财务资料的复印件"⟩
theorem rule_74c4a0b62f43_47 (e : Evidence) :
    review check_74c4a0b62f43_47 e = .matched ↔ backed check_74c4a0b62f43_47 e :=
  matched_iff check_74c4a0b62f43_47 e
example : tests check_74c4a0b62f43_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
