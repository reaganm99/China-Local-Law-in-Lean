import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第三条（节选）　物业管理相关活动应当遵循党建引领，
同一记录办理事项核对
-/
def check_1a4ffbbdf7ea_3 : Rule :=
  ⟨"物业管理相关活动应当", false, .actFollow, "党建引领"⟩
theorem rule_1a4ffbbdf7ea_3 (e : Evidence) :
    review check_1a4ffbbdf7ea_3 e = .matched ↔ backed check_1a4ffbbdf7ea_3 e :=
  matched_iff check_1a4ffbbdf7ea_3 e
example : tests check_1a4ffbbdf7ea_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第三条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》确定的立法原则，
同一记录办理事项核对
-/
def check_75f964af02f9_3 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "《中华人民共和国立法法》确定的立法原则"⟩
theorem rule_75f964af02f9_3 (e : Evidence) :
    review check_75f964af02f9_3 e = .matched ↔ backed check_75f964af02f9_3 e :=
  matched_iff check_75f964af02f9_3 e
example : tests check_75f964af02f9_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
