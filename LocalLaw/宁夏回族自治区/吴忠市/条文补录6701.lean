import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第十一条（节选）　停车场建设应当遵循基本建设程序。
同一记录办理事项核对
-/
def check_566527715ce2_11 : Rule :=
  ⟨"停车场建设应当", false, .actFollow, "基本建设程序"⟩
theorem rule_566527715ce2_11 (e : Evidence) :
    review check_566527715ce2_11 e = .matched ↔ backed check_566527715ce2_11 e :=
  matched_iff check_566527715ce2_11 e
example : tests check_566527715ce2_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第十六条（节选）　因特殊情况需要在原址重建的，应当履行报批手续。
同一记录办理事项核对
-/
def check_7dbe70dc532a_16 : Rule :=
  ⟨"因特殊情况需要在原址重建的，应当", false, .actFulfill, "报批手续"⟩
theorem rule_7dbe70dc532a_16 (e : Evidence) :
    review check_7dbe70dc532a_16 e = .matched ↔ backed check_7dbe70dc532a_16 e :=
  matched_iff check_7dbe70dc532a_16 e
example : tests check_7dbe70dc532a_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
