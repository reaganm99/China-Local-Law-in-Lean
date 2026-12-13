import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第十一条（节选）　业主在物业管理活动中，享有法律、法规规定的权利，并应当履行法律、法规规定的义务。
同一记录办理事项核对
-/
def check_4b20664d0edc_11 : Rule :=
  ⟨"业主在物业管理活动中，享有法律、法规规定的权利，并应当", false, .actFulfill, "法律、法规规定的义务"⟩
theorem rule_4b20664d0edc_11 (e : Evidence) :
    review check_4b20664d0edc_11 e = .matched ↔ backed check_4b20664d0edc_11 e :=
  matched_iff check_4b20664d0edc_11 e
example : tests check_4b20664d0edc_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
