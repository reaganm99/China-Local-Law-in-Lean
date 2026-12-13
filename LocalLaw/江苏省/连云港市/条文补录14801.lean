import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第二十五条（节选）　提出地方性法规修正案，还应当提交修改前后的对照文本。
同一记录办理事项核对
-/
def check_f3d48d5c2350_25 : Rule :=
  ⟨"提出地方性法规修正案，还应当", false, .actSubmit, "修改前后的对照文本"⟩
theorem rule_f3d48d5c2350_25 (e : Evidence) :
    review check_f3d48d5c2350_25 e = .matched ↔ backed check_f3d48d5c2350_25 e :=
  matched_iff check_f3d48d5c2350_25 e
example : tests check_f3d48d5c2350_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
