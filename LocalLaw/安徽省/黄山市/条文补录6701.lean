import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文节选
第九条（节选）　《目录》制定应当征求管理者、经营者、使用者和有关方面的意见，
同一记录办理事项核对
-/
def check_d8cbff785e51_9 : Rule :=
  ⟨"《目录》制定应当", false, .actSeek, "管理者、经营者、使用者和有关方面的意见"⟩
theorem rule_d8cbff785e51_9 (e : Evidence) :
    review check_d8cbff785e51_9 e = .matched ↔ backed check_d8cbff785e51_9 e :=
  matched_iff check_d8cbff785e51_9 e
example : tests check_d8cbff785e51_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
