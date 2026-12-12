import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第三条（节选）　城市山体保护应当遵循生态优先、科学规划、严格保护、合理利用、社会参与、损害担责的原则，
同一记录办理事项核对
-/
def check_01a0ac92ed24_3 : Rule :=
  ⟨"城市山体保护应当", false, .actFollow, "生态优先、科学规划、严格保护、合理利用、社会参与、损害担责的原则"⟩
theorem rule_01a0ac92ed24_3 (e : Evidence) :
    review check_01a0ac92ed24_3 e = .matched ↔ backed check_01a0ac92ed24_3 e :=
  matched_iff check_01a0ac92ed24_3 e
example : tests check_01a0ac92ed24_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第二十三条（节选）　城市山体修复治理的责任主体应当制定城市山体修复治理方案，
同一记录办理事项核对
-/
def check_01a0ac92ed24_23 : Rule :=
  ⟨"城市山体修复治理的责任主体应当", false, .actMake, "城市山体修复治理方案"⟩
theorem rule_01a0ac92ed24_23 (e : Evidence) :
    review check_01a0ac92ed24_23 e = .matched ↔ backed check_01a0ac92ed24_23 e :=
  matched_iff check_01a0ac92ed24_23 e
example : tests check_01a0ac92ed24_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第五十三条（节选）　法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_f5c889cb55a4_53 : Rule :=
  ⟨"法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_f5c889cb55a4_53 (e : Evidence) :
    review check_f5c889cb55a4_53 e = .matched ↔ backed check_f5c889cb55a4_53 e :=
  matched_iff check_f5c889cb55a4_53 e
example : tests check_f5c889cb55a4_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第三十一条（节选）　风景名胜区管委会应当设置规范的路标、地名标志、说明标识和安全警示等标牌。
同一记录办理事项核对
-/
def check_c261f9d6802e_31 : Rule :=
  ⟨"风景名胜区管委会应当", false, .actSetUp, "规范的路标、地名标志、说明标识和安全警示等标牌"⟩
theorem rule_c261f9d6802e_31 (e : Evidence) :
    review check_c261f9d6802e_31 e = .matched ↔ backed check_c261f9d6802e_31 e :=
  matched_iff check_c261f9d6802e_31 e
example : tests check_c261f9d6802e_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第三十四条（节选）　经营者应当缴纳风景名胜资源有偿使用费。
同一记录办理事项核对
-/
def check_c261f9d6802e_34 : Rule :=
  ⟨"经营者应当", false, .actPay, "风景名胜资源有偿使用费"⟩
theorem rule_c261f9d6802e_34 (e : Evidence) :
    review check_c261f9d6802e_34 e = .matched ↔ backed check_c261f9d6802e_34 e :=
  matched_iff check_c261f9d6802e_34 e
example : tests check_c261f9d6802e_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
