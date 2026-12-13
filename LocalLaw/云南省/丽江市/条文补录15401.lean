import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第九条（节选）　提倡下列文明出行行为：（一）乘坐公共交通工具先下后上，主动给老、弱、病、残、孕、幼和怀抱婴幼儿等需要照顾的乘客让座；（二）驾驶机动车和非机动车主动让行应急车辆，行经斑马线礼让行人，低速通过积水路段，避免积水溅起妨碍他人；（三）车辆上下乘客规范停靠，不妨碍他人通行；（四）车辆在规定区域有序停放；（五）骑乘电动自行车佩戴安全头盔；（六）文明使用共享交通工具。
连续编号分项核对·列举事项的分项归属
-/
def check_7e89b130f6b0_9 : Rule :=
  ⟨"提倡下列文明出行行为：", .candidate, ["乘坐公共交通工具先下后上，主动给老、弱、病、残、孕、幼和怀抱婴幼儿等需要照顾的乘客让座", "驾驶机动车和非机动车主动让行应急车辆，行经斑马线礼让行人，低速通过积水路段，避免积水溅起妨碍他人", "车辆上下乘客规范停靠，不妨碍他人通行", "车辆在规定区域有序停放", "骑乘电动自行车佩戴安全头盔", "文明使用共享交通工具"]⟩
theorem rule_7e89b130f6b0_9 (e : Evidence) :
    confirmed check_7e89b130f6b0_9 e = true ↔ e.sameCase = true ∧ e.common check_7e89b130f6b0_9.head = .yes ∧
      (∃ s ∈ check_7e89b130f6b0_9.items, matched check_7e89b130f6b0_9 e s = true) ∧
      (requiresAll check_7e89b130f6b0_9.mode = true → ∀ s ∈ check_7e89b130f6b0_9.items, accounted check_7e89b130f6b0_9 e s = true) :=
  confirmed_iff check_7e89b130f6b0_9 e
set_option maxRecDepth 4096 in
example : tests check_7e89b130f6b0_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第十一条（节选）　提倡下列文明健康、绿色环保生活方式：（一）节约水、电、气等公共资源；（二）适量点餐，杜绝浪费，推行分餐制，使用公筷公勺；（三）革除滥食野生动物陋习；（四）优先选择步行、骑车、乘坐公共交通工具出行；（五）文明节俭操办婚丧事宜，推进移风易俗。
连续编号分项核对·列举事项的分项归属
-/
def check_7e89b130f6b0_11 : Rule :=
  ⟨"提倡下列文明健康、绿色环保生活方式：", .candidate, ["节约水、电、气等公共资源", "适量点餐，杜绝浪费，推行分餐制，使用公筷公勺", "革除滥食野生动物陋习", "优先选择步行、骑车、乘坐公共交通工具出行", "文明节俭操办婚丧事宜，推进移风易俗"]⟩
theorem rule_7e89b130f6b0_11 (e : Evidence) :
    confirmed check_7e89b130f6b0_11 e = true ↔ e.sameCase = true ∧ e.common check_7e89b130f6b0_11.head = .yes ∧
      (∃ s ∈ check_7e89b130f6b0_11.items, matched check_7e89b130f6b0_11 e s = true) ∧
      (requiresAll check_7e89b130f6b0_11.mode = true → ∀ s ∈ check_7e89b130f6b0_11.items, accounted check_7e89b130f6b0_11 e s = true) :=
  confirmed_iff check_7e89b130f6b0_11 e
set_option maxRecDepth 4096 in
example : tests check_7e89b130f6b0_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
