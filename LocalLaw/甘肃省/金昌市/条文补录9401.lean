import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第三十二条（节选）　大型户外广告的设置必须按照有关规定办理审批手续。
按明文援引核对办理
-/
def check_70b5883bd33c_32 : Rule :=
  ⟨"大型户外广告的设置必须", "按照", "有关规定", "办理审批手续", .direct⟩
theorem rule_70b5883bd33c_32 (e : Evidence) :
    review check_70b5883bd33c_32 e = success check_70b5883bd33c_32.mode ↔
    e.scope check_70b5883bd33c_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_70b5883bd33c_32.authority = .yes ∧ e.version check_70b5883bd33c_32.authority = .yes ∧
    route check_70b5883bd33c_32 e = .yes ∧ e.performed check_70b5883bd33c_32.act = .yes ∧
    e.conformity check_70b5883bd33c_32.authority check_70b5883bd33c_32.act = .yes :=
  success_iff check_70b5883bd33c_32 e
example : tests check_70b5883bd33c_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第六十条（节选）　利用物业共用部位、共用设施设备进行经营性活动的，应当在征得相关业主、业主大会、物业服务人的同意后，按照规定办理有关手续。
按明文援引核对办理
-/
def check_376494846322_60 : Rule :=
  ⟨"利用物业共用部位、共用设施设备进行经营性活动的，应当在征得相关业主、业主大会、物业服务人的同意后，", "按照", "规定", "办理有关手续", .direct⟩
theorem rule_376494846322_60 (e : Evidence) :
    review check_376494846322_60 e = success check_376494846322_60.mode ↔
    e.scope check_376494846322_60.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_376494846322_60.authority = .yes ∧ e.version check_376494846322_60.authority = .yes ∧
    route check_376494846322_60 e = .yes ∧ e.performed check_376494846322_60.act = .yes ∧
    e.conformity check_376494846322_60.authority check_376494846322_60.act = .yes :=
  success_iff check_376494846322_60 e
example : tests check_376494846322_60 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
