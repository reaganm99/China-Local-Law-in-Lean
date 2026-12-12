import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第二十三条（节选）　公共停车设施、向社会提供服务的专用停车设施的出入口应当设置醒目标志,标明停车设施名称、服务项目、泊位数量、收费标准及监督电话。
同一记录办理事项核对
-/
def check_6354d1eb0403_23 : Rule :=
  ⟨"公共停车设施、向社会提供服务的专用停车设施的出入口应当", false, .actSetUp, "醒目标志,标明停车设施名称、服务项目、泊位数量、收费标准及监督电话"⟩
theorem rule_6354d1eb0403_23 (e : Evidence) :
    review check_6354d1eb0403_23 e = .matched ↔ backed check_6354d1eb0403_23 e :=
  matched_iff check_6354d1eb0403_23 e
example : tests check_6354d1eb0403_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
