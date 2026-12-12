import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第十一条（节选）　工程施工应当符合下列扬尘污染防治要求：（一）施工工地周围按照规范要求设置围挡或者围墙；（二）施工工地内的裸露地面覆盖防尘布或者防尘网；（三）施工工地出入口内侧安装车辆冲洗设备，车辆冲洗干净后方可驶出；（四）保持施工工地出入口通道及其周边一百米以内道路的清洁；（五）施工工地作业产生泥浆的，应当设置泥浆池、泥浆沟，确保泥浆不溢流，废弃泥浆采用密封式罐车清运。
逐项履行核对
-/
def check_9cc4ad6b4b80_11 : Rule := ⟨.duty, "工程施工应当符合下列扬尘污染防治要求：", ["施工工地周围按照规范要求设置围挡或者围墙", "施工工地内的裸露地面覆盖防尘布或者防尘网", "施工工地出入口内侧安装车辆冲洗设备，车辆冲洗干净后方可驶出", "保持施工工地出入口通道及其周边一百米以内道路的清洁", "施工工地作业产生泥浆的，应当设置泥浆池、泥浆沟，确保泥浆不溢流，废弃泥浆采用密封式罐车清运"]⟩
theorem rule_9cc4ad6b4b80_11 (e : Evidence) (k : Nat) (s : String) (h : check_9cc4ad6b4b80_11.items[k]? = some s) :
    (review check_9cc4ad6b4b80_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9cc4ad6b4b80_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_9cc4ad6b4b80_11 e k s h, applicable check_9cc4ad6b4b80_11 e k s h⟩
example : probes check_9cc4ad6b4b80_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第二十九条（节选）　旅游者应当自觉遵守下列文明规范：（一）尊重当地风俗习惯、历史文化传统和宗教信仰，不侮辱、诋毁历史文化名人；（二）爱护旅游景区环境和设施，服从管理，不随意刻划、涂画、张贴，不损毁、破坏文物古迹；（三）遵守野生动植物保护规定，不挑逗、追打动物，不随意向野生动物投放食品；（四）遵守交通秩序和公共秩序，尊重他人，不无理取闹，理性对待个人诉求，不恶意投诉，不借机讹诈、闹事，不干扰他人旅游行程，不侵害其他旅游者合法权益，不做危害自身和他人安全的过激行为。
逐项履行核对
-/
def check_6ec67b33b8f9_29 : Rule := ⟨.duty, "旅游者应当自觉遵守下列文明规范：", ["尊重当地风俗习惯、历史文化传统和宗教信仰，不侮辱、诋毁历史文化名人", "爱护旅游景区环境和设施，服从管理，不随意刻划、涂画、张贴，不损毁、破坏文物古迹", "遵守野生动植物保护规定，不挑逗、追打动物，不随意向野生动物投放食品", "遵守交通秩序和公共秩序，尊重他人，不无理取闹，理性对待个人诉求，不恶意投诉，不借机讹诈、闹事，不干扰他人旅游行程，不侵害其他旅游者合法权益，不做危害自身和他人安全的过激行为"]⟩
theorem rule_6ec67b33b8f9_29 (e : Evidence) (k : Nat) (s : String) (h : check_6ec67b33b8f9_29.items[k]? = some s) :
    (review check_6ec67b33b8f9_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6ec67b33b8f9_29 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6ec67b33b8f9_29 e k s h, applicable check_6ec67b33b8f9_29 e k s h⟩
example : probes check_6ec67b33b8f9_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
