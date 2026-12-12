import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第三条（节选）　传统村落保护应当遵循政府主导、村民主体、社会参与，
同一记录办理事项核对
-/
def check_de5ed7ab6582_3 : Rule :=
  ⟨"传统村落保护应当", false, .actFollow, "政府主导、村民主体、社会参与"⟩
theorem rule_de5ed7ab6582_3 (e : Evidence) :
    review check_de5ed7ab6582_3 e = .matched ↔ backed check_de5ed7ab6582_3 e :=
  matched_iff check_de5ed7ab6582_3 e
example : tests check_de5ed7ab6582_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第二十八条（节选）　市、县（市、区）人民政府、精神文明建设指导委员会及其办事机构应当开展社会主义核心价值观、中华优秀传统文化、社会公德、职业道德、家庭美德、个人品德以及法律、法规等宣传教育工作。
同一记录办理事项核对
-/
def check_050614f793e3_28 : Rule :=
  ⟨"市、县（市、区）人民政府、精神文明建设指导委员会及其办事机构应当", false, .actCarryOut, "社会主义核心价值观、中华优秀传统文化、社会公德、职业道德、家庭美德、个人品德以及法律、法规等宣传教育工作"⟩
theorem rule_050614f793e3_28 (e : Evidence) :
    review check_050614f793e3_28 e = .matched ↔ backed check_050614f793e3_28 e :=
  matched_iff check_050614f793e3_28 e
example : tests check_050614f793e3_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第十九条（节选）　河道应当划定管理范围。
同一记录办理事项核对
-/
def check_64c74ade5b74_19 : Rule :=
  ⟨"河道应当", false, .actDemarcate, "管理范围"⟩
theorem rule_64c74ade5b74_19 (e : Evidence) :
    review check_64c74ade5b74_19 e = .matched ↔ backed check_64c74ade5b74_19 e :=
  matched_iff check_64c74ade5b74_19 e
example : tests check_64c74ade5b74_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
