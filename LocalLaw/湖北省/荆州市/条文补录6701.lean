import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第八条（节选）　各级人民政府及其有关部门、新闻媒体应当开展依法养犬、文明养犬以及犬类疫病防治等宣传教育，
同一记录办理事项核对
-/
def check_7050ce6b1e91_8 : Rule :=
  ⟨"各级人民政府及其有关部门、新闻媒体应当", false, .actCarryOut, "依法养犬、文明养犬以及犬类疫病防治等宣传教育"⟩
theorem rule_7050ce6b1e91_8 (e : Evidence) :
    review check_7050ce6b1e91_8 e = .matched ↔ backed check_7050ce6b1e91_8 e :=
  matched_iff check_7050ce6b1e91_8 e
example : tests check_7050ce6b1e91_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第九条（节选）　公民应当遵守互联网管理秩序，
同一记录办理事项核对
-/
def check_de46115e1705_9 : Rule :=
  ⟨"公民应当", false, .actObserve, "互联网管理秩序"⟩
theorem rule_de46115e1705_9 (e : Evidence) :
    review check_de46115e1705_9 e = .matched ↔ backed check_de46115e1705_9 e :=
  matched_iff check_de46115e1705_9 e
example : tests check_de46115e1705_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
