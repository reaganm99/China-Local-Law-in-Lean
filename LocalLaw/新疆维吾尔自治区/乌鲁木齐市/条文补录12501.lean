import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第三十二条（节选）　用户如对水表准确度有异议，可向城市供水企业提出申请校验，经法定计量检定机构检定，正负误差超过规定范围的，校验费用由城市供水企业支付，并退还用户差额水费；误差不超过规定的，校验费用由用户承担。
两处明示条件及对应事项核对
-/
def check_59caad0b5898_32 : Rule :=
  ⟨"用户如对水表准确度有异议，可向城市供水企业提出申请校验，经法定计量检定机构检定，正负误差超过规定范围的", "校验费用由城市供水企业支付，并退还用户差额水费", "误差不超过规定的", "校验费用由用户承担", .independent⟩
theorem rule_59caad0b5898_32 (e : Evidence) :
    ((review check_59caad0b5898_32 e).1 = .refer check_59caad0b5898_32.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_59caad0b5898_32.first = .yes) ∧
    ((review check_59caad0b5898_32 e).2 = .refer check_59caad0b5898_32.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_59caad0b5898_32.second = .yes ∧ additional check_59caad0b5898_32 e = .yes) :=
  review_iff check_59caad0b5898_32 e
set_option maxRecDepth 4096 in
example : tests check_59caad0b5898_32 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
