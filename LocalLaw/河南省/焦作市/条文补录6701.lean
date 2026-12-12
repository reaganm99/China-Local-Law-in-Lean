import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第三十一条（节选）　环境卫生主管部门应当组织对生活垃圾进行分类处理，
同一记录办理事项核对
-/
def check_a155eacb85eb_31 : Rule :=
  ⟨"环境卫生主管部门应当", false, .actOrganize, "对生活垃圾进行分类处理"⟩
theorem rule_a155eacb85eb_31 (e : Evidence) :
    review check_a155eacb85eb_31 e = .matched ↔ backed check_a155eacb85eb_31 e :=
  matched_iff check_a155eacb85eb_31 e
example : tests check_a155eacb85eb_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
