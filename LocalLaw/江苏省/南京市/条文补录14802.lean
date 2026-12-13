import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第二十一条（节选）　提出地方性法规修正案，还应当提交修改前后的对照文本。
同一记录办理事项核对
-/
def check_6e31a4b6b7a9_21 : Rule :=
  ⟨"提出地方性法规修正案，还应当", false, .actSubmit, "修改前后的对照文本"⟩
theorem rule_6e31a4b6b7a9_21 (e : Evidence) :
    review check_6e31a4b6b7a9_21 e = .matched ↔ backed check_6e31a4b6b7a9_21 e :=
  matched_iff check_6e31a4b6b7a9_21 e
example : tests check_6e31a4b6b7a9_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
