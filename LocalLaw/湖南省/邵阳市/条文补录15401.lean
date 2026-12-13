import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第八条（节选）　公民应当遵守道路交通安全管理法律法规，文明出行，自觉遵守下列规定：（一）驾驶车辆时，保持车容车貌整洁干净，不实施接听、拨打手持电话等妨碍安全驾驶的行为，不随意变道、穿插、加塞，不随意占用应急车道、城市公交专用车道，不违规使用灯光和喇叭；（二）驾驶车辆礼让行人，低速通过积水路段，主动避让执行任务的军（警）车、消防车、救护车、救援车、工程抢险车和其他有紧急情况的车辆。
连续编号分项核对·逐项要求的履行记录
-/
def check_e495f8387536_8 : Rule :=
  ⟨"公民应当遵守道路交通安全管理法律法规，文明出行，自觉遵守下列规定：", .duty, ["驾驶车辆时，保持车容车貌整洁干净，不实施接听、拨打手持电话等妨碍安全驾驶的行为，不随意变道、穿插、加塞，不随意占用应急车道、城市公交专用车道，不违规使用灯光和喇叭", "驾驶车辆礼让行人，低速通过积水路段，主动避让执行任务的军（警）车、消防车、救护车、救援车、工程抢险车和其他有紧急情况的车辆"]⟩
theorem rule_e495f8387536_8 (e : Evidence) :
    confirmed check_e495f8387536_8 e = true ↔ e.sameCase = true ∧ e.common check_e495f8387536_8.head = .yes ∧
      (∃ s ∈ check_e495f8387536_8.items, matched check_e495f8387536_8 e s = true) ∧
      (requiresAll check_e495f8387536_8.mode = true → ∀ s ∈ check_e495f8387536_8.items, accounted check_e495f8387536_8 e s = true) :=
  confirmed_iff check_e495f8387536_8 e
set_option maxRecDepth 4096 in
example : tests check_e495f8387536_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第九条（节选）　公民应当增强生态环境保护意识，维护公共环境卫生，自觉遵守下列规定：（一）不随地吐痰、便溺，不乱扔果皮、纸屑、口香糖、包装物等废弃物；（二）不在建（构）筑物外墙、楼道、楼梯，电线杆、户外管线及其他户外设施上非法张贴、涂写、刻画及挂置宣传物品；（三）爱护花草树木和绿化设施，不在公共绿地采花摘果折枝、踩踏草坪、圈地种菜；（四）遵守垃圾分类的相关规定，分类投放垃圾；（五）不在禁止吸烟的场所吸烟。
连续编号分项核对·逐项要求的履行记录
-/
def check_e495f8387536_9 : Rule :=
  ⟨"公民应当增强生态环境保护意识，维护公共环境卫生，自觉遵守下列规定：", .duty, ["不随地吐痰、便溺，不乱扔果皮、纸屑、口香糖、包装物等废弃物", "不在建（构）筑物外墙、楼道、楼梯，电线杆、户外管线及其他户外设施上非法张贴、涂写、刻画及挂置宣传物品", "爱护花草树木和绿化设施，不在公共绿地采花摘果折枝、踩踏草坪、圈地种菜", "遵守垃圾分类的相关规定，分类投放垃圾", "不在禁止吸烟的场所吸烟"]⟩
theorem rule_e495f8387536_9 (e : Evidence) :
    confirmed check_e495f8387536_9 e = true ↔ e.sameCase = true ∧ e.common check_e495f8387536_9.head = .yes ∧
      (∃ s ∈ check_e495f8387536_9.items, matched check_e495f8387536_9 e s = true) ∧
      (requiresAll check_e495f8387536_9.mode = true → ∀ s ∈ check_e495f8387536_9.items, accounted check_e495f8387536_9 e s = true) :=
  confirmed_iff check_e495f8387536_9 e
set_option maxRecDepth 4096 in
example : tests check_e495f8387536_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
