import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第九条（节选）　城市管理行政主管部门应当设立公开举报电话，
同一记录办理事项核对
-/
def check_d944cdefc289_9 : Rule :=
  ⟨"城市管理行政主管部门应当", false, .actCreate, "公开举报电话"⟩
theorem rule_d944cdefc289_9 (e : Evidence) :
    review check_d944cdefc289_9 e = .matched ↔ backed check_d944cdefc289_9 e :=
  matched_iff check_d944cdefc289_9 e
example : tests check_d944cdefc289_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第十六条（节选）　闲置用地或者待建用地临街一侧应当设置围墙、围挡，
同一记录办理事项核对
-/
def check_d944cdefc289_16 : Rule :=
  ⟨"闲置用地或者待建用地临街一侧应当", false, .actSetUp, "围墙、围挡"⟩
theorem rule_d944cdefc289_16 (e : Evidence) :
    review check_d944cdefc289_16 e = .matched ↔ backed check_d944cdefc289_16 e :=
  matched_iff check_d944cdefc289_16 e
example : tests check_d944cdefc289_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鸡西市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
原文节选
第三条（节选）　文明行为促进工作应当遵循法治与德治相结合、倡导与治理相结合、自律与他律相结合、激励与惩戒相结合的原则，
同一记录办理事项核对
-/
def check_f006f1565eb7_3 : Rule :=
  ⟨"文明行为促进工作应当", false, .actFollow, "法治与德治相结合、倡导与治理相结合、自律与他律相结合、激励与惩戒相结合的原则"⟩
theorem rule_f006f1565eb7_3 (e : Evidence) :
    review check_f006f1565eb7_3 e = .matched ↔ backed check_f006f1565eb7_3 e :=
  matched_iff check_f006f1565eb7_3 e
example : tests check_f006f1565eb7_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
