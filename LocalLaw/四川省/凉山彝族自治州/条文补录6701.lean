import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文节选
第五条（节选）　乡（镇）人民政府和城市街道办事处应当开展禁毒宣传教育和社区戒毒、社区康复等工作，
同一记录办理事项核对
-/
def check_baacb5e44359_5 : Rule :=
  ⟨"乡（镇）人民政府和城市街道办事处应当", false, .actCarryOut, "禁毒宣传教育和社区戒毒、社区康复等工作"⟩
theorem rule_baacb5e44359_5 (e : Evidence) :
    review check_baacb5e44359_5 e = .matched ↔ backed check_baacb5e44359_5 e :=
  matched_iff check_baacb5e44359_5 e
example : tests check_baacb5e44359_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文节选
第十五条（节选）　娱乐场所和宾馆、旅店等经营服务单位的经营者、管理者，应当落实禁毒防范措施。
同一记录办理事项核对
-/
def check_baacb5e44359_15 : Rule :=
  ⟨"娱乐场所和宾馆、旅店等经营服务单位的经营者、管理者，应当", false, .actImplement, "禁毒防范措施"⟩
theorem rule_baacb5e44359_15 (e : Evidence) :
    review check_baacb5e44359_15 e = .matched ↔ backed check_baacb5e44359_15 e :=
  matched_iff check_baacb5e44359_15 e
example : tests check_baacb5e44359_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
