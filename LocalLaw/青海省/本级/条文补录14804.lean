import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第八条（节选）　申请从事班线客运经营，还应当提交线路、站点方案和运输服务质量承诺书。
同一记录办理事项核对
-/
def check_2b44766a6920_8 : Rule :=
  ⟨"申请从事班线客运经营，还应当", false, .actSubmit, "线路、站点方案和运输服务质量承诺书"⟩
theorem rule_2b44766a6920_8 (e : Evidence) :
    review check_2b44766a6920_8 e = .matched ↔ backed check_2b44766a6920_8 e :=
  matched_iff check_2b44766a6920_8 e
example : tests check_2b44766a6920_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
