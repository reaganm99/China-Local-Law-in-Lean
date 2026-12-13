import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第三十三条（节选）　当事人应当配合调查，
同一记录办理事项核对
-/
def check_d0d27f7af7c3_33 : Rule :=
  ⟨"当事人应当", false, .actAssist, "调查"⟩
theorem rule_d0d27f7af7c3_33 (e : Evidence) :
    review check_d0d27f7af7c3_33 e = .matched ↔ backed check_d0d27f7af7c3_33 e :=
  matched_iff check_d0d27f7af7c3_33 e
example : tests check_d0d27f7af7c3_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第四十四条（节选）　使用拟选址用地，对城市安全、周边环境等可能产生不利影响的建设项目，还应当提供建设项目选址论证报告。
同一记录办理事项核对
-/
def check_0713ee63705a_44 : Rule :=
  ⟨"使用拟选址用地，对城市安全、周边环境等可能产生不利影响的建设项目，还应当", false, .actSupply, "建设项目选址论证报告"⟩
theorem rule_0713ee63705a_44 (e : Evidence) :
    review check_0713ee63705a_44 e = .matched ↔ backed check_0713ee63705a_44 e :=
  matched_iff check_0713ee63705a_44 e
example : tests check_0713ee63705a_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
