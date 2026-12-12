import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第七条（节选）　市人大常委会应当建立人大代表联络总站，
同一记录办理事项核对
-/
def check_599152f2ac93_7 : Rule :=
  ⟨"市人大常委会应当", false, .actBuild, "人大代表联络总站"⟩
theorem rule_599152f2ac93_7 (e : Evidence) :
    review check_599152f2ac93_7 e = .matched ↔ backed check_599152f2ac93_7 e :=
  matched_iff check_599152f2ac93_7 e
example : tests check_599152f2ac93_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
