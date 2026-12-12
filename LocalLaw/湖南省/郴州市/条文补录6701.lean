import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第十二条（节选）　经法定程序拆除或者改变居家养老服务用房用途的，应当遵循先建后拆以及就近配置的原则，
同一记录办理事项核对
-/
def check_422c45febc0c_12 : Rule :=
  ⟨"经法定程序拆除或者改变居家养老服务用房用途的，应当", false, .actFollow, "先建后拆以及就近配置的原则"⟩
theorem rule_422c45febc0c_12 (e : Evidence) :
    review check_422c45febc0c_12 e = .matched ↔ backed check_422c45febc0c_12 e :=
  matched_iff check_422c45febc0c_12 e
example : tests check_422c45febc0c_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第二十一条（节选）　街道办事处、乡镇人民政府应当建立定期巡访制度，
同一记录办理事项核对
-/
def check_422c45febc0c_21 : Rule :=
  ⟨"街道办事处、乡镇人民政府应当", false, .actBuild, "定期巡访制度"⟩
theorem rule_422c45febc0c_21 (e : Evidence) :
    review check_422c45febc0c_21 e = .matched ↔ backed check_422c45febc0c_21 e :=
  matched_iff check_422c45febc0c_21 e
example : tests check_422c45febc0c_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
