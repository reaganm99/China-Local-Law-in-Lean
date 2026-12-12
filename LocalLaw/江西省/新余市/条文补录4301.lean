import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第十一条（节选）　公民应当维护社区文明，遵守下列规范：（一）规范有序停放车辆，在指定位置充电；（二）保持疏散通道、安全出口、消防口通道的畅通；（三）保持房屋外观的完整性，不违规搭建建筑物、构筑物；（四）保持公共空间的畅通和整洁，不侵占通道和绿地等公共空间种植蔬菜；（五）主动采取措施防止建筑物的附属物、悬挂物或者搁置物坠落，不从建筑物向外抛掷物品；（六）控制家庭室内活动噪声，避免干扰他人正常生活；（七）其他维护社区文明的规范。
逐项履行核对
-/
def check_67b52c40a270_11 : Rule := ⟨.duty, "公民应当维护社区文明，遵守下列规范：", ["规范有序停放车辆，在指定位置充电", "保持疏散通道、安全出口、消防口通道的畅通", "保持房屋外观的完整性，不违规搭建建筑物、构筑物", "保持公共空间的畅通和整洁，不侵占通道和绿地等公共空间种植蔬菜", "主动采取措施防止建筑物的附属物、悬挂物或者搁置物坠落，不从建筑物向外抛掷物品", "控制家庭室内活动噪声，避免干扰他人正常生活", "其他维护社区文明的规范"]⟩
theorem rule_67b52c40a270_11 (e : Evidence) (k : Nat) (s : String) (h : check_67b52c40a270_11.items[k]? = some s) :
    (review check_67b52c40a270_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_67b52c40a270_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_67b52c40a270_11 e k s h, applicable check_67b52c40a270_11 e k s h⟩
example : probes check_67b52c40a270_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第十二条（节选）　公民应当维护家庭文明，遵守下列规范：（一）尊敬长辈，关心照料、看望问候老年人；（二）关爱未成年人健康成长，重视言传身教，培育良好的文明行为习惯；（三）家庭成员长幼有序、和睦相处、互敬互爱；（四）其他维护家庭文明的规范。
逐项履行核对
-/
def check_67b52c40a270_12 : Rule := ⟨.duty, "公民应当维护家庭文明，遵守下列规范：", ["尊敬长辈，关心照料、看望问候老年人", "关爱未成年人健康成长，重视言传身教，培育良好的文明行为习惯", "家庭成员长幼有序、和睦相处、互敬互爱", "其他维护家庭文明的规范"]⟩
theorem rule_67b52c40a270_12 (e : Evidence) (k : Nat) (s : String) (h : check_67b52c40a270_12.items[k]? = some s) :
    (review check_67b52c40a270_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_67b52c40a270_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_67b52c40a270_12 e k s h, applicable check_67b52c40a270_12 e k s h⟩
example : probes check_67b52c40a270_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第十四条（节选）　公民应当维护旅游文明，遵守下列规范：（一）尊重当地的风俗习惯、文化传统和宗教信仰；（二）遵守景区景点秩序，服从管理；（三）爱护文物古迹、风景名胜以及其他历史文化与自然遗产；（四）爱护景区景点公共设施、花草树木，维护景区景点环境；（五）其他维护旅游文明的规范。
逐项履行核对
-/
def check_67b52c40a270_14 : Rule := ⟨.duty, "公民应当维护旅游文明，遵守下列规范：", ["尊重当地的风俗习惯、文化传统和宗教信仰", "遵守景区景点秩序，服从管理", "爱护文物古迹、风景名胜以及其他历史文化与自然遗产", "爱护景区景点公共设施、花草树木，维护景区景点环境", "其他维护旅游文明的规范"]⟩
theorem rule_67b52c40a270_14 (e : Evidence) (k : Nat) (s : String) (h : check_67b52c40a270_14.items[k]? = some s) :
    (review check_67b52c40a270_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_67b52c40a270_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_67b52c40a270_14 e k s h, applicable check_67b52c40a270_14 e k s h⟩
example : probes check_67b52c40a270_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
