import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第三条（节选）　传统村落保护应当遵循科学规划、保护优先，
同一记录办理事项核对
-/
def check_e9ff96859dd0_3 : Rule :=
  ⟨"传统村落保护应当", false, .actFollow, "科学规划、保护优先"⟩
theorem rule_e9ff96859dd0_3 (e : Evidence) :
    review check_e9ff96859dd0_3 e = .matched ↔ backed check_e9ff96859dd0_3 e :=
  matched_iff check_e9ff96859dd0_3 e
example : tests check_e9ff96859dd0_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第二十一条（节选）　传统建筑的维护和修缮，应当遵循最小干预的原则，
同一记录办理事项核对
-/
def check_e9ff96859dd0_21 : Rule :=
  ⟨"传统建筑的维护和修缮，应当", false, .actFollow, "最小干预的原则"⟩
theorem rule_e9ff96859dd0_21 (e : Evidence) :
    review check_e9ff96859dd0_21 e = .matched ↔ backed check_e9ff96859dd0_21 e :=
  matched_iff check_e9ff96859dd0_21 e
example : tests check_e9ff96859dd0_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第四条（节选）　城市管理应当遵循以人为本、公众参与、依法治理、权责一致、协调创新的原则。
同一记录办理事项核对
-/
def check_48202f8019e7_4 : Rule :=
  ⟨"城市管理应当", false, .actFollow, "以人为本、公众参与、依法治理、权责一致、协调创新的原则"⟩
theorem rule_48202f8019e7_4 (e : Evidence) :
    review check_48202f8019e7_4 e = .matched ↔ backed check_48202f8019e7_4 e :=
  matched_iff check_48202f8019e7_4 e
example : tests check_48202f8019e7_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
