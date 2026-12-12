import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第二十一条（节选）　公共卫生间应当设置方便残疾人、老年人、儿童以及其他行动不便者使用的厕位。
同一记录办理事项核对
-/
def check_fcefaa2f431f_21 : Rule :=
  ⟨"公共卫生间应当", false, .actSetUp, "方便残疾人、老年人、儿童以及其他行动不便者使用的厕位"⟩
theorem rule_fcefaa2f431f_21 (e : Evidence) :
    review check_fcefaa2f431f_21 e = .matched ↔ backed check_fcefaa2f431f_21 e :=
  matched_iff check_fcefaa2f431f_21 e
example : tests check_fcefaa2f431f_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
