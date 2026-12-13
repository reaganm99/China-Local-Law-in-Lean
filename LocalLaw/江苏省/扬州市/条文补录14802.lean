import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第十九条（节选）　提出地方性法规修正案，还应当提交修改前后的对照文本。
同一记录办理事项核对
-/
def check_3416fc61315e_19 : Rule :=
  ⟨"提出地方性法规修正案，还应当", false, .actSubmit, "修改前后的对照文本"⟩
theorem rule_3416fc61315e_19 (e : Evidence) :
    review check_3416fc61315e_19 e = .matched ↔ backed check_3416fc61315e_19 e :=
  matched_iff check_3416fc61315e_19 e
example : tests check_3416fc61315e_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
