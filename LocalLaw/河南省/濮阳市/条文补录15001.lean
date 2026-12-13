import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第五条（节选）　市、县、区、乡镇、街道应当明确承担基层网格化服务管理工作的机构（以下简称网格化服务管理机构），
同一记录办理事项核对
-/
def check_049aef27d1f1_5 : Rule :=
  ⟨"市、县、区、乡镇、街道应当", false, .actSpecify, "承担基层网格化服务管理工作的机构（以下简称网格化服务管理机构）"⟩
theorem rule_049aef27d1f1_5 (e : Evidence) :
    review check_049aef27d1f1_5 e = .matched ↔ backed check_049aef27d1f1_5 e :=
  matched_iff check_049aef27d1f1_5 e
example : tests check_049aef27d1f1_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
