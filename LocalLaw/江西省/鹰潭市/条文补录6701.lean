import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第二十二条（节选）　鹰潭市、贵溪市人民政府应当建立江西阳际峰保护区生态补偿机制，
同一记录办理事项核对
-/
def check_af16bb8c4a13_22 : Rule :=
  ⟨"鹰潭市、贵溪市人民政府应当", false, .actBuild, "江西阳际峰保护区生态补偿机制"⟩
theorem rule_af16bb8c4a13_22 (e : Evidence) :
    review check_af16bb8c4a13_22 e = .matched ↔ backed check_af16bb8c4a13_22 e :=
  matched_iff check_af16bb8c4a13_22 e
example : tests check_af16bb8c4a13_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第三条（节选）　立法应当遵循《中华人民共和国立法法》规定的立法原则，
同一记录办理事项核对
-/
def check_ac889c8e4b5b_3 : Rule :=
  ⟨"立法应当", false, .actFollow, "《中华人民共和国立法法》规定的立法原则"⟩
theorem rule_ac889c8e4b5b_3 (e : Evidence) :
    review check_ac889c8e4b5b_3 e = .matched ↔ backed check_ac889c8e4b5b_3 e :=
  matched_iff check_ac889c8e4b5b_3 e
example : tests check_ac889c8e4b5b_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
