import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第十一条（节选）　在图书馆、纪念馆、博物馆、影剧院等场馆内应当遵守秩序，
同一记录办理事项核对
-/
def check_441ce5c388cc_11 : Rule :=
  ⟨"在图书馆、纪念馆、博物馆、影剧院等场馆内应当", false, .actObserve, "秩序"⟩
theorem rule_441ce5c388cc_11 (e : Evidence) :
    review check_441ce5c388cc_11 e = .matched ↔ backed check_441ce5c388cc_11 e :=
  matched_iff check_441ce5c388cc_11 e
example : tests check_441ce5c388cc_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第十四条（节选）　公民应当遵守公共秩序，
同一记录办理事项核对
-/
def check_441ce5c388cc_14 : Rule :=
  ⟨"公民应当", false, .actObserve, "公共秩序"⟩
theorem rule_441ce5c388cc_14 (e : Evidence) :
    review check_441ce5c388cc_14 e = .matched ↔ backed check_441ce5c388cc_14 e :=
  matched_iff check_441ce5c388cc_14 e
example : tests check_441ce5c388cc_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第二十六条（节选）　办理婚丧嫁娶事宜应当遵守文明公约，
同一记录办理事项核对
-/
def check_441ce5c388cc_26 : Rule :=
  ⟨"办理婚丧嫁娶事宜应当", false, .actObserve, "文明公约"⟩
theorem rule_441ce5c388cc_26 (e : Evidence) :
    review check_441ce5c388cc_26 e = .matched ↔ backed check_441ce5c388cc_26 e :=
  matched_iff check_441ce5c388cc_26 e
example : tests check_441ce5c388cc_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第二十四条（节选）　市、县（市、区）宣传、党史地方志、档案等部门和社科研究、党校（行政学院）、高校等机构，以及淮海战役红色资源相关管理单位应当开展淮海战役红色资源理论研究，
同一记录办理事项核对
-/
def check_797cf8e6ff6f_24 : Rule :=
  ⟨"市、县（市、区）宣传、党史地方志、档案等部门和社科研究、党校（行政学院）、高校等机构，以及淮海战役红色资源相关管理单位应当", false, .actCarryOut, "淮海战役红色资源理论研究"⟩
theorem rule_797cf8e6ff6f_24 (e : Evidence) :
    review check_797cf8e6ff6f_24 e = .matched ↔ backed check_797cf8e6ff6f_24 e :=
  matched_iff check_797cf8e6ff6f_24 e
example : tests check_797cf8e6ff6f_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
