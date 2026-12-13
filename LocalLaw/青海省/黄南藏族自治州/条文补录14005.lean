import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第十条（节选）　县林业和草原行政主管部门应当建立草原预测预报站点，
同一记录办理事项核对
-/
def check_d4116681597b_10 : Rule :=
  ⟨"县林业和草原行政主管部门应当", false, .actBuild, "草原预测预报站点"⟩
theorem rule_d4116681597b_10 (e : Evidence) :
    review check_d4116681597b_10 e = .matched ↔ backed check_d4116681597b_10 e :=
  matched_iff check_d4116681597b_10 e
example : tests check_d4116681597b_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
