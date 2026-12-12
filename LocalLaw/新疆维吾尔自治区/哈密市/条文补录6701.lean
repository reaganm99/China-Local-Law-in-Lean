import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第二十五条（节选）　城市更新过程中物业权利人确需搬迁，应当开展社会稳定风险评估，
同一记录办理事项核对
-/
def check_cf8fad24ff9a_25 : Rule :=
  ⟨"城市更新过程中物业权利人确需搬迁，应当", false, .actCarryOut, "社会稳定风险评估"⟩
theorem rule_cf8fad24ff9a_25 (e : Evidence) :
    review check_cf8fad24ff9a_25 e = .matched ↔ backed check_cf8fad24ff9a_25 e :=
  matched_iff check_cf8fad24ff9a_25 e
example : tests check_cf8fad24ff9a_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第三十一条（节选）　无审批手续、审批手续不全或者现状与原审批不符的建筑，市、区（县）人民政府应当组织有关部门进行调查、认定，
同一记录办理事项核对
-/
def check_cf8fad24ff9a_31 : Rule :=
  ⟨"无审批手续、审批手续不全或者现状与原审批不符的建筑，市、区（县）人民政府应当", false, .actOrganize, "有关部门进行调查、认定"⟩
theorem rule_cf8fad24ff9a_31 (e : Evidence) :
    review check_cf8fad24ff9a_31 e = .matched ↔ backed check_cf8fad24ff9a_31 e :=
  matched_iff check_cf8fad24ff9a_31 e
example : tests check_cf8fad24ff9a_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
